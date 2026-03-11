DROP VIEW SC_PRODWS.DELEGATION_REFERENCE;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.DELEGATION_REFERENCE
(CHILED_ID, NAM, PARENT_ID, SERVICE_ID, TYPE_FLAG, 
 NAME_EN, SERVICE_ID_HIRC, RESPONSIBLE_ID, IS_MANGER, TRANSACTION_TYPE, 
 IS_POPUP, DESC_EN, IS_SAVE_DRAFT)
BEQUEATH DEFINER
AS 
SELECT CHILED_ID,
                      NAM,
                      PARENT_ID,
                      SERVICE_ID,
                      TYPE_FLAG,
                      SUBSTR (SYS_CONNECT_BY_PATH (NAM, ' -> '), 5)
                          NAME_EN,
                      SUBSTR (SYS_CONNECT_BY_PATH (SERVICE_ID, ';'), 2)
                          SERVICE_ID_HIRC,
                      RESPONSIBLE_ID,
                      IS_MANGER,
                      TRANSACTION_TYPE,
                      IS_POPUP,
                      DESC_EN,
                      IS_SAVE_DRAFT
                 FROM (SELECT 'SERV' || SERVICE_ID     CHILED_ID,
                              SERVICE_NAME_EN          NAM,
                              NULL                     PARENT_ID,
                              SERVICE_ID,
                              'SERVICE_ID'             TYPE_FLAG,
                              NULL                     RESPONSIBLE_ID,
                              NULL                     IS_MANGER,
                              NULL                     TRANSACTION_TYPE,
                              1                        IS_POPUP,
                              SERVICE_DESC_EN          DESC_EN,
                              NULL IS_SAVE_DRAFT
                         FROM WF_T_SERVICE
                       UNION ALL
                       SELECT 'WF' || WORKFLOW_ID,
                              WORKFLOW_NAME_EN,
                              'SERV' || SERVICE_ID     PARENT_ID,
                              WORKFLOW_ID,
                              'WORKFLOW_ID'            TYPE_FLAG,
                              NULL                     RESPONSIBLE_ID,
                              NULL                     IS_MANGER,
                              TRANSACTION_TYPE,
                              IS_POPUP,
                              WORKFLOW_DESC_EN         DESC_EN,
                              IS_SAVE_DRAFT
                         FROM WF_T_SERVICE_WORKFLOW
                       UNION ALL
                       SELECT 'ST' || ST.STEP_ID,
                              STEP_NAME_EN,
                              'WF' || WORKFLOW_ID     PARENT_ID,
                              ST.STEP_ID,
                              'STEP_ID'               TYPE_FLAG,
                              RESPONSIBLE_ID,
                              IS_MANGER,
                              NULL                    TRANSACTION_TYPE,
                              0                       IS_POPUP,
                              STEP_DESC_EN            DESC_EN,
                              NULL IS_SAVE_DRAFT
                         FROM WF_T_SERVICE_WORKFLOW_STEPS ST,
                              WF_T_WORKFLOW_STEPS_RESPONSIBLE RS
                        WHERE ST.STEP_ID = RS.STEP_ID(+))
           START WITH PARENT_ID IS NULL
           CONNECT BY PRIOR CHILED_ID = PARENT_ID
    ORDER SIBLINGS BY 1;


DROP VIEW SC_PRODWS.UNSV_USV_STG_DATA_V;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.UNSV_USV_STG_DATA_V
(STG_HEADER_ID, TEMPLATE_HDR_ID, STG_LINE_ID, SHEET_NAME, HEADING_COL1, 
 VALUE_COL1, HEADING_COL2, VALUE_COL2, HEADING_COL3, VALUE_COL3, 
 HEADING_COL4, VALUE_COL4, HEADING_COL5, VALUE_COL5, HEADING_COL6, 
 VALUE_COL6, HEADING_COL7, VALUE_COL7, HEADING_COL8, VALUE_COL8, 
 HEADING_COL9, VALUE_COL9, HEADING_COL10, VALUE_COL10, HEADING_COL11, 
 VALUE_COL11, HEADING_COL12, VALUE_COL12, HEADING_COL13, VALUE_COL13, 
 HEADING_COL14, VALUE_COL14, HEADING_COL15, VALUE_COL15, HEADING_COL16, 
 VALUE_COL16, HEADING_COL17, VALUE_COL17, HEADING_COL18, VALUE_COL18, 
 HEADING_COL19, VALUE_COL19, HEADING_COL20, VALUE_COL20, HEADING_COL21, 
 VALUE_COL21, HEADING_COL22, VALUE_COL22, HEADING_COL23, VALUE_COL23, 
 HEADING_COL24, VALUE_COL24, HEADING_COL25, VALUE_COL25, HEADING_COL26, 
 VALUE_COL26, HEADING_COL27, VALUE_COL27, HEADING_COL28, VALUE_COL28, 
 HEADING_COL29, VALUE_COL29, HEADING_COL30, VALUE_COL30, HEADING_COL31, 
 VALUE_COL31, HEADING_COL32, VALUE_COL32, HEADING_COL33, VALUE_COL33, 
 HEADING_COL34, VALUE_COL34, HEADING_COL35, VALUE_COL35, HEADING_COL36, 
 VALUE_COL36, HEADING_COL37, VALUE_COL37, HEADING_COL38, VALUE_COL38, 
 HEADING_COL39, VALUE_COL39, HEADING_COL40, VALUE_COL40, HEADING_COL41, 
 VALUE_COL41, HEADING_COL42, VALUE_COL42, HEADING_COL43, VALUE_COL43, 
 HEADING_COL44, VALUE_COL44, HEADING_COL45, VALUE_COL45, HEADING_COL46, 
 VALUE_COL46, HEADING_COL47, VALUE_COL47, HEADING_COL48, VALUE_COL48, 
 HEADING_COL49, VALUE_COL49, HEADING_COL50, VALUE_COL50)
BEQUEATH DEFINER
AS 
WITH TL AS (
    SELECT TEMPLATE_HDR_ID,
           SHEETNAME,
           MAX(CASE WHEN COLUMN_NO = 'COL1' THEN COLUMN_NAME END) AS COL1,
           MAX(CASE WHEN COLUMN_NO = 'COL2' THEN COLUMN_NAME END) AS COL2,
           MAX(CASE WHEN COLUMN_NO = 'COL3' THEN COLUMN_NAME END) AS COL3,
           MAX(CASE WHEN COLUMN_NO = 'COL4' THEN COLUMN_NAME END) AS COL4,
           MAX(CASE WHEN COLUMN_NO = 'COL5' THEN COLUMN_NAME END) AS COL5,
           MAX(CASE WHEN COLUMN_NO = 'COL6' THEN COLUMN_NAME END) AS COL6,
           MAX(CASE WHEN COLUMN_NO = 'COL7' THEN COLUMN_NAME END) AS COL7,
           MAX(CASE WHEN COLUMN_NO = 'COL8' THEN COLUMN_NAME END) AS COL8,
           MAX(CASE WHEN COLUMN_NO = 'COL9' THEN COLUMN_NAME END) AS COL9,
           MAX(CASE WHEN COLUMN_NO = 'COL10' THEN COLUMN_NAME END) AS COL10,
           MAX(CASE WHEN COLUMN_NO = 'COL11' THEN COLUMN_NAME END) AS COL11,
           MAX(CASE WHEN COLUMN_NO = 'COL12' THEN COLUMN_NAME END) AS COL12,
           MAX(CASE WHEN COLUMN_NO = 'COL13' THEN COLUMN_NAME END) AS COL13,
           MAX(CASE WHEN COLUMN_NO = 'COL14' THEN COLUMN_NAME END) AS COL14,
           MAX(CASE WHEN COLUMN_NO = 'COL15' THEN COLUMN_NAME END) AS COL15,
           MAX(CASE WHEN COLUMN_NO = 'COL16' THEN COLUMN_NAME END) AS COL16,
           MAX(CASE WHEN COLUMN_NO = 'COL17' THEN COLUMN_NAME END) AS COL17,
           MAX(CASE WHEN COLUMN_NO = 'COL18' THEN COLUMN_NAME END) AS COL18,
           MAX(CASE WHEN COLUMN_NO = 'COL19' THEN COLUMN_NAME END) AS COL19,
           MAX(CASE WHEN COLUMN_NO = 'COL20' THEN COLUMN_NAME END) AS COL20,
           MAX(CASE WHEN COLUMN_NO = 'COL21' THEN COLUMN_NAME END) AS COL21,
           MAX(CASE WHEN COLUMN_NO = 'COL22' THEN COLUMN_NAME END) AS COL22,
           MAX(CASE WHEN COLUMN_NO = 'COL23' THEN COLUMN_NAME END) AS COL23,
           MAX(CASE WHEN COLUMN_NO = 'COL24' THEN COLUMN_NAME END) AS COL24,
           MAX(CASE WHEN COLUMN_NO = 'COL25' THEN COLUMN_NAME END) AS COL25,
           MAX(CASE WHEN COLUMN_NO = 'COL26' THEN COLUMN_NAME END) AS COL26,
           MAX(CASE WHEN COLUMN_NO = 'COL27' THEN COLUMN_NAME END) AS COL27,
           MAX(CASE WHEN COLUMN_NO = 'COL28' THEN COLUMN_NAME END) AS COL28,
           MAX(CASE WHEN COLUMN_NO = 'COL29' THEN COLUMN_NAME END) AS COL29,
           MAX(CASE WHEN COLUMN_NO = 'COL30' THEN COLUMN_NAME END) AS COL30,
           MAX(CASE WHEN COLUMN_NO = 'COL31' THEN COLUMN_NAME END) AS COL31,
           MAX(CASE WHEN COLUMN_NO = 'COL32' THEN COLUMN_NAME END) AS COL32,
           MAX(CASE WHEN COLUMN_NO = 'COL33' THEN COLUMN_NAME END) AS COL33,
           MAX(CASE WHEN COLUMN_NO = 'COL34' THEN COLUMN_NAME END) AS COL34,
           MAX(CASE WHEN COLUMN_NO = 'COL35' THEN COLUMN_NAME END) AS COL35,
           MAX(CASE WHEN COLUMN_NO = 'COL36' THEN COLUMN_NAME END) AS COL36,
           MAX(CASE WHEN COLUMN_NO = 'COL37' THEN COLUMN_NAME END) AS COL37,
           MAX(CASE WHEN COLUMN_NO = 'COL38' THEN COLUMN_NAME END) AS COL38,
           MAX(CASE WHEN COLUMN_NO = 'COL39' THEN COLUMN_NAME END) AS COL39,
           MAX(CASE WHEN COLUMN_NO = 'COL40' THEN COLUMN_NAME END) AS COL40,
           MAX(CASE WHEN COLUMN_NO = 'COL41' THEN COLUMN_NAME END) AS COL41,
           MAX(CASE WHEN COLUMN_NO = 'COL42' THEN COLUMN_NAME END) AS COL42,
           MAX(CASE WHEN COLUMN_NO = 'COL43' THEN COLUMN_NAME END) AS COL43,
           MAX(CASE WHEN COLUMN_NO = 'COL44' THEN COLUMN_NAME END) AS COL44,
           MAX(CASE WHEN COLUMN_NO = 'COL45' THEN COLUMN_NAME END) AS COL45,
           MAX(CASE WHEN COLUMN_NO = 'COL46' THEN COLUMN_NAME END) AS COL46,
           MAX(CASE WHEN COLUMN_NO = 'COL47' THEN COLUMN_NAME END) AS COL47,
           MAX(CASE WHEN COLUMN_NO = 'COL48' THEN COLUMN_NAME END) AS COL48,
           MAX(CASE WHEN COLUMN_NO = 'COL49' THEN COLUMN_NAME END) AS COL49,
           MAX(CASE WHEN COLUMN_NO = 'COL50' THEN COLUMN_NAME END) AS COL50
      FROM UNSV_USV_TEMPLATE_LINES
     WHERE 1 = 1
  GROUP BY SHEETNAME, TEMPLATE_HDR_ID
)
SELECT HD.STG_HEADER_ID,
       HD.TEMPLATE_HDR_ID,
       L.STG_LINE_ID,
       L.SHEET_NAME,
       TL.COL1  AS HEADING_COL1,  L.COL1  AS VALUE_COL1,
       TL.COL2  AS HEADING_COL2,  L.COL2  AS VALUE_COL2,
       TL.COL3  AS HEADING_COL3,  L.COL3  AS VALUE_COL3,
       TL.COL4  AS HEADING_COL4,  L.COL4  AS VALUE_COL4,
       TL.COL5  AS HEADING_COL5,  L.COL5  AS VALUE_COL5,
       TL.COL6  AS HEADING_COL6,  L.COL6  AS VALUE_COL6,
       TL.COL7  AS HEADING_COL7,  L.COL7  AS VALUE_COL7,
       TL.COL8  AS HEADING_COL8,  L.COL8  AS VALUE_COL8,
       TL.COL9  AS HEADING_COL9,  L.COL9  AS VALUE_COL9,
       TL.COL10 AS HEADING_COL10, L.COL10 AS VALUE_COL10,
       TL.COL11 AS HEADING_COL11, L.COL11 AS VALUE_COL11,
       TL.COL12 AS HEADING_COL12, L.COL12 AS VALUE_COL12,
       TL.COL13 AS HEADING_COL13, L.COL13 AS VALUE_COL13,
       TL.COL14 AS HEADING_COL14, L.COL14 AS VALUE_COL14,
       TL.COL15 AS HEADING_COL15, L.COL15 AS VALUE_COL15,
       TL.COL16 AS HEADING_COL16, L.COL16 AS VALUE_COL16,
       TL.COL17 AS HEADING_COL17, L.COL17 AS VALUE_COL17,
       TL.COL18 AS HEADING_COL18, L.COL18 AS VALUE_COL18,
       TL.COL19 AS HEADING_COL19, L.COL19 AS VALUE_COL19,
       TL.COL20 AS HEADING_COL20, L.COL20 AS VALUE_COL20,
       TL.COL21 AS HEADING_COL21, L.COL21 AS VALUE_COL21,
       TL.COL22 AS HEADING_COL22, L.COL22 AS VALUE_COL22,
       TL.COL23 AS HEADING_COL23, L.COL23 AS VALUE_COL23,
       TL.COL24 AS HEADING_COL24, L.COL24 AS VALUE_COL24,
       TL.COL25 AS HEADING_COL25, L.COL25 AS VALUE_COL25,
       TL.COL26 AS HEADING_COL26, L.COL26 AS VALUE_COL26,
       TL.COL27 AS HEADING_COL27, L.COL27 AS VALUE_COL27,
       TL.COL28 AS HEADING_COL28, L.COL28 AS VALUE_COL28,
       TL.COL29 AS HEADING_COL29, L.COL29 AS VALUE_COL29,
       TL.COL30 AS HEADING_COL30, L.COL30 AS VALUE_COL30,
       TL.COL31 AS HEADING_COL31, L.COL31 AS VALUE_COL31,
       TL.COL32 AS HEADING_COL32, L.COL32 AS VALUE_COL32,
       TL.COL33 AS HEADING_COL33, L.COL33 AS VALUE_COL33,
       TL.COL34 AS HEADING_COL34, L.COL34 AS VALUE_COL34,
       TL.COL35 AS HEADING_COL35, L.COL35 AS VALUE_COL35,
       TL.COL36 AS HEADING_COL36, L.COL36 AS VALUE_COL36,
       TL.COL37 AS HEADING_COL37, L.COL37 AS VALUE_COL37,
       TL.COL38 AS HEADING_COL38, L.COL38 AS VALUE_COL38,
       TL.COL39 AS HEADING_COL39, L.COL39 AS VALUE_COL39,
       TL.COL40 AS HEADING_COL40, L.COL40 AS VALUE_COL40,
       TL.COL41 AS HEADING_COL41, L.COL41 AS VALUE_COL41,
       TL.COL42 AS HEADING_COL42, L.COL42 AS VALUE_COL42,
       TL.COL43 AS HEADING_COL43, L.COL43 AS VALUE_COL43,
       TL.COL44 AS HEADING_COL44, L.COL44 AS VALUE_COL44,
       TL.COL45 AS HEADING_COL45, L.COL45 AS VALUE_COL45,
       TL.COL46 AS HEADING_COL46, L.COL46 AS VALUE_COL46,
       TL.COL47 AS HEADING_COL47, L.COL47 AS VALUE_COL47,
       TL.COL48 AS HEADING_COL48, L.COL48 AS VALUE_COL48,
       TL.COL49 AS HEADING_COL49, L.COL49 AS VALUE_COL49,
       TL.COL50 AS HEADING_COL50, L.COL50 AS VALUE_COL50
  FROM UNSV_USV_STG_HEADER HD,
       UNSV_USV_STG_LINES  L,
       TL
 WHERE HD.STG_HEADER_ID = L.STG_HEADER_ID
   AND HD.TEMPLATE_HDR_ID = TL.TEMPLATE_HDR_ID
   AND L.SHEET_NAME = TL.SHEETNAME;


DROP VIEW SC_PRODWS.VW_DQ_DDI_PENDING_RUNIDS;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_DQ_DDI_PENDING_RUNIDS
(ENTITY_ID, ENTITY_SHORT_NAME_EN, TABLE_CODE, TABLE_SHORT_NAME_EN, TABLE_NAME_EN, 
 TECH_TABLE_ID, TECH_TABLE_NAME, EMP_ID, PLAN_RELEASE_DATE_ID, PLAN_YEAR, 
 REFERENCE_DATE, TARGET_DATE, RUN_ID, INSERT_DATE, DELAY_ON, 
 JUSTIFICATION, RNK)
BEQUEATH DEFINER
AS 
WITH
                META
                AS
                    (SELECT E.ENTITY_ID,
                            E.ENTITY_SHORT_NAME_EN,
                            T.TABLE_CODE,
                            T.TABLE_SHORT_NAME_EN,
                            T.TABLE_NAME_EN,
                            I.TECH_TABLE_ID,
                            TB.TABLE_NAME     AS TECH_TABLE_NAME,
                            NULL              AS EMP_ID
                       FROM SC_EDP.MD_T_ENTITY  E
                            JOIN SC_EDP.MD_T_TABLE T
                                ON E.ENTITY_ID = T.ENTITY_ID
                            JOIN SC_EDP.PRD_T_PRODUCT_REG R
                                ON T.TABLE_ID = R.PRODUCT_ID
                            JOIN SC_EDP.PRD_T_ITERATION I
                                ON R.PRODUCT_REG_ID = I.PRODUCT_REG_ID
                            JOIN SC_EDP.MD_T_TECH_TABLE TB
                                ON TB.TECH_TABLE_ID = I.TECH_TABLE_ID
                      WHERE     R.PRODUCT_TYPE_ID = 94
                            AND NVL (E.ACTIVE_FLAG, 0) = 1
                            AND NVL (I.IS_ACTIVE, 0) = 1),
                EXISTING_IDS
                AS
                    (SELECT DISTINCT JT.PLAN_RELEASE_DATE_ID
                       FROM SEC_T_PROCESSES_LANDING  T,
                            JSON_TABLE ( T.JSON_VAL,  '$[*]'
                                COLUMNS (  PLAN_RELEASE_DATE_ID  VARCHAR2 (100) PATH '$.PLAN_RELEASE_DATE_ID')) JT
                      WHERE     T.TRANSACTION_TYPE = 'DDI-ENG'
                            AND T.PROCESSES_LANDING_ID NOT IN
                                    (SELECT WORKFLOW_TRANSACTION_VALUE
                                       FROM WF_T_PROCESSES
                                      WHERE SERVICE_ID = 82 AND IS_DONE = 0))
SELECT "ENTITY_ID","ENTITY_SHORT_NAME_EN","TABLE_CODE","TABLE_SHORT_NAME_EN","TABLE_NAME_EN","TECH_TABLE_ID","TECH_TABLE_NAME","EMP_ID","PLAN_RELEASE_DATE_ID","PLAN_YEAR","REFERENCE_DATE","TARGET_DATE","RUN_ID","INSERT_DATE","DELAY_ON","JUSTIFICATION","RNK" FROM
(
            SELECT * FROM
            (
            SELECT M.*,
                   PLN.PLAN_RELEASE_DATE_ID,
                   PLN.PLAN_YEAR,
                   PLN.REFERENCE_DATE,
                   PLN.TARGET_DATE,
                   RS.RUN_ID,
                   RS.INSERT_DATE,
                   PKG_DQ_WORKFLOW.GET_DQ_MIN_RUN_ID_INSERT_DATE (RS.RUN_ID ,  M.TECH_TABLE_ID  )INS_DATE_VAL,
                   NULL AS DELAY_ON,
                   NULL  AS JUSTIFICATION, DENSE_RANK() OVER (PARTITION BY PLN.TECH_TABLE_ID, PLN.REFERENCE_DATE ORDER BY RS.INSERT_DATE ) RNK 
              FROM SC_EDP.MD_T_PLAN_RELEASE_DATE  PLN
                   JOIN META M ON M.TECH_TABLE_ID = PLN.TECH_TABLE_ID
                   LEFT JOIN SC_EDP.MD_T_REFERENCE_DATE_RESULT RS
                       ON     RS.TECH_TABLE_ID = PLN.TECH_TABLE_ID
                          AND RS.REFERENCE_DATE = PLN.REFERENCE_DATE
             WHERE  1=1   
                   AND PLN.TARGET_DATE BETWEEN TRUNC (SYSDATE - 60) AND TRUNC (SYSDATE) 
                   AND (RS.RUN_ID IS NULL OR PKG_DQ_WORKFLOW.GET_DQ_MIN_RUN_ID_INSERT_DATE (RS.RUN_ID ,  M.TECH_TABLE_ID  ) > trunc(PLN.TARGET_DATE))
                   ) WHERE 1= 1 
                   AND RNK = 1 
                   AND PLAN_RELEASE_DATE_ID NOT IN
               (SELECT PLAN_RELEASE_DATE_ID
                  FROM SEC_T_PROCESSES_LANDING,
                       JSON_TABLE (
                           JSON_VAL,
                           '$[*]'
                           COLUMNS (
                               ENTITY_ID VARCHAR2 (100) PATH '$.ENTITY_ID',
                               ENTITY_SHORT_NAME_EN
                                   VARCHAR2 (4000)
                                   PATH '$.ENTITY_SHORT_NAME_EN',
                               EMP_ID VARCHAR2 (100) PATH '$.EMP_ID',
                               TABLE_CODE VARCHAR2 (200) PATH '$.TABLE_CODE',
                               TABLE_SHORT_NAME_EN
                                   VARCHAR2 (4000)
                                   PATH '$.TABLE_SHORT_NAME_EN',
                               TABLE_NAME_EN
                                   VARCHAR2 (4000)
                                   PATH '$.TABLE_NAME_EN',
                               TECH_TABLE_ID
                                   VARCHAR2 (100)
                                   PATH '$.TECH_TABLE_ID',
                               PLAN_RELEASE_DATE_ID
                                   VARCHAR2 (100)
                                   PATH '$.PLAN_RELEASE_DATE_ID',
                               PLAN_YEAR VARCHAR2 (40) PATH '$.PLAN_YEAR',
                               REFERENCE_DATE
                                   VARCHAR2 (100)
                                   PATH '$.REFERENCE_DATE',
                               TARGET_DATE
                                   VARCHAR2 (100)
                                   PATH '$.TARGET_DATE',
                               RUN_ID VARCHAR2 (100) PATH '$.RUN_ID',
                               SOURCE_TABLE
                                   VARCHAR2 (4000)
                                   PATH '$.SOURCE_TABLE',
                               INSERT_DATE
                                   VARCHAR2 (100)
                                   PATH '$.INSERT_DATE',
                               DELAY_ON VARCHAR2 (100) PATH '$.DELAY_ON',
                               JUSTIFICATION
                                   VARCHAR2 (4000)
                                   PATH '$.JUSTIFICATION')) JT
                 WHERE     TRANSACTION_TYPE = 'DDI-ENG'
                       AND PROCESSES_LANDING_ID IN
                               (SELECT WORKFLOW_TRANSACTION_VALUE
                                  FROM WF_T_PROCESSES
                                 WHERE WORKFLOW_ID = 181   /*AND IS_DONE = 0*/
                                                        )))
                WHERE (RUN_ID IS NULL OR TRUNC(INSERT_DATE) > TRUNC(TARGET_DATE))
                ORDER BY 1;


DROP VIEW SC_PRODWS.VW_DQ_OVERLL_SCORE_WITH_HISTORY;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_DQ_OVERLL_SCORE_WITH_HISTORY
(ENTITY_ID, RESULT_ENTITY_ID, RESULT_HEADER_ID, ENTITY_NAME_EN, ENTITY_LOGO, 
 YEAR, QUARTER, ENTITY_SHORT_NAME_EN, ACCURACY, COVERAGE, 
 TIMELINESS, TOTAL)
BEQUEATH DEFINER
AS 
WITH
        ETY
        AS
            (SELECT ROWNUM                     RN,
                    V.ENTITY_ID,
                    V.ENTITY_CODE,
                    V.ENTITY_SHORT_NAME_EN     ENTITY_SHORT_NAME_EN,
                    V.ENTITY_NAME_EN,
                    L.ENTITY_LOGO,
                    V.ENTITY_TYPE_ID
               FROM SC_EDP.MD_T_ENTITY  V
                    LEFT JOIN MD_ENTITY_LOGO L ON V.ENTITY_ID = L.ENTITY_ID)
      SELECT S.ENTITY_ID,
             S.RESULT_ENTITY_ID,
             hdr.result_header_id,
             ETY.ENTITY_NAME_EN,
             ety.ENTITY_LOGO,
             HDR.YEAR,
             HDR.QUARTER,
             S.ENTITY_SHORT_NAME_EN,
             NVL (ROUND (ACCURACY, 2), 0)       ACCURACY,
             NVL (ROUND (COVERAGE, 2), 0)       COVERAGE,
             NVL (ROUND (TIMELINESS, 2), 0)     TIMELINESS,
             NVL (ROUND (TOTAL, 2), 0)          TOTAL
        FROM SC_EDP.VW_DQ_OVERALL_SCORE S, ETY, SC_EDP.DQ_T_RESULT_HEADER HDR
       WHERE     S.ENTITY_ID = ETY.ENTITY_ID
             AND HDR.RESULT_HEADER_ID = S.RESULT_HEADER_ID
             AND NVL (HDR.VERSION_NUMBER, 0) = 1
    -- AND  (hdr.RESULT_HEADER_ID =:P223_DDI_RESULT_HEADER_ID OR :P223_DDI_RESULT_HEADER_ID IS NULL)
    --  AND (:P223_ENTITY IS NULL OR S.ENTITY_ID=:P223_ENTITY)
    --  AND (:P223_ENTITY_TYPE IS NULL OR ETY.ENTITY_TYPE_ID=:P223_ENTITY_TYPE)
    ORDER BY TOTAL DESC;


