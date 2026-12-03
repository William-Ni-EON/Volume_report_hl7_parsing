-- Build EHRHUB.WAKEMED.WAKEMED_PARSED from EHRHUB.WAKEMED.HL7_MESSAGES.
-- Facility derived from PV1-3.4 (pv1_1_3_4_1_1).
-- NOTE: source mapping had unbalanced quotes ('36'', '10040'', '8'', '1''); interpreted as '36', '10040', '8', '1'.
-- NOTE (2026-11-12): WAKEMED.HL7_MESSAGES is empty (2025 rows deleted, no 2026 export yet).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.WAKEMED.WAKEMED_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.WAKEMED.WAKEMED_PARSED;

INSERT INTO EHRHUB.WAKEMED.WAKEMED_PARSED (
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
            WHEN pv1_1_3_4_1_1 = '36'    THEN 'MPC'
            WHEN pv1_1_3_4_1_1 = '10040' THEN 'WHP'
            WHEN pv1_1_3_4_1_1 = 'RR'    THEN 'RR'
            WHEN pv1_1_3_4_1_1 = 'P'     THEN 'WMRMP'
            WHEN pv1_1_3_4_1_1 = 'M'     THEN 'WMBCH'
            WHEN pv1_1_3_4_1_1 = 'Q'     THEN 'WMGH'
            WHEN pv1_1_3_4_1_1 = 'I'     THEN 'WMAH'
            WHEN pv1_1_3_4_1_1 = 'N'     THEN 'WMN'
            WHEN pv1_1_3_4_1_1 = '8'     THEN 'WMC'
            WHEN pv1_1_3_4_1_1 = '1'     THEN 'WMR'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.WAKEMED.HL7_MESSAGES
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
FROM EHRHUB.WAKEMED.WAKEMED_PARSED
GROUP BY 1 ORDER BY 1;
