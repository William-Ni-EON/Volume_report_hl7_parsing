-- Build EHRHUB.HENRYFORD.HENRYFORD_PARSED from EHRHUB.HENRYFORD.HL7_MESSAGES.
-- Facility derived from PV1-3.4 (pv1_1_3_4_1_1). PMC uses OBR-2 for exam_id, others OBR-20.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.HENRYFORD.HENRYFORD_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.HENRYFORD.HENRYFORD_PARSED;

INSERT INTO EHRHUB.HENRYFORD.HENRYFORD_PARSED (
     message_id
    ,timestamp
    ,facility_code
    ,procedure_code
    ,procedure_name
    ,department_code
    ,mrn
    ,ordering_provider_npi
    ,ordering_provider_first_name
    ,ordering_provider_last_name
    ,visit_patient_class
    ,exam_id
    ,date_performed
)
WITH facility_cte AS (
    SELECT
         message_id
        ,timestamp
        ,CASE
            WHEN pv1_1_3_4_1_1 = 'HFH'          THEN 'HFH'
            WHEN pv1_1_3_4_1_1 = 'WBH'          THEN 'WBH'
            WHEN pv1_1_3_4_1_1 = 'HFWH'         THEN 'HFWH'
            WHEN pv1_1_3_4_1_1 = 'HFMH'         THEN 'HFMH'
            WHEN pv1_1_3_4_1_1 = 'BROWNSTOWN'   THEN 'BROWNSTOWN'
            WHEN pv1_1_3_4_1_1 = 'FAIRLANE'     THEN 'FAIRLANE'
            WHEN pv1_1_3_4_1_1 = 'ST HGTS'      THEN 'ST HGTS'
            WHEN pv1_1_3_4_1_1 = 'COTTAGE'      THEN 'COTTAGE'
            WHEN pv1_1_3_4_1_1 = 'CHESTERFIELD' THEN 'CHESTERFIELD'
            WHEN pv1_1_3_4_1_1 = 'BLMT'         THEN 'BLMT'
            WHEN pv1_1_3_4_1_1 = 'PMC'          THEN 'PMC'
            WHEN pv1_1_3_4_1_1 = 'ROY'          THEN 'ROY'
            ELSE NULL
         END AS facility_code
        ,obr_1_20_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.HENRYFORD.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,CASE
        WHEN facility_code IN ('HFH', 'WBH', 'HFWH', 'HFMH', 'BROWNSTOWN', 'FAIRLANE', 'ST HGTS', 'COTTAGE', 'CHESTERFIELD', 'BLMT', 'ROY') THEN obr_1_20_1_1_1
        WHEN facility_code = 'PMC' THEN obr_1_2_1_1_1
        ELSE NULL
     END AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.HENRYFORD.HENRYFORD_PARSED
GROUP BY 1 ORDER BY 1;