DROP VIEW SC_PRODWS.VW_FINAL_IMPUTED_PRICES;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_FINAL_IMPUTED_PRICES
(REFERENCE_DATE, ITEM_ID, REGION_ID, INDEX_VALUE, IS_ACTIVE, 
 FREQUENCY_ID, INDEX_ID, ITEM_CODE, DATA_SOURCE, SOURCE_DATE)
BEQUEATH DEFINER
AS 
WITH 
-- Step 1: Generate all dates in the range
DATE_RANGE AS (
    SELECT TO_DATE('15/01/2026', 'DD/MM/YYYY') + LEVEL - 1 AS REFERENCE_DATE
    FROM DUAL
    CONNECT BY LEVEL <= TRUNC(SYSDATE) - TO_DATE('15/01/2026', 'DD/MM/YYYY') + 1
),
-- Step 2: Get all unique items
ALL_ITEMS AS (
    SELECT DISTINCT DA.ITEM_ID, LK.ITEM_CODE
    FROM SM_PI_T_RESULT DA
    INNER JOIN SC_PRODWS.SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
    WHERE INDEX_ID = 5 
      AND REFERENCE_DATE >= TO_DATE('15/01/2026', 'DD/MM/YYYY')
),
-- Step 3: Create all combinations of items and dates (the full grid)
ALL_COMBINATIONS AS (
    SELECT 
        I.ITEM_ID,
        I.ITEM_CODE,
        D.REFERENCE_DATE
    FROM ALL_ITEMS I
    CROSS JOIN DATE_RANGE D
),
-- Step 4: Get actual data with ranking (keep latest record per item/date)
ACTUAL_DATA AS (
    SELECT 
        DA.REFERENCE_DATE,
        DA.ITEM_ID,
        DA.REGION_ID,
        DA.INDEX_VALUE,
        DA.IS_ACTIVE,
        DA.FREQUENCY_ID,
        DA.INDEX_ID,
        LK.ITEM_CODE,
        ROW_NUMBER() OVER(PARTITION BY DA.ITEM_ID, DA.REFERENCE_DATE ORDER BY DA.INSERT_DATE DESC) AS RNK
    FROM SM_PI_T_RESULT DA
    INNER JOIN SC_PRODWS.SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
    WHERE INDEX_ID = 5 
      AND REFERENCE_DATE >= TO_DATE('15/01/2026', 'DD/MM/YYYY')
),
-- Step 5: Keep only the latest record per item/date
ACTUAL_DATA_RANKED AS (
    SELECT 
        REFERENCE_DATE,
        ITEM_ID,
        REGION_ID,
        INDEX_VALUE,
        IS_ACTIVE,
        FREQUENCY_ID,
        INDEX_ID,
        ITEM_CODE
    FROM ACTUAL_DATA 
    WHERE RNK = 1
),
-- Step 6: Join all combinations with actual data and find imputation sources
COMBINED AS (
    SELECT 
        AC.ITEM_ID,
        AC.ITEM_CODE,
        AC.REFERENCE_DATE,
        AD.REGION_ID,
        AD.INDEX_VALUE,
        AD.IS_ACTIVE,
        AD.FREQUENCY_ID,
        AD.INDEX_ID,
        -- Flag to identify if this is actual data or needs imputation
        CASE WHEN AD.ITEM_ID IS NOT NULL THEN 'ACTUAL' ELSE 'IMPUTED' END AS DATA_SOURCE,
        -- Find the closest PREVIOUS date with actual data (for forward fill)
        LAST_VALUE(AD.REFERENCE_DATE IGNORE NULLS) OVER (
            PARTITION BY AC.ITEM_ID 
            ORDER BY AC.REFERENCE_DATE 
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS PREV_AVAILABLE_DATE,
        -- Find the closest NEXT date with actual data (for backward fill)
        FIRST_VALUE(AD.REFERENCE_DATE IGNORE NULLS) OVER (
            PARTITION BY AC.ITEM_ID 
            ORDER BY AC.REFERENCE_DATE 
            ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
        ) AS NEXT_AVAILABLE_DATE
    FROM ALL_COMBINATIONS AC
    LEFT JOIN ACTUAL_DATA_RANKED AD 
        ON AC.ITEM_ID = AD.ITEM_ID 
       AND AC.REFERENCE_DATE = AD.REFERENCE_DATE
)
-- Step 7: Final output with imputation
--SELECT * FROM ACTUAL_DATA WHERE ITEM_ID = 24631
SELECT 
    C.REFERENCE_DATE,
    C.ITEM_ID,
    NVL(C.REGION_ID, IMPUTED.REGION_ID) AS REGION_ID,
    NVL(C.INDEX_VALUE, IMPUTED.INDEX_VALUE) AS INDEX_VALUE,
    NVL(C.IS_ACTIVE, IMPUTED.IS_ACTIVE) AS IS_ACTIVE,
    NVL(C.FREQUENCY_ID, IMPUTED.FREQUENCY_ID) AS FREQUENCY_ID,
    NVL(C.INDEX_ID, IMPUTED.INDEX_ID) AS INDEX_ID,
    C.ITEM_CODE,
    C.DATA_SOURCE,
    COALESCE(C.PREV_AVAILABLE_DATE, C.NEXT_AVAILABLE_DATE) AS SOURCE_DATE
FROM COMBINED C
LEFT JOIN ACTUAL_DATA_RANKED IMPUTED 
    ON C.ITEM_ID = IMPUTED.ITEM_ID AND COALESCE(C.PREV_AVAILABLE_DATE, C.NEXT_AVAILABLE_DATE) = IMPUTED.REFERENCE_DATE
--WHERE C.ITEM_ID = 24631 AND C.REFERENCE_DATE >= TO_DATE('21/1/2026', 'dd/MM/yyyy') AND C.REFERENCE_DATE <= TO_DATE('23/1/2026', 'dd/MM/yyyy')
ORDER BY C.ITEM_ID, C.REFERENCE_DATE;


DROP VIEW SC_PRODWS.VW_OPOS_REQUESTS;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_OPOS_REQUESTS
(WORKFLOW_PROCESS_ID, SERVICE_ID, SERVICE_NAME, WORKFLOW_ID, WORKFLOW_NAME, 
 CURRENT_USER_ID, CURRENT_STEP_ID, REQ_STEP_ID, REQ_STEP_USER_ID, WORKFLOW_STATUS, 
 WORKFLOW_STATUS_NUMBER, INSERT_BY, ENTITY_NAME, INSERT_DATE, UPDATED_BY, 
 UPDATED_DATE, IS_DONE, WORKFLOW_PROCESS_CODE, WORKFLOW_TRANSACTION_VALUE, ORDER_DATE, 
 TOPIC, THEME, SUB_THEAM, PRODUCT)
BEQUEATH DEFINER
AS 
SELECT WORKFLOW_PROCESS_ID,
           SERVICE_ID,
           (SELECT SERVICE_NAME_EN
              FROM WF_T_SERVICE
             WHERE SERVICE_ID = WF.SERVICE_ID)
               SERVICE_NAME,
           WORKFLOW_ID,
           (SELECT WORKFLOW_NAME_EN
              FROM WF_T_SERVICE_WORKFLOW
             WHERE WORKFLOW_ID = WF.WORKFLOW_ID)
               WORKFLOW_NAME,
           CURRENT_USER_ID,
           CURRENT_STEP_ID,
           REQ_STEP_ID,
           REQ_STEP_USER_ID,
           WF.WORKFLOW_STATUS,
           WF.WORKFLOW_STATUS
               WORKFLOW_STATUS_NUMBER,
           WF.INSERT_BY,
           (SELECT ENTITY_SHORT_NAME_EN
              FROM SC_EDP.MD_T_ENTITY
             WHERE ENTITY_ID = US.ENTITY_ID)
               ENTITY_NAME,
           WF.INSERT_DATE,
           WF.UPDATED_BY,
           WF.UPDATED_DATE,
           IS_DONE,
           WORKFLOW_PROCESS_CODE,
           CASE SERVICE_ID
               WHEN 1
               THEN
                   (SELECT DA.STAT_VALUE_ID || ' - ' || DA.NAME_EN     D
                      FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA DA
                     WHERE TO_CHAR (DA.STAT_VALUE_ID) =
                           WORKFLOW_TRANSACTION_VALUE)
               ELSE
                   (SELECT CASE TRANSACTION_TYPE
                               WHEN 'SV-META-DATA'
                               THEN
                                   JSON_VALUE (JSON_VAL, '$.NAME_EN')
                               WHEN 'ADRD_EDIT'
                               THEN
                                   JSON_VALUE (JSON_VAL, '$.DESC_EN')
                               WHEN 'SV-META-DATA-CARD'
                               THEN
                                   (SELECT NAME_EN
                                      FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA
                                     WHERE STAT_VALUE_ID =
                                           JSON_VALUE (JSON_VAL,
                                                       '$.STAT_VALUE_ID'))
                               WHEN 'SV-META-DATA-DIS'
                               THEN
                                   (SELECT NAME_EN
                                      FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA
                                     WHERE STAT_VALUE_ID =
                                           JSON_VALUE (JSON_VAL,
                                                       '$.STAT_VALUE_ID'))
                               WHEN 'DDI-ENG'
                               THEN
                                   'Data Delay Justification'
                               WHEN 'PUB-DIS'
                               THEN
                                   FILE_NAME
                               WHEN 'ENTITY-METADATA'
                               THEN
                                   (SELECT    ENTITY_NAME_EN
                                           || '-Metadata Request'
                                      FROM MD_ENTITY
                                     WHERE ENTITY_ID =
                                           (SELECT ENTITY_ID
                                              FROM MD_UPLOAD_STG_HEADER
                                             WHERE STG_HEADER_ID =
                                                   TRANSACTION_VALUE))
                           END    TRANSACTION_VALUE_NAME
                      FROM SEC_T_PROCESSES_LANDING
                     WHERE PROCESSES_LANDING_ID = WORKFLOW_TRANSACTION_VALUE)
           END
               WORKFLOW_TRANSACTION_VALUE,
           NVL (WF.UPDATED_DATE, WF.INSERT_DATE)
               ORDER_DATE,
           -----New Cols-----
           (CASE SERVICE_ID
                WHEN 1
                THEN
                    (SELECT TOPIC_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID = WORKFLOW_TRANSACTION_VALUE)
                ELSE
                    (SELECT TOPIC_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID =
                            (SELECT JSON_VALUE (JSON_VAL, '$.STAT_VALUE_ID')
                               FROM SEC_T_PROCESSES_LANDING
                              WHERE PROCESSES_LANDING_ID =
                                    WORKFLOW_TRANSACTION_VALUE))
            END)
               TOPIC,
           (CASE SERVICE_ID
                WHEN 1
                THEN
                    (SELECT THEME_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID = WORKFLOW_TRANSACTION_VALUE)
                ELSE
                    (SELECT THEME_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID =
                            (SELECT JSON_VALUE (JSON_VAL, '$.STAT_VALUE_ID')
                               FROM SEC_T_PROCESSES_LANDING
                              WHERE PROCESSES_LANDING_ID =
                                    WORKFLOW_TRANSACTION_VALUE))
            END)
               THEME,
           (CASE SERVICE_ID
                WHEN 1
                THEN
                    (SELECT SUB_THEME_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID = WORKFLOW_TRANSACTION_VALUE)
                ELSE
                    (SELECT SUB_THEME_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID =
                            (SELECT JSON_VALUE (JSON_VAL, '$.STAT_VALUE_ID')
                               FROM SEC_T_PROCESSES_LANDING
                              WHERE PROCESSES_LANDING_ID =
                                    WORKFLOW_TRANSACTION_VALUE))
            END)
               SUB_THEAM,
           (CASE SERVICE_ID
                WHEN 1
                THEN
                    (SELECT PRODUCT_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID = WORKFLOW_TRANSACTION_VALUE)
                ELSE
                    (SELECT PRODUCT_EN
                       FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA M
                      WHERE M.STAT_VALUE_ID =
                            (SELECT JSON_VALUE (JSON_VAL, '$.STAT_VALUE_ID')
                               FROM SEC_T_PROCESSES_LANDING
                              WHERE PROCESSES_LANDING_ID =
                                    WORKFLOW_TRANSACTION_VALUE))
            END)
               PRODUCT
      FROM WF_T_PROCESSES WF, SEC_T_USER US
     WHERE     WF.INSERT_BY = US.USERNAME
           AND WORKFLOW_ID IN (SELECT WORKFLOW_ID
                                 FROM WF_T_SERVICE_WORKFLOW
                                WHERE IS_OPUS = 1);


DROP VIEW SC_PRODWS.VW_PERFORMANCE_TICKET;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_PERFORMANCE_TICKET
(IS_DONE, WORKFLOW_ID, WORKFLOW_PROCESS_CODE, WORKFLOW_PROCESS_ID, WORKFLOW_STATUS, 
 WORKFLOW_TRANSACTION_VALUE, CURRENT_STEP_ID, CURRENT_USER_ID, STATUS_EN, STEP_NAME_EN)
BEQUEATH DEFINER
AS 
SELECT PR.IS_DONE, PR.WORKFLOW_ID, PR.WORKFLOW_PROCESS_CODE, PR.WORKFLOW_PROCESS_ID, PR.WORKFLOW_STATUS, PR.WORKFLOW_TRANSACTION_VALUE, 
PR.CURRENT_STEP_ID, PR.CURRENT_USER_ID, WS.STATUS_EN, ST.STEP_NAME_EN
FROM WF_T_PROCESSES PR 
INNER JOIN WF_T_SERVICE_WORKFLOW SW ON PR.WORKFLOW_ID = SW.WORKFLOW_ID
LEFT OUTER JOIN WF_L_STATUS WS ON PR.WORKFLOW_STATUS = WS.STATUS_ID
LEFT OUTER JOIN WF_T_SERVICE_WORKFLOW_STEPS ST ON PR.CURRENT_STEP_ID = ST.STEP_ID
WHERE SW.SERVICE_ID = 1;


DROP VIEW SC_PRODWS.VW_PUB_REQUESTS;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_PUB_REQUESTS
(WORKFLOW_PROCESS_ID, SERVICE_ID, SERVICE_NAME_EN, WORKFLOW_ID, WORKFLOW_NAME_EN, 
 CURRENT_USER_ID, CURRENT_USER_NAME, CURRENT_STEP_ID, CURRENT_STEP_NAME_EN, REQ_STEP_ID, 
 REQ_STEP_USER_ID, WORKFLOW_STATUS, WORKFLOW_STATUS_NUMBER, INSERT_BY, INSERT_DATE, 
 UPDATED_BY, UPDATED_DATE, IS_DONE, WORKFLOW_PROCESS_CODE, FREQUENCY_EN, 
 WORKFLOW_TRANSACTION_VALUE, ORDER_DATE, LINK_URL, IS_DELAY_REASON, DELAY_REASON, 
 IS_HISTORY_REASON, HISTORY_REASON)
BEQUEATH DEFINER
AS 
SELECT WORKFLOW_PROCESS_ID,
           SERVICE_ID,
           (SELECT SERVICE_NAME_EN
              FROM WF_T_SERVICE
             WHERE SERVICE_ID = MAS.SERVICE_ID)
               SERVICE_NAME_EN,
           WORKFLOW_ID,
           (SELECT WORKFLOW_NAME_EN
              FROM WF_T_SERVICE_WORKFLOW
             WHERE WORKFLOW_ID = MAS.WORKFLOW_ID)
               WORKFLOW_NAME_EN,
           CURRENT_USER_ID,
           EMP.NAME_EN
               AS CURRENT_USER_NAME,
           CURRENT_STEP_ID,
           (SELECT STEP_NAME_EN
              FROM WF_T_SERVICE_WORKFLOW_STEPS
             WHERE STEP_ID = MAS.CURRENT_STEP_ID)
               CURRENT_STEP_NAME_EN,
           REQ_STEP_ID,
           REQ_STEP_USER_ID,
           (SELECT STATUS_EN
              FROM WF_L_STATUS
             WHERE STATUS_ID = MAS.WORKFLOW_STATUS)
               WORKFLOW_STATUS,
           WORKFLOW_STATUS
               WORKFLOW_STATUS_NUMBER,
           (SELECT NAME_EN
              FROM SEC_T_USER
             WHERE UPPER (USERNAME) = MAS.INSERT_BY)
               INSERT_BY,
           MAS.INSERT_DATE,
           (SELECT NAME_EN
              FROM SEC_T_USER
             WHERE UPPER (USERNAME) = MAS.UPDATED_BY)
               UPDATED_BY,
           CASE
               WHEN MAS.WORKFLOW_STATUS = 1 THEN NULL
               ELSE MAS.UPDATED_DATE
           END
               UPDATED_DATE,
           MAS.IS_DONE,
           MAS.WORKFLOW_PROCESS_CODE,
           (SELECT FREQUENCY_EN
              FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA DA
             WHERE TO_CHAR (DA.STAT_VALUE_ID) = WORKFLOW_TRANSACTION_VALUE)
               FREQUENCY_EN,
           CASE SERVICE_ID
               WHEN 1
               THEN
                   (SELECT DA.STAT_VALUE_ID || ' - ' || DA.NAME_EN     D
                      FROM SVM_SV_VW_SV_T_STAT_VALUE_METADATA DA
                     WHERE TO_CHAR (DA.STAT_VALUE_ID) =
                           WORKFLOW_TRANSACTION_VALUE)
               ELSE
                   (SELECT CASE TRANSACTION_TYPE
                               WHEN 'SV-META-DATA'
                               THEN
                                   JSON_VALUE (JSON_VAL, '$.NAME_EN')
                               WHEN 'ADRD_EDIT'
                               THEN
                                   JSON_VALUE (JSON_VAL, '$.DESC_EN')
                               WHEN 'PUB-DIS'
                               THEN
                                   FILE_NAME
                           END    TRANSACTION_VALUE_NAME
                      FROM SEC_T_PROCESSES_LANDING
                     WHERE PROCESSES_LANDING_ID = WORKFLOW_TRANSACTION_VALUE)
           END
               WORKFLOW_TRANSACTION_VALUE,
           NVL (MAS.UPDATED_DATE, MAS.INSERT_DATE)
               ORDER_DATE,
           CASE SERVICE_ID
               WHEN 1
               THEN
                   APEX_PAGE.GET_URL (
                       P_PAGE          => 33,
                       P_CLEAR_CACHE   => 33,
                       P_ITEMS         =>
                           'P33_WORKFLOW_PROCESS_ID,P33_ALLOW_ACTION',
                       P_VALUES        => WORKFLOW_PROCESS_ID || ',' || 0)
               ELSE
                   APEX_PAGE.GET_URL (
                       P_PAGE          => 76,
                       P_CLEAR_CACHE   => 76,
                       P_ITEMS         =>
                           'P76_WORKFLOW_PROCESS_ID,P76_ALLOW_ACTION',
                       P_VALUES        => WORKFLOW_PROCESS_ID || ',' || 0)
           END
               LINK_URL,
           NVL (
               (SELECT DISTINCT 'Yes'
                  FROM WF_T_PROCESSES_PREREQ
                 WHERE     WORKFLOW_PROCESS_ID = MAS.WORKFLOW_PROCESS_ID
                       AND PREREQ_ID = 1),
               'No')
               IS_DELAY_REASON,
           (SELECT WR.PREREQ_REASONS_NAME_EN
              FROM WF_T_SERVICE_WF_PREREQ_REASONS  WR,
                   WF_T_PROCESSES_PREREQ           WP
             WHERE     WR.PREREQ_REASONS_ID = WP.PREREQ_REASONS_ID
                   AND WP.WORKFLOW_PROCESS_ID = MAS.WORKFLOW_PROCESS_ID
                   AND WP.PREREQ_ID = 1)
               DELAY_REASON,
           NVL (
               (SELECT DISTINCT 'Yes'
                  FROM WF_T_PROCESSES_PREREQ
                 WHERE     WORKFLOW_PROCESS_ID = MAS.WORKFLOW_PROCESS_ID
                       AND PREREQ_ID = 2),
               'No')
               IS_HISTORY_REASON,
           (SELECT WR.PREREQ_REASONS_NAME_EN
              FROM WF_T_SERVICE_WF_PREREQ_REASONS  WR,
                   WF_T_PROCESSES_PREREQ           WP
             WHERE     WR.PREREQ_REASONS_ID = WP.PREREQ_REASONS_ID
                   AND WP.WORKFLOW_PROCESS_ID = MAS.WORKFLOW_PROCESS_ID
                   AND WP.PREREQ_ID = 2)
               HISTORY_REASON
      FROM WF_T_PROCESSES MAS, SEC_T_USER EMP
     WHERE     WORKFLOW_ID = 888
           AND MAS.CURRENT_USER_ID = UPPER (EMP.USERNAME(+));


DROP VIEW SC_PRODWS.VW_SCDWHPRD_SV_T_EMPLOYEE;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SCDWHPRD_SV_T_EMPLOYEE
(EMPLOYEE_ID, USER_ID, NAME_EN, NAME_AR, EMAIL, 
 MANAGER_ID, MANAGER_USER_ID, RESPONSIBLE_ID, INSERT_DATE, INSERT_BY, 
 UPDATE_DATE, UPDATE_BY, IS_ACTIVE, SOURCE_TYPE)
BEQUEATH DEFINER
AS 
SELECT EMPLOYEE_ID,
           USER_ID,
           NAME_EN,
           NAME_AR,
           EMAIL,
           MANAGER_ID,
           MANAGER_USER_ID,
           RESPONSIBLE_ID,
           INSERT_DATE,
           INSERT_BY,
           UPDATE_DATE,
           UPDATE_BY,
           IS_ACTIVE,
           'APEX'     SOURCE_TYPE
      FROM APEX_SV_T_EMPLOYEE
     WHERE IS_ACTIVE = 1
    UNION ALL
    SELECT EMPLOYEE_ID,
           USER_ID,
           NAME_EN,
           NAME_AR,
           EMAIL,
           MANAGER_ID,
           MANAGER_USER_ID,
           RESPONSIBLE_ID,
           INSERT_DATE,
           INSERT_BY,
           UPDATE_DATE,
           UPDATE_BY,
           IS_ACTIVE,
           'SCAD_IT'     SOURCE_TYPE
      FROM SCDWHPRD_SV_T_EMPLOYEE_IT
     WHERE NOT EXISTS
               (SELECT 1
                  FROM APEX_SV_T_EMPLOYEE
                 WHERE     EMPLOYEE_ID =
                           SCDWHPRD_SV_T_EMPLOYEE_IT.EMPLOYEE_ID
                       AND IS_ACTIVE = 1);


DROP VIEW SC_PRODWS.VW_SM_PI_L_ITEM;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_L_ITEM
(ITEM_ID, ITEM_CODE, ITEM_NAME_AR, ITEM_NAME_EN, LVL11_ITEM_ID, 
 LVL11_ITEM_CODE, LVL11_ITEM_NAME_AR, LVL11_ITEM_NAME_EN, LVL11_IS_ESSENTIAL, LVL9_ITEM_ID, 
 LVL9_ITEM_CODE, LVL9_ITEM_NAME_AR, LVL9_ITEM_NAME_EN, LVL7_ITEM_ID, LVL7_ITEM_CODE, 
 LVL7_ITEM_NAME_AR, LVL7_ITEM_NAME_EN, LVL5_ITEM_ID, LVL5_ITEM_CODE, LVL5_ITEM_NAME_AR, 
 LVL5_ITEM_NAME_EN, LVL4_ITEM_ID, LVL4_ITEM_CODE, LVL4_ITEM_NAME_AR, LVL4_ITEM_NAME_EN, 
 LVL3_ITEM_ID, LVL3_ITEM_CODE, LVL3_ITEM_NAME_AR, LVL3_ITEM_NAME_EN, LVL2_ITEM_ID, 
 LVL2_ITEM_CODE, LVL2_ITEM_NAME_AR, LVL2_ITEM_NAME_EN, LVL1_ITEM_ID, LVL1_ITEM_CODE, 
 LVL1_ITEM_NAME_AR, LVL1_ITEM_NAME_EN, LEVEL_ID, NO_LEAF)
BEQUEATH DEFINER
AS 
WITH CHAIN AS (
  SELECT
      CONNECT_BY_ROOT IT.ITEM_ID       AS BASE_ITEM_ID,
      CONNECT_BY_ROOT IT.ITEM_CODE     AS BASE_ITEM_CODE,
      CONNECT_BY_ROOT IT.ITEM_NAME_AR  AS BASE_ITEM_NAME_AR,
      CONNECT_BY_ROOT IT.ITEM_NAME_EN  AS BASE_ITEM_NAME_EN,
      
      IT.IS_ESSENTIAL  AS IS_ESSENTIAL,
      IT.ITEM_ID,
      IT.ITEM_CODE,
      IT.ITEM_NAME_AR,
      IT.ITEM_NAME_EN
  FROM SM_PI_L_ITEM IT
  START WITH LENGTH(IT.ITEM_CODE) IN (1,2,3,4,5,7,9,11)
  CONNECT BY NOCYCLE PRIOR IT.PARENT_ITEM_ID = IT.ITEM_ID   -- go up to parent
)
SELECT
   /* optional: the “current row item” */
   BASE_ITEM_ID      AS ITEM_ID,
   BASE_ITEM_CODE    AS ITEM_CODE,
   BASE_ITEM_NAME_AR AS ITEM_NAME_AR,
   BASE_ITEM_NAME_EN AS ITEM_NAME_EN,

   /* LVL11 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 11 THEN ITEM_ID      END) AS LVL11_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 11 THEN ITEM_CODE    END) AS LVL11_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 11 THEN ITEM_NAME_AR END) AS LVL11_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 11 THEN ITEM_NAME_EN END) AS LVL11_ITEM_NAME_EN,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 11 THEN IS_ESSENTIAL END) AS LVL11_IS_ESSENTIAL,

   /* LVL9 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 9 THEN ITEM_ID      END) AS LVL9_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 9 THEN ITEM_CODE    END) AS LVL9_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 9 THEN ITEM_NAME_AR END) AS LVL9_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 9 THEN ITEM_NAME_EN END) AS LVL9_ITEM_NAME_EN,

   /* LVL7 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 7 THEN ITEM_ID      END) AS LVL7_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 7 THEN ITEM_CODE    END) AS LVL7_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 7 THEN ITEM_NAME_AR END) AS LVL7_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 7 THEN ITEM_NAME_EN END) AS LVL7_ITEM_NAME_EN,

   /* LVL5 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 5 THEN ITEM_ID      END) AS LVL5_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 5 THEN ITEM_CODE    END) AS LVL5_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 5 THEN ITEM_NAME_AR END) AS LVL5_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 5 THEN ITEM_NAME_EN END) AS LVL5_ITEM_NAME_EN,

   /* LVL4 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 4 THEN ITEM_ID      END) AS LVL4_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 4 THEN ITEM_CODE    END) AS LVL4_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 4 THEN ITEM_NAME_AR END) AS LVL4_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 4 THEN ITEM_NAME_EN END) AS LVL4_ITEM_NAME_EN,

   /* LVL3 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 3 THEN ITEM_ID      END) AS LVL3_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 3 THEN ITEM_CODE    END) AS LVL3_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 3 THEN ITEM_NAME_AR END) AS LVL3_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 3 THEN ITEM_NAME_EN END) AS LVL3_ITEM_NAME_EN,

   /* LVL2 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 2 THEN ITEM_ID      END) AS LVL2_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 2 THEN ITEM_CODE    END) AS LVL2_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 2 THEN ITEM_NAME_AR END) AS LVL2_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 2 THEN ITEM_NAME_EN END) AS LVL2_ITEM_NAME_EN,

   /* LVL1 */
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 1 THEN ITEM_ID      END) AS LVL1_ITEM_ID,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 1 THEN ITEM_CODE    END) AS LVL1_ITEM_CODE,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 1 THEN ITEM_NAME_AR END) AS LVL1_ITEM_NAME_AR,
   MAX(CASE WHEN LENGTH(ITEM_CODE) = 1 THEN ITEM_NAME_EN END) AS LVL1_ITEM_NAME_EN,

   /* derived level_id */
   CASE LENGTH(BASE_ITEM_CODE)
     WHEN 11 THEN 11
     WHEN  9 THEN  9
     WHEN  7 THEN  7
     WHEN  5 THEN  5
     WHEN  4 THEN  4
     WHEN  3 THEN  3
     WHEN  2 THEN  2
     WHEN  1 THEN  1
   END AS LEVEL_ID,
   CASE
      WHEN NOT EXISTS (
        SELECT 1
        FROM SM_PI_L_ITEM CH
        WHERE CH.PARENT_ITEM_ID = BASE_ITEM_ID
      )
      THEN 1
      ELSE 0
    END AS NO_LEAF

