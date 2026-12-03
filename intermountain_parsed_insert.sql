-- Build EHRHUB.INTERMOUNTAIN.INTERMOUNTAIN_PARSED from EHRHUB.INTERMOUNTAIN.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1). MRN comes from PID-3.1 repetition 2 (pid_1_3_1_2_1).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.INTERMOUNTAIN.INTERMOUNTAIN_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.INTERMOUNTAIN.INTERMOUNTAIN_PARSED;

INSERT INTO EHRHUB.INTERMOUNTAIN.INTERMOUNTAIN_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'EGSMC' THEN 'goodsam'
            WHEN msh_1_4_1_1_1 = 'EHRH'  THEN 'holyrosary'
            WHEN msh_1_4_1_1_1 = 'ELMC'  THEN 'lutheran'
            WHEN msh_1_4_1_1_1 = 'EPVB'  THEN 'plattevalley'
            WHEN msh_1_4_1_1_1 = 'ESJB'  THEN 'stjames'
            WHEN msh_1_4_1_1_1 = 'ESJH'  THEN 'stjoseph'
            WHEN msh_1_4_1_1_1 = 'ESMG'  THEN 'stmary'
            WHEN msh_1_4_1_1_1 IN ('ESVB', 'SVHN') THEN 'stvincent'
            ELSE NULL
         END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_2_1
    FROM EHRHUB.INTERMOUNTAIN.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_2_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(department_code) AS department_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.INTERMOUNTAIN.INTERMOUNTAIN_PARSED
GROUP BY 1 ORDER BY 1;
