-- Build EHRHUB.HOLYREDEEMER.HOLYREDEEMER_PARSED from EHRHUB.HOLYREDEEMER.HL7_MESSAGES.
-- Facility derived from PV1-10 (hospital service, pv1_1_10_1_1_1): WAR -> warminster, listed services -> holyredeemer.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.HOLYREDEEMER.HOLYREDEEMER_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.HOLYREDEEMER.HOLYREDEEMER_PARSED;

INSERT INTO EHRHUB.HOLYREDEEMER.HOLYREDEEMER_PARSED (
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
            WHEN pv1_1_10_1_1_1 IN ('HAH', 'TRN', 'FHC', 'ATU', 'RDC', 'SWC', 'CSR', 'OPD', 'MOU', 'NBN', 'ASC', 'DMH', 'SUR',
                                    'NEB', 'M2A', 'INF', 'HUS', 'GER', 'CAT', 'EMR', 'M4B', 'BHC', 'HLT', 'SDS', 'INT', 'EXR',
                                    'WHC', 'PUC', 'PDM', 'M1B', 'CCN', 'CTH', 'M2B', 'MAN', 'NTR', 'PRV', 'PAB', 'LFR', 'LF2',
                                    'LF3', 'PET', 'WDC', 'PDS', 'PA8', 'TCU', 'M3B', 'MUD', 'VAN', 'CRD', 'SMD', 'ACU', 'HOS',
                                    'SPC', 'SSU', 'OCH', 'OBV', 'POP', 'WCC', 'NIC', 'M3E', 'DIA', 'DYM', 'M3A', 'PUL', 'OBS',
                                    'MRI', 'BDR', 'PAT', 'MPC', 'MED', 'M3C', 'PAF', 'M4A', 'RIC', 'LPC') THEN 'holyredeemer'
            WHEN pv1_1_10_1_1_1 = 'WAR' THEN 'warminster'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.HOLYREDEEMER.HL7_MESSAGES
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
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.HOLYREDEEMER.HOLYREDEEMER_PARSED
GROUP BY 1 ORDER BY 1;