FROM CHAIN
GROUP BY
  BASE_ITEM_ID, BASE_ITEM_CODE, BASE_ITEM_NAME_AR, BASE_ITEM_NAME_EN;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICES;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICES
(REF_DAY, LVL9_ITEM_ID, LVL9_ITEM_CODE, LVL9_ITEM_NAME_EN, EXPECTED_LEAF_ITEMS_CNT, 
 EXPECTED_LVL11_ITEMS_CNT, EXPECTED_LVL9_LEAF_ITEMS_CNT, RECEIVED_ITEMS_CNT, MISSING_ITEMS_CNT, RECEIVED_PCT, 
 EXPECTED_ESSENTIAL_LVL11_CNT, RECEIVED_ESSENTIAL_LVL11_CNT, MISSING_ESSENTIAL_LVL11_CNT, MISSING_NONESSENTIAL_CNT, READY_TO_PRODUCE, 
 TOTAL_PRICE_ROWS_CNT, MAX_PRICE_ROWS_FOR_SINGLE_ITEM)
BEQUEATH DEFINER
AS 
WITH
/* Expected items = leaf items only (LV9 leaf + LV11 leaf) */
expected_leaf AS (
    SELECT
        it.level_id,
        it.item_id,
        it.item_code,
        it.item_name_en,
        it.lvl9_item_id,
        it.lvl9_item_code,
        it.lvl9_item_name_en,
        NVL(it.lvl11_is_essential, 0) AS is_essential
    FROM vw_sm_pi_l_item it
    WHERE it.no_leaf = 1
      AND it.level_id IN (9, 11)
),

/* Expected counts per LV9 bucket (static) */
expected_by_lv9 AS (
    SELECT
        e.lvl9_item_id,
        e.lvl9_item_code,
        e.lvl9_item_name_en,
        COUNT(*) AS expected_leaf_items_cnt,
        SUM(CASE WHEN e.level_id = 11 THEN 1 ELSE 0 END) AS expected_lvl11_items_cnt,
        SUM(CASE WHEN e.level_id =  9 THEN 1 ELSE 0 END) AS expected_lvl9_leaf_items_cnt,
        SUM(CASE WHEN e.level_id = 11 AND e.is_essential = 1 THEN 1 ELSE 0 END) AS expected_essential_lvl11_cnt
    FROM expected_leaf e
    GROUP BY e.lvl9_item_id, e.lvl9_item_code, e.lvl9_item_name_en
),

/* Days to report on (only days present in price table) */
days AS (
  SELECT (DATE '2025-12-01' + (LEVEL - 1)) AS ref_day
  FROM dual
  CONNECT BY (DATE '2025-01-01' + (LEVEL - 1)) <= DATE '2026-01-31'
),

/* One row per day+item (received) */
price_agg AS (
    SELECT
        TRUNC(da.reference_date) AS ref_day,
        da.item_id,
        COUNT(*) AS price_rows_cnt
    FROM sm_pi_t_price da
    WHERE NVL(da.is_dummy, 0) = 0
    GROUP BY TRUNC(da.reference_date), da.item_id
),

/* Received counts per day + LV9 bucket */
received_by_day_lv9 AS (
    SELECT
        pa.ref_day,
        e.lvl9_item_id,
        SUM(1) AS received_items_cnt,                 -- each item_id appears once in price_agg per day
        SUM(CASE WHEN e.level_id = 11 THEN 1 ELSE 0 END) AS received_lvl11_items_cnt,
        SUM(CASE WHEN e.level_id = 11 AND e.is_essential = 1 THEN 1 ELSE 0 END) AS received_essential_lvl11_cnt,
        SUM(pa.price_rows_cnt) AS total_price_rows_cnt,
        MAX(pa.price_rows_cnt) AS max_price_rows_for_single_item
    FROM price_agg pa
    JOIN expected_leaf e
      ON e.item_id = pa.item_id
    GROUP BY
        pa.ref_day,
        e.lvl9_item_id
),

/* Grid: day x LV9 bucket (small) */
grid AS (
    SELECT d.ref_day, x.*
    FROM days d
    CROSS JOIN expected_by_lv9 x
)

SELECT
    g.ref_day,

    g.lvl9_item_id,
    g.lvl9_item_code,
    g.lvl9_item_name_en,

    g.expected_leaf_items_cnt,
    g.expected_lvl11_items_cnt,
    g.expected_lvl9_leaf_items_cnt,

    NVL(r.received_items_cnt, 0) AS received_items_cnt,
    (g.expected_leaf_items_cnt - NVL(r.received_items_cnt, 0)) AS missing_items_cnt,
    ROUND(100 * NVL(r.received_items_cnt, 0) / NULLIF(g.expected_leaf_items_cnt,0), 2) AS received_pct,

    g.expected_essential_lvl11_cnt,
    NVL(r.received_essential_lvl11_cnt, 0) AS received_essential_lvl11_cnt,
    (g.expected_essential_lvl11_cnt - NVL(r.received_essential_lvl11_cnt, 0)) AS missing_essential_lvl11_cnt,

    /* Non-essential missing */
    (g.expected_leaf_items_cnt - NVL(r.received_items_cnt, 0))
      - (g.expected_essential_lvl11_cnt - NVL(r.received_essential_lvl11_cnt, 0)) AS missing_nonessential_cnt,

    CASE
      WHEN (g.expected_leaf_items_cnt - NVL(r.received_items_cnt, 0)) = 0 THEN 'HEALTHY'
      WHEN (g.expected_essential_lvl11_cnt - NVL(r.received_essential_lvl11_cnt, 0)) > 0 THEN 'CRITICAL'
      ELSE 'WARNING'
    END AS ready_to_produce,

    NVL(r.total_price_rows_cnt, 0) AS total_price_rows_cnt,
    NVL(r.max_price_rows_for_single_item, 0) AS max_price_rows_for_single_item

FROM grid g
LEFT JOIN received_by_day_lv9 r
  ON r.ref_day = g.ref_day
 AND r.lvl9_item_id = g.lvl9_item_id
ORDER BY g.ref_day, g.lvl9_item_code;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_BOUNDARIES;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_BOUNDARIES
(REGION_NAME_EN, COICOP_CODE_EN, STEP5_95, STEP5_90, STEP5_80, 
 STEP5_05, STEP5_10, STEP5_20)
BEQUEATH DEFINER
AS 
SELECT DISTINCT REGION_NAME_EN, COICOP_CODE_EN,
FIRST_VALUE(STEP5_95) IGNORE NULLS OVER (PARTITION BY REGION_NAME_EN, COICOP_CODE_EN) STEP5_95,
FIRST_VALUE(STEP5_90) IGNORE NULLS OVER (PARTITION BY REGION_NAME_EN, COICOP_CODE_EN) STEP5_90,
FIRST_VALUE(STEP5_80) IGNORE NULLS OVER (PARTITION BY REGION_NAME_EN, COICOP_CODE_EN) STEP5_80,
FIRST_VALUE(STEP5_05) IGNORE NULLS OVER (PARTITION BY REGION_NAME_EN, COICOP_CODE_EN) STEP5_05,
FIRST_VALUE(STEP5_10) IGNORE NULLS OVER (PARTITION BY REGION_NAME_EN, COICOP_CODE_EN) STEP5_10,
FIRST_VALUE(STEP5_20) IGNORE NULLS OVER (PARTITION BY REGION_NAME_EN, COICOP_CODE_EN) STEP5_20
FROM
(
    SELECT --DA.*,
    GROWTH,
    COICOP_CODE_EN,
    REGION_EN,
    DA.STEP5_95,
    DA.STEP5_90,
    DA.STEP5_80,
    DA.STEP5_05,
    DA.STEP5_10,
    DA.STEP5_20,
       CASE
          WHEN DA.GROWTH >= DA.STEP5_95 THEN 'Extreme Increase (>P95)'
          WHEN DA.GROWTH >= DA.STEP5_90 THEN 'Significant Increase (P90-P95)'
          WHEN DA.GROWTH >= DA.STEP5_80 THEN 'Moderate Increase (P80-P90)'
          WHEN DA.GROWTH <= DA.STEP5_05 THEN 'Extreme Decrease (<P5)'
          WHEN DA.GROWTH <= DA.STEP5_10 THEN 'Significant Decrease (P5-P10)'
          WHEN DA.GROWTH <= DA.STEP5_20 THEN 'Moderate Decrease (P10-P20)'
          ELSE 'Within Expected Range (P20-P80)'
        END AS RISK_FLAG 
    FROM 
    (
        SELECT DA.*, 
        STEP4_05 + NTH_VALUE(GROWTH, FLOOR(STEP0_05)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP5_05,
        STEP4_10 + NTH_VALUE(GROWTH, FLOOR(STEP0_10)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP5_10,
        STEP4_20 + NTH_VALUE(GROWTH, FLOOR(STEP0_20)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP5_20,
        STEP4_80 + NTH_VALUE(GROWTH, FLOOR(STEP0_80)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP5_80,
        STEP4_90 + NTH_VALUE(GROWTH, FLOOR(STEP0_90)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP5_90,
        STEP4_95 + NTH_VALUE(GROWTH, FLOOR(STEP0_95)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP5_95
        FROM
        (
            SELECT DA.*, 
            STEP3_05 * STEP1_05 STEP4_05,
            STEP3_10 * STEP1_10 STEP4_10,
            STEP3_20 * STEP1_20 STEP4_20,
            STEP3_80 * STEP1_80 STEP4_80,
            STEP3_90 * STEP1_90 STEP4_90,
            STEP3_95 * STEP1_95 STEP4_95
            FROM
            (
                SELECT DA.*, 
                (STEP0_05 - FLOOR(STEP0_05))/((FLOOR(STEP0_05)+1) - FLOOR(STEP0_05)) STEP3_05,
                (STEP0_10 - FLOOR(STEP0_10))/((FLOOR(STEP0_10)+1) - FLOOR(STEP0_10)) STEP3_10,
                (STEP0_20 - FLOOR(STEP0_20))/((FLOOR(STEP0_20)+1) - FLOOR(STEP0_20)) STEP3_20,
                (STEP0_80 - FLOOR(STEP0_80))/((FLOOR(STEP0_80)+1) - FLOOR(STEP0_80)) STEP3_80,
                (STEP0_90 - FLOOR(STEP0_90))/((FLOOR(STEP0_90)+1) - FLOOR(STEP0_90)) STEP3_90,
                (STEP0_95 - FLOOR(STEP0_95))/((FLOOR(STEP0_95)+1) - FLOOR(STEP0_95)) STEP3_95   
                FROM
                (
                    SELECT DA.*, 
                    STEP0_05 - FLOOR(STEP0_05) STEP2_05,
                    STEP0_10 - FLOOR(STEP0_10) STEP2_10,
                    STEP0_20 - FLOOR(STEP0_20) STEP2_20,
                    STEP0_80 - FLOOR(STEP0_80) STEP2_80,
                    STEP0_90 - FLOOR(STEP0_90) STEP2_90,
                    STEP0_95 - FLOOR(STEP0_95) STEP2_95
                    FROM
                    (
                        SELECT DA.*, 
                        NTH_VALUE(GROWTH, FLOOR(STEP0_05) + 1) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) - 
                        NTH_VALUE(GROWTH, FLOOR(STEP0_05)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP1_05,
                        NTH_VALUE(GROWTH, FLOOR(STEP0_10) + 1) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) - 
                        NTH_VALUE(GROWTH, FLOOR(STEP0_10)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP1_10,
                        NTH_VALUE(GROWTH, FLOOR(STEP0_20) + 1) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) - 
                        NTH_VALUE(GROWTH, FLOOR(STEP0_20)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP1_20,
                        NTH_VALUE(GROWTH, FLOOR(STEP0_80) + 1) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) - 
                        NTH_VALUE(GROWTH, FLOOR(STEP0_80)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP1_80,
                        NTH_VALUE(GROWTH, FLOOR(STEP0_90) + 1) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) - 
                        NTH_VALUE(GROWTH, FLOOR(STEP0_90)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP1_90,
                        NTH_VALUE(GROWTH, FLOOR(STEP0_95) + 1) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) - 
                        NTH_VALUE(GROWTH, FLOOR(STEP0_95)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) STEP1_95
                        FROM
                        (
                            SELECT DA.*, 
                            NTH_VALUE(GROWTH, FLOOR(STEP0_05)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) AS STEP0_05_VAL,
                            NTH_VALUE(GROWTH, FLOOR(STEP0_10)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) AS STEP0_10_VAL,
                            NTH_VALUE(GROWTH, FLOOR(STEP0_20)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) AS STEP0_20_VAL,
                            NTH_VALUE(GROWTH, FLOOR(STEP0_80)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) AS STEP0_80_VAL,
                            NTH_VALUE(GROWTH, FLOOR(STEP0_90)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) AS STEP0_90_VAL,
                            NTH_VALUE(GROWTH, FLOOR(STEP0_95)) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY RNK ) AS STEP0_95_VAL
                            FROM
                            (
                                SELECT DA.*, ROW_NUMBER() OVER (ORDER BY GROWTH) RNK, COUNT(ROWNUM) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN) - 1 NUM_REC,
                                80 / 100 * (COUNT(ROWNUM) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN) - 1) STEP0_80,
                                90 / 100 * (COUNT(ROWNUM) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN) - 1) STEP0_90,
                                95 / 100 * (COUNT(ROWNUM) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN) - 1) STEP0_95,
                                20 / 100 * (COUNT(ROWNUM) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN) - 1) STEP0_20,
                                10 / 100 * (COUNT(ROWNUM) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN) - 1) STEP0_10,
                                5 / 100 * (COUNT(ROWNUM) OVER (PARTITION BY COICOP_CODE_EN, REGION_EN) - 1) STEP0_05
                                FROM
                                (
                                    SELECT DA.REFERENCE_DATE, REGION_NAME_EN REGION_EN, ITEM_CODE COICOP_CODE_EN, LK.ITEM_NAME_EN EXPENDITURE_GROUPS_EN, INDEX_VALUE,
                                    LEAD(INDEX_VALUE) OVER(PARTITION BY ITEM_CODE, REGION_NAME_EN ORDER BY REFERENCE_DATE DESC) PREV_VALUE,
                                    INDEX_VALUE/LEAD(INDEX_VALUE) OVER(PARTITION BY ITEM_CODE, REGION_NAME_EN ORDER BY REFERENCE_DATE DESC) * 100 -100 GROWTH
                                    FROM SM_PI_T_OB_RESULT DA
                                    INNER JOIN SM_PI_L_OB_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
                                    INNER JOIN SM_PI_L_REGION RE ON DA.REGION_ID = RE.REGION_ID
                                    WHERE INDEX_ID = 1 AND DA.REGION_ID = 4 AND LK.ITEM_NAME_EN <> 'Annual' --AND LENGTH(ITEM_CODE) = 2 --AND LK.ITEM_NAME_EN LIKE '%Tot%' 
                                    AND EXTRACT(YEAR FROM REFERENCE_DATE) IN (2024, 2025) 
                                    ORDER BY ITEM_CODE, REGION_NAME_EN, REFERENCE_DATE
--                                    SELECT REFERENCE_DATE, REGION_EN, COICOP_CODE_EN, EXPENDITURE_GROUPS_EN, VALUE, 
--                                    LEAD(VALUE) OVER(PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY REFERENCE_DATE DESC) PREV_VALUE,
--                                    VALUE/LEAD(VALUE) OVER(PARTITION BY COICOP_CODE_EN, REGION_EN ORDER BY REFERENCE_DATE DESC) * 100 -100 GROWTH
--                                    FROM SCDWHPRD_STV_STATISTICAL_CARD_VALUES
--                                    WHERE STAT_VALUE_ID = 8171 AND EXTRACT(YEAR FROM REFERENCE_DATE) IN (2024, 2025) AND NVL(IS_ACTIVE, 1) = 1
--                                    AND REGION_EN = 'Emirate of Abu Dhabi' AND EXPENDITURE_GROUPS_EN <> 'Annual' --AND EXPENDITURE_GROUPS_EN LIKE '%Gene%' 
--                                    ORDER BY COICOP_CODE_EN, REGION_EN, REFERENCE_DATE
                                ) DA
                            ) DA
                        ) DA
                    ) DA
                ) DA
            ) DA
        ) DA
    ) DA
    ORDER BY REFERENCE_DATE
) DA
INNER JOIN SM_PI_L_OB_ITEM LK ON LPAD(DA.COICOP_CODE_EN,2,'0') = LK.ITEM_CODE
INNER JOIN SM_PI_L_REGION RE ON DA.REGION_EN = RE.REGION_NAME_EN
WHERE GROWTH IS NOT NULL
ORDER BY TO_NUMBER(COICOP_CODE_EN);


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_20260126;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_20260126
(PRICE_ID, NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, 
 REFERENCE_DATE, EAN_CODE, GTIN_CODE, PROVIDER_ID, SOURCE_ID, 
 ITEM_ID, REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, 
 SIZE_N, QUANTITY_N, MEASURE_UNIT_ID, HEIGHT_N, WIDTH_N, 
 LENGTH_N, COLOR, NAVIGATIONAL_AID, INSERT_BY, INSERT_DATE, 
 UPDATED_BY, UPDATED_DATE, IS_ACTIVE, SKU_CODE, JSON_TEMPLATE_ID, 
 JSON_TEMPLATE_VALUE, URL, IMAGE_URL, RUN_ID, HASH_MD5_IMAGE_URL, 
 IS_DUMMY, IS_ESTIMATE, VALID_FROM, VALID_TO)
BEQUEATH DEFINER
AS 
SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           REFERENCE_DATE     AS VALID_FROM,
           REFERENCE_DATE     AS VALID_TO
      FROM SM_PI_T_PRICE  DA
           INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
     WHERE DA.ITEM_ID NOT IN (24774,
                              24776,
                              25853,
                              25676,
                              25901,
                              25902,
                              25903,
                              25906,
                              25911,
                              25913,
                              25918,
                              25923,
                              25928,
                              25429,
                              25430,
                              25431,
                              25432,
                              25436,
                              25439,
                              25440,
                              25441,
                              25442,
                              25443,
                              25447,
                              25448,
                              25449,
                              25450,
                              25451,
                              25453,
                              25454,
                              25455,
                              25457,
                              25458,
                              25459,
                              25460,
                              25461,
                              25463,
                              25464,
                              25466,
                              25467,
                              25468,
                              25469,
                              25470,
                              25471,
                              25472,
                              25473,
                              25474,
                              25477,
                              25478,
                              25483,
                              25484,
                              25489,
                              25490,
                              25491,
                              25492,
                              25496,
                              25385,
                              25386,
                              25387,
                              25388,
                              25389,
                              25390,
                              25391,
                              25392,
                              25393,
                              25396,
                              25401,
                              25402,
                              25403,
                              25406,
                              25409,
                              25410,
                              25411,
                              25415,
                              25416,
                              25419,
                              25422,
                              25423)
    UNION ALL
    -- Monthly Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 224
                   AND DA.ITEM_ID IN (24774,
                                      24776,
                                      25853,
                                      25676,
                                      25901,
                                      25902,
                                      25903,
                                      25906,
                                      25911,
                                      25913,
                                      25918,
                                      25923,
                                      25928)) DA
    UNION ALL
    -- Annual Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 64
                   AND DA.ITEM_ID IN (25429,
                                      25430,
                                      25431,
                                      25432,
                                      25436,
                                      25439,
                                      25440,
                                      25441,
                                      25442,
                                      25443,
                                      25447,
                                      25448,
                                      25449,
                                      25450,
                                      25451,
                                      25453,
                                      25454,
                                      25455,
                                      25457,
                                      25458,
                                      25459,
                                      25460,
                                      25461,
                                      25463,
                                      25464,
                                      25466,
                                      25467,
                                      25468,
                                      25469,
                                      25470,
                                      25471,
                                      25472,
                                      25473,
                                      25474,
                                      25477,
                                      25478,
                                      25483,
                                      25484,
                                      25489,
                                      25490,
                                      25491,
                                      25492,
                                      25496,
                                      25385,
                                      25386,
                                      25387,
                                      25388,
                                      25389,
                                      25390,
                                      25391,
                                      25392,
                                      25393,
                                      25396,
                                      25401,
                                      25402,
                                      25403,
                                      25406,
                                      25409,
                                      25410,
                                      25411,
                                      25415,
                                      25416,
                                      25419,
                                      25422,
                                      25423)) DA;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET
(PRICE_ID, NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, 
 REFERENCE_DATE, EAN_CODE, GTIN_CODE, PROVIDER_ID, SOURCE_ID, 
 ITEM_ID, REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, 
 SIZE_N, QUANTITY_N, MEASURE_UNIT_ID, HEIGHT_N, WIDTH_N, 
 LENGTH_N, COLOR, NAVIGATIONAL_AID, INSERT_BY, INSERT_DATE, 
 UPDATED_BY, UPDATED_DATE, IS_ACTIVE, SKU_CODE, JSON_TEMPLATE_ID, 
 JSON_TEMPLATE_VALUE, URL, IMAGE_URL, RUN_ID, HASH_MD5_IMAGE_URL, 
 IS_DUMMY, IS_ESTIMATE, VALID_FROM, VALID_TO)
BEQUEATH DEFINER
AS 
SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           REFERENCE_DATE     AS VALID_FROM,
           REFERENCE_DATE     AS VALID_TO
      FROM SM_PI_T_PRICE_DET  DA
           INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
     WHERE DA.ITEM_ID NOT IN (24774,
                              24776,
                              25853,
                              25676,
                              25901,
                              25902,
                              25903,
                              25906,
                              25911,
                              25913,
                              25918,
                              25923,
                              25928,
                              25429,
                              25430,
                              25431,
                              25432,
                              25436,
                              25439,
                              25440,
                              25441,
                              25442,
                              25443,
                              25447,
                              25448,
                              25449,
                              25450,
                              25451,
                              25453,
                              25454,
                              25455,
                              25457,
                              25458,
                              25459,
                              25460,
                              25461,
                              25463,
                              25464,
                              25466,
                              25467,
                              25468,
                              25469,
                              25470,
                              25471,
                              25472,
                              25473,
                              25474,
                              25477,
                              25478,
                              25483,
                              25484,
                              25489,
                              25490,
                              25491,
                              25492,
                              25496,
                              25385,
                              25386,
                              25387,
                              25388,
                              25389,
                              25390,
                              25391,
                              25392,
                              25393,
                              25396,
                              25401,
                              25402,
                              25403,
                              25406,
                              25409,
                              25410,
                              25411,
                              25415,
                              25416,
                              25419,
                              25422,
                              25423)
    UNION ALL
    -- Monthly Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE_DET  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 224
                   AND DA.ITEM_ID IN (24774,
                                      24776,
                                      25853,
                                      25676,
                                      25901,
                                      25902,
                                      25903,
                                      25906,
                                      25911,
                                      25913,
                                      25918,
                                      25923,
                                      25928)) DA
    UNION ALL
    -- Annual Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE_DET  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 64
                   AND DA.ITEM_ID IN (25429,
                                      25430,
                                      25431,
                                      25432,
                                      25436,
                                      25439,
                                      25440,
                                      25441,
                                      25442,
                                      25443,
                                      25447,
                                      25448,
                                      25449,
                                      25450,
                                      25451,
                                      25453,
                                      25454,
                                      25455,
                                      25457,
                                      25458,
                                      25459,
                                      25460,
                                      25461,
                                      25463,
                                      25464,
                                      25466,
                                      25467,
                                      25468,
                                      25469,
                                      25470,
                                      25471,
                                      25472,
                                      25473,
                                      25474,
                                      25477,
                                      25478,
                                      25483,
                                      25484,
                                      25489,
                                      25490,
                                      25491,
                                      25492,
                                      25496,
                                      25385,
                                      25386,
                                      25387,
                                      25388,
                                      25389,
                                      25390,
                                      25391,
                                      25392,
                                      25393,
                                      25396,
                                      25401,
                                      25402,
                                      25403,
                                      25406,
                                      25409,
                                      25410,
                                      25411,
                                      25415,
                                      25416,
                                      25419,
                                      25422,
                                      25423)) DA;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_20260126;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_20260126
(PRICE_ID, NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, 
 REFERENCE_DATE, EAN_CODE, GTIN_CODE, PROVIDER_ID, SOURCE_ID, 
 ITEM_ID, REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, 
 SIZE_N, QUANTITY_N, MEASURE_UNIT_ID, HEIGHT_N, WIDTH_N, 
 LENGTH_N, COLOR, NAVIGATIONAL_AID, INSERT_BY, INSERT_DATE, 
 UPDATED_BY, UPDATED_DATE, IS_ACTIVE, SKU_CODE, JSON_TEMPLATE_ID, 
 JSON_TEMPLATE_VALUE, URL, IMAGE_URL, RUN_ID, HASH_MD5_IMAGE_URL, 
 IS_DUMMY, IS_ESTIMATE, VALID_FROM, VALID_TO)
