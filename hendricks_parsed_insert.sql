-- Build EHRHUB.HENDRICKS.HENDRICKS_PARSED from EHRHUB.HENDRICKS.HL7_MESSAGES.
-- Facility derived from PV1-3.4 (pv1_1_3_4_1_1), matching both HRH* codes and short codes.
-- NOTE (2026-11-12): no hendricks files exist in s3://eon-snowflake-source/ehrhub/,
--       so HL7_MESSAGES is empty and this produces 0 rows until the 2026 export is delivered.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.HENDRICKS.HENDRICKS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.HENDRICKS.HENDRICKS_PARSED;

INSERT INTO EHRHUB.HENDRICKS.HENDRICKS_PARSED (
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
            WHEN pv1_1_3_4_1_1 IN ('HRHIA', 'AVN') THEN 'AVN'
            WHEN pv1_1_3_4_1_1 IN ('HRHCB', 'BRN') THEN 'BRN'
            WHEN pv1_1_3_4_1_1 IN ('HRHOD', 'DAN') THEN 'DAN'
            WHEN pv1_1_3_4_1_1 IN ('HRHIC', 'PLN') THEN 'PLN'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.HENDRICKS.HL7_MESSAGES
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
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.HENDRICKS.HENDRICKS_PARSED
GROUP BY 1 ORDER BY 1;
