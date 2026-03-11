# TBYAAN — Indicator Verification Workflow
## Complete Project Documentation

**Schema**: `SC_QAWS`
**Last Updated**: 2026-03-11
**Status**: Ready for Implementation

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Architecture & Design Decisions](#2-architecture--design-decisions)
3. [Database Schema](#3-database-schema)
4. [PL/SQL Packages](#4-plsql-packages)
5. [APEX Integration](#5-apex-integration)
6. [Frontend (CSS / HTML / JS)](#6-frontend-css--html--js)
7. [Complete Process Flow](#7-complete-process-flow)
8. [Deployment Guide](#8-deployment-guide)
9. [Testing](#9-testing)
10. [Security & Audit](#10-security--audit)
11. [FAQ](#11-faq)
12. [Validation Checklist](#12-validation-checklist)

---

## 1. Project Overview

### Problem Statement

Indicators sourced from an AI/API pipeline need to go through a **two-stage human review** before being published to the master statistical table (`SVM_SV_T_STAT_VALUE`):

1. **Reviewer Stage** — A human verifies the AI-generated indicator metadata is correct
2. **Approver Stage** — A responsible person approves it for publication

### Solution: Leverage Existing Workflow Infrastructure

Rather than building a new system, the solution **extends** the existing enterprise workflow (`WF_T_*` tables + `PKG_APEX_WORKFLOW`) with:

| What | Detail |
|------|--------|
| New columns | 7 columns added to 2 existing tables |
| New code | ~200-line lightweight wrapper package (`PKG_INDICATOR_VERIFY`) |
| New tables | **0** |
| New APEX Ajax processes | 7 |

---

## 2. Architecture & Design Decisions

### Original (Wrong) vs Corrected Approach

| Aspect | Original | Corrected |
|--------|----------|-----------|
| New Tables | 5 | **0** |
| New Package | `PKG_INDICATOR_WF` (500+ lines) | `PKG_INDICATOR_VERIFY` (~200 lines) |
| Procedures | 8 custom | 4 wrappers |
| Calls `PKG_APEX_WORKFLOW` | No | **Yes** |
| Uses `SVM_SV_LK_RESPONSIBLE` | No (creates duplicate table) | **Yes** |
| Uses `WF_T_PROCESSES_HISTORY` | No (creates duplicate history) | **Yes** |
| Complexity | High | Low |
| Maintainability | Low | High |

### What Was Rejected & Why

| Rejected Component | Reason |
|---|---|
| `INDICATORS_RESPONSIBLE_MAP` (new table) | Duplicate of existing `SVM_SV_LK_RESPONSIBLE` view (auto-maintained by HR) |
| `WF_INDICATOR_BATCH` (new table) | Duplicate of `WF_T_PROCESSES` |
| `WF_BATCH_INDICATOR` (new table) | Duplicate of `WF_T_PROCESSES` |
| `WF_BATCH_INDICATOR_HISTORY` (new table) | Duplicate of `WF_T_PROCESSES_HISTORY` |
| `WF_INDICATOR_COMMENTS` (new table) | Duplicate of `WF_T_PROCESSES_HISTORY.NOTES` field |

### Key Design Decisions

1. **No batch table** — Each indicator is an independent workflow; enables parallel approvals by different people
2. **Landing table with JSON** — `SEC_T_PROCESSES_LANDING` captures full submission snapshot at submission time for async processing
3. **Single audit trail** — All actions (approve, reject, comments) stored in `WF_T_PROCESSES_HISTORY.NOTES`
4. **Responsible person lookup** — Uses `SVM_SV_LK_RESPONSIBLE` (synonym to `VW_SVM_SV_LK_RESPONSIBLE`), maintained by HR system

---

## 3. Database Schema

### 3.1 INDICATORS_API_RESULTS

Stores AI-generated indicator metadata fetched from the external API (`edp-api.scad.gov.ae/gsbpm/indicators`).

**Key columns:**

| Column | Type | Notes |
|--------|------|-------|
| `SV_ID` | NUMBER | Indicator ID (links to `SVM_SV_T_STAT_VALUE`) |
| `INDICATOR_NAME` | VARCHAR2(2000) | Source name |
| `HTTP_STATUS` | VARCHAR2(200) | API response status |
| `RESPONSE_JSON` | CLOB | Full raw API response |
| `SYNC_STATUS` | NUMBER DEFAULT 0 | `0`=Pending, `1`=Synced, `2`=In Workflow, `3`=Approved, `4`=Rejected |
| `NAME_EN` / `NAME_AR` | VARCHAR2/NVARCHAR2 | Bilingual name |
| `DESCRIPTION_EN/AR` | CLOB/NCLOB | Bilingual description |
| `CALC_FORMULA_EN/AR` | CLOB/NCLOB | Calculation formula |
| `POPULATION_EN/AR` | CLOB/NCLOB | Statistical population |
| `KEYWORDS_EN/AR` | VARCHAR2/NVARCHAR2 | Keywords |
| `FREQUENCY_EN/AR/ID` | VARCHAR2 | Frequency |
| `UNIT_MEASURE_EN/AR/ID` | VARCHAR2 | Unit of measure |
| `RESPONSIBLE_EN/AR/ID` | VARCHAR2 | Responsible party |
| `PRODUCT_EN/AR/ID` | VARCHAR2 | Product classification |
| `CLASSIFICATION_ID` | VARCHAR2(200) | GSBPM classification |
| `SOURCE_LANGUAGE` | VARCHAR2(100) | Source language |
| **`WF_PROCESS_ID`** | NUMBER | **(NEW)** Links to `WF_T_PROCESSES` |
| **`REVIEWER_ID`** | VARCHAR2(100) | **(NEW)** Who reviewed it |
| **`REVIEWER_DATE`** | DATE | **(NEW)** When reviewed |
| **`APPROVED_BY`** | VARCHAR2(100) | **(NEW)** Who approved it |
| **`APPROVED_DATE`** | DATE | **(NEW)** When approved |

**Indexes:**
- `IDX_INDAPI_STATUS_SVID` on `(SYNC_STATUS, SV_ID)`
- `IDX_INDAPI_UNIT` on `(UNIT_MEASURE_EN, SYNC_STATUS, SV_ID)`
- `IDX_IND_API_WF_PROCESS` on `(WF_PROCESS_ID)` *(new)*
- `IDX_IND_API_SYNC_STATUS` on `(SYNC_STATUS)` *(new)*

### 3.2 WF_T_PROCESSES (Extended)

Main workflow tracking table. Extended with 3 new columns:

| New Column | Type | Notes |
|---|---|---|
| **`SV_ID`** | NUMBER | Links to indicator |
| **`REVIEWER_ID`** | VARCHAR2(100) | Who verified |
| **`REVIEWER_NOTES`** | VARCHAR2(2000) | Verification notes |

**New Indexes:**
- `IDX_WF_PROCESSES_SV_ID` on `(SV_ID)`
- `IDX_WF_PROCESSES_REVIEWER` on `(REVIEWER_ID)`

### 3.3 Workflow Lookup Tables (Existing)

| Table | Purpose |
|-------|---------|
| `WF_L_ACTIONS` | Lookup: available workflow actions (Approve, Reject, etc.) |
| `WF_L_STATUS` | Lookup: workflow statuses |
| `WF_T_SERVICE` | Service definitions |
| `WF_T_SERVICE_WORKFLOW` | Service → Workflow mappings |
| `WF_T_SERVICE_WORKFLOW_STEPS` | Step definitions per workflow |
| `WF_T_WORKFLOW_STEPS_RESPONSIBLE` | Approver assignment per step |
| `WF_T_PROCESSES` | Active workflow instances |
| `WF_T_PROCESSES_HISTORY` | Complete audit trail |
| `SEC_T_PROCESSES_LANDING` | Submission staging table (async) |

### 3.4 SVM_SV_LK_RESPONSIBLE

Synonym for `VW_SVM_SV_LK_RESPONSIBLE` — maps `SV_ID → USER_ID` (responsible person). Maintained by HR system. Used to auto-assign approvers.

```sql
CREATE OR REPLACE SYNONYM SC_QAWS.SVM_SV_LK_RESPONSIBLE
  FOR SC_QAWS.VW_SVM_SV_LK_RESPONSIBLE;
```

### 3.5 DDL Script Reference

Execute in order:
1. `00_CORRECTED_MINIMAL_DDL.sql` — Adds columns + creates `PKG_INDICATOR_VERIFY` + creates indexes
2. `01_CORRECTED_APEX_INTEGRATION.sql` — Creates 7 APEX Ajax procedures

---

## 4. PL/SQL Packages

### 4.1 PKG_AI_SERVICES

**Author**: nnabbasi | **Created**: 2026-12-26

Fetches AI-generated metadata from external REST APIs.

| Procedure/Function | Description |
|---|---|
| `FETCH_ADMIN_VARIABLE_INFO` | Calls `edp-api.scad.gov.ae/gsbpm/variables` — gets bilingual name & description for a variable |
| `FETCH_ADMIN_DATASET_INFO` | Calls `edp-api.scad.gov.ae/gsbpm/datasets` — gets bilingual name & description for a dataset |
| `PROCESS_INDICATORS(P_SV_ID)` | Calls `edp-api.scad.gov.ae/gsbpm/indicators` for a single SV_ID — MERGEs response JSON fields into `INDICATORS_API_RESULTS` |
| `INIDCATORS_BULK_JOB(P_MIN, P_MAX)` | Schedules individual DBMS_SCHEDULER jobs (8-second delay between each) to call `PROCESS_INDICATORS` for all failed indicators in a range |

**API Endpoint fields mapped:**
`name.en/ar`, `description.en/ar`, `calculation_formula.en/ar`, `statistical_population.en/ar`, `keywords.en/ar`, `frequency.en/ar/id`, `unit_measure.en/ar/id`, `responsible.en/ar/id`, `product.en/ar/id`, `classification_id`, `source_language`

### 4.2 PKG_INDICATOR_VERIFY

Lightweight wrapper around `PKG_APEX_WORKFLOW`. Created by `00_CORRECTED_MINIMAL_DDL.sql`.

| Procedure/Function | Signature | Description |
|---|---|---|
| `INITIALIZE_INDICATOR_WF` | `(P_SV_ID_LIST, P_REVIEWER_ID, P_REVIEWER_NOTES, P_SERVICE_ID, P_WORKFLOW_ID, OUT_WF_PROCESS_ID)` | Loops over comma-separated SV_IDs, looks up responsible person via `SVM_SV_LK_RESPONSIBLE`, calls `PKG_APEX_WORKFLOW.CREATE_WF_REQUEST`, updates `INDICATORS_API_RESULTS.SYNC_STATUS=2`, logs to history |
| `GET_RESPONSIBLE_FOR_INDICATOR` | `(P_SV_ID) RETURN VARCHAR2` | Queries `SVM_SV_LK_RESPONSIBLE` for the responsible USER_ID |
| `GET_PENDING_FOR_USER` | `(P_USER_ID) RETURN VARCHAR2` | Returns JSON array of pending `WF_T_PROCESSES` rows for the user |
| `APPROVE_INDICATOR` | `(P_WF_PROCESS_ID, P_SV_ID, P_APPROVER_ID, P_DECISION_NOTE)` | Calls `PKG_APEX_WORKFLOW.UPDATE_WF_REQUEST_ACTION(ACTION='APPROVE')`, sets `SYNC_STATUS=3`, logs to history |
| `REJECT_INDICATOR` | `(P_WF_PROCESS_ID, P_SV_ID, P_REJECTOR_ID, P_REJECTION_REASON)` | Calls `PKG_APEX_WORKFLOW.UPDATE_WF_REQUEST_ACTION(ACTION='REJECT')`, sets `SYNC_STATUS=4`, logs to history |
| `SYNC_APPROVED_INDICATORS` | `(P_REVIEWER_ID DEFAULT NULL)` | Finds all `SYNC_STATUS=3` indicators, merges to master table, sets `SYNC_STATUS=1`, logs to history |
| `SUBMIT_FOR_APPROVAL` | `(P_SV_ID_LIST, P_REVIEWER_ID, P_REVIEWER_NOTES, OUT_TRANSACTION_ID)` | Inserts into `SEC_T_PROCESSES_LANDING` for async processing |

**Grant:**
```sql
GRANT EXECUTE, DEBUG ON SC_QAWS.PKG_INDICATOR_VERIFY TO SRVCACCT_APEX;
```

### 4.3 PKG_APEX_WORKFLOW (Existing — 163KB)

The existing enterprise workflow engine. Key procedures called by `PKG_INDICATOR_VERIFY`:

| Procedure | Called With |
|---|---|
| `CREATE_WF_REQUEST` | `P_SERVICE_ID`, `P_WORKFLOW_ID`, `P_CURRENT_USER_ID`, `P_CURRENT_STEP_ID`, `P_WORKFLOW_TRANSACTION_VALUE`, `P_USER_NOTE`, `P_WORKFLOW_PROCESS_ID OUT` |
| `UPDATE_WF_REQUEST_ACTION` | `P_WORKFLOW_PROCESS_ID`, `P_ACTION_ID` (`'APPROVE'`/`'REJECT'`), `P_FROM_USER`, `P_USER_NOTE`, `P_SEND_MAIL` |

---

## 5. APEX Integration

### 5.1 APEX Ajax Processes (`01_CORRECTED_APEX_INTEGRATION.sql`)

Register these 7 stored procedures as **Shared Components → Ajax Processes** in APEX App Designer:

| # | Process Name | PL/SQL Procedure | Purpose |
|---|---|---|---|
| 1 | `INITIALIZE_WORKFLOW_FOR_INDICATORS` | `INITIALIZE_WORKFLOW_FOR_INDICATORS` | Submit indicators to workflow |
| 2 | `GET_PENDING_APPROVALS` | `GET_PENDING_APPROVALS` | Get pending list for current user |
| 3 | `APPROVE_INDICATOR_WF` | `APPROVE_INDICATOR_WF` | Approve an indicator |
| 4 | `REJECT_INDICATOR_WF` | `REJECT_INDICATOR_WF` | Reject an indicator |
| 5 | `GET_INDICATOR_AUDIT_HISTORY` | `GET_INDICATOR_AUDIT_HISTORY` | Get audit trail |
| 6 | `GET_WORKFLOW_SUMMARY` | `GET_WORKFLOW_SUMMARY` | Get stats (pending/approved/rejected) |
| 7 | `SYNC_COMPLETED_APPROVALS` | `SYNC_COMPLETED_APPROVALS` | Sync approved indicators to master |

### 5.2 Approvals Dashboard — Page 26

**Region 1: Summary Stats**
```sql
SELECT COUNT(*) as pending_count
FROM WF_T_PROCESSES
WHERE CURRENT_USER_ID = :APP_USER
  AND WORKFLOW_STATUS IN ('PENDING', 'IN_PROGRESS')
```

**Region 2: Pending Indicators Report**
```sql
SELECT wtp.WORKFLOW_PROCESS_ID, wtp.SV_ID, iar.NAME_EN,
       wtp.REVIEWER_ID, wtp.REVIEWER_NOTES,
       TO_CHAR(wtp.INSERT_DATE, 'YYYY-MM-DD HH24:MI') as submitted_date
FROM WF_T_PROCESSES wtp
JOIN INDICATORS_API_RESULTS iar ON wtp.SV_ID = iar.SV_ID
WHERE wtp.CURRENT_USER_ID = :APP_USER
  AND wtp.WORKFLOW_STATUS IN ('PENDING', 'IN_PROGRESS')
ORDER BY wtp.INSERT_DATE DESC
```

**Actions:** Approve button → `APPROVE_INDICATOR_WF` | Reject button → `REJECT_INDICATOR_WF`

### 5.3 Submit Button JavaScript (Verification Page)

```javascript
function submitForApprovalWorkflow() {
    const selectedIds = [];
    $('[name="selected_indicators"]:checked').each(function() {
        selectedIds.push($(this).val());
    });

    if (selectedIds.length === 0) {
        apex.message.alert('Please select at least one indicator');
        return;
    }

    apex.server.process('INITIALIZE_WORKFLOW_FOR_INDICATORS', {
        x01: selectedIds.join(','),
        x02: apex.env.APP_USER,
        success: function(data) {
            const response = JSON.parse(data);
            if (response.status === 'SUCCESS') {
                apex.message.showPageMessage({
                    type: 'success',
                    message: 'Submitted for approval! Process ID: ' + response.process_id
                });
            }
        }
    });
}
```

---

## 6. Frontend (CSS / HTML / JS)

### 6.1 CSS — `CSS Files/SV_METADATA`

Professional light theme for the Indicator Verification page.

**Design tokens:**
- Navy palette: `--navy: #0D1B2A`, `--navy-mid: #1B2E45`, `--navy-light: #2C4A6E`
- Accent: `--accent: #1A56DB`
- Fonts: DM Sans (headings) + JetBrains Mono (data/badges)

**Key components:**
| Class | Purpose |
|---|---|
| `.ai-banner` | Top banner showing AI chip + stats |
| `.control-panel` | Unified bordered panel containing header + progress bar + toolbar |
| `.card-grid` | Responsive `auto-fill` grid (`minmax(420px, 1fr)`) |
| `.ind-card` | Individual indicator card with `.verified`/`.rejected`/`.pending` states |
| `.card-head` | Teal-slate gradient header with SV_ID + bilingual name |
| `.card-body` | 2-column field grid for all metadata |
| `.card-foot` | Action buttons (Edit, Reject, Verify) |
| `.status-badge` | Monospace badge: Pending/Verified/Rejected |
| `.btn-submit` / `.wf-chip` | Workflow submission button + status chips |
| `.wf-flow-preview` | Numbered workflow steps visualization in submit modal |
| `.toast` | Bottom-right toast notifications |
| `.modal` / `.modal-overlay` | Confirmation modals (commit + submit workflow) |
| `.pagination-bar` | Server-side pagination with page-jump input |

**Workflow status chips:**
- `.chip-review` — Blue (`#EFF6FF`)
- `.chip-approved` — Green (`#ECFDF5`)
- `.chip-rejected` — Red (`#FEF2F2`)

### 6.2 Dynamic HTML — `DynamicHTMl/SV_METADATA`

PL/SQL Dynamic Content region that:
1. Counts total indicators with `SYNC_STATUS = 0`
2. Fetches first page (8 rows) with all metadata fields
3. Serializes as JSON into a hidden `<textarea id="apex-indicator-data">`
4. Renders the full page HTML structure (banner, control panel, card grid, modals)
5. Includes a **5-step workflow modal** (Responsible Officer → Statistical Methods → Data Quality → Classification Review → Final Approval/Director)

### 6.3 JavaScript — `JS Files/SV_METADATA`

Client-side application with **server-side pagination**.

**State:**
- `indicators[]` — current page rows only (8 per page)
- `totalRows` — total count on server
- `currentPage`, `isLoading`
- `verifiedIds` (Set), `rejectedIds` (Set), `editedData` (object) — persisted across page changes

**Key functions:**

| Function | Description |
|---|---|
| `initData(payload)` | Bootstraps from injected JSON on page load |
| `fetchPage(page, callback)` | Ajax call to `GET_INDICATORS_PAGE` process with search/status/unit filters |
| `renderCurrentPage()` | Builds card DOM from `DocumentFragment` (single DOM write) |
| `filterCards()` | Debounced (300ms) filter — resets to page 1 |
| `buildCard(ind, delay)` | Generates full card HTML with bilingual fields, badges, action buttons |
| `verifyCard(e, svId)` | Adds to `verifiedIds`, refreshes card |
| `rejectCard(e, svId)` | Adds to `rejectedIds`, refreshes card |
| `toggleEdit(e, svId)` | Toggles `contenteditable` on field values; saves to `editedData` |
| `verifyAll(e)` | Verifies all visible indicators on current page |
| `confirmCommit(e)` | Posts `verifiedIds` + edited data to `VERIFY_INDICATORS` Ajax process |
| `exportVerified(e)` | Generates CSV download of verified indicators |
| `showToast(msg, type)` | 3-second auto-dismiss toast (success/error/info) |
| `renderPagination(page, totalPages)` | Renders pagination bar with ellipsis and page-jump |
| `normaliseRow(r)` | Case-normalizes JSON keys from server |

---

## 7. Complete Process Flow

### Stage 1: AI Data Fetch (Background)

```
INIDCATORS_BULK_JOB(min, max)
    ↓ For each SV_ID with HTTP_STATUS <> 200
    ↓ Schedule DBMS_SCHEDULER job (8s delay between)
    ↓
PROCESS_INDICATORS(SV_ID)
    ↓ POST to edp-api.scad.gov.ae/gsbpm/indicators
    ↓
MERGE INTO INDICATORS_API_RESULTS
    → All bilingual fields, classification_id, etc.
    → SYNC_STATUS = 0 (Pending verification)
```

### Stage 2: Reviewer Verification

```
APEX Verification Page
    ↓ Human reviews AI-generated fields
    ↓ Optionally edits fields (contenteditable)
    ↓ Marks as Verified or Rejected
    ↓ Clicks "Submit for Approval"
    ↓
JavaScript → APEX Ajax: INITIALIZE_WORKFLOW_FOR_INDICATORS
    ↓
PKG_INDICATOR_VERIFY.INITIALIZE_INDICATOR_WF()
    ↓ For each SV_ID:
    ↓   GET_RESPONSIBLE_FOR_INDICATOR() → SVM_SV_LK_RESPONSIBLE
    ↓   PKG_APEX_WORKFLOW.CREATE_WF_REQUEST()
    ↓     → Creates WF_T_PROCESSES row
    ↓   UPDATE INDICATORS_API_RESULTS.SYNC_STATUS = 2 (IN_WORKFLOW)
    ↓   INSERT WF_T_PROCESSES_HISTORY (submission logged)
```

### Stage 3: Approver Action (Page 26)

```
Approver logs in → Sees pending items in WF_T_PROCESSES
    ↓ WHERE CURRENT_USER_ID = :APP_USER
    ↓
APPROVE:
  → APPROVE_INDICATOR_WF Ajax
  → PKG_APEX_WORKFLOW.UPDATE_WF_REQUEST_ACTION(ACTION='APPROVE')
  → INDICATORS_API_RESULTS.SYNC_STATUS = 3 (WF_APPROVED)
  → WF_T_PROCESSES_HISTORY logged

REJECT:
  → REJECT_INDICATOR_WF Ajax
  → PKG_APEX_WORKFLOW.UPDATE_WF_REQUEST_ACTION(ACTION='REJECT')
  → INDICATORS_API_RESULTS.SYNC_STATUS = 4 (WF_REJECTED)
  → WF_T_PROCESSES_HISTORY logged
  → Notification sent to reviewer
```

### Stage 4: Sync to Master (Nightly/On-Demand)

```
SYNC_COMPLETED_APPROVALS (manual or scheduler)
    ↓ Find INDICATORS_API_RESULTS where SYNC_STATUS = 3
    ↓ Merge into SVM_SV_T_STAT_VALUE (master table)
    ↓ SET SYNC_STATUS = 1 (SYNCED)
    ↓ Log to WF_T_PROCESSES_HISTORY
```

### SYNC_STATUS Reference

| Value | Meaning |
|-------|---------|
| 0 | Pending verification (AI-fetched, not yet reviewed) |
| 1 | Synced to master table |
| 2 | In workflow (submitted for approval) |
| 3 | Workflow approved (awaiting sync) |
| 4 | Workflow rejected |

---

## 8. Deployment Guide

### Phase 1: Database Setup (Day 1)

```sql
-- Execute first:
@00_CORRECTED_MINIMAL_DDL.sql
```
- Adds 3 columns to `WF_T_PROCESSES`
- Adds 5 columns to `INDICATORS_API_RESULTS`
- Creates `PKG_INDICATOR_VERIFY` wrapper package
- Creates 4 performance indexes
- Grants to `SRVCACCT_APEX`

**Verify:**
```sql
SELECT COUNT(*) FROM user_procedures WHERE procedure_name = 'PKG_INDICATOR_VERIFY';
-- Expected: 1
```

### Phase 2: APEX Integration (Day 1–2)

```sql
-- Execute second:
@01_CORRECTED_APEX_INTEGRATION.sql
```
Creates 7 stored Ajax procedures.

**Register in APEX:** Shared Components → Ajax Processes → create 7 processes (see Section 5.1).

### Phase 3: Verification Page Update (Day 2)

1. Rename existing "Verify" button → "Submit for Approval"
2. Update click handler to call `submitForApprovalWorkflow()`
3. Add confirmation dialog
4. Add success message with batch ID

### Phase 4: Workflow Configuration (Day 2)

```sql
-- Define service:
INSERT INTO WF_T_SERVICE VALUES (seq.nextval, 'Indicator Verification', ...);

-- Define workflow steps:
INSERT INTO WF_T_SERVICE_WORKFLOW_STEPS VALUES
    (STEP_ID => 1, STEP_NAME => 'Reviewer', ...),
    (STEP_ID => 2, STEP_NAME => 'Approver', ...),
    (STEP_ID => 3, STEP_NAME => 'Sync', ...);

-- Assign approver:
INSERT INTO WF_T_WORKFLOW_STEPS_RESPONSIBLE
    VALUES (STEP_ID => 2, RESPONSIBLE_USER => 'APPROVER_USER', ...);
```

**Approval deadline** — set in `PKG_INDICATOR_VERIFY.INITIALIZE_INDICATOR_WF`:
```sql
P_REQUIRED_BY_DATE => TRUNC(SYSDATE + 7)  -- 7 days to approve
```

### Phase 5: Testing (Day 2–3)

See Section 9.

### Phase 6: Production (Day 3)

- Execute scripts in UAT first
- Run user acceptance tests
- Deploy to production
- Monitor approvals dashboard

---

## 9. Testing

### Test Case 1: Submit for Approval
```sql
-- Submit indicators SV_ID 1,2,3
DECLARE v_txn NUMBER;
BEGIN
    PKG_INDICATOR_VERIFY.SUBMIT_FOR_APPROVAL(
        P_SV_ID_LIST => '1,2,3',
        P_REVIEWER_ID => 'TEST_USER',
        P_REVIEWER_NOTES => 'Test submission',
        OUT_TRANSACTION_ID => v_txn
    );
    DBMS_OUTPUT.PUT_LINE('Transaction: ' || v_txn);
END;
/

-- Verify landing table
SELECT * FROM SEC_T_PROCESSES_LANDING WHERE IS_DONE = 0;
```

### Test Case 2: Initialize Workflow
```sql
-- Check pending approvals for a user
SELECT SC_QAWS.PKG_INDICATOR_VERIFY.GET_PENDING_FOR_USER('USER_APPROVER_1')
FROM DUAL;
-- Should return JSON array
```

### Test Case 3: Approve
```sql
BEGIN
    SC_QAWS.PKG_INDICATOR_VERIFY.APPROVE_INDICATOR(
        P_WF_PROCESS_ID => 1,
        P_SV_ID => 123,
        P_APPROVER_ID => 'APPROVER_USER',
        P_DECISION_NOTE => 'Looks good'
    );
END;
/

SELECT SYNC_STATUS FROM INDICATORS_API_RESULTS WHERE SV_ID = 123;
-- Expected: 3 (WF_APPROVED)
```

### Test Case 4: Audit Trail
```sql
SELECT * FROM WF_T_PROCESSES_HISTORY
WHERE WORKFLOW_PROCESS_ID = 1
ORDER BY ACTION_DATE DESC;
```

---

## 10. Security & Audit

### Access Control
- Responsible persons (from HR/`SVM_SV_LK_RESPONSIBLE`) → automatic access
- Page-level authorization → restrict Page 26 to approvers only
- Row-level security → approvers see only their own pending items (`CURRENT_USER_ID = :APP_USER`)

### Audit Trail
- All actions logged in `WF_T_PROCESSES_HISTORY` with:
  - `ACTION_BY` — who did it
  - `ACTION_DATE` — when (automatic)
  - `NOTES` — what decision/comment
  - `CURRENT_STEP_ID` — workflow step
- Cannot be deleted/modified (audit compliance)

### Notifications
- Sent only to authorized users
- Contain minimal info
- Logged for compliance

---

## 11. FAQ

**Q: Where does the responsible person come from?**
A: From `SVM_SV_LK_RESPONSIBLE` (synonym to `VW_SVM_SV_LK_RESPONSIBLE`). Maintained by the HR/organization system.

**Q: Can there be multiple approvers?**
A: Yes. Configure multiple rows per step in `WF_T_WORKFLOW_STEPS_RESPONSIBLE`.

**Q: How do comments/questions work?**
A: Stored in `WF_T_PROCESSES_HISTORY.NOTES`. No separate comments table needed.

**Q: What if responsible person isn't in the system?**
A: System logs a warning in `WF_T_PROCESSES_HISTORY`. Indicator stays in `IN_WORKFLOW` state until manually routed.

**Q: Can approvers delegate?**
A: Yes, configure `WF_T_DELEGATION`. `PKG_APEX_WORKFLOW` supports it.

**Q: How do we handle rejections and revisions?**
A: Reviewer fixes issues and resubmits. Creates a new workflow process entry with clean audit trail.

**Q: Can we add escalation?**
A: Yes. Create a scheduled job to call an `ESCALATE_OVERDUE_APPROVALS()` procedure on overdue items.

---

## 12. Validation Checklist

Before declaring implementation complete:

- [ ] Database schema created (7 columns added to 2 tables)
- [ ] `PKG_INDICATOR_VERIFY` compiled with no errors
- [ ] `PKG_AI_SERVICES` compiled with no errors
- [ ] 7 APEX Ajax processes registered
- [ ] Approvals dashboard (Page 26) created
- [ ] Verification page updated with "Submit for Approval" button
- [ ] Workflow service/steps configured in `WF_T_SERVICE_WORKFLOW_STEPS`
- [ ] Responsible persons assigned in `WF_T_WORKFLOW_STEPS_RESPONSIBLE`
- [ ] Test indicators submitted to landing table
- [ ] Workflow processes created in `WF_T_PROCESSES`
- [ ] Approval action updates `SYNC_STATUS` correctly
- [ ] History logged in `WF_T_PROCESSES_HISTORY`
- [ ] Email notifications working
- [ ] User acceptance testing passed
- [ ] Performance acceptable with production data volume

---

## 13. File Reference

| File | Purpose |
|------|---------|
| `00_CORRECTED_MINIMAL_DDL.sql` | Adds columns + creates `PKG_INDICATOR_VERIFY` + indexes |
| `01_CORRECTED_APEX_INTEGRATION.sql` | Creates 7 APEX Ajax stored procedures |
| `INTEGRATION_EXISTING_UI.sql` | Guide for modifying the existing verification UI |
| `Packages/PKG_AI_SERVICES` | AI REST API integration package (spec + body) |
| `Packages/PKG_APEX_WORKFLOW` | Enterprise workflow engine (existing, 163KB) |
| `TABLES/INDICATORS_API_RESULTS` | DDL for indicators staging table |
| `TABLES/RESPONSIBLE` | Synonym definition for responsible person view |
| `TABLES/WORKFLOW_TABLES` | DDL for all `WF_T_*` / `WF_L_*` workflow tables |
| `CSS Files/SV_METADATA` | Stylesheet for verification UI |
| `DynamicHTMl/SV_METADATA` | PL/SQL Dynamic Content region |
| `JS Files/SV_METADATA` | Client-side JavaScript application |

---

**Document End — Status: Ready for Implementation**