BEQUEATH DEFINER
AS 
SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           REFERENCE_DATE     AS VALID_FROM,
           REFERENCE_DATE     AS VALID_TO
      FROM SM_PI_T_PRICE_DET  DA
           INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
     WHERE DA.ITEM_ID NOT IN (24774,
                              24776,
                              25853,
                              25676,
                              25901,
                              25902,
                              25903,
                              25906,
                              25911,
                              25913,
                              25918,
                              25923,
                              25928,
                              25429,
                              25430,
                              25431,
                              25432,
                              25436,
                              25439,
                              25440,
                              25441,
                              25442,
                              25443,
                              25447,
                              25448,
                              25449,
                              25450,
                              25451,
                              25453,
                              25454,
                              25455,
                              25457,
                              25458,
                              25459,
                              25460,
                              25461,
                              25463,
                              25464,
                              25466,
                              25467,
                              25468,
                              25469,
                              25470,
                              25471,
                              25472,
                              25473,
                              25474,
                              25477,
                              25478,
                              25483,
                              25484,
                              25489,
                              25490,
                              25491,
                              25492,
                              25496,
                              25385,
                              25386,
                              25387,
                              25388,
                              25389,
                              25390,
                              25391,
                              25392,
                              25393,
                              25396,
                              25401,
                              25402,
                              25403,
                              25406,
                              25409,
                              25410,
                              25411,
                              25415,
                              25416,
                              25419,
                              25422,
                              25423)
    UNION ALL
    -- Monthly Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE_DET  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 224
                   AND DA.ITEM_ID IN (24774,
                                      24776,
                                      25853,
                                      25676,
                                      25901,
                                      25902,
                                      25903,
                                      25906,
                                      25911,
                                      25913,
                                      25918,
                                      25923,
                                      25928)) DA
    UNION ALL
    -- Annual Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE_DET  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 64
                   AND DA.ITEM_ID IN (25429,
                                      25430,
                                      25431,
                                      25432,
                                      25436,
                                      25439,
                                      25440,
                                      25441,
                                      25442,
                                      25443,
                                      25447,
                                      25448,
                                      25449,
                                      25450,
                                      25451,
                                      25453,
                                      25454,
                                      25455,
                                      25457,
                                      25458,
                                      25459,
                                      25460,
                                      25461,
                                      25463,
                                      25464,
                                      25466,
                                      25467,
                                      25468,
                                      25469,
                                      25470,
                                      25471,
                                      25472,
                                      25473,
                                      25474,
                                      25477,
                                      25478,
                                      25483,
                                      25484,
                                      25489,
                                      25490,
                                      25491,
                                      25492,
                                      25496,
                                      25385,
                                      25386,
                                      25387,
                                      25388,
                                      25389,
                                      25390,
                                      25391,
                                      25392,
                                      25393,
                                      25396,
                                      25401,
                                      25402,
                                      25403,
                                      25406,
                                      25409,
                                      25410,
                                      25411,
                                      25415,
                                      25416,
                                      25419,
                                      25422,
                                      25423)) DA;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_20260131;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_20260131
(PRICE_ID, NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, 
 REFERENCE_DATE, EAN_CODE, GTIN_CODE, PROVIDER_ID, SOURCE_ID, 
 ITEM_ID, REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, 
 SIZE_N, QUANTITY_N, MEASURE_UNIT_ID, HEIGHT_N, WIDTH_N, 
 LENGTH_N, COLOR, NAVIGATIONAL_AID, INSERT_BY, INSERT_DATE, 
 UPDATED_BY, UPDATED_DATE, IS_ACTIVE, SKU_CODE, JSON_TEMPLATE_ID, 
 JSON_TEMPLATE_VALUE, URL, IMAGE_URL, RUN_ID, HASH_MD5_IMAGE_URL, 
 IS_DUMMY, IS_ESTIMATE, VALID_FROM, VALID_TO)
BEQUEATH DEFINER
AS 
SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           REFERENCE_DATE     AS VALID_FROM,
           REFERENCE_DATE     AS VALID_TO
      FROM SM_PI_T_PRICE_DET  DA
           INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
     WHERE DA.ITEM_ID NOT IN (24774,
                              24776,
                              25853,
                              25676,
                              25901,
                              25902,
                              25903,
                              25906,
                              25911,
                              25913,
                              25918,
                              25923,
                              25928,
                              25429,
                              25430,
                              25431,
                              25432,
                              25436,
                              25439,
                              25440,
                              25441,
                              25442,
                              25443,
                              25447,
                              25448,
                              25449,
                              25450,
                              25451,
                              25453,
                              25454,
                              25455,
                              25457,
                              25458,
                              25459,
                              25460,
                              25461,
                              25463,
                              25464,
                              25466,
                              25467,
                              25468,
                              25469,
                              25470,
                              25471,
                              25472,
                              25473,
                              25474,
                              25477,
                              25478,
                              25483,
                              25484,
                              25489,
                              25490,
                              25491,
                              25492,
                              25496,
                              25385,
                              25386,
                              25387,
                              25388,
                              25389,
                              25390,
                              25391,
                              25392,
                              25393,
                              25396,
                              25401,
                              25402,
                              25403,
                              25406,
                              25409,
                              25410,
                              25411,
                              25415,
                              25416,
                              25419,
                              25422,
                              25423)
    UNION ALL
    -- Monthly Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE_DET  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 224
                   AND DA.ITEM_ID IN (24774,
                                      24776,
                                      25853,
                                      25676,
                                      25901,
                                      25902,
                                      25903,
                                      25906,
                                      25911,
                                      25913,
                                      25918,
                                      25923,
                                      25928)) DA
    UNION ALL
    -- Annual Data
    SELECT DA."PRICE_ID",
           DA."NAME_AR",
           DA."NAME_EN",
           DA."DESCRIPTION_AR",
           DA."DESCRIPTION_EN",
           DA."REFERENCE_DATE",
           DA."EAN_CODE",
           DA."GTIN_CODE",
           DA."PROVIDER_ID",
           DA."SOURCE_ID",
           DA."ITEM_ID",
           DA."REGION_ID",
           DA."ORIGINAL_PRICE",
           DA."ACTUAL_PRICE",
           DA."DISCOUNT",
           DA."SIZE_N",
           DA."QUANTITY_N",
           DA."MEASURE_UNIT_ID",
           DA."HEIGHT_N",
           DA."WIDTH_N",
           DA."LENGTH_N",
           DA."COLOR",
           DA."NAVIGATIONAL_AID",
           DA."INSERT_BY",
           DA."INSERT_DATE",
           DA."UPDATED_BY",
           DA."UPDATED_DATE",
           DA."IS_ACTIVE",
           DA."SKU_CODE",
           DA."JSON_TEMPLATE_ID",
           DA."JSON_TEMPLATE_VALUE",
           DA."URL",
           DA."IMAGE_URL",
           DA."RUN_ID",
           DA."HASH_MD5_IMAGE_URL",
           DA."IS_DUMMY",
           DA."IS_ESTIMATE",
           DA."VALID_FROM",
           DA."VALID_TO"
      FROM (SELECT DA.*,
                   REFERENCE_DATE            AS VALID_FROM,
                   NVL (
                         LEAD (REFERENCE_DATE)
                             OVER (
                                 PARTITION BY DA.ITEM_ID, DA.REGION_ID
                                 ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)
                       - 1,
                       DATE '9999-12-31')    AS VALID_TO
              FROM SM_PI_T_PRICE_DET  DA
                   INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
             WHERE     DA.PROVIDER_ID = 64
                   AND DA.ITEM_ID IN (25429,
                                      25430,
                                      25431,
                                      25432,
                                      25436,
                                      25439,
                                      25440,
                                      25441,
                                      25442,
                                      25443,
                                      25447,
                                      25448,
                                      25449,
                                      25450,
                                      25451,
                                      25453,
                                      25454,
                                      25455,
                                      25457,
                                      25458,
                                      25459,
                                      25460,
                                      25461,
                                      25463,
                                      25464,
                                      25466,
                                      25467,
                                      25468,
                                      25469,
                                      25470,
                                      25471,
                                      25472,
                                      25473,
                                      25474,
                                      25477,
                                      25478,
                                      25483,
                                      25484,
                                      25489,
                                      25490,
                                      25491,
                                      25492,
                                      25496,
                                      25385,
                                      25386,
                                      25387,
                                      25388,
                                      25389,
                                      25390,
                                      25391,
                                      25392,
                                      25393,
                                      25396,
                                      25401,
                                      25402,
                                      25403,
                                      25406,
                                      25409,
                                      25410,
                                      25411,
                                      25415,
                                      25416,
                                      25419,
                                      25422,
                                      25423)) DA;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED
(NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, REFERENCE_DATE, 
 EAN_CODE, GTIN_CODE, PROVIDER_ID, SOURCE_ID, ITEM_ID, 
 REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, SIZE_N, 
 QUANTITY_N, MEASURE_UNIT_ID, HEIGHT_N, WIDTH_N, LENGTH_N, 
 COLOR, NAVIGATIONAL_AID, INSERT_BY, INSERT_DATE, UPDATED_BY, 
 UPDATED_DATE, IS_ACTIVE, SKU_CODE, JSON_TEMPLATE_ID, JSON_TEMPLATE_VALUE, 
 URL, IMAGE_URL, RUN_ID, HASH_MD5_IMAGE_URL, IS_DUMMY, 
 IS_ESTIMATE, VALID_FROM, VALID_TO, NORMALIZED_PRICE, STOCK, 
 COUNTRY_OF_ORIGIN)
BEQUEATH DEFINER
AS 
SELECT PRICE_ID
NAME_AR
,NAME_EN
,DESCRIPTION_AR
,DESCRIPTION_EN
,REFERENCE_DATE
,EAN_CODE
,GTIN_CODE
,PROVIDER_ID
,SOURCE_ID
,ITEM_ID
,REGION_ID
,ORIGINAL_PRICE
,ACTUAL_PRICE
,DISCOUNT
,SIZE_N
,QUANTITY_N
,MEASURE_UNIT_ID
,HEIGHT_N
,WIDTH_N
,LENGTH_N
,COLOR
,NAVIGATIONAL_AID
,INSERT_BY
,INSERT_DATE
,UPDATED_BY
,UPDATED_DATE
,IS_ACTIVE
,SKU_CODE
,JSON_TEMPLATE_ID
,NULL JSON_TEMPLATE_VALUE
,URL
,IMAGE_URL
,RUN_ID
,HASH_MD5_IMAGE_URL
,IS_DUMMY
,IS_ESTIMATE
,VALID_FROM
,VALID_TO
,NORMALIZED_PRICE
,STOCK
,COUNTRY_OF_ORIGIN
FROM TEM_VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED_1;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED_1
(PRICE_ID, NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, 
 REFERENCE_DATE, EAN_CODE, GTIN_CODE, PROVIDER_ID, SOURCE_ID, 
 ITEM_ID, REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, 
 SIZE_N, QUANTITY_N, MEASURE_UNIT_ID, HEIGHT_N, WIDTH_N, 
 LENGTH_N, COLOR, NAVIGATIONAL_AID, INSERT_BY, INSERT_DATE, 
 UPDATED_BY, UPDATED_DATE, IS_ACTIVE, SKU_CODE, JSON_TEMPLATE_ID, 
 JSON_TEMPLATE_VALUE, URL, IMAGE_URL, RUN_ID, HASH_MD5_IMAGE_URL, 
 IS_DUMMY, IS_ESTIMATE, VALID_FROM, VALID_TO, NORMALIZED_PRICE)
BEQUEATH DEFINER
AS 
SELECT DA."PRICE_ID", DA."NAME_AR", DA."NAME_EN", DA."DESCRIPTION_AR", DA."DESCRIPTION_EN", DA."REFERENCE_DATE", DA."EAN_CODE", DA."GTIN_CODE", DA."PROVIDER_ID", DA."SOURCE_ID",
        DA."ITEM_ID", DA."REGION_ID", DA."ORIGINAL_PRICE", DA."ACTUAL_PRICE", DA."DISCOUNT", DA."SIZE_N", DA."QUANTITY_N", DA."MEASURE_UNIT_ID", DA."HEIGHT_N", DA."WIDTH_N", DA."LENGTH_N",
        DA."COLOR", DA."NAVIGATIONAL_AID", DA."INSERT_BY", DA."INSERT_DATE", DA."UPDATED_BY", DA."UPDATED_DATE", DA."IS_ACTIVE", DA."SKU_CODE", DA."JSON_TEMPLATE_ID", DA."JSON_TEMPLATE_VALUE",
        DA."URL", DA."IMAGE_URL", DA."RUN_ID", DA."HASH_MD5_IMAGE_URL", DA."IS_DUMMY", DA."IS_ESTIMATE", REFERENCE_DATE AS VALID_FROM, REFERENCE_DATE AS VALID_TO, NORMALIZED_PRICE
FROM (
    SELECT DA."PRICE_ID", DA."NAME_AR", DA."NAME_EN", DA."DESCRIPTION_AR", DA."DESCRIPTION_EN", DA."REFERENCE_DATE", DA."EAN_CODE", DA."GTIN_CODE", DA."PROVIDER_ID", DA."SOURCE_ID",
        DA."ITEM_ID", DA."REGION_ID", DA."ORIGINAL_PRICE", DA."ACTUAL_PRICE", DA."DISCOUNT", DA."SIZE_N", DA."QUANTITY_N", DA."MEASURE_UNIT_ID", DA."HEIGHT_N", DA."WIDTH_N", DA."LENGTH_N",
        DA."COLOR", DA."NAVIGATIONAL_AID", DA."INSERT_BY", DA."INSERT_DATE", DA."UPDATED_BY", DA."UPDATED_DATE", DA."IS_ACTIVE", DA."SKU_CODE", DA."JSON_TEMPLATE_ID", DA."JSON_TEMPLATE_VALUE",
        DA."URL", DA."IMAGE_URL", DA."RUN_ID", DA."HASH_MD5_IMAGE_URL", DA."IS_DUMMY", DA."IS_ESTIMATE", REFERENCE_DATE AS VALID_FROM, REFERENCE_DATE AS VALID_TO, NORMALIZED_PRICE,
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY DA.ACTUAL_PRICE) OVER (PARTITION BY DA.ITEM_ID, DA.PROVIDER_ID, DA.REFERENCE_DATE) - 
        1.5 * (PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY DA.ACTUAL_PRICE) OVER (PARTITION BY DA.ITEM_ID, DA.PROVIDER_ID, DA.REFERENCE_DATE) - 
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY DA.ACTUAL_PRICE) OVER (PARTITION BY DA.ITEM_ID, DA.PROVIDER_ID, DA.REFERENCE_DATE)) AS IQR_LOWER,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY DA.ACTUAL_PRICE) OVER (PARTITION BY DA.ITEM_ID, DA.PROVIDER_ID, DA.REFERENCE_DATE) + 
        1.5 * (PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY DA.ACTUAL_PRICE) OVER (PARTITION BY DA.ITEM_ID, DA.PROVIDER_ID, DA.REFERENCE_DATE) - 
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY DA.ACTUAL_PRICE) OVER (PARTITION BY DA.ITEM_ID, DA.PROVIDER_ID, DA.REFERENCE_DATE)) AS IQR_UPPER
    FROM  
	(
		SELECT DA.*,  NVL (IT_CO.COEF_VALUE, 1) * DA."ACTUAL_PRICE" NORMALIZED_PRICE FROM SM_PI_T_PRICE_DET DA
		LEFT OUTER JOIN (SELECT * FROM SM_PI_B_ITEM_PROVIDER_COEF WHERE IS_ACTIVE = 1) IT_CO ON DA.ITEM_ID = IT_CO.ITEM_ID AND DA.PROVIDER_ID = IT_CO.PROVIDER_ID 
	) DA INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
    WHERE DA.SOURCE_ID IN (3) AND LENGTH(ITEM_CODE) <> 11 --AND DA.REFERENCE_DATE = TO_DATE('15/1/2026', 'dd/MM/yyyy') 
) DA
WHERE ACTUAL_PRICE BETWEEN IQR_LOWER AND IQR_UPPER
UNION ALL
-- Those represent the data from webscrapping based on level 11 -- Links (Normalization without IQR)
SELECT DA."PRICE_ID", DA."NAME_AR", DA."NAME_EN", DA."DESCRIPTION_AR", DA."DESCRIPTION_EN", DA."REFERENCE_DATE", DA."EAN_CODE", DA."GTIN_CODE", DA."PROVIDER_ID", DA."SOURCE_ID",
        DA."ITEM_ID", DA."REGION_ID", DA."ORIGINAL_PRICE", DA."ACTUAL_PRICE", DA."DISCOUNT", DA."SIZE_N", DA."QUANTITY_N", DA."MEASURE_UNIT_ID", DA."HEIGHT_N", DA."WIDTH_N", DA."LENGTH_N",
        DA."COLOR", DA."NAVIGATIONAL_AID", DA."INSERT_BY", DA."INSERT_DATE", DA."UPDATED_BY", DA."UPDATED_DATE", DA."IS_ACTIVE", DA."SKU_CODE", DA."JSON_TEMPLATE_ID", DA."JSON_TEMPLATE_VALUE",
        DA."URL", DA."IMAGE_URL", DA."RUN_ID", DA."HASH_MD5_IMAGE_URL", DA."IS_DUMMY", DA."IS_ESTIMATE", REFERENCE_DATE AS VALID_FROM, REFERENCE_DATE AS VALID_TO, NORMALIZED_PRICE
FROM (
    SELECT DA."PRICE_ID", DA."NAME_AR", DA."NAME_EN", DA."DESCRIPTION_AR", DA."DESCRIPTION_EN", DA."REFERENCE_DATE", DA."EAN_CODE", DA."GTIN_CODE", DA."PROVIDER_ID", DA."SOURCE_ID",
        DA."ITEM_ID", DA."REGION_ID", DA."ORIGINAL_PRICE", DA."ACTUAL_PRICE", DA."DISCOUNT", DA."SIZE_N", DA."QUANTITY_N", DA."MEASURE_UNIT_ID", DA."HEIGHT_N", DA."WIDTH_N", DA."LENGTH_N",
        DA."COLOR", DA."NAVIGATIONAL_AID", DA."INSERT_BY", DA."INSERT_DATE", DA."UPDATED_BY", DA."UPDATED_DATE", DA."IS_ACTIVE", DA."SKU_CODE", DA."JSON_TEMPLATE_ID", DA."JSON_TEMPLATE_VALUE",
        DA."URL", DA."IMAGE_URL", DA."RUN_ID", DA."HASH_MD5_IMAGE_URL", DA."IS_DUMMY", DA."IS_ESTIMATE", REFERENCE_DATE AS VALID_FROM, REFERENCE_DATE AS VALID_TO, NORMALIZED_PRICE
    FROM  
	(
		SELECT DA.*,  NVL (IT_CO.COEF_VALUE, 1) * DA."ACTUAL_PRICE" NORMALIZED_PRICE FROM SM_PI_T_PRICE_DET DA
		LEFT OUTER JOIN (SELECT * FROM SM_PI_B_ITEM_PROVIDER_COEF WHERE IS_ACTIVE = 1) IT_CO ON DA.ITEM_ID = IT_CO.ITEM_ID AND DA.PROVIDER_ID = IT_CO.PROVIDER_ID 
	) DA INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
    WHERE DA.SOURCE_ID IN (3) AND LENGTH(ITEM_CODE) = 11 --AND DA.REFERENCE_DATE = TO_DATE('15/1/2026', 'dd/MM/yyyy') 
) DA
UNION ALL
-- Those represent the rest of the data sources
SELECT        DA."PRICE_ID", DA."NAME_AR", 
	CASE 
		WHEN SOURCE_ID = 1 THEN ITEM_NAME_EN 
		ELSE DA."NAME_EN" 
	END NAME_EN, DA."DESCRIPTION_AR", DA."DESCRIPTION_EN",
  	DA."REFERENCE_DATE", DA."EAN_CODE", DA."GTIN_CODE", DA."PROVIDER_ID", DA."SOURCE_ID",
	DA."ITEM_ID", DA."REGION_ID", DA."ORIGINAL_PRICE", DA."ACTUAL_PRICE", DA."DISCOUNT",
	DA."SIZE_N", DA."QUANTITY_N", DA."MEASURE_UNIT_ID", DA."HEIGHT_N", DA."WIDTH_N",
	DA."LENGTH_N", DA."COLOR", DA."NAVIGATIONAL_AID", DA."INSERT_BY", DA."INSERT_DATE",
	DA."UPDATED_BY", DA."UPDATED_DATE", DA."IS_ACTIVE", DA."SKU_CODE", DA."JSON_TEMPLATE_ID",
	DA."JSON_TEMPLATE_VALUE", DA."URL", DA."IMAGE_URL", DA."RUN_ID", DA."HASH_MD5_IMAGE_URL",
	DA."IS_DUMMY", DA."IS_ESTIMATE", DA."VALID_FROM", DA."VALID_TO", ACTUAL_PRICE NORMALIZED_PRICE
 FROM 
 (
    	SELECT DA.*, ITEM_CODE, LK.ITEM_NAME_EN, REFERENCE_DATE AS VALID_FROM, NVL (LEAD(REFERENCE_DATE) OVER (PARTITION BY DA.ITEM_ID, DA.REGION_ID ORDER BY DA.REFERENCE_DATE, DA.INSERT_DATE)- 1, DATE '9999-12-31')    AS VALID_TO
    	FROM SM_PI_T_PRICE_DET  DA INNER JOIN SM_PI_L_ITEM LK ON DA.ITEM_ID = LK.ITEM_ID
  		WHERE DA.SOURCE_ID IN (1,2,4)  --AND DA.REFERENCE_DATE = TO_DATE('15/1/2026', 'dd/MM/yyyy') 
  ) DA;


DROP VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED_DI;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED_DI
(NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, REFERENCE_DATE, 
 EAN_CODE, GTIN_CODE, PROVIDER_ID, SOURCE_ID, ITEM_ID, 
 REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, SIZE_N, 
 QUANTITY_N, MEASURE_UNIT_ID, HEIGHT_N, WIDTH_N, LENGTH_N, 
 COLOR, NAVIGATIONAL_AID, INSERT_BY, INSERT_DATE, UPDATED_BY, 
 UPDATED_DATE, IS_ACTIVE, SKU_CODE, JSON_TEMPLATE_ID, JSON_TEMPLATE_VALUE, 
 URL, IMAGE_URL, RUN_ID, VARIETY_IMAGE_HASH, IS_DUMMY, 
 IS_ESTIMATE, VALID_FROM, VALID_TO, NORMALIZED_PRICE, STOCK, 
 COUNTRY_OF_ORIGIN, ITEM_NAME_EN, BRAND_NAME_EN, COUNTRY_ID, LOCAL_IMPORT, 
 FREQUENCY_NAME_EN, MEASURE_UNIT_EN, PROVIDER_NAME_EN, REGION_NAME_EN, SOURCE_NAME_EN, 
 PRODUCT_SERVICE, VARIETY_ID, COUNTRY_NAME_EN)
BEQUEATH DEFINER
AS 
SELECT DA."NAME_AR",DA."NAME_EN",DA."DESCRIPTION_AR",DA."DESCRIPTION_EN",DA."REFERENCE_DATE",DA."EAN_CODE",DA."GTIN_CODE",DA."PROVIDER_ID",DA."SOURCE_ID",DA."ITEM_ID",DA."REGION_ID",DA."ORIGINAL_PRICE",DA."ACTUAL_PRICE",DA."DISCOUNT",DA."SIZE_N",DA."QUANTITY_N",DA."MEASURE_UNIT_ID",DA."HEIGHT_N",DA."WIDTH_N",DA."LENGTH_N",DA."COLOR",DA."NAVIGATIONAL_AID",DA."INSERT_BY",DA."INSERT_DATE",DA."UPDATED_BY",DA."UPDATED_DATE",DA."IS_ACTIVE",DA."SKU_CODE",DA."JSON_TEMPLATE_ID",DA."JSON_TEMPLATE_VALUE",DA."URL",DA."IMAGE_URL",DA."RUN_ID",DA."VARIETY_IMAGE_HASH",DA."IS_DUMMY",DA."IS_ESTIMATE",DA."VALID_FROM",DA."VALID_TO",DA."NORMALIZED_PRICE",DA."STOCK",DA."COUNTRY_OF_ORIGIN",DA."ITEM_NAME_EN",DA."BRAND_NAME_EN",DA."COUNTRY_ID",DA."LOCAL_IMPORT",DA."FREQUENCY_NAME_EN",DA."MEASURE_UNIT_EN",DA."PROVIDER_NAME_EN",DA."REGION_NAME_EN",DA."SOURCE_NAME_EN",DA."PRODUCT_SERVICE",DA."VARIETY_ID", CO.COUNTRY_NAME_EN  FROM 
(
	SELECT NAME_AR, NAME_EN, DESCRIPTION_AR, DESCRIPTION_EN, REFERENCE_DATE, EAN_CODE, GTIN_CODE, DA.PROVIDER_ID, 
	DA.SOURCE_ID, DA.ITEM_ID, DA.REGION_ID, ORIGINAL_PRICE, ACTUAL_PRICE, DISCOUNT, SIZE_N, QUANTITY_N, DA.MEASURE_UNIT_ID, HEIGHT_N, 
	WIDTH_N, LENGTH_N, COLOR, NAVIGATIONAL_AID, DA.INSERT_BY, DA.INSERT_DATE, DA.UPDATED_BY, DA.UPDATED_DATE, DA.IS_ACTIVE, SKU_CODE, 
	JSON_TEMPLATE_ID, JSON_TEMPLATE_VALUE, URL, DA.IMAGE_URL, RUN_ID, HASH_MD5_IMAGE_URL VARIETY_IMAGE_HASH, 
	IS_DUMMY, IS_ESTIMATE, VALID_FROM, VALID_TO, NORMALIZED_PRICE, 
	STOCK, DA.COUNTRY_OF_ORIGIN, 
	IT.ITEM_NAME_EN, BR.BRAND_NAME_EN, 
	CASE
		WHEN PRODUCT_SERVICE = 2 AND COUNTRY_ID IS NULL THEN 70 
		ELSE COUNTRY_ID
	END COUNTRY_ID,
	CASE
		WHEN PRODUCT_SERVICE = 2 AND (COUNTRY_ID IS NULL OR COUNTRY_ID = 70 ) THEN 1
		ELSE LOCAL_IMPORT 
	END LOCAL_IMPORT,
	FR.FREQUENCY_NAME_EN, MU.MEASURE_UNIT_EN, PR.PROVIDER_NAME_EN, RE.REGION_NAME_EN,
	SO.SOURCE_NAME_EN, IT.PRODUCT_SERVICE, 
	ORA_HASH(lower(trim(NAME_EN))) AS VARIETY_ID
	FROM SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED DA
	LEFT OUTER JOIN SC_PRODWS.SM_PI_L_ITEM_1 IT ON DA.ITEM_ID = IT.ITEM_ID
	LEFT OUTER JOIN SC_PRODWS.SM_PI_L_BRAND BR ON IT.BRAND_ID = BR.BRAND_ID 
	LEFT OUTER JOIN SC_PRODWS.SM_PI_L_FREQUENCY FR ON IT.FREQUENCY_ID = FR.FREQUENCY_ID 
	LEFT OUTER JOIN SC_PRODWS.SM_PI_L_MEASURE_UNIT MU ON IT.MEASURE_UNIT_ID = MU.MEASURE_UNIT_ID 
	LEFT OUTER JOIN SC_PRODWS.SM_PI_L_PROVIDER PR ON DA.PROVIDER_ID = PR.PROVIDER_ID 
	LEFT OUTER JOIN SC_PRODWS.SM_PI_L_REGION RE ON DA.REGION_ID = RE.REGION_ID 
	LEFT OUTER JOIN SC_PRODWS.SM_PI_L_SOURCE SO ON DA.SOURCE_ID = SO.SOURCE_ID 
	WHERE DA.REFERENCE_DATE = TO_DATE('16/2/2026', 'dd/MM/yyyy') AND DA.ITEM_ID IS NOT NULL AND DA.REFERENCE_DATE IS NOT NULL 
) DA
LEFT OUTER JOIN SC_PRODWS.SM_PI_L_COUNTRY CO ON DA.COUNTRY_ID = CO.COUNTRY_ID;


