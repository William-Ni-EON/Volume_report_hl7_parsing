-- Build EHRHUB.TIDELANDS.TIDELANDS_PARSED from EHRHUB.TIDELANDS.HL7_MESSAGES.
-- Facility derived from PV1-3.1 (point of care, pv1_1_3_1_1_1).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.TIDELANDS.TIDELANDS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.TIDELANDS.TIDELANDS_PARSED;

INSERT INTO EHRHUB.TIDELANDS.TIDELANDS_PARSED (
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
            WHEN pv1_1_3_1_1_1 = 'THIMGMPE' THEN 'THIMGMPE'
            WHEN pv1_1_3_1_1_1 = 'THIMGLB'  THEN 'THIMGLB'
            WHEN pv1_1_3_1_1_1 = 'THIMGMC'  THEN 'THIMGMC'
            WHEN pv1_1_3_1_1_1 = 'TGMHPL'   THEN 'TGMHPL'
            WHEN pv1_1_3_1_1_1 = 'TWCHPL'   THEN 'TWCHPL'
            ELSE NULL
         END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM EHRHUB.TIDELANDS.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(mrn) AS mrn,
       COUNT(ordering_provider_npi) AS npi, COUNT(visit_patient_class) AS patient_class,
       COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.TIDELANDS.TIDELANDS_PARSED
GROUP BY 1 ORDER BY 1;
