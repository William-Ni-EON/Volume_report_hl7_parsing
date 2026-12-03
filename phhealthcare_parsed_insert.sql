-- Build EHRHUB.PHHEALTHCARE.PHHEALTH_PARSED from EHRHUB.PHHEALTHCARE.HL7_MESSAGES.
-- Single facility: every row is 'dubois' (no match criteria).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.PHHEALTHCARE.PHHEALTH_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.PHHEALTHCARE.PHHEALTH_PARSED;

INSERT INTO EHRHUB.PHHEALTHCARE.PHHEALTH_PARSED (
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
        -- dubois: no match criteria (all wildcard)
        ,'dubois' AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.PHHEALTHCARE.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(department_code) AS department_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.PHHEALTHCARE.PHHEALTH_PARSED
GROUP BY 1 ORDER BY 1;