DROP VIEW SC_PRODWS.VW_STV_STAT_VALUE_LK;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_STV_STAT_VALUE_LK
(LOOKUP_NAME, LOOKUP_ID, LOOKUP_CODE, LOOKUP_DESC_EN, LOOKUP_DESC_AR, 
 LOOKUP_TYPE)
BEQUEATH DEFINER
AS 
SELECT SYNONYM_NAME     LOOKUP_NAME,
           ID               LOOKUP_ID,
           CODE             LOOKUP_CODE,
           DESC_EN          LOOKUP_DESC_EN,
           DESC_AR          LOOKUP_DESC_AR,
           LK_TYPE          LOOKUP_TYPE
      FROM (SELECT 'META_RS01_LK_BF_RELATION_RETIREE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                   LK_TYPE
              FROM META_RS01_LK_BF_RELATION_RETIREE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_BIRTH_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                            LK_TYPE
              FROM META_RS01_LK_BIRTH_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_BIRTH_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                          LK_TYPE
              FROM META_RS01_LK_BIRTH_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_BLOOD_CATEGORY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_BLOOD_CATEGORY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_BUILDING_CATEGORY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                 LK_TYPE
              FROM META_RS01_LK_BUILDING_CATEGORY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_BUILDING_CONDITION_STATUS'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_BUILDING_CONDITION_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_BUILDING_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                             LK_TYPE
              FROM META_RS01_LK_BUILDING_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_BUILDING_USE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                            LK_TYPE
              FROM META_RS01_LK_BUILDING_USE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CAUSE_RETIREMENT'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                LK_TYPE
              FROM META_RS01_LK_CAUSE_RETIREMENT
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CENTRAL_PRODUCT_CLASSIFICATION'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_CENTRAL_PRODUCT_CLASSIFICATION
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CEPA'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                    LK_TYPE
              FROM META_RS01_LK_CEPA
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CICES'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                     LK_TYPE
              FROM META_RS01_LK_CICES
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CITIZENSHIP_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                  LK_TYPE
              FROM META_RS01_LK_CITIZENSHIP_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_COFOG'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                     LK_TYPE
              FROM META_RS01_LK_COFOG
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_COICOP'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                      LK_TYPE
              FROM META_RS01_LK_COICOP
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_COMMUNITY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                         LK_TYPE
              FROM META_RS01_LK_COMMUNITY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CONSTRUCTION_MATERIAL'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                     LK_TYPE
              FROM META_RS01_LK_CONSTRUCTION_MATERIAL
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CONTRACT_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                             LK_TYPE
              FROM META_RS01_LK_CONTRACT_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_COST_ENV_PROTECTION_ACTIVITIY'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_COST_ENV_PROTECTION_ACTIVITIY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_COUNTRY_GROUP'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                             LK_TYPE
              FROM META_RS01_LK_COUNTRY_GROUP
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CREMA_2008'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                          LK_TYPE
              FROM META_RS01_LK_CREMA_2008
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CURRICULUM_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                               LK_TYPE
              FROM META_RS01_LK_CURRICULUM_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_CUSTODIAN_ENTITY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                LK_TYPE
              FROM META_RS01_LK_CUSTODIAN_ENTITY
             WHERE INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_DEATH_CAUSE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_DEATH_CAUSE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_DISABILITY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                          LK_TYPE
              FROM META_RS01_LK_DISABILITY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_DISEASE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                       LK_TYPE
              FROM META_RS01_LK_DISEASE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_DISTRICT'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                        LK_TYPE
              FROM META_RS01_LK_DISTRICT
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_DRINKING_WATER_SOURCE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                     LK_TYPE
              FROM META_RS01_LK_DRINKING_WATER_SOURCE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_DWELING_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                            LK_TYPE
              FROM META_RS01_LK_DWELING_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ECONOMIC_ACTIVITY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                 LK_TYPE
              FROM META_RS01_LK_ECONOMIC_ACTIVITY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_EDUCATION_LEVEL'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                               LK_TYPE
              FROM META_RS01_LK_EDUCATION_LEVEL
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_EDUCATION_SPECIALIZATION'    SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_EDUCATION_SPECIALIZATION
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_EDU_ENROLLEMENT_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                      LK_TYPE
              FROM META_RS01_LK_EDU_ENROLLEMENT_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_EDU_ENROLLMENT_LEVEL'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                    LK_TYPE
              FROM META_RS01_LK_EDU_ENROLLMENT_LEVEL
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ELECTRICITY_SOURCE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                  LK_TYPE
              FROM META_RS01_LK_ELECTRICITY_SOURCE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ELECTRICITY_USAGE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                 LK_TYPE
              FROM META_RS01_LK_ELECTRICITY_USAGE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_EMIRATE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                       LK_TYPE
              FROM META_RS01_LK_EMIRATE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_EMPLOYER_SECTOR'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                               LK_TYPE
              FROM META_RS01_LK_EMPLOYER_SECTOR
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_VEHICLE_COLOR'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                             LK_TYPE
              FROM META_RS01_LK_VEHICLE_COLOR
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_VEHICLE_PLATE_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                  LK_TYPE
              FROM META_RS01_LK_VEHICLE_PLATE_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_VEHICLE_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                            LK_TYPE
              FROM META_RS01_LK_VEHICLE_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_VISA_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                         LK_TYPE
              FROM META_RS01_LK_VISA_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_WASTE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                     LK_TYPE
              FROM META_RS01_LK_WASTE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_WASTE_WATER_DISPOSAL'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                    LK_TYPE
              FROM META_RS01_LK_WASTE_WATER_DISPOSAL
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_WASTE_WATER_TREATMENT'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                     LK_TYPE
              FROM META_RS01_LK_WASTE_WATER_TREATMENT
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_WATER_USAGE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_WATER_USAGE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_WE_TARIFF'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                         LK_TYPE
              FROM META_RS01_LK_WE_TARIFF
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_WORKFORCE_RELATIONSHIP'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                      LK_TYPE
              FROM META_RS01_LK_WORKFORCE_RELATIONSHIP
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_WORK_STYLE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                          LK_TYPE
              FROM META_RS01_LK_WORK_STYLE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LAND_ALLOCATION_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                      LK_TYPE
              FROM META_RS01_LK_LAND_ALLOCATION_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LAND_CONSTRUCTION_STATUS'    SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_LAND_CONSTRUCTION_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LAND_USE_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                               LK_TYPE
              FROM META_RS01_LK_LAND_USE_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LANGUAGE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                        LK_TYPE
              FROM META_RS01_LK_LANGUAGE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LCCS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                    LK_TYPE
              FROM META_RS01_LK_LCCS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LEGAL_FORM_ENTERPRICE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                     LK_TYPE
              FROM META_RS01_LK_LEGAL_FORM_ENTERPRICE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LICENSE_CATEGORY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                LK_TYPE
              FROM META_RS01_LK_LICENSE_CATEGORY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LICENSE_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_LICENSE_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LICENSE_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                            LK_TYPE
              FROM META_RS01_LK_LICENSE_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_LIQUID_WASTE_DISPOSAL_METHOD'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_LIQUID_WASTE_DISPOSAL_METHOD
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_MARITAL_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_MARITAL_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_MODE_TRANSPORT'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_MODE_TRANSPORT
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_NATIONALITY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_NATIONALITY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_NATIONAL_SERVICE_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_NATIONAL_SERVICE_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_NATURAL_INPUTS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_NATURAL_INPUTS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_NATURAL_RESOURCE_MANAGEMENT'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_NATURAL_RESOURCE_MANAGEMENT
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_NONPROFIT_ESTABLISHMENT_TYPE'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_NONPROFIT_ESTABLISHMENT_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_OCCUPATION'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                          LK_TYPE
              FROM META_RS01_LK_OCCUPATION
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_OWNERSHIP_FORM'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_OWNERSHIP_FORM
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_PORT_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                         LK_TYPE
              FROM META_RS01_LK_PORT_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_REASONS_DIVORCE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                               LK_TYPE
              FROM META_RS01_LK_REASONS_DIVORCE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_REGION'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                      LK_TYPE
              FROM META_RS01_LK_REGION
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_RELIGION'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                        LK_TYPE
              FROM META_RS01_LK_RELIGION
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_RESEARCH_DEV_FIELD'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                  LK_TYPE
              FROM META_RS01_LK_RESEARCH_DEV_FIELD
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_RESEARCH_DEV_TOA'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                LK_TYPE
              FROM META_RS01_LK_RESEARCH_DEV_TOA
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_RESIDENCY_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                LK_TYPE
              FROM META_RS01_LK_RESIDENCY_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_SCHOOL_INSTUTON_SECTOR'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                      LK_TYPE
              FROM META_RS01_LK_SCHOOL_INSTUTON_SECTOR
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_SIEC'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                    LK_TYPE
              FROM META_RS01_LK_SIEC
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_SITC'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                    LK_TYPE
              FROM META_RS01_LK_SITC
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_SOLID_WASTE_DISPOSAL_METHOD'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_SOLID_WASTE_DISPOSAL_METHOD
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_SOURCE_ENERGY_FUEL'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                  LK_TYPE
              FROM META_RS01_LK_SOURCE_ENERGY_FUEL
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_STATISTICAL_ENTERPRISE_SIZE'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_STATISTICAL_ENTERPRISE_SIZE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_STATISTICAL_UNIT'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                LK_TYPE
              FROM META_RS01_LK_STATISTICAL_UNIT
             WHERE INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_STAY_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_STAY_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_TENURE_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_TENURE_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_UNIT_OCCUPANCY_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                     LK_TYPE
              FROM META_RS01_LK_UNIT_OCCUPANCY_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_UNIT_OWNER_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                               LK_TYPE
              FROM META_RS01_LK_UNIT_OWNER_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_UNIT_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                         LK_TYPE
              FROM META_RS01_LK_UNIT_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_UNIT_USE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                        LK_TYPE
              FROM META_RS01_LK_UNIT_USE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_UNIT_WATER_SOURCE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                 LK_TYPE
              FROM META_RS01_LK_UNIT_WATER_SOURCE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ADMIN_ENTERPRISE_SIZE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                     LK_TYPE
              FROM META_RS01_LK_ADMIN_ENTERPRISE_SIZE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_AGE_LIFE_CYCLE_CATEGORY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_AGE_LIFE_CYCLE_CATEGORY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_EMPLOYMENT_STATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                 LK_TYPE
              FROM META_RS01_LK_EMPLOYMENT_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ENTERPRICE_ACTIVITY_STATUS'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_ENTERPRICE_ACTIVITY_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ENVIRONMENTAL_ASSETS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                    LK_TYPE
              FROM META_RS01_LK_ENVIRONMENTAL_ASSETS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ENVIRONMENT_LAND_USE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                    LK_TYPE
              FROM META_RS01_LK_ENVIRONMENT_LAND_USE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ENV_ACTIVITIES'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_ENV_ACTIVITIES
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ESTABLISHMENT_ACTIVITY_STATUS'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_ESTABLISHMENT_ACTIVITY_STATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ESTABLISHMENT_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                  LK_TYPE
              FROM META_RS01_LK_ESTABLISHMENT_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_FAMILY_RELATIONSHIP'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                   LK_TYPE
              FROM META_RS01_LK_FAMILY_RELATIONSHIP
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_FAMILY_SIZE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_FAMILY_SIZE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_FAMILY_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_FAMILY_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_GAS_SOURCE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                          LK_TYPE
              FROM META_RS01_LK_GAS_SOURCE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_GAS_USAGE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                         LK_TYPE
              FROM META_RS01_LK_GAS_USAGE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_GENDER'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                      LK_TYPE
              FROM META_RS01_LK_GENDER
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_GUARANTOR_RELATION'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                  LK_TYPE
              FROM META_RS01_LK_GUARANTOR_RELATION
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_GUARANTOR_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_GUARANTOR_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HEALTH_ESTABMNT_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                    LK_TYPE
              FROM META_RS01_LK_HEALTH_ESTABMNT_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HEALTH_INSURANCE_SOURCE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_HEALTH_INSURANCE_SOURCE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HEALTH_SAFETY_DWELLING'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                      LK_TYPE
              FROM META_RS01_LK_HEALTH_SAFETY_DWELLING
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HEALTH_SAFETY_POLLUTANT'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_HEALTH_SAFETY_POLLUTANT
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HEDUCATION_INSTUTON_SECTOR'
                       SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'
                       LK_TYPE
              FROM META_RS01_LK_HEDUCATION_INSTUTON_SECTOR
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HEDUCATION_INSTUTON_TYPE'    SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_HEDUCATION_INSTUTON_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HH_WASTE_DISPOSAL_METHOD'    SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                       LK_TYPE
              FROM META_RS01_LK_HH_WASTE_DISPOSAL_METHOD
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HOUSEHOLD_NATIONALITY'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                     LK_TYPE
              FROM META_RS01_LK_HOUSEHOLD_NATIONALITY
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HOUSEHOLD_RELATIONSHIP'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                      LK_TYPE
              FROM META_RS01_LK_HOUSEHOLD_RELATIONSHIP
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HOUSEHOLD_SIZE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_HOUSEHOLD_SIZE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HOUSEHOLD_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                              LK_TYPE
              FROM META_RS01_LK_HOUSEHOLD_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_HS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                  LK_TYPE
              FROM META_RS01_LK_HS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ICATUS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                      LK_TYPE
              FROM META_RS01_LK_ICATUS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ICCS'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                    LK_TYPE
              FROM META_RS01_LK_ICCS
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_ICVAC'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                     LK_TYPE
              FROM META_RS01_LK_ICVAC
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_INJURY_DEATH_MECHANISM'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                      LK_TYPE
              FROM META_RS01_LK_INJURY_DEATH_MECHANISM
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_INJURY_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                           LK_TYPE
              FROM META_RS01_LK_INJURY_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_INSTITUTIONAL_SECTOR'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                                    LK_TYPE
              FROM META_RS01_LK_INSTITUTIONAL_SECTOR
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT 'META_RS01_LK_INVESTOR_TYPE'     SYNONYM_NAME,
                   ID,
                   CODE,
                   DESC_EN,
                   DESC_AR,
                   'ADRD'                             LK_TYPE
              FROM META_RS01_LK_INVESTOR_TYPE
             WHERE CURRENT_INDICATOR = 1 AND INACTIVE_FLAG = 0
            UNION ALL
            SELECT LOOKUP_NAME,
                   LOOKUP_ID,
                   LOOKUP_CODE,
                   LOOKUP_DESC_EN,
                   LOOKUP_DESC_AR,
                   'EXCEPTION'     LK_TYPE
              FROM SCDWHPRD_STV_STAT_VALUE_LK
             WHERE IS_ACTIVE = 1);


DROP VIEW SC_PRODWS.VW_SVM_SV_LK_RESPONSIBLE;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SVM_SV_LK_RESPONSIBLE
(RESPONSIBLE_ID, RESPONSIBLE_CODE, RESPONSIBLE_AR, RESPONSIBLE_EN, RESPONSIBLE_EMAIL, 
 LEVEL_ID, PARENT_ID, INSERT_DATE, INSERT_BY, UPDATE_DATE, 
 UPDATE_BY, IS_ACTIVE, SOURCE_TYPE, PROD_SV)
BEQUEATH DEFINER
AS 
SELECT RESPONSIBLE_ID,
           RESPONSIBLE_CODE,
           RESPONSIBLE_AR,
           RESPONSIBLE_EN,
           RESPONSIBLE_EMAIL,
           LEVEL_ID,
           PARENT_ID,
           INSERT_DATE,
           INSERT_BY,
           UPDATE_DATE,
           UPDATE_BY,
           IS_ACTIVE,
           'APEX'     SOURCE_TYPE,
           IS_PROD_SV     PROD_SV
      FROM APEX_SV_LK_RESPONSIBLE
     WHERE IS_ACTIVE = 1
    UNION ALL
    SELECT RESPONSIBLE_ID,
           RESPONSIBLE_CODE,
           RESPONSIBLE_AR,
           RESPONSIBLE_EN,
           RESPONSIBLE_EMAIL,
           LEVEL_ID,
           PARENT_ID,
           INSERT_DATE,
           INSERT_BY,
           UPDATE_DATE,
           UPDATE_BY,
           IS_ACTIVE,
           'SCAD_IT'     SOURCE_TYPE,
           IS_PROD_SV     PROD_SV
      FROM SVM_SV_LK_RESPONSIBLE_IT
     WHERE NOT EXISTS
               (SELECT 1
                  FROM APEX_SV_LK_RESPONSIBLE
                 WHERE     RESPONSIBLE_ID =
                           SVM_SV_LK_RESPONSIBLE_IT.RESPONSIBLE_ID
                       AND IS_ACTIVE = 1);


DROP VIEW SC_PRODWS.VW_SVM_SV_R_PRIORITY;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_SVM_SV_R_PRIORITY
(SV_PRIORITY_ID, STAT_VALUE_ID, ENTITY_ID, INSERT_DATE, INSERT_BY, 
 UPDATE_DATE, UPDATE_BY)
BEQUEATH DEFINER
AS 
SELECT "SV_PRIORITY_ID","STAT_VALUE_ID","ENTITY_ID","INSERT_DATE","INSERT_BY","UPDATE_DATE","UPDATE_BY" FROM SVM_SV_R_PRIORITY;


DROP VIEW SC_PRODWS.VW_TICKET_BY_CONF;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.VW_TICKET_BY_CONF
(TICKET_DATE, STATUS_EN, IS_DONE, CONFIDENCE_STR, TICKET_COUNT)
BEQUEATH DEFINER
AS 
SELECT TICKET_DATE,  STATUS_EN, IS_DONE, CONFIDENCE_STR,
COUNT(*) TICKET_COUNT FROM 
(
    SELECT PR.IS_DONE, PR.WORKFLOW_ID, PR.WORKFLOW_PROCESS_CODE, PR.WORKFLOW_PROCESS_ID, PR.WORKFLOW_STATUS, PR.WORKFLOW_TRANSACTION_VALUE, 
    PR.CURRENT_STEP_ID, PR.CURRENT_USER_ID, WS.STATUS_EN, ST.STEP_NAME_EN, PR.PRIORITY, EXTRACT(YEAR FROM PR.INSERT_DATE) || '-' || LPAD(EXTRACT(MONTH FROM PR.INSERT_DATE),2,0) TICKET_DATE,
    CASE 
        WHEN PRIORITY = 1 THEN 'Low'
        WHEN PRIORITY = 2 THEN 'Medium'
        WHEN PRIORITY = 3 THEN 'High'
    END CONFIDENCE_STR
    FROM WF_T_PROCESSES PR 
    INNER JOIN WF_T_SERVICE_WORKFLOW SW ON PR.WORKFLOW_ID = SW.WORKFLOW_ID
    LEFT OUTER JOIN WF_L_STATUS WS ON PR.WORKFLOW_STATUS = WS.STATUS_ID
    LEFT OUTER JOIN WF_T_SERVICE_WORKFLOW_STEPS ST ON PR.CURRENT_STEP_ID = ST.STEP_ID
    WHERE SW.SERVICE_ID = 1
)
GROUP BY STATUS_EN, IS_DONE, PRIORITY, TICKET_DATE, CONFIDENCE_STR
ORDER BY TICKET_DATE, IS_DONE, STATUS_EN, PRIORITY;


DROP VIEW SC_PRODWS.V_REFDATE_PERFORMANCE;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_REFDATE_PERFORMANCE
(TABLE_NAME, RULE_TYPE, EXECUTION_COUNT, AVG_SECONDS, MAX_SECONDS, 
 FAILURE_COUNT)
BEQUEATH DEFINER
AS 
SELECT 
  TABLE_NAME,
  RULE_TYPE,
  COUNT(*) AS EXECUTION_COUNT,
  AVG(EXTRACT(SECOND FROM PROCESSING_TIME)) AS AVG_SECONDS,
  MAX(EXTRACT(SECOND FROM PROCESSING_TIME)) AS MAX_SECONDS,
  SUM(CASE WHEN STATUS = 'FAILED' THEN 1 ELSE 0 END) AS FAILURE_COUNT
FROM REFERENCE_DATE_LOG
GROUP BY TABLE_NAME, RULE_TYPE;


DROP VIEW SC_PRODWS.V_SEC_T_AUDITLOGS_OPEN_PAGE;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_SEC_T_AUDITLOGS_OPEN_PAGE
(AUDITLOGS_ID, ACTION_DATE, ACTION_TYPE, USER_NAME, PAGE_ID, 
 PAGE_NAME, SESSION_ID)
BEQUEATH DEFINER
AS 
SELECT AUDITLOGS_ID,
           ACTION_DATE,
           ACTION_TYPE,
           USER_NAME,
           PAGE_ID,
           TRIM (
                    TRIM (
                        LEADING '-' FROM
                            TRIM (
                                NVL (
                                    (SELECT    (SELECT    (SELECT    (SELECT DESC_EN
                                                                        FROM SEC_T_NAV_MENU
                                                                       WHERE NAV_MENU_ID =
                                                                             DA3.PARENT_ID)
                                                                  || ' - '
                                                                  || DESC_EN
                                                             FROM SEC_T_NAV_MENU
                                                                  DA3
                                                            WHERE NAV_MENU_ID =
                                                                  DA2.PARENT_ID)
                                                       || ' - '
                                                       || DESC_EN
                                                  FROM SEC_T_NAV_MENU DA2
                                                 WHERE NAV_MENU_ID =
                                                       DA.PARENT_ID)
                                            || ' - '
                                            || DECODE (
                                                   APEX_UTIL.GET_SESSION_LANG,
                                                   'ar-ae', DESC_AR,
                                                   DESC_EN)
                                       FROM SEC_T_NAV_MENU DA
                                      WHERE     (APEX_PAGE_ID1 = PAGE_ID)
                                            AND ROWNUM = 1),
                                    (SELECT    (SELECT DESC_EN
                                                  FROM SEC_T_NAV_MENU
                                                 WHERE NAV_MENU_ID =
                                                       DA.PARENT_ID)
                                            || ' - '
                                            || DECODE (
                                                   APEX_UTIL.GET_SESSION_LANG,
                                                   'ar-ae',    'تفاصيل '
                                                            || DESC_AR,
                                                   'Detail ' || DESC_EN)
                                       FROM SEC_T_NAV_MENU DA
                                      WHERE     (APEX_PAGE_ID2 = PAGE_ID)
                                            AND ROWNUM = 1)))))    PAGE_NAME,
           /*NVL (
               (SELECT    (SELECT DESC_EN
                             FROM SEC_T_NAV_MENU
                            WHERE NAV_MENU_ID = DA.PARENT_ID)
                       || ' - '
                       || DECODE (APEX_UTIL.GET_SESSION_LANG,
                                  'ar-ae', DESC_AR,
                                  DESC_EN)
                  FROM SEC_T_NAV_MENU DA
                 WHERE (APEX_PAGE_ID1 = PAGE_ID) AND ROWNUM = 1),
               (SELECT    (SELECT DESC_EN
                             FROM SEC_T_NAV_MENU
                            WHERE NAV_MENU_ID = DA.PARENT_ID)
                       || ' - '
                       || DECODE (APEX_UTIL.GET_SESSION_LANG,
                                  'ar-ae', 'تفاصيل ' || DESC_AR,
                                  'Detail ' || DESC_EN)
                  FROM SEC_T_NAV_MENU DA
                 WHERE (APEX_PAGE_ID2 = PAGE_ID) AND ROWNUM = 1))
               PAGE_NAME,*/
           SESSION_ID
      FROM SEC_T_AUDITLOGS
     WHERE     ACTION_TYPE = 'OPEN_PAGE'
           AND PAGE_ID IN (SELECT APEX_PAGE_ID1
                             FROM SEC_T_NAV_MENU
                            WHERE IS_ACTIVE = 1)
           AND PAGE_ID NOT IN (    SELECT APEX_PAGE_ID1
                                     FROM SEC_T_NAV_MENU
                               START WITH PARENT_ID = 11
                               CONNECT BY PRIOR NAV_MENU_ID = PARENT_ID);


DROP VIEW SC_PRODWS.V_SEC_T_AUDITLOGS_SIGNIN;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_SEC_T_AUDITLOGS_SIGNIN
(AUDITLOGS_ID, ACTION_DATE, ACTION_TYPE, USER_NAME, SIGN_OUT_DATE, 
 SESSION_ID)
BEQUEATH DEFINER
AS 
SELECT AUDITLOGS_ID,
           ACTION_DATE,
           ACTION_TYPE,
           USER_NAME,
           (SELECT MAX (ACTION_DATE)
              FROM SC_PRODWS.SEC_T_AUDITLOGS
             WHERE SESSION_ID = MA.SESSION_ID)    SIGN_OUT_DATE,
           SESSION_ID
      FROM SC_PRODWS.SEC_T_AUDITLOGS ma
     WHERE ACTION_TYPE = 'SIGN_IN';


DROP VIEW SC_PRODWS.V_SEC_T_AUDITLOGS_TRANSACTION;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_SEC_T_AUDITLOGS_TRANSACTION
(AUDITLOGS_ID, ACTION_DATE, ACTION_TYPE, USER_NAME, PAGE_ID, 
 PAGE_NAME, TABLE_NAME, COL_NAME, APEX_ITEM_NAME, OLD_VALUE, 
 NEW_VALUE, TRANSACTION_ID, SESSION_ID)
BEQUEATH DEFINER
AS 
SELECT AUDITLOGS_ID,
           ACTION_DATE,
           ACTION_TYPE,
           USER_NAME,
           PAGE_ID,
           NVL (
           (SELECT    (SELECT DESC_EN
                         FROM SEC_T_NAV_MENU
                        WHERE NAV_MENU_ID = DA.PARENT_ID)
                   || ' - '
                   || DECODE (APEX_UTIL.GET_SESSION_LANG,
                              'ar-ae', DESC_AR,
                              DESC_EN)
              FROM SEC_T_NAV_MENU da
             WHERE (APEX_PAGE_ID1 = PAGE_ID) AND ROWNUM = 1),
           (SELECT    (SELECT DESC_EN
                         FROM SEC_T_NAV_MENU
                        WHERE NAV_MENU_ID = DA.PARENT_ID)
                   || ' - '
                   || DECODE (APEX_UTIL.GET_SESSION_LANG,
                              'ar-ae', 'تفاصيل ' || DESC_AR,
                              'Detail ' || DESC_EN)
              FROM SEC_T_NAV_MENU da
             WHERE (APEX_PAGE_ID2 = PAGE_ID) AND ROWNUM = 1))    PAGE_NAME,
           TABLE_NAME,
           COL_NAME,
           APEX_ITEM_NAME,
           OLD_VALUE,
           NEW_VALUE,
           TRANSACTION_ID,
           SESSION_ID
      FROM SEC_T_AUDITLOGS
     WHERE TRANSACTION_ID IS NOT NULL;


