-- Build EHRHUB.LMHS.LMHS_PARSED from EHRHUB.LMHS.HL7_MESSAGES.
-- Facility derived from PV1-3.4 (pv1_1_3_4_1_1). Procedure code/name come from OBR-4.2 / OBR-4.3.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.LMHS.LMHS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.LMHS.LMHS_PARSED;

INSERT INTO EHRHUB.LMHS.LMHS_PARSED (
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
            WHEN pv1_1_3_4_1_1 = 'LIM' THEN 'LIM'
            WHEN pv1_1_3_4_1_1 = 'WHC' THEN 'WHC'
            WHEN pv1_1_3_4_1_1 = 'WPK' THEN 'WPK'
            WHEN pv1_1_3_4_1_1 = 'MP'  THEN 'MP'
            ELSE NULL
         END AS facility_code
        ,obr_1_21_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.LMHS.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_2_1_1 AS procedure_code
    ,obr_1_4_3_1_1 AS procedure_name
    ,obr_1_21_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(procedure_name) AS procedure_name,
       COUNT(department_code) AS department_code, COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id,
       COUNT(date_performed) AS date_performed, MIN(date_performed), MAX(date_performed)
FROM EHRHUB.LMHS.LMHS_PARSED
GROUP BY 1 ORDER BY 1;
