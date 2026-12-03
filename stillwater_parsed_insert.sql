-- Build EHRHUB.STILLWATER.STILLWATER_PARSED from EHRHUB.STILLWATER.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1) combined with PV1-3.1 (point of care).
-- Procedure code/name from OBR-4.2 / OBR-4.3, exam_id from OBR-18.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.STILLWATER.STILLWATER_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.STILLWATER.STILLWATER_PARSED;

INSERT INTO EHRHUB.STILLWATER.STILLWATER_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'BLK'  AND pv1_1_3_1_1_1 IN ('BLED', 'ED HOLD') THEN 'BLK'
            WHEN msh_1_4_1_1_1 = 'BRH'  AND pv1_1_3_1_1_1 = 'B.ED'       THEN 'BLK'
            WHEN msh_1_4_1_1_1 = 'PMH'  AND pv1_1_3_1_1_1 = 'PMD'        THEN 'PMH'
            WHEN msh_1_4_1_1_1 = 'STW'  AND pv1_1_3_1_1_1 = 'ED'         THEN 'STW'
            WHEN msh_1_4_1_1_1 = 'STW'  AND pv1_1_3_1_1_1 = 'SCCPET'     THEN 'SCC'
            WHEN msh_1_4_1_1_1 = 'SMPC' AND pv1_1_3_1_1_1 = 'RAD.CUSH'   THEN 'CPC'
            WHEN msh_1_4_1_1_1 = 'STW'  AND pv1_1_3_1_1_1 = 'WOMENS 1ST' THEN 'WF'
            WHEN msh_1_4_1_1_1 = 'STW'  AND pv1_1_3_1_1_1 = 'ORTHOK'     THEN 'OOS'
            WHEN msh_1_4_1_1_1 = 'STW'  AND pv1_1_3_1_1_1 = 'SMPC'       THEN 'PC'
            ELSE NULL
         END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_18_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM EHRHUB.STILLWATER.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_2_1_1 AS procedure_code
    ,obr_1_4_3_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_18_1_1_1 AS exam_id
    ,obr_1_6_1_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(mrn) AS mrn,
       COUNT(ordering_provider_npi) AS npi, COUNT(visit_patient_class) AS patient_class,
       COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.STILLWATER.STILLWATER_PARSED
GROUP BY 1 ORDER BY 1;