DROP VIEW SC_PRODWS.V_SM_PI_L_COMMON;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_SM_PI_L_COMMON
(LK_COMMON_ID, LOOKUP_GROUP, LOOKUP_ID, LOOKUP_CODE, LOOKUP_NAME_EN, 
 LOOKUP_NAME_AR, PARENT_ID, IS_ACTIVE, INSERT_BY, INSERT_DATE, 
 UPDATED_BY, UPDATED_DATE, BLOB_FILE)
BEQUEATH DEFINER
AS 
SELECT ROW_NUMBER () OVER (ORDER BY LOOKUP_GROUP, LOOKUP_ID)
               LK_COMMON_ID,
           LOOKUP_GROUP,
           LOOKUP_ID,
           LOOKUP_CODE,
           LOOKUP_NAME_EN,
           LOOKUP_NAME_AR,
           PARENT_ID,
           IS_ACTIVE,
           INSERT_BY,
           INSERT_DATE,
           UPDATED_BY,
           UPDATED_DATE,
           BLOB_FILE
      FROM (SELECT 'SM_PI_L_BRAND'     LOOKUP_GROUP,
                   BRAND_ID            LOOKUP_ID,
                   NULL                LOOKUP_CODE,
                   BRAND_NAME_AR       LOOKUP_NAME_AR,
                   BRAND_NAME_EN       LOOKUP_NAME_EN,
                   NULL                PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   LOGO                BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_BRAND
            UNION ALL
            SELECT 'SM_PI_L_COUNTRY'     LOOKUP_GROUP,
                   COUNTRY_ID            LOOKUP_ID,
                   ISO3                  LOOKUP_CODE,
                   COUNTRY_NAME_AR       LOOKUP_NAME_AR,
                   COUNTRY_NAME_EN       LOOKUP_NAME_EN,
                   NULL                  PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   FLAG                  BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_COUNTRY
            UNION ALL
            SELECT 'SM_PI_L_FREQUENCY'     LOOKUP_GROUP,
                   FREQUENCY_ID            LOOKUP_ID,
                   NULL                    LOOKUP_CODE,
                   FREQUENCY_NAME_AR       LOOKUP_NAME_AR,
                   FREQUENCY_NAME_EN       LOOKUP_NAME_EN,
                   NULL                    PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)          BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_FREQUENCY
            UNION ALL
            SELECT 'SM_PI_L_HIES_CATEGORY'     LOOKUP_GROUP,
                   HIES_CATEGORY_ID            LOOKUP_ID,
                   NULL                        LOOKUP_CODE,
                   HIES_CATEGORY_NAME_AR       LOOKUP_NAME_AR,
                   HIES_CATEGORY_NAME_EN       LOOKUP_NAME_EN,
                   NULL                        PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)              BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_HIES_CATEGORY
            UNION ALL
            SELECT 'SM_PI_L_HIES_CLASS'     LOOKUP_GROUP,
                   HIES_CLASS_ID            LOOKUP_ID,
                   NULL                     LOOKUP_CODE,
                   HIES_CLASS_NAME_AR       LOOKUP_NAME_AR,
                   HIES_CLASS_NAME_EN       LOOKUP_NAME_EN,
                   HIES_CATEGORY_ID         PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)           BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_HIES_CLASS
            UNION ALL
            SELECT 'SM_PI_L_INDEX'     LOOKUP_GROUP,
                   INDEX_ID            LOOKUP_ID,
                   NULL                LOOKUP_CODE,
                   INDEX_NAME_AR       LOOKUP_NAME_AR,
                   INDEX_NAME_EN       LOOKUP_NAME_EN,
                   NULL                PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)      BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_INDEX
            UNION ALL
            SELECT 'SM_PI_L_MEASURE_UNIT'     LOOKUP_GROUP,
                   MEASURE_UNIT_ID            LOOKUP_ID,
                   NULL                       LOOKUP_CODE,
                   MEASURE_UNIT_AR            LOOKUP_NAME_AR,
                   MEASURE_UNIT_EN            LOOKUP_NAME_EN,
                   NULL                       PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)             BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_MEASURE_UNIT
            UNION ALL
            SELECT 'SM_PI_L_PROVIDER'     LOOKUP_GROUP,
                   PROVIDER_ID            LOOKUP_ID,
                   NULL                   LOOKUP_CODE,
                   PROVIDER_NAME_AR       LOOKUP_NAME_AR,
                   PROVIDER_NAME_EN       LOOKUP_NAME_EN,
                   NULL                   PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)         BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_PROVIDER
            UNION ALL
            SELECT 'SM_PI_L_REGION'     LOOKUP_GROUP,
                   REGION_ID            LOOKUP_ID,
                   NULL                 LOOKUP_CODE,
                   REGION_NAME_AR       LOOKUP_NAME_AR,
                   REGION_NAME_EN       LOOKUP_NAME_EN,
                   NULL                 PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)       BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_REGION
            UNION ALL
            SELECT 'SM_PI_L_SOURCE'     LOOKUP_GROUP,
                   SOURCE_ID            LOOKUP_ID,
                   NULL                 LOOKUP_CODE,
                   SOURCE_NAME_AR       LOOKUP_NAME_AR,
                   SOURCE_NAME_EN       LOOKUP_NAME_EN,
                   NULL                 PARENT_ID,
                   IS_ACTIVE,
                   INSERT_BY,
                   INSERT_DATE,
                   UPDATED_BY,
                   UPDATED_DATE,
                   TO_BLOB (NULL)       BLOB_FILE
              FROM SC_PRODWS.SM_PI_L_SOURCE);


DROP VIEW SC_PRODWS.V_SM_PI_L_ITEM;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_SM_PI_L_ITEM
(ITEM_ID, LEVEL_ID, LEVEL_NO, PARENT_ITEM_ID, ITEM_CODE, 
 ITEM_NAME_AR, ITEM_NAME_EN, INSERT_BY, INSERT_DATE, UPDATED_BY, 
 UPDATED_DATE, IS_ACTIVE, BRAND_ID, BRAND_NAME_EN, BRAND_NAME_AR, 
 COUNTRY_ID, COUNTRY_NAME_EN, COUNTRY_NAME_AR, IMAGE_URL, LOCAL_IMPORT, 
 PRODUCT_SERVICE, MINDEREST_SCAD, FREQUENCY_ID, FREQUENCY_NAME_EN, FREQUENCY_NAME_AR, 
 SEASONALITY, MEASURE_UNIT_ID, MEASURE_UNIT_EN, MEASURE_UNIT_AR)
BEQUEATH DEFINER
AS 
SELECT IT.ITEM_ID,
               LEVEL
                   LEVEL_ID,
               CASE WHEN LEVEL = 1 THEN 1 ELSE LENGTH (IT.ITEM_CODE) END
                   LEVEL_NO,
               IT.PARENT_ITEM_ID,
               IT.ITEM_CODE,
               IT.ITEM_NAME_AR,
               IT.ITEM_NAME_EN,
               IT.INSERT_BY,
               IT.INSERT_DATE,
               IT.UPDATED_BY,
               IT.UPDATED_DATE,
               IT.IS_ACTIVE,
               IT.BRAND_ID,
               BR.BRAND_NAME_EN,
               BR.BRAND_NAME_AR,
               IT.COUNTRY_ID,
               CT.COUNTRY_NAME_EN,
               CT.COUNTRY_NAME_AR,
               IT.IMAGE_URL,
               IT.LOCAL_IMPORT,
               IT.PRODUCT_SERVICE,
               IT.MINDEREST_SCAD,
               IT.FREQUENCY_ID,
               FR.FREQUENCY_NAME_EN,
               FR.FREQUENCY_NAME_AR,
               IT.SEASONALITY,
               IT.MEASURE_UNIT_ID,
               MU.MEASURE_UNIT_EN,
               MU.MEASURE_UNIT_AR
          FROM SM_PI_L_ITEM IT
               LEFT OUTER JOIN SM_PI_L_BRAND BR ON (IT.BRAND_ID = BR.BRAND_ID)
               LEFT OUTER JOIN SM_PI_L_COUNTRY CT
                   ON (IT.COUNTRY_ID = CT.COUNTRY_ID)
               LEFT OUTER JOIN SM_PI_L_FREQUENCY FR
                   ON (IT.FREQUENCY_ID = FR.FREQUENCY_ID)
               LEFT OUTER JOIN SM_PI_L_MEASURE_UNIT MU
                   ON (IT.MEASURE_UNIT_ID = MU.MEASURE_UNIT_ID)
    CONNECT BY PRIOR ITEM_ID = PARENT_ITEM_ID
    START WITH PARENT_ITEM_ID IS NULL;


DROP VIEW SC_PRODWS.V_SM_PI_L_ITEM_ALL_DATA;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_SM_PI_L_ITEM_ALL_DATA
(ITEM_ID, LEVEL_ID, LEVEL_NO, PARENT_ITEM_ID, ITEM_CODE, 
 ITEM_NAME_AR, ITEM_NAME_EN, INSERT_BY, INSERT_DATE, UPDATED_BY, 
 UPDATED_DATE, IS_ACTIVE, BRAND_ID, BRAND_NAME_EN, BRAND_NAME_AR, 
 COUNTRY_ID, COUNTRY_NAME_EN, COUNTRY_NAME_AR, IMAGE_URL, LOCAL_IMPORT, 
 PRODUCT_SERVICE, MINDEREST_SCAD, FREQUENCY_ID, FREQUENCY_NAME_EN, FREQUENCY_NAME_AR, 
 SEASONALITY, MEASURE_UNIT_ID, MEASURE_UNIT_EN, MEASURE_UNIT_AR, SOURCE_ID, 
 SOURCE_NAME_EN, PROVIDER_ID, PROVIDER_NAME_EN)
BEQUEATH DEFINER
AS 
SELECT IT.ITEM_ID,
               LEVEL
                   LEVEL_ID,
               CASE WHEN LEVEL = 1 THEN 1 ELSE LENGTH (IT.ITEM_CODE) END
                   LEVEL_NO,
               IT.PARENT_ITEM_ID,
               IT.ITEM_CODE,
               IT.ITEM_NAME_AR,
               IT.ITEM_NAME_EN,
               IT.INSERT_BY,
               IT.INSERT_DATE,
               IT.UPDATED_BY,
               IT.UPDATED_DATE,
               IT.IS_ACTIVE,
               IT.BRAND_ID,
               BR.BRAND_NAME_EN,
               BR.BRAND_NAME_AR,
               IT.COUNTRY_ID,
               CT.COUNTRY_NAME_EN,
               CT.COUNTRY_NAME_AR,
               IT.IMAGE_URL,
               IT.LOCAL_IMPORT,
               IT.PRODUCT_SERVICE,
               IT.MINDEREST_SCAD,
               IT.FREQUENCY_ID,
               FR.FREQUENCY_NAME_EN,
               FR.FREQUENCY_NAME_AR,
               IT.SEASONALITY,
               IT.MEASURE_UNIT_ID,
               MU.MEASURE_UNIT_EN,
               MU.MEASURE_UNIT_AR,
               ITS.SOURCE_ID,
               ITS.SOURCE_NAME_EN,
               ITP.PROVIDER_ID,
               ITP.PROVIDER_NAME_EN
          FROM SM_PI_L_ITEM IT
               LEFT OUTER JOIN SM_PI_L_BRAND BR ON (IT.BRAND_ID = BR.BRAND_ID)
               LEFT OUTER JOIN SM_PI_L_COUNTRY CT
                   ON (IT.COUNTRY_ID = CT.COUNTRY_ID)
               LEFT OUTER JOIN SM_PI_L_FREQUENCY FR
                   ON (IT.FREQUENCY_ID = FR.FREQUENCY_ID)
               LEFT OUTER JOIN SM_PI_L_MEASURE_UNIT MU
                   ON (IT.MEASURE_UNIT_ID = MU.MEASURE_UNIT_ID)
               LEFT OUTER JOIN (SELECT IMS.ITEM_ID, LS.*
                                  FROM SM_PI_B_ITEM_SOURCE IMS, SM_PI_L_SOURCE LS
                                 WHERE IMS.SOURCE_ID = LS.SOURCE_ID) ITS
                   ON (IT.ITEM_ID = ITS.ITEM_ID)
               LEFT OUTER JOIN
               (SELECT IPS.ITEM_ID, LP.*
                  FROM SM_PI_B_ITEM_PROVIDER IPS, SM_PI_L_PROVIDER LP
                 WHERE     IPS.PROVIDER_ID = LP.PROVIDER_ID
                       AND LP.PROVIDER_ID IN (275,
                                              1,
                                              35,
                                              2,
                                              5,
                                              178,
                                              111)) ITP
                   ON (IT.ITEM_ID = ITP.ITEM_ID)
    CONNECT BY PRIOR IT.ITEM_ID = IT.PARENT_ITEM_ID
    START WITH IT.PARENT_ITEM_ID IS NULL;


DROP VIEW SC_PRODWS.V_SM_PI_PROVIDER_ITEM;

CREATE OR REPLACE FORCE VIEW SC_PRODWS.V_SM_PI_PROVIDER_ITEM
(PROVIDER_ID, ITEM_ID)
BEQUEATH DEFINER
AS 
SELECT DISTINCT PROVIDER_ID, /*CASE
                                     WHEN LENGTH (ITEM_CODE) != 11 THEN IT.ITEM_ID
                                     ELSE IT.PARENT_ITEM_ID
                                 END*/
                                 IT.ITEM_ID
      FROM SM_PI_B_ITEM_PROVIDER ITP, SM_PI_L_ITEM IT
     WHERE ITP.ITEM_ID = IT.ITEM_ID AND IT.IS_ACTIVE = 1 AND ITP.IS_ACTIVE = 1;


CREATE OR REPLACE SYNONYM SC_PRODWS.SCDWHPRD_SV_T_EMPLOYEE FOR SC_PRODWS.VW_SCDWHPRD_SV_T_EMPLOYEE;


CREATE OR REPLACE SYNONYM SC_PRODWS.SVM_SV_LK_RESPONSIBLE FOR SC_PRODWS.VW_SVM_SV_LK_RESPONSIBLE;


GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.DELEGATION_REFERENCE TO MASELDEMERDASH;

GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.VW_SCDWHPRD_SV_T_EMPLOYEE TO MASELDEMERDASH;

GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.VW_SM_PI_L_ITEM TO MASELDEMERDASH;

GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET TO MASELDEMERDASH;

GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.VW_STV_STAT_VALUE_LK TO MASELDEMERDASH;

GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.VW_SVM_SV_LK_RESPONSIBLE TO MASELDEMERDASH;

GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.V_SM_PI_L_COMMON TO MASELDEMERDASH;

GRANT DELETE, INSERT, REFERENCES, SELECT, UPDATE, ON COMMIT REFRESH, QUERY REWRITE, READ, DEBUG, FLASHBACK, MERGE VIEW ON SC_PRODWS.V_SM_PI_PROVIDER_ITEM TO MASELDEMERDASH;

GRANT SELECT ON SC_PRODWS.VW_SM_PI_L_ITEM TO SC_DVSTAT_REPO;

GRANT SELECT ON SC_PRODWS.VW_SM_PI_T_PRICE_BOUNDARIES TO SC_DVSTAT_REPO;

GRANT SELECT ON SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET TO SC_DVSTAT_REPO;

GRANT SELECT ON SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED TO SC_DVSTAT_REPO;

GRANT SELECT ON SC_PRODWS.VW_SM_PI_T_PRICE_EFFECTIVE_DET_IMPUTED_1 TO SC_DVSTAT_REPO;

GRANT SELECT ON SC_PRODWS.VW_SVM_SV_LK_RESPONSIBLE TO SC_EDP;

GRANT SELECT ON SC_PRODWS.VW_OPOS_REQUESTS TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_PRODWS.VW_PUB_REQUESTS TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_PRODWS.V_SEC_T_AUDITLOGS_OPEN_PAGE TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_PRODWS.V_SEC_T_AUDITLOGS_SIGNIN TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_PRODWS.V_SEC_T_AUDITLOGS_TRANSACTION TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_PRODWS.VW_PERFORMANCE_TICKET TO SRVCACCT_APEX;



DROP VIEW SC_EDP.DQ_RESULT_VALIDATION;

CREATE OR REPLACE FORCE VIEW SC_EDP.DQ_RESULT_VALIDATION
(DIMENSION_ID, DIMENSION_EN, DIM_VALUE)
BEQUEATH DEFINER
AS 
SELECT DIMENSION_ID, DIMENSION_EN, AVG((IND_TBL_VALUE * DIM_WEIGHT))/100 DIM_VALUE FROM 
(
    -- Table level results 
    SELECT TABLE_ID, DIMENSION_ID, DIMENSION_EN, TABLE_NAME_EN, TECH_TABLE_NAME, YEAR, QUARTER, AVG(RUNID_TBL_VALUE)/100 IND_TBL_VALUE, DIM_WEIGHT FROM
    (
        -- RUN_ID level results 
        SELECT TABLE_ID, RUN_ID, DIMENSION_ID, DIMENSION_EN, TABLE_NAME_EN, TECH_TABLE_NAME, YEAR, QUARTER, SUM(IND_VALUE*IND_WEIGHT) RUNID_TBL_VALUE, DIM_WEIGHT FROM
        (
            SELECT 
            RT.TABLE_ID, RUN_ID, RH.YEAR, RH.QUARTER, DT.TABLE_NAME_EN, MTC.TABLE_NAME TECH_TABLE_NAME, 
            IT.TECH_TABLE_ID, IT.ITERATION_ID, 
            IND.DIMENSION_ID, DIM.DIMENSION_EN, 
            RES.INDICATOR_ID, IND.INDICATOR_EN, DIM.WEIGHT DIM_WEIGHT,
            --CALCULATED_PERCENTAGE IND_CALCULATED_PERCENTAGE, 
            DEFINED_PERCENTAGE IND_WEIGHT, 
            --((CALCULATED_PERCENTAGE/DEFINED_PERCENTAGE*100) * DEFINED_PERCENTAGE)/100 IND_WEIGHTED_VALUE,
            (CALCULATED_PERCENTAGE/DEFINED_PERCENTAGE*100) IND_VALUE
            FROM DQ_T_RESULT_LINE_INDICATOR_RESULT RES
            INNER JOIN DQ_LK_INDICATOR IND ON RES.INDICATOR_ID = IND.INDICATOR_ID
            INNER JOIN DQ_LK_DIMENSION DIM ON IND.DIMENSION_ID = DIM.DIMENSION_ID
            INNER JOIN DQ_T_RESULT_LINE_TABLE RT ON RES.RESULT_LINE_TABLE_ID = RT.RESULT_LINE_TABLE_ID
            INNER JOIN DQ_T_RESULT_LINE RL ON RT.RESULT_LINE_ID = RL.RESULT_LINE_ID
            INNER JOIN MD_T_TABLE DT ON RT.TABLE_ID = DT.TABLE_ID
            INNER JOIN PRD_T_PRODUCT_REG PRD ON PRD.PRODUCT_ID = DT.TABLE_ID
            INNER JOIN PRD_T_ITERATION IT ON PRD.PRODUCT_REG_ID = IT.PRODUCT_REG_ID
            INNER JOIN MD_T_TECH_TABLE MTC ON IT.TECH_TABLE_ID = MTC.TECH_TABLE_ID
            INNER JOIN DQ_T_RESULT_HEADER RH ON RL.RESULT_HEADER_ID = RH.RESULT_HEADER_ID
            --WHERE RESULT_ENTITY_ID = 93
            WHERE NVL(PRD.ACTIVE_FLAG,0) = 1 AND MTC.ACTIVE_FLAG = 1 AND IND.DIMENSION_ID = 6
            ORDER BY 1, 3
        )
        GROUP BY TABLE_ID, YEAR, QUARTER, DIMENSION_ID, DIMENSION_EN, DIM_WEIGHT, TABLE_NAME_EN, TECH_TABLE_NAME, RUN_ID
    )
    GROUP BY TABLE_ID, YEAR, QUARTER, DIMENSION_ID, DIMENSION_EN, DIM_WEIGHT, TABLE_NAME_EN, TECH_TABLE_NAME
) 
GROUP BY DIMENSION_ID, DIMENSION_EN;


DROP VIEW SC_EDP.VQ_DQ_ERROR_REPORT;

CREATE OR REPLACE FORCE VIEW SC_EDP.VQ_DQ_ERROR_REPORT
(RESULT_HEADER_ID, DESCRIPTION, YEAR, QUARTER, ENTITY_ID, 
 ENTITY_CODE, ENTITY_SHORT_NAME_EN, ENTITY_NAME_EN, RESULT_ENTITY_ID, DIMENSION_ID, 
 DIMESNION_PARENT_ID, MAIN_DIMENSION, DIMENSION_EN, TABLE_ID, TABLE_CODE, 
 TABLE_SHORT_NAME_EN, TABLE_NAME_EN, TABLE_DESC_EN, INDICATOR_ID, INDICATOR_EN, 
 INDICATOR_DESCRIPTION, VARIABLE_NAME, RULE_DESCRIPTION, CALCULATION_FORMULA_DESC, RESULT_VALU_DESC, 
 ERROR, ERRO_SQL)
BEQUEATH DEFINER
AS 
SELECT RH.RESULT_HEADER_ID,
           RH.DESCRIPTION,
           RH.YEAR,
           RH.QUARTER,
           RE.ENTITY_ID,
           EE.ENTITY_CODE,
           EE.ENTITY_SHORT_NAME_EN,
           EE.ENTITY_NAME_EN,
           RE.RESULT_ENTITY_ID,
           RL.DIMENSION_ID,
           DD.DIMESNION_PARENT_ID,
           (SELECT DIMENSION_EN
              FROM SC_EDP.DQ_LK_DIMENSION
             WHERE DIMENSION_ID = DD.DIMESNION_PARENT_ID and rownum<2)    MAIN_DIMENSION,
           DD.DIMENSION_EN,
           RT.TABLE_ID,
           TT.TABLE_CODE,
           TT.TABLE_SHORT_NAME_EN,
           TT.TABLE_NAME_EN,
           TT.TABLE_DESC_EN,
           RT.INDICATOR_ID,
           II.INDICATOR_EN,
           II.INDICATOR_DESCRIPTION,
           (SELECT NVL (VARIABLE_NAME_EN, VARIABLE_NAME_AR)
              FROM SC_EDP.PRD_T_VARIABLE
             WHERE TECH_VARIABLE_ID= RR.VARIABLE_ID and rownum<2)             VARIABLE_NAME,
             rr.RULE_DESCRIPTION,
             rr.CALCULATION_FORMULA_DESC,
               RR.RESULT_VALU_DESC    ,
           RR.RESULT_VALUE      AS ERROR,
           RR.V_SQL   AS ERRO_SQL
      FROM SC_EDP.DQ_T_RESULT_HEADER  RH
           INNER JOIN SC_EDP.DQ_T_RESULT_ENTITIES RE
               ON RH.RESULT_HEADER_ID = RE.RESULT_HEADER_ID
           INNER JOIN SC_EDP.MD_T_ENTITY EE ON RE.ENTITY_ID = EE.ENTITY_ID
           INNER JOIN SC_EDP.DQ_T_RESULT_LINE RL
               ON RE.RESULT_ENTITY_ID = RL.RESULT_ENTITY_ID
           INNER JOIN SC_EDP.DQ_LK_DIMENSION DD
               ON RL.DIMENSION_ID = DD.DIMENSION_ID
           INNER JOIN SC_EDP.DQ_T_RESULT_LINE_TABLE RT
               ON RL.RESULT_LINE_ID = RT.RESULT_LINE_ID
           INNER JOIN SC_EDP.MD_T_TABLE TT ON RT.TABLE_ID = TT.TABLE_ID
           INNER JOIN SC_EDP.DQ_T_RESULT_LINE_TABLE_VARIABLE_VALUES RR
               ON RR.RESULT_LINE_TABLE_ID = RT.RESULT_LINE_TABLE_ID
           INNER JOIN SC_EDP.DQ_LK_INDICATOR II
               ON RR.INDICATOR_ID = II.INDICATOR_ID
     WHERE     1 = 1 -- UPPER (RR.VALUE) NOT LIKE UPPER ('%Tech Variable Not Mapped%')
           AND NVL (EE.ACTIVE_FLAG, 0) = 1
           AND NVL (TT.ACTIVE_FLAG, 0) = 1
           and nvl(RR.IS_INVALID,0)=1
          /* AND NOT EXISTS (SELECT DISTINCT RESULT_LINE_TABLE_ID 
                             FROM SC_EDP.DQ_T_RESULT_LINE_INDICATOR_RESULT
                             WHERE NVL(IS_ACTIVE,0)=1
                             AND RESULT_LINE_TABLE_ID =RT.RESULT_LINE_TABLE_ID)*/
;


DROP VIEW SC_EDP.VW_DQ_DATASET_WISE_SCORE;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_DATASET_WISE_SCORE
(YEAR, QUARTER, DESCRIPTION, ENTITY, DATASET_NAME, 
 TABLE_NAME, TABLE_ID, TABLE_SCORE)
