## Legacy Oracle schema inventory — TBYAAN (Indicator Verification)

This document summarizes the Oracle-side objects used by the TBYAAN Indicator Verification workflow, based on the provided DDL and documentation.

---

### 1. Schemas and context

- **Application context**
  - APEX-based UI for AI-generated indicator metadata review and approval.
  - Reuses an existing enterprise workflow engine (`WF_T_*` tables + `PKG_APEX_WORKFLOW`).
  - New logic is kept minimal via a wrapper package (`PKG_INDICATOR_VERIFY`) and a dedicated staging table.

- **Schemas involved**
  - `SC_QAWS`: TBYAAN-specific schema (indicator verification module).
  - `SC_PRODWS`: Shared workflow, security, and metadata schema used by multiple apps, including TBYAAN.

---

### 2. Core tables directly used by TBYAAN

#### 2.1 `SC_QAWS.INDICATORS_API_RESULTS`

- **Purpose**: Stores AI-generated indicator metadata fetched from external REST APIs (`edp-api.scad.gov.ae/gsbpm/indicators`).
- **Key columns (subset)**:
  - `SV_ID` (NUMBER) — links to master indicator table `SVM_SV_T_STAT_VALUE`.
  - `INDICATOR_NAME` (VARCHAR2(2000)) — source-provided name.
  - `HTTP_STATUS` (VARCHAR2(200)) — API response status.
  - `RESPONSE_JSON` (CLOB) — raw JSON returned from the API.
  - `SYNC_STATUS` (NUMBER, default 0) — workflow/sync state:
    - 0 = Pending verification.
    - 1 = Synced to master.
    - 2 = In workflow.
    - 3 = Workflow approved (awaiting sync).
    - 4 = Workflow rejected.
  - Bilingual fields (EN/AR) for name, description, formula, population, keywords, frequency, unit, responsible, product.
  - `CLASSIFICATION_ID`, `SOURCE_LANGUAGE`.
  - Workflow-related columns:
    - `WF_PROCESS_ID` (NUMBER) — foreign key to `WF_T_PROCESSES`.
    - `REVIEWER_ID` / `REVIEWER_DATE`.
    - `APPROVED_BY` / `APPROVED_DATE`.
- **Indexes (subset)**:
  - `IDX_INDAPI_STATUS_SVID` on `(SYNC_STATUS, SV_ID)`.
  - `IDX_INDAPI_UNIT` on `(UNIT_MEASURE_EN, SYNC_STATUS, SV_ID)`.
  - `IDX_IND_API_WF_PROCESS` on `(WF_PROCESS_ID)`.
  - `IDX_IND_API_SYNC_STATUS` on `(SYNC_STATUS)`.

#### 2.2 `SC_PRODWS.WF_T_PROCESSES` (extended)

- **Purpose**: Main workflow instance table shared across services.
- **TBYAAN-related extensions**:
  - `SV_ID` (NUMBER) — indicator ID associated with this workflow.
  - `REVIEWER_ID` (VARCHAR2(100)) — who verified the indicator.
  - `REVIEWER_NOTES` (VARCHAR2(2000)) — verification notes.
- **Indexes (new)**:
  - `IDX_WF_PROCESSES_SV_ID` on `(SV_ID)`.
  - `IDX_WF_PROCESSES_REVIEWER` on `(REVIEWER_ID)`.

#### 2.3 Workflow lookup and history tables (existing)

All defined in `SC_PRODWS` and reused unchanged:

- `WF_L_ACTIONS` — lookup of workflow actions (e.g., APPROVE, REJECT).
- `WF_L_STATUS` — workflow status lookup.
- `WF_T_SERVICE` — workflow service definitions.
- `WF_T_SERVICE_WORKFLOW` — service-to-workflow mappings.
- `WF_T_SERVICE_WORKFLOW_STEPS` — ordered step definitions per workflow.
- `WF_T_WORKFLOW_STEPS_RESPONSIBLE` — responsible person/role per step.
- `WF_T_PROCESSES` — active workflow instances (see 2.2).
- `WF_T_PROCESSES_HISTORY` — full audit trail for each workflow instance.
- `SEC_T_PROCESSES_LANDING` — JSON-based landing table for async submissions.

#### 2.4 `SC_QAWS.SVM_SV_LK_RESPONSIBLE` (synonym)

- Synonym for `SC_QAWS.VW_SVM_SV_LK_RESPONSIBLE`.
- **Purpose**: Maps `SV_ID → USER_ID` (responsible person for an indicator).
- **Usage**: Primary source for determining approvers in `PKG_INDICATOR_VERIFY`.

---

### 3. PL/SQL packages used by TBYAAN

#### 3.1 `SC_QAWS.PKG_AI_SERVICES`

