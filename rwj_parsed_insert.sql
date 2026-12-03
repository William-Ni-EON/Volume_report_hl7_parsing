-- Build EHRHUB.RWJ.RWJ_PARSED from EHRHUB.RWJ.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1). MMC uses OBR-2 for exam_id; rwj uses OBR-7 for date_performed.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.RWJ.RWJ_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.RWJ.RWJ_PARSED;

INSERT INTO EHRHUB.RWJ.RWJ_PARSED (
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
            WHEN msh_1_4_1_1_1 IN ('SBMC', 'CBMC', 'ACC') THEN 'rwj'
            WHEN msh_1_4_1_1_1 = 'JCMC' THEN 'JCMC'
            WHEN msh_1_4_1_1_1 = 'MMC'  THEN 'MMC'
            WHEN msh_1_4_1_1_1 = 'MSC'  THEN 'MSC'
            WHEN msh_1_4_1_1_1 = 'CMC'  THEN 'CMC'
            WHEN msh_1_4_1_1_1 = 'HAM'  THEN 'HAM'
            WHEN msh_1_4_1_1_1 = 'NBI'  THEN 'NBI'
            WHEN msh_1_4_1_1_1 = 'SOM'  THEN 'SOM'
            WHEN msh_1_4_1_1_1 = 'NBUH' THEN 'NBUH'
            WHEN msh_1_4_1_1_1 = 'CMMC' THEN 'CMMC'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.RWJ.HL7_MESSAGES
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
        WHEN facility_code IN ('rwj', 'JCMC', 'MSC', 'CMC', 'HAM', 'NBI', 'SOM', 'NBUH', 'CMMC') THEN obr_1_3_1_1_1
        WHEN facility_code = 'MMC' THEN obr_1_2_1_1_1
        ELSE NULL
     END AS exam_id
    ,CASE
        WHEN facility_code = 'rwj' THEN obr_1_7_1_1_1
        WHEN facility_code IN ('JCMC', 'MMC', 'MSC', 'CMC', 'HAM', 'NBI', 'SOM', 'NBUH', 'CMMC') THEN obr_1_27_4_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.RWJ.RWJ_PARSED
GROUP BY 1 ORDER BY 1;
