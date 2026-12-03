-- Build EHRHUB.HCA.HCA_PARSED from EHRHUB.HCA.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1); COCZS split by ORC-13 (ordering location).
-- NOTE: for COCZS, rows with orc_1_13_2_1_1 IS NULL do not satisfy NOT IN ('BMER','SWER')
--       (NULL comparison), so they get facility_code NULL rather than 'COCZS'.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.HCA.HCA_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.HCA.HCA_PARSED;

INSERT INTO EHRHUB.HCA.HCA_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'COCSR'  THEN 'COCSR'
            WHEN msh_1_4_1_1_1 = 'COCAA'  THEN 'COCAA'
            WHEN msh_1_4_1_1_1 = 'COCNB'  THEN 'COCNB'
            WHEN msh_1_4_1_1_1 = 'COCUB'  THEN 'COCUB'
            WHEN msh_1_4_1_1_1 = 'COCYE'  THEN 'COCYE'
            WHEN msh_1_4_1_1_1 = 'COCWY'  THEN 'COCWY'
            WHEN msh_1_4_1_1_1 = 'COCGHA' THEN 'COCGHA'
            WHEN msh_1_4_1_1_1 = 'COCZS' AND orc_1_13_1_1_1 = 'COCZS' AND orc_1_13_2_1_1 = 'BMER' THEN 'COCZS-BMER'
            WHEN msh_1_4_1_1_1 = 'COCZS' AND orc_1_13_1_1_1 = 'COCZS' AND orc_1_13_2_1_1 = 'SWER' THEN 'COCZS-SWER'
            WHEN msh_1_4_1_1_1 = 'COCZS' AND orc_1_13_2_1_1 NOT IN ('BMER', 'SWER') THEN 'COCZS'
            ELSE NULL
         END AS facility_code
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_7_1_1_1
        ,obx_1_3_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.HCA.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_4_3_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obx_1_3_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(department_code) AS department_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.HCA.HCA_PARSED
GROUP BY 1 ORDER BY 1;
