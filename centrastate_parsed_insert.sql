-- Build EHRHUB.CENTRASTATE.CENTRASTATE_PARSED from EHRHUB.CENTRASTATE.HL7_MESSAGES.
-- Facility from index_name (+ PV1-3.3 for princeton). The '-yearly-YYYY' suffix used by the
-- current exports is stripped so the CASE matches the base index name.
-- NOTE (2026-11-12): no centrastate/princeton files exist in s3://eon-snowflake-source/ehrhub/,
--       so HL7_MESSAGES is empty and this produces 0 rows until the 2026 export is delivered.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.CENTRASTATE.CENTRASTATE_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.CENTRASTATE.CENTRASTATE_PARSED;

INSERT INTO EHRHUB.CENTRASTATE.CENTRASTATE_PARSED (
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
            WHEN index_name = 'princeton' AND pv1_1_3_3_1_1 = '105' THEN 'freehold'
            WHEN index_name = 'princeton' AND pv1_1_3_3_1_1 = '107' THEN 'marlborough'
            WHEN index_name = 'centrastate-main' THEN 'centrastate'
            ELSE NULL
         END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM (SELECT * REPLACE (REGEXP_REPLACE(index_name, '-yearly-[0-9]{4}$', '') AS index_name)
          FROM EHRHUB.CENTRASTATE.HL7_MESSAGES)
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,CASE
        WHEN facility_code = 'centrastate' THEN NULL
        WHEN facility_code IN ('freehold', 'marlborough') THEN obr_1_24_1_1_1
        ELSE NULL
     END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,CASE
        WHEN facility_code = 'centrastate' THEN obr_1_3_1_1_1
        WHEN facility_code IN ('freehold', 'marlborough') THEN obr_1_2_1_1_1
        ELSE NULL
     END AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(mrn) AS mrn,
       COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.CENTRASTATE.CENTRASTATE_PARSED
GROUP BY 1 ORDER BY 1;
