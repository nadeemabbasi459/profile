-- PostgreSQL schema design for TBYAAN Indicator Verification
-- This focuses on the indicator verification workflow and prepares for
-- extension to the broader SCAD platform domains.

-- =====================================================================
-- 1. Security & users (simplified, to be integrated with central IAM)
-- =====================================================================

CREATE TABLE app_user (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username        TEXT NOT NULL UNIQUE,
    email           TEXT NOT NULL UNIQUE,
    full_name       TEXT NOT NULL,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    -- for local auth; can be removed if using external IdP
    password_hash   TEXT,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE app_role (
    id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    code        TEXT NOT NULL UNIQUE,  -- e.g. 'REVIEWER', 'APPROVER', 'ADMIN'
    name        TEXT NOT NULL,
    description TEXT
);

CREATE TABLE app_user_role (
    user_id UUID NOT NULL REFERENCES app_user(id) ON DELETE CASCADE,
    role_id UUID NOT NULL REFERENCES app_role(id) ON DELETE CASCADE,
    PRIMARY KEY (user_id, role_id)
);


-- =====================================================================
-- 2. Organization & responsibility hierarchy
-- =====================================================================

CREATE TABLE responsibility_unit (
    id              BIGSERIAL PRIMARY KEY,
    code            TEXT NOT NULL UNIQUE,
    name_en         TEXT NOT NULL,
    name_ar         TEXT,
    email           TEXT,
    level_id        INTEGER,
    parent_id       BIGINT REFERENCES responsibility_unit(id) ON DELETE SET NULL,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    is_prod_sv      BOOLEAN NOT NULL DEFAULT FALSE,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE employee (
    id                  BIGSERIAL PRIMARY KEY,
    user_id             TEXT NOT NULL UNIQUE,       -- maps to app_user.username or external IdP subject
    name_en             TEXT NOT NULL,
    name_ar             TEXT,
    email               TEXT,
    manager_id          BIGINT REFERENCES employee(id) ON DELETE SET NULL,
    responsibility_id   BIGINT REFERENCES responsibility_unit(id) ON DELETE SET NULL,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT now()
);


-- =====================================================================
-- 3. Indicator metadata & AI results (replacement for INDICATORS_API_RESULTS)
-- =====================================================================

CREATE TYPE sync_status AS ENUM (
    'PENDING_VERIFICATION',  -- 0
    'SYNCED',                -- 1
    'IN_WORKFLOW',           -- 2
    'WF_APPROVED',           -- 3
    'WF_REJECTED'            -- 4
);

CREATE TABLE indicator_metadata_ai (
    id                      BIGSERIAL PRIMARY KEY,
    sv_id                   BIGINT NOT NULL,           -- link to master indicator table (future)
    indicator_name          TEXT,
    http_status             TEXT,
    response_json           JSONB,

    sync_status             sync_status NOT NULL DEFAULT 'PENDING_VERIFICATION',

    name_en                 TEXT,
    name_ar                 TEXT,
    description_en          TEXT,
    description_ar          TEXT,
    calc_formula_en         TEXT,
    calc_formula_ar         TEXT,
    population_en           TEXT,
    population_ar           TEXT,
    keywords_en             TEXT,
    keywords_ar             TEXT,
    frequency_en            TEXT,
    frequency_ar            TEXT,
    frequency_id            TEXT,
    unit_measure_en         TEXT,
    unit_measure_ar         TEXT,
    unit_measure_id         TEXT,
    responsible_en          TEXT,
    responsible_ar          TEXT,
    responsible_id         TEXT,
    product_en              TEXT,
    product_ar              TEXT,
    product_id              TEXT,
    classification_id       TEXT,
    source_language         TEXT,

    workflow_instance_id    BIGINT,                    -- FK to workflow_instance.id (defined below)

    reviewer_user_id        TEXT,
    reviewer_date           TIMESTAMPTZ,
    approved_by_user_id     TEXT,
    approved_date           TIMESTAMPTZ,

    created_at              TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_indicator_metadata_ai_status_sv
    ON indicator_metadata_ai (sync_status, sv_id);

CREATE INDEX idx_indicator_metadata_ai_unit_status_sv
    ON indicator_metadata_ai (unit_measure_en, sync_status, sv_id);

CREATE INDEX idx_indicator_metadata_ai_workflow
    ON indicator_metadata_ai (workflow_instance_id);


-- =====================================================================
-- 4. Generic workflow engine (replacement for WF_T_* tables)
-- =====================================================================

CREATE TABLE workflow_service (
    id              BIGSERIAL PRIMARY KEY,
    code            TEXT NOT NULL UNIQUE,    -- e.g. 'INDICATOR_VERIFICATION'
    name_en         TEXT NOT NULL,
    name_ar         TEXT,
    description_en  TEXT,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE workflow_definition (
    id              BIGSERIAL PRIMARY KEY,
    service_id      BIGINT NOT NULL REFERENCES workflow_service(id) ON DELETE CASCADE,
    code            TEXT NOT NULL,
    name_en         TEXT NOT NULL,
    name_ar         TEXT,
    description_en  TEXT,
    transaction_type TEXT,                   -- e.g. 'INDICATOR_WF', 'DDI-ENG'
    is_popup        BOOLEAN NOT NULL DEFAULT FALSE,
    is_save_draft   BOOLEAN NOT NULL DEFAULT FALSE,
    is_active       BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (service_id, code)
);

CREATE TABLE workflow_step (
    id              BIGSERIAL PRIMARY KEY,
    workflow_id     BIGINT NOT NULL REFERENCES workflow_definition(id) ON DELETE CASCADE,
    sequence_no     INTEGER NOT NULL,
    code            TEXT NOT NULL,
    name_en         TEXT NOT NULL,
    name_ar         TEXT,
    description_en  TEXT,
    is_terminal     BOOLEAN NOT NULL DEFAULT FALSE,
    UNIQUE (workflow_id, sequence_no),
    UNIQUE (workflow_id, code)
);

CREATE TABLE workflow_step_responsible (
    id                  BIGSERIAL PRIMARY KEY,
    workflow_step_id    BIGINT NOT NULL REFERENCES workflow_step(id) ON DELETE CASCADE,
    responsibility_id   BIGINT REFERENCES responsibility_unit(id),
    employee_id         BIGINT REFERENCES employee(id),
    is_manager          BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TYPE workflow_status AS ENUM (
    'PENDING',
    'IN_PROGRESS',
    'COMPLETED',
    'CANCELLED'
);

CREATE TYPE workflow_action AS ENUM (
    'SUBMIT',
    'APPROVE',
    'REJECT',
    'ESCALATE'
);

CREATE TABLE workflow_instance (
    id                      BIGSERIAL PRIMARY KEY,
    service_id              BIGINT NOT NULL REFERENCES workflow_service(id),
    workflow_id             BIGINT NOT NULL REFERENCES workflow_definition(id),
    current_step_id         BIGINT REFERENCES workflow_step(id),
    created_by_user_id      TEXT NOT NULL,
    current_assignee_user_id TEXT,
    workflow_transaction_value TEXT,         -- e.g. indicator sv_id list or transaction id
    user_note               TEXT,
    status                  workflow_status NOT NULL DEFAULT 'PENDING',
    required_by_date        TIMESTAMPTZ,
    is_done                 BOOLEAN NOT NULL DEFAULT FALSE,
    created_at              TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_workflow_instance_assignee_status
    ON workflow_instance (current_assignee_user_id, status);

CREATE TABLE workflow_history (
    id                      BIGSERIAL PRIMARY KEY,
    workflow_instance_id    BIGINT NOT NULL REFERENCES workflow_instance(id) ON DELETE CASCADE,
    step_id                 BIGINT REFERENCES workflow_step(id),
    action                  workflow_action,
    from_user_id            TEXT,
    to_user_id              TEXT,
    notes                   TEXT,
    created_at              TIMESTAMPTZ NOT NULL DEFAULT now()
);


-- =====================================================================
-- 5. Landing table for async submissions (replacement for SEC_T_PROCESSES_LANDING)
-- =====================================================================

CREATE TABLE workflow_landing (
    id                  BIGSERIAL PRIMARY KEY,
    transaction_type    TEXT NOT NULL,      -- e.g. 'INDICATOR_VERIFICATION'
    payload             JSONB NOT NULL,     -- full submission snapshot
    is_done             BOOLEAN NOT NULL DEFAULT FALSE,
    error_message       TEXT,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT now(),
    processed_at        TIMESTAMPTZ
);

CREATE INDEX idx_workflow_landing_type_done
    ON workflow_landing (transaction_type, is_done);


-- =====================================================================
-- 6. Master indicator table (simplified placeholder for SVM_SV_T_STAT_VALUE)
-- =====================================================================

CREATE TABLE indicator_master (
    id                      BIGSERIAL PRIMARY KEY,   -- corresponds to SV_ID
    code                    TEXT NOT NULL UNIQUE,
    name_en                 TEXT NOT NULL,
    name_ar                 TEXT,
    description_en          TEXT,
    description_ar          TEXT,
    unit_measure_id         BIGINT,
    frequency_id            BIGINT,
    entity_id               BIGINT,
    responsible_unit_id     BIGINT REFERENCES responsibility_unit(id),
    target_release_date     DATE,
    is_active               BOOLEAN NOT NULL DEFAULT TRUE,
    created_at              TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT now()
);


-- =====================================================================
-- 7. Extension points for other domains
-- =====================================================================
-- The full platform will add:
-- - DQ & DDI tables (DQ runs, scores, history) mapped from VW_DQ_* views.
-- - Assessment tables mapped from AUD_T_ASSESMENT_*.
-- - UNSV/USV staging & template tables modelled after UNSV_USV_STG_*.
-- - Price index tables and materialized views for imputed prices.
-- For now, this module-level schema is sufficient to implement the
-- indicator verification workflow in React + Node.js.

