-- Build EHRHUB.KRHC.KRHC_PARSED from EHRHUB.KRHC.HL7_MESSAGES (Kalispell Regional / Logan Health).
-- Facility derived from MSH-6 (receiving facility, msh_1_6_1_1_1).
-- HCNW/NVH/SJLH/CFVH/NRMC: department = OBR-4.3, date = OBR-6. PMC/MMC: no department, date = OBR-27.4.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.KRHC.KRHC_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.KRHC.KRHC_PARSED;

INSERT INTO EHRHUB.KRHC.KRHC_PARSED (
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
            WHEN msh_1_6_1_1_1 IN ('CFC', 'HCNW', 'URO', 'SLCH', 'BCH', 'BSFM', 'NOSM', 'FHC', 'WDC', 'NWFM', 'NSC',
                                   'FVOC', 'KAL', 'PHC', 'MPC', 'WSMC', 'EVC') THEN 'HCNW'
            WHEN msh_1_6_1_1_1 IN ('NVH', 'EPC', 'GMA') THEN 'NVH'
            WHEN msh_1_6_1_1_1 = 'SJLH' THEN 'SJLH'
            WHEN msh_1_6_1_1_1 = 'PMC'  THEN 'PMC'
            WHEN msh_1_6_1_1_1 IN ('BHC', 'MRC', 'LMC', 'TMC', 'PCH', 'MMC') THEN 'MMC'
            WHEN msh_1_6_1_1_1 IN ('HSC', 'CFVH', 'FFM') THEN 'CFVH'
            WHEN msh_1_6_1_1_1 = 'NRMC' THEN 'NRMC'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.KRHC.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,CASE
        WHEN facility_code IN ('HCNW', 'NVH', 'SJLH', 'CFVH', 'NRMC') THEN obr_1_4_3_1_1
        ELSE NULL
     END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,CASE
        WHEN facility_code IN ('HCNW', 'NVH', 'SJLH', 'CFVH', 'NRMC') THEN obr_1_6_1_1_1
        WHEN facility_code IN ('PMC', 'MMC') THEN obr_1_27_4_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(department_code) AS department_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.KRHC.KRHC_PARSED
GROUP BY 1 ORDER BY 1;