BEQUEATH DEFINER
AS 
WITH
        Indicator_Summary
        AS
            (  SELECT RESULT_LINE_TABLE_ID,
                      TABLE_ID,
                        (SUM (CALCULATED_PERCENTAGE) * 100)
                      / NULLIF (SUM (DEFINED_PERCENTAGE), 1)    AS Percentage
                      ,MIN (ON_TIME_STATUS)                      ON_TIME_STATUS
                 FROM SC_EDP.DQ_T_RESULT_LINE_INDICATOR_RESULT
                WHERE IS_ACTIVE = 1
             GROUP BY RESULT_LINE_TABLE_ID, TABLE_ID),
        base
        AS
            (SELECT D.RESULT_LINE_TABLE_ID,
                    D.RESULT_LINE_ID,
                    D.TABLE_ID,
                    MTB.table_name_en dataset_name,
                    D.DIMENSION_ID,
                    0
                        AS TABLE_SCORE,
                    ROUND (ISUM.Percentage, 4)
                        AS PERCENTAGE,
                    /* Original (un-redistributed) contribution */
                    ROUND (ISUM.Percentage * NVL (MTB.WEIGHT, 0) / 100, 4)
                        AS TABLE_WEIGHT_BASE,
                    D.CREATED_DATE,
                    D.CREATED_BY,
                    D.LAST_UPDATED_BY,
                    D.LAST_UPDATED_DATE,
                    NULL
                        AS RUN,
                    NULL
                        AS VIEW_RESULT,
                    MTC.TABLE_NAME,
                    NVL (MTB.WEIGHT, 0)
                        AS WEIGHT,
                    MTC.TECH_TABLE_ID,
                    ISUM.ON_TIME_STATUS,
                    H.YEAR,
                    H.QUARTER,
                    H.DESCRIPTION,
                    E.ENTITY_ID,
                    (select entity_short_name_en||'-'||entity_name_en from sc_edp.md_t_entity where entity_id=E.ENTITY_ID)ENtity
               FROM SC_EDP.DQ_T_RESULT_HEADER H
                        JOIN SC_EDP.DQ_T_RESULT_ENTITIES E
                            ON H.RESULT_HEADER_ID = E.RESULT_HEADER_ID
                        JOIN SC_EDP.DQ_T_RESULT_LINE L
                            ON L.RESULT_ENTITY_ID = e.RESULT_ENTITY_ID
                        JOIN SC_EDP.DQ_T_RESULT_LINE_TABLE D
                            ON L.RESULT_LINE_ID = D.RESULT_LINE_ID
               JOIN SC_EDP.DQ_T_RESULT_LINE_TABLE  D ON L.RESULT_LINE_ID=D.RESULT_LINE_ID
                    JOIN SC_EDP.MD_T_TABLE MTB ON MTB.TABLE_ID = D.TABLE_ID
                    LEFT JOIN SC_EDP.PRD_T_PRODUCT_REG PRD ON D.TABLE_ID = PRD.PRODUCT_ID
                    LEFT JOIN SC_EDP.PRD_T_ITERATION IT ON PRD.PRODUCT_REG_ID = IT.PRODUCT_REG_ID
                    LEFT JOIN SC_EDP.MD_T_TECH_TABLE MTC ON MTC.TECH_TABLE_ID = IT.TECH_TABLE_ID
                    LEFT JOIN Indicator_Summary ISUM  ON     ISUM.RESULT_LINE_TABLE_ID = D.RESULT_LINE_TABLE_ID
                           AND ISUM.TABLE_ID = D.TABLE_ID
              WHERE    1=1-- PRD.ACTIVE_FLAG = 1
                    --AND IT.IS_ACTIVE = 1
                    AND PRD.PRODUCT_TYPE_ID = 94 --AND MTB.ENTITY_ID = 10 AND DIMENSION_ID = 6
                                                ),
        scoped
        AS
            (SELECT b.*,
                    /* Sum of RAW WEIGHT over rows where TABLE_WEIGHT_BASE is NOT NULL */
                    SUM (
                        CASE
                            WHEN b.TABLE_WEIGHT_BASE IS NOT NULL
                            THEN
                                b.WEIGHT
                            ELSE
                                0
                        END)
                        OVER (PARTITION BY b.RESULT_LINE_ID, b.dimension_id)
                        AS SUM_WEIGHT_NON_NULL,
                    /* Total RAW WEIGHT in the scope */
                    SUM (b.WEIGHT)
                        OVER (PARTITION BY b.RESULT_LINE_ID, b.dimension_id)
                        AS SUM_WEIGHT_TOTAL
               FROM base b)
    SELECT  YEAR,
            QUARTER,
           DESCRIPTION,
            ENtity,
           dataset_name,
           TABLE_NAME,TABLE_ID,
           NVL(round(AVG(PERCENTAGE),4),100)TABLE_SCORE
    FROM scoped --where  quarter=4 and description like 'Q4 2025 Final' and table_id=1093
    group by  YEAR,
            QUARTER,
            DESCRIPTION,
            ENtity,
            dataset_name,
            TABLE_NAME,TABLE_ID;


DROP VIEW SC_EDP.VW_DQ_DIMENION_PERCENTAGE;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_DIMENION_PERCENTAGE
(RESULT_HEADER_ID, RESULT_LINE_ID, RESULT_ENTITY_ID, DIMESNION_PARENT_ID, DIMESNION_PARENT_WEIGHT, 
 DIMENSION_ID, DISPLAY_NAME, ACTIVE_FLAG, CREATED_DATE, CREATED_BY, 
 UPDATED_DATE, UPDATED_BY, INDICATOR_ID, PERCENTAGE_V, WEIGHT_V, 
 SUM_TABLE_WEIGHT, PERCENTAGE_V_DIST, WEIGHT_V_DIST, DIMENSION_PERCENTAGE, NA_FLAG, 
 DD_USED)
BEQUEATH DEFINER
AS 
WITH
        AVGFROMVIEW
        AS
            (  SELECT RESULT_LINE_ID,
                      ROUND (AVG (PERCENTAGE), 4)       AS AVG_TABLE_PER,
                      ROUND (SUM (TABLE_WEIGHT), 4)     AS SUM_TABLE_WEIGHT
                 FROM (SELECT DISTINCT RESULT_LINE_TABLE_ID,
                                       RESULT_LINE_ID,
                                       PERCENTAGE,
                                       TABLE_WEIGHT
                         FROM VW_DQ_TABLE_CALCULATION)
             GROUP BY RESULT_LINE_ID),
        DIMENSIONHIERARCHY
        AS
            (    SELECT DIMENSION_ID,
                        DIMENSION_EN     AS DISPLAY_NAME,
                        DIMESNION_PARENT_ID,
                        (SELECT WEIGHT FROM SC_EDP.DQ_LK_DIMENSION WHERE DIMENSION_ID = CH.DIMESNION_PARENT_ID) DIMESNION_PARENT_WEIGHT 
                   FROM SC_EDP.DQ_LK_DIMENSION CH
             CONNECT BY PRIOR DIMENSION_ID = DIMESNION_PARENT_ID
             START WITH DIMESNION_PARENT_ID IS NULL),
        -- CTE to calculate dd_value from excluded rows (only NA_FLAG = 1 and parent_id = 4)
        DDVALUECALC
        AS
            (  SELECT RESULT_ENTITY_ID,
                      RL.RESULT_HEADER_ID,
                        SUM (RL.DIMENSION_PERCENTAGE)
                      / (6 - COUNT (RL.DIMENSION_ID))    AS DD_VALUE
                 FROM SC_EDP.DQ_T_RESULT_LINE RL
                      JOIN DIMENSIONHIERARCHY D
                          ON RL.DIMENSION_ID = D.DIMENSION_ID
                WHERE D.DIMESNION_PARENT_ID = 4 AND NVL (RL.NA_FLAG, 0) = 1
             GROUP BY RESULT_ENTITY_ID, RL.RESULT_HEADER_ID)
    -- Final Query
    SELECT RL.RESULT_HEADER_ID,
           RL.RESULT_LINE_ID,
           RL.RESULT_ENTITY_ID,
           D.DIMESNION_PARENT_ID,
           D.DIMESNION_PARENT_WEIGHT,
           RL.DIMENSION_ID,
           D.DISPLAY_NAME,
           RL.ACTIVE_FLAG,
           RL.CREATED_DATE,
           RL.CREATED_BY,
           RL.UPDATED_DATE,
           RL.UPDATED_BY,
           RL.INDICATOR_ID,
           -- Use dd_value only for non-NA_FLAG rows
           ROUND ((AFV.AVG_TABLE_PER / 100) * (RL.DIMENSION_PERCENTAGE), 2)
               AS PERCENTAGE_V,
           ROUND ((AFV.SUM_TABLE_WEIGHT / 100) * (RL.DIMENSION_PERCENTAGE),
                  2)
               AS WEIGHT_V,
           AFV.SUM_TABLE_WEIGHT,
           ------applying distribution---
           ROUND (
                 (AFV.AVG_TABLE_PER / 100)
               * (  RL.DIMENSION_PERCENTAGE
                  + CASE
                        WHEN     D.DIMESNION_PARENT_ID = 4
                             AND NVL (RL.NA_FLAG, 0) = 0
                        THEN
                            NVL (DD.DD_VALUE, 0)
                        ELSE
                            0
                    END),
               2)
               AS PERCENTAGE_V_DIST,
           ROUND (
                 (AFV.SUM_TABLE_WEIGHT / 100)
               * (  RL.DIMENSION_PERCENTAGE
                  + CASE
                        WHEN     D.DIMESNION_PARENT_ID = 4
                             AND NVL (RL.NA_FLAG, 0) = 0
                        THEN
                            NVL (DD.DD_VALUE, 0)
                        ELSE
                            0
                    END),
               2)
               AS WEIGHT_V_DIST,
           RL.DIMENSION_PERCENTAGE,
           NVL (RL.NA_FLAG, 0)
               AS NA_FLAG,
           CASE
               WHEN D.DIMESNION_PARENT_ID = 4 AND NVL (RL.NA_FLAG, 0) = 0
               THEN
                   NVL (DD.DD_VALUE, 0)
               ELSE
                   NULL
           END
               AS DD_USED
      FROM SC_EDP.DQ_T_RESULT_LINE  RL
           JOIN DIMENSIONHIERARCHY D ON RL.DIMENSION_ID = D.DIMENSION_ID
           LEFT JOIN AVGFROMVIEW AFV
               ON RL.RESULT_LINE_ID = AFV.RESULT_LINE_ID
           LEFT JOIN DDVALUECALC DD
               ON RL.RESULT_ENTITY_ID = DD.RESULT_ENTITY_ID
--WHERE RL.RESULT_HEADER_ID = 22 AND RL.RESULT_ENTITY_ID = 217
;


DROP VIEW SC_EDP.VW_DQ_DIMENSION_RESULT_SMI;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_DIMENSION_RESULT_SMI
(RESULT_ENTITY_ID, RESULT_HEADER_ID, YEAR, QUARTER, VERSION_DES, 
 ENTITY_ID, ENTITY_SHORT_NAME_EN, ENTITY_NAME_EN, ENTITY_NAME_AR, DIMENSION_ID, 
 DISPLAY_NAME, DIMENSION_PERCENTAGE, DIMENSION_CLCULATED_VALUE, NA_FLAG)
BEQUEATH DEFINER
AS 
WITH
        DATA_QUALITY_BASE
        AS
            (SELECT ED.RESULT_ENTITY_ID,
                    ED.RESULT_HEADER_ID,
                    HD.YEAR,
                    HD.QUARTER,
                    (CASE WHEN HD.VERSION_NUMBER=0 THEN 'Initial Result' when HD.VERSION_NUMBER=1 then 'Final Result' else null end)VERSION_DES,
                    ED.ENTITY_ID,
                    E.ENTITY_SHORT_NAME_EN,
                    E.ENTITY_SHORT_NAME_AR,
                    E.ENTITY_NAME_EN,
                    E.ENTITY_NAME_AR,
                    ED.IS_ACTIVE,
                    ED.OVERALL_SUMMARY,
                    EMAIL_SENT
               FROM SC_EDP.DQ_T_RESULT_HEADER HD JOIN SC_EDP.DQ_T_RESULT_ENTITIES  ED ON HD.RESULT_HEADER_ID=ED.RESULT_HEADER_ID
                    JOIN SC_EDP.MD_T_ENTITY E ON ED.ENTITY_ID = E.ENTITY_ID),
        DIM_DATA
        AS
            (  SELECT RESULT_ENTITY_ID,
                      RESULT_HEADER_ID,
                      DIMENSION_ID,
                      DISPLAY_NAME,
                      ROUND (SUM (PERCENTAGE_V), 2)    AS DIM_VALUE,
                      DIMENSION_PERCENTAGE ,
                      NA_FLAG
                 FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
                WHERE 1=1
             GROUP BY RESULT_ENTITY_ID,
                      RESULT_HEADER_ID,
                      DIMENSION_PERCENTAGE,
                      DIMENSION_ID,
                      DISPLAY_NAME,
                      NA_FLAG)
    SELECT DQB.RESULT_ENTITY_ID,
           DQB.RESULT_HEADER_ID,
           DQB.YEAR,
           DQB.QUARTER,
           DQB.VERSION_DES,
           DQB.ENTITY_ID,
           DQB.ENTITY_SHORT_NAME_EN,
           DQB.ENTITY_NAME_EN,
           DQB.ENTITY_NAME_AR,
           -----NORMAL PERCENTAGE----
           cv.DIMENSION_ID,
           cv.DISPLAY_NAME,
           cv.DIMENSION_PERCENTAGE,
           CV.DIM_VALUE DIMENSION_CLCULATED_VALUE,
           cv.NA_FLAG
      FROM DATA_QUALITY_BASE  DQB
            JOIN DIM_DATA CV
               ON     CV.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
                  AND CV.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID        
--where DQB.ENTITY_SHORT_NAME_EN like '%DOH%' and DQB.RESULT_HEADER_ID=22
;


DROP VIEW SC_EDP.VW_DQ_DIMENSION_WISE_DTL;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_DIMENSION_WISE_DTL
(RESULT_HEADER_ID, RESULT_ENTITY_ID, RESULT_LINE_ID, DIMENSION_ID, DIMESNION_PARENT_ID, 
 DIMENSION_AR, DIMENSION_EN, PERCENTAGE_V, DIMENSION_PERCENTAGE)
BEQUEATH DEFINER
AS 
SELECT "RESULT_HEADER_ID",
           "RESULT_ENTITY_ID",
           "RESULT_LINE_ID",
           "DIMENSION_ID",
           "DIMESNION_PARENT_ID",
           "DIMENSION_AR",
           "DIMENSION_EN",
           "PERCENTAGE_V",
           "DIMENSION_PERCENTAGE"
      FROM (  SELECT RL.RESULT_HEADER_ID,
                     RL.RESULT_ENTITY_ID,
                     RL.RESULT_LINE_ID,
                     RL.DIMENSION_ID,
                     D.DIMESNION_PARENT_ID,
                     D.DIMENSION_AR,
                     D.DIMENSION_EN,
                     (SELECT ROUND (
                                   (AVG (TABLE_PER) / 100)
                                 * RL.DIMENSION_PERCENTAGE,
                                 2)
                        FROM ((SELECT ROUND (AVG (CAL_VALUE), 4)     TABLE_PER
                                 FROM (  SELECT   SUM (cal_value)
                                                / 100
                                                * SUM (DEFINED_PERCENTAGE)
                                                    cal_value,
                                                RESULT_LINE_TABLE_ID
                                           FROM (SELECT (CALCULATED_PERCENTAGE)
                                                            AS CAL_VALUE,
                                                        DEFINED_PERCENTAGE,
                                                        V.RESULT_LINE_TABLE_ID
                                                   FROM SC_EDP.DQ_T_RESULT_LINE_TABLE
                                                        RT
                                                        JOIN
                                                        SC_EDP.DQ_T_RESULT_LINE_INDICATOR_RESULT
                                                        V
                                                            ON     V.RESULT_LINE_TABLE_ID =
                                                                   RT.RESULT_LINE_TABLE_ID
                                                               AND RT.RESULT_LINE_ID =
                                                                   rl.RESULT_LINE_ID
                                                               AND V.IS_ACTIVE =
                                                                   1)
                                       GROUP BY RESULT_LINE_TABLE_ID))))
                         Percentage_v,
                     RL.DIMENSION_PERCENTAGE
                FROM SC_EDP.DQ_T_RESULT_LINE RL
                     JOIN (    SELECT DIMENSION_ID,
                                      DIMENSION_EN     AS DISPLAY_NAME,
                                      DIMESNION_PARENT_ID,
                                      DIMENSION_CODE,
                                      DIMENSION_AR,
                                      DIMENSION_EN,
                                      LEVEL            LV
                                 FROM SC_EDP.DQ_LK_DIMENSION
                           CONNECT BY PRIOR DIMENSION_ID = DIMESNION_PARENT_ID
                           START WITH DIMESNION_PARENT_ID IS NULL) D
                         ON RL.DIMENSION_ID = D.DIMENSION_ID
            ORDER BY D.DIMENSION_CODE, D.LV);


DROP VIEW SC_EDP.VW_DQ_MERG_ENTITIES;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_MERG_ENTITIES
(RESULT_ENTITY_ID, RESULT_HEADER_ID, ENTITY_ID, ENTITY_SHORT_NAME_EN, ENTITY_SHORT_NAME_AR, 
 ENTITY_NAME_EN, ENTITY_NAME_AR, IS_ACTIVE, EMAIL_SENT, COVERAGE, 
 ACCURACY, TIMELINESS, ACCURACY_WITHOUT_DISTRIBUTION, COVERAGE_PARENT_WEIGHT, ACCURACY_PARENT_WEIGHT, 
 TIMELINESS_PARENT_WEIGHT, TOTAL, COVERAGE_WEIGHT, ACCURACY_WEIGHT, TIMELINESS_WEIGHT, 
 ACCURACY_WEIGHT_WITHOUT_DIST, TOTAL_WEIGHT, OVERALL_SUMMARY)
BEQUEATH DEFINER
AS 
WITH
    DATA_QUALITY_BASE AS (
        SELECT 
            ED.RESULT_ENTITY_ID,
            ED.RESULT_HEADER_ID,
            361 ENTITY_ID,
            'DGE' ENTITY_SHORT_NAME_EN,
            'DGE' ENTITY_SHORT_NAME_AR,
            'Department of Government Enablement' ENTITY_NAME_EN,
            'Department of Government Enablement' ENTITY_NAME_AR,
            1 IS_ACTIVE,
            NULL OVERALL_SUMMARY,
            NULL EMAIL_SENT
        FROM SC_EDP.DQ_T_RESULT_ENTITIES ED
        JOIN SC_EDP.MD_T_ENTITY E 
            ON ED.ENTITY_ID = E.ENTITY_ID
            WHERE e.ENTITY_ID IN (10,102)--('TAMM', 'MOHRE')
    ),
    COVERAGE_DATA AS (
        SELECT 
            RESULT_ENTITY_ID,
            RESULT_HEADER_ID,
            ROUND(SUM(PERCENTAGE_V), 2) AS COVERAGE,
            ROUND(SUM(WEIGHT_V), 2) AS COVERAGE_WEIGHT,
            DIMESNION_PARENT_WEIGHT AS COVERAGE_PARENT_WEIGHT
        FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
        WHERE DIMESNION_PARENT_ID = 3
        GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID, DIMESNION_PARENT_WEIGHT
    ),
    ACCURACY_WITHOUT_DIST AS (
        SELECT 
            RESULT_ENTITY_ID,
            RESULT_HEADER_ID,
            ROUND(SUM(PERCENTAGE_V), 2) AS ACCURACY_WITHOUT_DISTRIBUTION,
            ROUND(SUM(WEIGHT_V), 2) AS ACCURACY_WEIGHT_WITHOUT_DIST,
            DIMESNION_PARENT_WEIGHT AS ACCURACY_WITHOUT_DIST_PARENT_WEIGHT
        FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
        WHERE DIMESNION_PARENT_ID = 4
        GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID, DIMESNION_PARENT_WEIGHT
    ),
    ACCURACY_FULL AS (
        SELECT 
            RESULT_ENTITY_ID,
            RESULT_HEADER_ID,
            ROUND(SUM(PERCENTAGE_V_DIST), 2) AS ACCURACY,
            ROUND(SUM(WEIGHT_V_DIST), 2) AS ACCURACY_WEIGHT,
            DIMESNION_PARENT_WEIGHT AS ACCURACY_PARENT_WEIGHT
        FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
        WHERE DIMESNION_PARENT_ID = 4
        GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID, DIMESNION_PARENT_WEIGHT
    ),
    TIMELINESS_DATA AS (
        SELECT 
            RESULT_ENTITY_ID,
            RESULT_HEADER_ID,
            ROUND(SUM(PERCENTAGE_V), 2) AS TIMELINESS,
            ROUND(SUM(WEIGHT_V), 2) AS TIMELINESS_WEIGHT,
            DIMESNION_PARENT_WEIGHT AS TIMELINESS_PARENT_WEIGHT
        FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
        WHERE DIMESNION_PARENT_ID = 5
        GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID, DIMESNION_PARENT_WEIGHT
    )
SELECT 
    0 RESULT_ENTITY_ID,
    DQB.RESULT_HEADER_ID,
    DQB.ENTITY_ID,
    DQB.ENTITY_SHORT_NAME_EN,
    DQB.ENTITY_SHORT_NAME_AR,
    DQB.ENTITY_NAME_EN,
    DQB.ENTITY_NAME_AR,
    DQB.IS_ACTIVE,
    DQB.EMAIL_SENT,
    ---- NORMAL PERCENTAGES ----
    AVG(CV.COVERAGE)COVERAGE,
    AVG(AF.ACCURACY)ACCURACY,
    AVG(TM.TIMELINESS)TIMELINESS,
    AVG(AWO.ACCURACY_WITHOUT_DISTRIBUTION)ACCURACY_WITHOUT_DISTRIBUTION,
    AVG(CV.COVERAGE_PARENT_WEIGHT)COVERAGE_PARENT_WEIGHT,
    AVG(AF.ACCURACY_PARENT_WEIGHT)ACCURACY_PARENT_WEIGHT,
    AVG(TM.TIMELINESS_PARENT_WEIGHT)TIMELINESS_PARENT_WEIGHT,
    AVG(ROUND(
        (
            NVL(CV.COVERAGE, 0) * CV.COVERAGE_PARENT_WEIGHT / 100 +
            NVL(AF.ACCURACY, 0) * AF.ACCURACY_PARENT_WEIGHT / 100 +
            NVL(TM.TIMELINESS, 0) * TM.TIMELINESS_PARENT_WEIGHT / 100
        ), 2
    ) )AS TOTAL,
    ---- WEIGHT CALCULATION ----
    0 COVERAGE_WEIGHT,
    0 ACCURACY_WEIGHT,
    0 TIMELINESS_WEIGHT,
    0 ACCURACY_WEIGHT_WITHOUT_DIST,
    0 TOTAL_WEIGHT,
    DQB.OVERALL_SUMMARY
FROM DATA_QUALITY_BASE DQB
LEFT JOIN COVERAGE_DATA CV
    ON CV.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
   AND CV.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
LEFT JOIN ACCURACY_FULL AF
    ON AF.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
   AND AF.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
LEFT JOIN ACCURACY_WITHOUT_DIST AWO
    ON AWO.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
   AND AWO.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
LEFT JOIN TIMELINESS_DATA TM
    ON TM.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
   AND TM.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
GROUP BY 
    DQB.RESULT_HEADER_ID,
    DQB.ENTITY_ID,
    DQB.ENTITY_SHORT_NAME_EN,
    DQB.ENTITY_SHORT_NAME_AR,
    DQB.ENTITY_NAME_EN,
    DQB.ENTITY_NAME_AR,
    DQB.IS_ACTIVE,
    DQB.EMAIL_SENT;


DROP VIEW SC_EDP.VW_DQ_OVERALL_SCORE;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_OVERALL_SCORE
(RESULT_ENTITY_ID, RESULT_HEADER_ID, ENTITY_ID, ENTITY_SHORT_NAME_EN, ENTITY_SHORT_NAME_AR, 
 ENTITY_NAME_EN, ENTITY_NAME_AR, IS_ACTIVE, EMAIL_SENT, COVERAGE, 
 ACCURACY, TIMELINESS, ACCURACY_WITHOUT_DISTRIBUTION, COVERAGE_PARENT_WEIGHT, ACCURACY_PARENT_WEIGHT, 
 TIMELINESS_PARENT_WEIGHT, TOTAL, COVERAGE_WEIGHT, ACCURACY_WEIGHT, TIMELINESS_WEIGHT, 
 ACCURACY_WEIGHT_WITHOUT_DIST, TOTAL_WEIGHT, OVERALL_SUMMARY)
BEQUEATH DEFINER
AS 
WITH
        DATA_QUALITY_BASE
        AS
            (SELECT ED.RESULT_ENTITY_ID,
                    ED.RESULT_HEADER_ID,
                    ED.ENTITY_ID,
                    E.ENTITY_SHORT_NAME_EN,
                    E.ENTITY_SHORT_NAME_AR,
                    E.ENTITY_NAME_EN,
                    E.ENTITY_NAME_AR,
                    ED.IS_ACTIVE,
                    ED.OVERALL_SUMMARY
               FROM SC_EDP.DQ_T_RESULT_ENTITIES  ED
                    JOIN SC_EDP.MD_T_ENTITY E ON ED.ENTITY_ID = E.ENTITY_ID
                    where ed.entity_id<>361),
        COVERAGE_DATA
        AS
            (  SELECT RESULT_ENTITY_ID,
                      RESULT_HEADER_ID,
                      ROUND (SUM (PERCENTAGE_V), 2)     AS COVERAGE,
                      ROUND (SUM (WEIGHT_V), 2)         AS COVERAGE_WEIGHT,
                      DIMESNION_PARENT_WEIGHT AS COVERAGE_PARENT_WEIGHT
                 FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
                WHERE DIMESNION_PARENT_ID = 3
             GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID,DIMESNION_PARENT_WEIGHT),
        ACCURACY_WITHOUT_DIST
        AS
            (  SELECT RESULT_ENTITY_ID,
                      RESULT_HEADER_ID,
                      ROUND (SUM (PERCENTAGE_V), 2)
                          AS ACCURACY_WITHOUT_DISTRIBUTION,
                      ROUND (SUM (WEIGHT_V), 2)
                          AS ACCURACY_WEIGHT_WITHOUT_DIST,
                          DIMESNION_PARENT_WEIGHT AS ACCURACY_WITHOUT_DIST_PARENT_WEIGHT
                 FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
                WHERE DIMESNION_PARENT_ID = 4
             GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID,DIMESNION_PARENT_WEIGHT),
        ACCURACY_FULL
        AS
            (  SELECT RESULT_ENTITY_ID,
                      RESULT_HEADER_ID,
                      ROUND (SUM (PERCENTAGE_V_DIST), 2)     AS ACCURACY,
                      ROUND (SUM (WEIGHT_V_DIST), 2)         AS ACCURACY_WEIGHT,
                      DIMESNION_PARENT_WEIGHT AS ACCURACY_PARENT_WEIGHT
                 FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
                WHERE DIMESNION_PARENT_ID = 4
             GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID,DIMESNION_PARENT_WEIGHT),
        TIMELINESS_DATA
        AS
            (  SELECT RESULT_ENTITY_ID,
                      RESULT_HEADER_ID,
                      ROUND (SUM (PERCENTAGE_V ), 2)     AS TIMELINESS,
                      ROUND (SUM (WEIGHT_V), 2)         AS TIMELINESS_WEIGHT,
                      DIMESNION_PARENT_WEIGHT AS TIMELINESS_PARENT_WEIGHT
                 FROM SC_EDP.VW_DQ_DIMENION_PERCENTAGE
                WHERE DIMESNION_PARENT_ID = 5
             GROUP BY RESULT_ENTITY_ID, RESULT_HEADER_ID,DIMESNION_PARENT_WEIGHT)
    SELECT DQB.RESULT_ENTITY_ID,
           DQB.RESULT_HEADER_ID,
           DQB.ENTITY_ID,
           DQB.ENTITY_SHORT_NAME_EN,
           DQB.ENTITY_SHORT_NAME_AR,
           DQB.ENTITY_NAME_EN,
           DQB.ENTITY_NAME_AR,
           DQB.IS_ACTIVE,
           NULL EMAIL_SENT,
           -----NORMAL PERCENTAGE----
           CV.COVERAGE,
           AF.ACCURACY,
           TM.TIMELINESS,
           AWO.ACCURACY_WITHOUT_DISTRIBUTION,
           CV.COVERAGE_PARENT_WEIGHT,
           AF.ACCURACY_PARENT_WEIGHT,
           TM.TIMELINESS_PARENT_WEIGHT,
           ROUND (
                 (  NVL (CV.COVERAGE, 0) * CV.COVERAGE_PARENT_WEIGHT /100
                  + NVL (AF.ACCURACY, 0) * AF.ACCURACY_PARENT_WEIGHT /100
                  + NVL (TM.TIMELINESS, 0) * TM.TIMELINESS_PARENT_WEIGHT /100)
               ,2)    AS TOTAL,
           -----WEIGHT CALCULATION----
           CV.COVERAGE_WEIGHT,
           AF.ACCURACY_WEIGHT,
           TM.TIMELINESS_WEIGHT,
           AWO.ACCURACY_WEIGHT_WITHOUT_DIST,
           ROUND (
                 (  NVL (CV.COVERAGE_WEIGHT, 0)
                  + NVL (AF.ACCURACY_WEIGHT, 0)
                  + NVL (TM.TIMELINESS_WEIGHT, 0))
               / 3,2)    AS TOTAL_WEIGHT,
           DQB.OVERALL_SUMMARY
      FROM DATA_QUALITY_BASE  DQB
           LEFT JOIN COVERAGE_DATA CV
               ON     CV.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
                  AND CV.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
           LEFT JOIN ACCURACY_FULL AF
               ON     AF.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
                  AND AF.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
           LEFT JOIN ACCURACY_WITHOUT_DIST AWO
               ON     AWO.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
                  AND AWO.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
           LEFT JOIN TIMELINESS_DATA TM
               ON     TM.RESULT_ENTITY_ID = DQB.RESULT_ENTITY_ID
                  AND TM.RESULT_HEADER_ID = DQB.RESULT_HEADER_ID
