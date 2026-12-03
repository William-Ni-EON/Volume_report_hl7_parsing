-- Build EHRHUB.GEISINGER.GEISINGER_PARSED from EHRHUB.GEISINGER.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1), with MSH-6 for ENDO_NOT_VALID.
-- NOTE: CASE order matters. The first branch maps GMC/KC1GMC/GCMC/GLH/GSWB/GSACH/GBH/GMCM/GJSH to 'ghs',
--       so the later per-facility branches for those codes (GMC, GCMC, GLHR, ...) never match.
--       Only GMV -> GMVMC is reachable below it. 'NOT_VALID' -> 'nghs' is also unreachable (duplicate test).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.GEISINGER.GEISINGER_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.GEISINGER.GEISINGER_PARSED;

INSERT INTO EHRHUB.GEISINGER.GEISINGER_PARSED (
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
            WHEN msh_1_4_1_1_1 IN ('GMC', 'KC1GMC', 'GCMC', 'GWV', 'GLH', 'GSWB', 'GSACH', 'GBH', 'GMCM', 'GJSH', 'KS', 'HZ') THEN 'ghs'
            WHEN msh_1_4_1_1_1 = 'ENDO_NOT_VALID'
                 AND msh_1_6_1_1_1 IN ('Site 001001', 'Site 001010', 'Site 001011', 'Site 001015', 'Site 001023',
                                       'Site 001004', 'Site 001017', 'Site 001006', 'Site 001012', 'Site 001016') THEN 'ghs'
            WHEN msh_1_4_1_1_1 = 'NOT_VALID' THEN 'geisinger'
            WHEN msh_1_4_1_1_1 = 'NOT_VALID' THEN 'nghs'
            WHEN msh_1_4_1_1_1 IN ('GMC', 'KC1GMC') THEN 'GMC'
            WHEN msh_1_4_1_1_1 = 'GCMC'  THEN 'GCMC'
            WHEN msh_1_4_1_1_1 = 'GMV'   THEN 'GMVMC'
            WHEN msh_1_4_1_1_1 = 'GLH'   THEN 'GLHR'
            WHEN msh_1_4_1_1_1 = 'GSWB'  THEN 'GSWB'
            WHEN msh_1_4_1_1_1 = 'GSACH' THEN 'GSACH'
            WHEN msh_1_4_1_1_1 = 'GBH'   THEN 'GBH'
            WHEN msh_1_4_1_1_1 = 'GMCM'  THEN 'GMCM'
            WHEN msh_1_4_1_1_1 = 'GJSH'  THEN 'GJSH'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_5_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.GEISINGER.HL7_MESSAGES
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
    ,CASE
        WHEN facility_code IN ('ghs', 'geisinger', 'nghs', 'GMC', 'GMVMC', 'GLHR', 'GSWB', 'GSACH', 'GBH', 'GMCM', 'GJSH') THEN obr_1_27_5_1_1
        WHEN facility_code = 'GCMC' THEN obr_1_7_1_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.GEISINGER.GEISINGER_PARSED
GROUP BY 1 ORDER BY 1;
