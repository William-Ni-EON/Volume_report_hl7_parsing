-- Build EHRHUB.LCMC.LCMC_PARSED from EHRHUB.LCMC.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1); TI split by PV1-3.1 (point of care).
-- NOTE: the TINF branch uses NOT IN on pv1_1_3_1_1_1, so TI rows where that field is NULL
--       get facility_code NULL (NULL comparison).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.LCMC.LCMC_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.LCMC.LCMC_PARSED;

INSERT INTO EHRHUB.LCMC.LCMC_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'EJ'  THEN 'EJMC'
            WHEN msh_1_4_1_1_1 = 'UMC' THEN 'UMCNO'
            WHEN msh_1_4_1_1_1 = 'TI' AND pv1_1_3_1_1_1 IN ('TIRADPIMAM', 'TIRADPIMRI', 'TITPIC', 'TITPICXR', 'TITPICCT') THEN 'TPIC'
            WHEN msh_1_4_1_1_1 = 'TI' AND pv1_1_3_1_1_1 = 'TITICBRECLN' THEN 'TBCC'
            WHEN msh_1_4_1_1_1 = 'TI' AND pv1_1_3_1_1_1 NOT IN ('TIRADPIMAM', 'TIRADPIMRI', 'TITPIC', 'TITPICXR', 'TITPICCT', 'TITICBRECLN') THEN 'TINF'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.LCMC.HL7_MESSAGES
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
FROM EHRHUB.LCMC.LCMC_PARSED
GROUP BY 1 ORDER BY 1;