UNION all
               select "RESULT_ENTITY_ID","RESULT_HEADER_ID","ENTITY_ID","ENTITY_SHORT_NAME_EN","ENTITY_SHORT_NAME_AR","ENTITY_NAME_EN","ENTITY_NAME_AR","IS_ACTIVE","EMAIL_SENT","COVERAGE","ACCURACY","TIMELINESS","ACCURACY_WITHOUT_DISTRIBUTION","COVERAGE_PARENT_WEIGHT","ACCURACY_PARENT_WEIGHT","TIMELINESS_PARENT_WEIGHT","TOTAL","COVERAGE_WEIGHT","ACCURACY_WEIGHT","TIMELINESS_WEIGHT","ACCURACY_WEIGHT_WITHOUT_DIST","TOTAL_WEIGHT","OVERALL_SUMMARY" from VW_DQ_MERG_ENTITIES;


DROP VIEW SC_EDP.VW_DQ_RESULTS;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_RESULTS
(DIMENSION_EN, TABLE_SHORT_NAME_EN, TABLE_NAME_EN, TABLE_SCORE, RESULT_LINE_ID, 
 RESULT_HEADER_ID, RESULT_ENTITY_ID, ENTITY_ID, RESULT_ID, INDICATOR_ID, 
 INDICATOR_WEIGHT, CREATED_DATE, CREATED_BY, LAST_UPDATED_BY, LAST_UPDATED_DATE, 
 IS_ACTIVE, TABLE_ID, RESULT_LINE_TABLE_ID, CALCULATED_PERCENTAGE, DEFINED_PERCENTAGE, 
 RUN_ID, RESULT_VALUES)
BEQUEATH DEFINER
AS 
SELECT DIM.DIMENSION_EN,
       TB.TABLE_SHORT_NAME_EN,
       TB.TABLE_NAME_EN,
       T.TABLE_SCORE,
       R.RESULT_LINE_ID,
       R.RESULT_HEADER_ID,
       R.RESULT_ENTITY_ID,
        R.RESULT_ENTITY_ID  ENTITY_ID ,
        L."RESULT_ID",L."INDICATOR_ID",L."INDICATOR_WEIGHT",L."CREATED_DATE",L."CREATED_BY",L."LAST_UPDATED_BY",L."LAST_UPDATED_DATE",L."IS_ACTIVE",L."TABLE_ID",L."RESULT_LINE_TABLE_ID",L."CALCULATED_PERCENTAGE",L."DEFINED_PERCENTAGE",L."RUN_ID",L."RESULT_VALUES"
  FROM SC_EDP.DQ_T_RESULT_LINE_INDICATOR_RESULT  L
       JOIN SC_EDP.DQ_T_RESULT_LINE_TABLE T
               ON L.RESULT_LINE_TABLE_ID = T.RESULT_LINE_TABLE_ID
       JOIN SC_EDP.DQ_T_RESULT_LINE R 
              ON T.RESULT_LINE_ID = R.RESULT_LINE_ID
       JOIN SC_EDP.MD_T_TABLE TB 
            ON L.TABLE_ID = TB.TABLE_ID
       JOIN DQ_LK_DIMENSION DIM 
            ON L.INDICATOR_ID = DIM.DIMENSION_ID
WHERE NVL (TB.ACTIVE_FLAG, 0) = 1;


DROP VIEW SC_EDP.VW_DQ_SUMMARY;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_SUMMARY
(RESULT_HEADER_ID, DESCRIPTION, YEAR, QUARTER, ENTITY_ID, 
 ENTITY_CODE, ENTITY_SHORT_NAME_EN, ENTITY_NAME_EN, RESULT_ENTITY_ID, DIMENSION_ID, 
 DIMESNION_PARENT_ID, MAIN_DIMENSION, DIMENSION_EN, TABLE_ID, TABLE_CODE, 
 TABLE_SHORT_NAME_EN, TABLE_NAME_EN, TABLE_DESC_EN, INDICATOR_ID, INDICATOR_EN, 
 INDICATOR_DESCRIPTION, RUN_ID, CALCULATED_PERCENTAGE, DEFINED_PERCENTAGE, RESULT_VALUES, 
 NA_FLAG)
BEQUEATH DEFINER
AS 
SELECT RH.RESULT_HEADER_ID,
           RH.DESCRIPTION,
           RH.YEAR,
           RH.QUARTER,
           RE.ENTITY_ID,
           EE.ENTITY_CODE,
           EE.ENTITY_SHORT_NAME_EN,
           EE.ENTITY_NAME_EN,
           RE.RESULT_ENTITY_ID,
           RL.DIMENSION_ID,
           DD.DIMESNION_PARENT_ID,
           (SELECT DIMENSION_EN
              FROM SC_EDP.DQ_LK_DIMENSION
             WHERE DIMENSION_ID = DD.DIMESNION_PARENT_ID)
               MAIN_DIMENSION,
           DD.DIMENSION_EN,
           RT.TABLE_ID,
           TT.TABLE_CODE,
           TT.TABLE_SHORT_NAME_EN,
           TT.TABLE_NAME_EN,
           TT.TABLE_DESC_EN,
           RT.INDICATOR_ID,
           II.INDICATOR_EN,
           II.INDICATOR_DESCRIPTION,
           RR.RUN_ID,
           ROUND (RR.CALCULATED_PERCENTAGE, 2)
               CALCULATED_PERCENTAGE,
           RR.DEFINED_PERCENTAGE,
           RR.RESULT_VALUES,
           RR.NA_FLAG
      FROM SC_EDP.DQ_T_RESULT_HEADER  RH
           INNER JOIN SC_EDP.DQ_T_RESULT_ENTITIES RE
               ON RH.RESULT_HEADER_ID = RE.RESULT_HEADER_ID
           INNER JOIN SC_EDP.MD_T_ENTITY EE ON RE.ENTITY_ID = EE.ENTITY_ID
           INNER JOIN SC_EDP.DQ_T_RESULT_LINE RL
               ON RE.RESULT_ENTITY_ID = RL.RESULT_ENTITY_ID
           INNER JOIN SC_EDP.DQ_LK_DIMENSION DD
               ON RL.DIMENSION_ID = DD.DIMENSION_ID
           INNER JOIN SC_EDP.DQ_T_RESULT_LINE_TABLE RT
               ON RL.RESULT_LINE_ID = RT.RESULT_LINE_ID
           INNER JOIN SC_EDP.MD_T_TABLE TT ON RT.TABLE_ID = TT.TABLE_ID
           INNER JOIN SC_EDP.DQ_T_RESULT_LINE_INDICATOR_RESULT RR
               ON RR.RESULT_LINE_TABLE_ID = RT.RESULT_LINE_TABLE_ID
           INNER JOIN SC_EDP.DQ_LK_INDICATOR II
               ON RR.INDICATOR_ID = II.INDICATOR_ID
     WHERE NVL (RR.IS_ACTIVE, 0) = 1 AND NVL (EE.ACTIVE_FLAG, 0) = 1   AND  NVL(TT.ACTIVE_FLAG,0)=1
--  AND RE.ENTITY_ID = 17
--  AND RH.RESULT_HEADER_ID = 22
;


DROP VIEW SC_EDP.VW_DQ_TABLE_CALCULATION;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_DQ_TABLE_CALCULATION
(RESULT_LINE_TABLE_ID, RESULT_LINE_ID, TABLE_ID, DIMENSION_ID, TABLE_SCORE, 
 PERCENTAGE, TABLE_WEIGHT, CREATED_DATE, CREATED_BY, LAST_UPDATED_BY, 
 LAST_UPDATED_DATE, RUN, VIEW_RESULT, TABLE_NAME, WEIGHT, 
 TECH_TABLE_ID, ON_TIME_STATUS)
BEQUEATH DEFINER
AS 
WITH
        Indicator_Summary
        AS
            (  SELECT RESULT_LINE_TABLE_ID,
                      TABLE_ID,
                        (SUM (CALCULATED_PERCENTAGE) * 100)
                      / NULLIF (SUM (DEFINED_PERCENTAGE), 1)    AS Percentage
                      ,MIN (ON_TIME_STATUS)                      ON_TIME_STATUS
                 FROM SC_EDP.DQ_T_RESULT_LINE_INDICATOR_RESULT
                WHERE IS_ACTIVE = 1
             GROUP BY RESULT_LINE_TABLE_ID, TABLE_ID),
        base
        AS
            (SELECT D.RESULT_LINE_TABLE_ID,
                    D.RESULT_LINE_ID,
                    D.TABLE_ID,
                    D.DIMENSION_ID,
                    0
                        AS TABLE_SCORE,
                    ROUND (ISUM.Percentage, 4)
                        AS PERCENTAGE,
                    /* Original (un-redistributed) contribution */
                    ROUND (ISUM.Percentage * NVL (MTB.WEIGHT, 0) / 100, 4)
                        AS TABLE_WEIGHT_BASE,
                    D.CREATED_DATE,
                    D.CREATED_BY,
                    D.LAST_UPDATED_BY,
                    D.LAST_UPDATED_DATE,
                    NULL
                        AS RUN,
                    NULL
                        AS VIEW_RESULT,
                    MTC.TABLE_NAME,
                    NVL (MTB.WEIGHT, 0)
                        AS WEIGHT,
                    MTC.TECH_TABLE_ID,
                    ISUM.ON_TIME_STATUS
               FROM SC_EDP.DQ_T_RESULT_LINE_TABLE  D
                    JOIN SC_EDP.MD_T_TABLE MTB ON MTB.TABLE_ID = D.TABLE_ID
                    LEFT JOIN SC_EDP.PRD_T_PRODUCT_REG PRD
                        ON D.TABLE_ID = PRD.PRODUCT_ID
                    LEFT JOIN SC_EDP.PRD_T_ITERATION IT
                        ON PRD.PRODUCT_REG_ID = IT.PRODUCT_REG_ID
                    LEFT JOIN SC_EDP.MD_T_TECH_TABLE MTC
                        ON MTC.TECH_TABLE_ID = IT.TECH_TABLE_ID
                    LEFT JOIN Indicator_Summary ISUM
                        ON     ISUM.RESULT_LINE_TABLE_ID =
                               D.RESULT_LINE_TABLE_ID
                           AND ISUM.TABLE_ID = D.TABLE_ID
              WHERE     PRD.ACTIVE_FLAG = 1
                    AND IT.IS_ACTIVE = 1
                    AND PRD.PRODUCT_TYPE_ID = 94 --AND MTB.ENTITY_ID = 10 AND DIMENSION_ID = 6
                                                ),
        scoped
        AS
            (SELECT b.*,
                    /* Sum of RAW WEIGHT over rows where TABLE_WEIGHT_BASE is NOT NULL */
                    SUM (
                        CASE
                            WHEN b.TABLE_WEIGHT_BASE IS NOT NULL
                            THEN
                                b.WEIGHT
                            ELSE
                                0
                        END)
                        OVER (PARTITION BY b.RESULT_LINE_ID, b.dimension_id)
                        AS SUM_WEIGHT_NON_NULL,
                    /* Total RAW WEIGHT in the scope */
                    SUM (b.WEIGHT)
                        OVER (PARTITION BY b.RESULT_LINE_ID, b.dimension_id)
                        AS SUM_WEIGHT_TOTAL
               FROM base b)
    SELECT RESULT_LINE_TABLE_ID,
           RESULT_LINE_ID,
           TABLE_ID,
           DIMENSION_ID,
           TABLE_SCORE,
           PERCENTAGE,
           /* Final TABLE_WEIGHT after redistribution:
              - If this row had a value, scale it up by (total_weight / non_null_weight)
              - If it was NULL, set to 0 (its WEIGHT was redistributed to others)
           */
           ROUND (
               CASE
                   WHEN     TABLE_WEIGHT_BASE IS NOT NULL
                        AND SUM_WEIGHT_NON_NULL > 0
                   THEN
                         TABLE_WEIGHT_BASE
                       * (SUM_WEIGHT_TOTAL / SUM_WEIGHT_NON_NULL)
                   ELSE
                       0
               END,
               4)    AS TABLE_WEIGHT,
           CREATED_DATE,
           CREATED_BY,
           LAST_UPDATED_BY,
           LAST_UPDATED_DATE,
           RUN,
           VIEW_RESULT,
           TABLE_NAME,
           WEIGHT,
           TECH_TABLE_ID ,
           ON_TIME_STATUS                                                  --,
      --           ROUND (
      --               CASE
      --                   WHEN     TABLE_WEIGHT_BASE IS NOT NULL
      --                        AND SUM_WEIGHT_NON_NULL > 0
      --                   THEN
      --                         TABLE_WEIGHT_BASE * (SUM_WEIGHT_TOTAL / SUM_WEIGHT_NON_NULL)
      --                   ELSE
      --                       0
      --               END,
      --               4) * 100/(DECODE(NVL((TABLE_WEIGHT_BASE * (SUM_WEIGHT_TOTAL / SUM_WEIGHT_NON_NULL)),1),0,1, NVL((TABLE_WEIGHT_BASE * (SUM_WEIGHT_TOTAL / SUM_WEIGHT_NON_NULL)),1))) PERCETN_OF_WEIGHTED_DS_BY_100
      FROM scoped;


DROP VIEW SC_EDP.VW_ENTITY_METADATA;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_ENTITY_METADATA
(TABLE_ID, ENTITY_ID, ENTITY, TABLE_CODE, TABLE_NAME_EN, 
 TABLE_NAME_AR, TABLE_DESC_EN, TABLE_DESC_AR, TECH_TABLE_NAME, PRODUCT_REG_ID, 
 ITERATION_ID, TECH_TABLE_ID, VARIABLE_ID, VARIABLE_NAME_EN, VARIABLE_NAME_AR, 
 VARIABLE_DESC_EN, VARIABLE_DESC_AR)
BEQUEATH DEFINER
AS 
SELECT I.TABLE_ID,
        E.ENTITY_ID,
       E.ENTITY_SHORT_NAME_EN||'-'||
       E.ENTITY_NAME_EN ENTITY,
       NVL (I.TABLE_CODE, I.TABLE_ID)     TABLE_CODE,
       I.TABLE_NAME_EN,
       I.TABLE_NAME_AR,
       I.TABLE_DESC_EN,
       I.TABLE_DESC_AR,
       TB.SCHEMA_NAME||'.'||TB.TABLE_NAME TECH_TABLE_NAME,
       R.PRODUCT_REG_ID,
       IT.ITERATION_ID,
       IT.TECH_TABLE_ID,
       VR.VARIABLE_ID,
       --VARIABLES INFO--
       VR.VARIABLE_NAME_EN,
       VR.VARIABLE_NAME_AR,
       VR.VARIABLE_DESC_EN,
       VR.VARIABLE_DESC_AR
  FROM SC_EDP.MD_T_ENTITY        E,
       SC_EDP.MD_T_TABLE         I,
       SC_EDP.PRD_T_PRODUCT_REG  R,
       SC_EDP.PRD_T_ITERATION    IT,
       SC_EDP.PRD_T_VARIABLE     VR,
       SC_EDP.MD_T_TECH_TABLE    TB
WHERE     E.ENTITY_ID = I.ENTITY_ID
       AND I.TABLE_ID = R.PRODUCT_ID(+)
       AND IT.PRODUCT_REG_ID = R.PRODUCT_REG_ID
       AND IT.ITERATION_ID = VR.ITERATION_ID
       AND IT.TECH_TABLE_ID = TB.TECH_TABLE_ID
       AND NVL (TB.ACTIVE_FLAG, 0) = 1
       AND R.PRODUCT_TYPE_ID = 94
       AND NVL (I.ACTIVE_FLAG, 0) = 1
       AND NVL (R.ACTIVE_FLAG, 0) = 1
       AND NVL (IT.IS_ACTIVE, 0) = 1
       AND NVL (E.ACTIVE_FLAG, 0) = 1
       AND NVL (VR.ACTIVE_FLAG, 0) = 1
       ORDER BY 2 ASC;


DROP VIEW SC_EDP.VW_MD_DATASET;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_MD_DATASET
(SCHEMA_NAME, ENTITY_SHORT_NAME_EN, TECH_TABLE_ID, TABLE_NAME, DATASET_ID, 
 ENTITY_ID, TABLE_NAME_AR, TABLE_NAME_EN, TABLE_SHORT_NAME_AR, TABLE_SHORT_NAME_EN, 
 COMMITTED_DATE, COMMITTED_TIME, ITERATION_ID, CLASSIFICATION_EN, TABLE_TYPE_EN, 
 PRODUCT_TYPE_EN)
BEQUEATH DEFINER
AS 
SELECT 
SCH.LOOKUP_NAME_EN SCHEMA_NAME, EN.ENTITY_SHORT_NAME_EN, MTC.TECH_TABLE_ID, MTC.TABLE_NAME, DA.DATASET_ID, DA.ENTITY_ID, DA.TABLE_NAME_AR, 
DA.TABLE_NAME_EN, DA.TABLE_SHORT_NAME_AR, DA.TABLE_SHORT_NAME_EN,
DA.COMMITTED_DATE, DA.COMMITTED_TIME, IT.ITERATION_ID, CLA.LOOKUP_NAME_EN CLASSIFICATION_EN ,DTT.LOOKUP_NAME_EN TABLE_TYPE_EN, PDT.LOOKUP_NAME_EN PRODUCT_TYPE_EN
FROM MD_T_TABLE DA
INNER JOIN PRD_T_PRODUCT_REG PRD ON PRD.PRODUCT_ID = DA.TABLE_ID
INNER JOIN PRD_T_ITERATION IT ON IT.PRODUCT_REG_ID = PRD.PRODUCT_REG_ID
LEFT OUTER JOIN MD_T_TECH_TABLE MTC ON MTC.TECH_TABLE_ID = IT.TECH_TABLE_ID
LEFT OUTER JOIN (SELECT * FROM MD_LK_COMMON WHERE LOOKUP_GROUP = 'SYSTEM_SCHEMA') SCH ON SCH.LK_COMMON_ID = MTC.SYSTEM_SCHEMA_ID
LEFT OUTER JOIN (SELECT * FROM MD_LK_COMMON WHERE LOOKUP_GROUP = 'CLASSIFICATION') CLA ON CLA.LK_COMMON_ID = DA.SECURITY_CLASSIFICATION_ID
LEFT OUTER JOIN (SELECT * FROM MD_LK_COMMON WHERE LOOKUP_GROUP = 'TABLE_TYPE') DTT ON DTT.LK_COMMON_ID = DA.TABLE_TYPE_ID
LEFT OUTER JOIN (SELECT * FROM MD_LK_COMMON WHERE LOOKUP_GROUP = 'PRODUCT_TYPE') PDT ON PDT.LK_COMMON_ID = PRD.PRODUCT_TYPE_ID
LEFT OUTER JOIN MD_T_ENTITY EN ON EN.ENTITY_ID = DA.ENTITY_ID
WHERE DA.ACTIVE_FLAG = 1 AND PRD.ACTIVE_FLAG = 1 AND IT.IS_ACTIVE = 1;


DROP VIEW SC_EDP.VW_MD_TECH_TABLE_DETAILS;

CREATE OR REPLACE FORCE VIEW SC_EDP.VW_MD_TECH_TABLE_DETAILS
(TABLE_ID, TABLE_NAME, BATCH_FMT_VERSION, RULE_TYPE, RULE_JSON, 
 FREQUENCY_ID, FREQUENCY, ITERATION_ID, ACTIVE_FLAG, TECH_TABLE_ID, 
 SCHEMA_NAME, BUFFER_TIME, BUFFER_TYPE_ID, REL_MONTH, REFERENCE_START_DATE, 
 REFERENCE_DATE_CONFIG_ID, LOAD_DATE_VARIABLE_NAME, ENTITY_SHORT_NAME_EN)
BEQUEATH DEFINER
AS 
SELECT      MDT.TABLE_ID,
            MTC.TABLE_NAME,
            DA.BATCH_FMT_VERSION,
            DA.RULE_TYPE,
            DA.RULE_JSON,
            DA.FREQUENCY_ID,
            FRQ.LOOKUP_NAME_EN FREQUENCY,
            DA.ITERATION_ID,
            MTC.ACTIVE_FLAG,
            MTC.TECH_TABLE_ID,
            SCH.LOOKUP_NAME_EN SCHEMA_NAME,
            DA.BUFFER_TIME, DA.BUFFER_TYPE_ID, DA.REL_MONTH,
            TO_DATE('1/1/2025', 'dd/MM/yyyy') REFERENCE_START_DATE,
            DA.REFERENCE_DATE_CONFIG_ID,
            TV.VARIABLE_NAME LOAD_DATE_VARIABLE_NAME, 
            EN.ENTITY_SHORT_NAME_EN
      FROM   MD_T_REFERENCE_DATE_CONFIG DA
      INNER JOIN PRD_T_ITERATION IT ON IT.ITERATION_ID = DA.ITERATION_ID
      INNER JOIN PRD_T_PRODUCT_REG PRD ON PRD.PRODUCT_REG_ID = IT.PRODUCT_REG_ID
      INNER JOIN MD_T_TABLE MDT ON MDT.TABLE_ID = PRD.PRODUCT_ID
      INNER JOIN MD_T_ENTITY EN ON MDT.ENTITY_ID = EN.ENTITY_ID
      INNER JOIN MD_T_TECH_TABLE MTC ON MTC.TECH_TABLE_ID = IT.TECH_TABLE_ID
      INNER JOIN (SELECT * FROM MD_T_TECH_VARIABLE WHERE IS_LOAD_DATE = 1 and nvl(active_flag,0)=1) TV ON MTC.TECH_TABLE_ID = TV.TECH_TABLE_ID  
      INNER JOIN (SELECT * FROM MD_LK_COMMON WHERE LOOKUP_GROUP = 'SYSTEM_SCHEMA') SCH ON SCH.LK_COMMON_ID = MTC.SYSTEM_SCHEMA_ID 
      INNER JOIN (SELECT * FROM MD_LK_COMMON WHERE LOOKUP_GROUP = 'FREQUENCY') FRQ ON FRQ.LK_COMMON_ID = DA.FREQUENCY_ID
      WHERE  MDT.ACTIVE_FLAG = 1 AND PRD.ACTIVE_FLAG = 1  and nvl(DA.ACTIVE,'Y') = 'Y';


GRANT SELECT ON SC_EDP.DQ_RESULT_VALIDATION TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VQ_DQ_ERROR_REPORT TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENION_PERCENTAGE TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENSION_WISE_DTL TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VW_DQ_OVERALL_SCORE TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VW_DQ_RESULTS TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VW_DQ_SUMMARY TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VW_MD_TECH_TABLE_DETAILS TO ANMAHMOUD;

GRANT SELECT ON SC_EDP.VW_ENTITY_METADATA TO KALHAMMADI;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENSION_RESULT_SMI TO KOI_INTEGRATION;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENION_PERCENTAGE TO MYALLAHAM;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENSION_WISE_DTL TO MYALLAHAM;

GRANT SELECT ON SC_EDP.VW_DQ_SUMMARY TO MYALLAHAM;

GRANT SELECT ON SC_EDP.VW_DQ_TABLE_CALCULATION TO MYALLAHAM;

GRANT SELECT ON SC_EDP.DQ_RESULT_VALIDATION TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VQ_DQ_ERROR_REPORT TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENION_PERCENTAGE TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENSION_RESULT_SMI TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENSION_WISE_DTL TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_MERG_ENTITIES TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_OVERALL_SCORE TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_RESULTS TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_SUMMARY TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_DQ_TABLE_CALCULATION TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_MD_DATASET TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.VW_MD_TECH_TABLE_DETAILS TO SC_DATA_PRODUCT;

GRANT SELECT ON SC_EDP.DQ_RESULT_VALIDATION TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VQ_DQ_ERROR_REPORT TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENION_PERCENTAGE TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENSION_WISE_DTL TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VW_DQ_OVERALL_SCORE TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VW_DQ_RESULTS TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VW_DQ_SUMMARY TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VW_DQ_TABLE_CALCULATION TO SC_ENTBI_RPTRG;

GRANT SELECT ON SC_EDP.VQ_DQ_ERROR_REPORT TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENION_PERCENTAGE TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_DQ_DIMENSION_WISE_DTL TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_DQ_OVERALL_SCORE TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_DQ_RESULTS TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_DQ_SUMMARY TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_DQ_TABLE_CALCULATION TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_ENTITY_METADATA TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_MD_TECH_TABLE_DETAILS TO SC_PRODWS;

GRANT SELECT ON SC_EDP.VW_MD_TECH_TABLE_DETAILS TO SRVCACCT_APEX;

GRANT SELECT ON SC_EDP.VW_ENTITY_METADATA TO SRVCACCT_APEX_DE;

GRANT SELECT ON SC_EDP.VW_ENTITY_METADATA TO TAKURIEN;
