-- Build EHRHUB.KOOTENAI.KOOTENAI_PARSED from EHRHUB.KOOTENAI.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1). BOU/BGH and KH use different OBR field layouts.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.KOOTENAI.KOOTENAI_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.KOOTENAI.KOOTENAI_PARSED;

INSERT INTO EHRHUB.KOOTENAI.KOOTENAI_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'BOU' THEN 'BOU'
            WHEN msh_1_4_1_1_1 = 'BGH' THEN 'BGH'
            WHEN msh_1_4_1_1_1 = 'KH'  THEN 'KH'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.KOOTENAI.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('BOU', 'BGH') THEN obr_1_4_2_1_1
        WHEN facility_code = 'KH' THEN obr_1_4_1_1_1
        ELSE NULL
     END AS procedure_code
    ,CASE
        WHEN facility_code = 'KH' THEN obr_1_4_2_1_1
        ELSE NULL
     END AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,CASE
        WHEN facility_code IN ('BOU', 'BGH') THEN obr_1_27_4_1_1
        WHEN facility_code = 'KH' THEN obr_1_7_1_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(procedure_name) AS procedure_name,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.KOOTENAI.KOOTENAI_PARSED
GROUP BY 1 ORDER BY 1;