- **Role**: Integrates with external AI/metadata REST APIs and populates `INDICATORS_API_RESULTS`.
- **Key procedures**:
  - `FETCH_ADMIN_VARIABLE_INFO` — GET variable metadata.
  - `FETCH_ADMIN_DATASET_INFO` — GET dataset metadata.
  - `PROCESS_INDICATORS(P_SV_ID)` — fetches indicator metadata for a single `SV_ID` and merges into `INDICATORS_API_RESULTS`.
  - `INIDCATORS_BULK_JOB(P_MIN, P_MAX)` — schedules jobs to process indicators in bulk ranges.

#### 3.2 `SC_QAWS.PKG_INDICATOR_VERIFY`

- **Role**: Lightweight wrapper over the generic workflow engine (`PKG_APEX_WORKFLOW`), specialized for indicators.
- **Key operations**:
  - Initialize workflows for a list of indicators (per reviewer).
  - Approve/reject indicators and update `SYNC_STATUS`.
  - Provide pending-approvals lists for a user.
  - Sync approved indicators back to the master table.
  - Submit workflow transactions into `SEC_T_PROCESSES_LANDING` for async processing.

#### 3.3 `SC_PRODWS.PKG_APEX_WORKFLOW`

- **Role**: Shared workflow engine for the wider platform.
- **Key procedures used by TBYAAN**:
  - `CREATE_WF_REQUEST` — create workflow instance in `WF_T_PROCESSES`.
  - `UPDATE_WF_REQUEST_ACTION` — record APPROVE/REJECT actions, advance workflow, and log history.

---

### 4. APEX integration points

TBYAAN uses APEX as the presentation layer over these tables and packages.

- **Ajax processes** (created by `01_CORRECTED_APEX_INTEGRATION.sql`):
  - `INITIALIZE_WORKFLOW_FOR_INDICATORS` → calls `PKG_INDICATOR_VERIFY.INITIALIZE_INDICATOR_WF`.
  - `GET_PENDING_APPROVALS` → uses `PKG_INDICATOR_VERIFY.GET_PENDING_FOR_USER`.
  - `APPROVE_INDICATOR_WF` / `REJECT_INDICATOR_WF`.
  - `GET_INDICATOR_AUDIT_HISTORY`, `GET_WORKFLOW_SUMMARY`, `SYNC_COMPLETED_APPROVALS`.

- **Verification page (APEX)**:
  - PL/SQL Dynamic Content region generates initial JSON payload and markup for the indicator cards grid.
  - JavaScript app (in `JS Files/SV_METADATA`) handles pagination, card rendering, inline edits, status changes, and calls the Ajax processes.

- **Approvals dashboard (Page 26)**:
  - Uses SQL queries over `WF_T_PROCESSES` and `INDICATORS_API_RESULTS` to show pending indicators and allow approve/reject actions.

---

### 5. Frontend (legacy APEX) assets

- **CSS**: `CSS Files/SV_METADATA`
  - Defines design tokens and component classes for the indicator verification page (banner, cards, workflow chips, etc.).
- **Dynamic HTML**: `DynamicHTMl/SV_METADATA`
  - PL/SQL-generated HTML for the main page layout and modals.
- **JavaScript**: `JS Files/SV_METADATA`
  - Client-side application logic for loading, editing, and verifying indicators, with server-side pagination and APEX Ajax calls.

---

### 6. Summary of functional flow (legacy)

1. **AI ingestion (background)**:
   - `PKG_AI_SERVICES` fetches metadata from external APIs and merges rows into `INDICATORS_API_RESULTS` with `SYNC_STATUS = 0`.
2. **Reviewer verification (APEX verification page)**:
   - Reviewer views pending indicators, may edit certain fields, and marks records as verified or rejected.
   - On submit, `INITIALIZE_WORKFLOW_FOR_INDICATORS` calls `PKG_INDICATOR_VERIFY.INITIALIZE_INDICATOR_WF`:
     - Looks up responsible person via `SVM_SV_LK_RESPONSIBLE`.
     - Creates workflow requests in `WF_T_PROCESSES`.
     - Sets `SYNC_STATUS = 2` and logs history.
3. **Approver action (APEX approvals page)**:
   - Approver sees pending items (filtered by user) and approves or rejects.
   - `APPROVE_INDICATOR_WF` / `REJECT_INDICATOR_WF` use `PKG_APEX_WORKFLOW.UPDATE_WF_REQUEST_ACTION` and update `INDICATORS_API_RESULTS.SYNC_STATUS` to 3 or 4.
4. **Sync to master**:
   - `SYNC_COMPLETED_APPROVALS` finds approved indicators (`SYNC_STATUS = 3`), merges to `SVM_SV_T_STAT_VALUE`, and marks them as `SYNC_STATUS = 1`.

This inventory will guide the design of the new PostgreSQL schema, Node.js services, and React UI so that the same business behaviour is preserved outside of Oracle APEX.

