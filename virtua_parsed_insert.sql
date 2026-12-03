-- Build EHRHUB.VIRTUA.VIRTUA_PARSED from EHRHUB.VIRTUA.HL7_MESSAGES.
-- Facility derived from PV1-3.4 (pv1_1_3_4_1_1); VMG split by PV1-3.1 (point of care).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.VIRTUA.VIRTUA_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.VIRTUA.VIRTUA_PARSED;

INSERT INTO EHRHUB.VIRTUA.VIRTUA_PARSED (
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
            WHEN pv1_1_3_4_1_1 = 'BERH' THEN 'BERH'
            WHEN pv1_1_3_4_1_1 = 'CAMH' THEN 'CAMH'
            WHEN pv1_1_3_4_1_1 = 'VMG' AND pv1_1_3_1_1_1 = 'LRADCHHW' THEN 'LRADCHHW-VMG'
            WHEN pv1_1_3_4_1_1 = 'OLLH' THEN 'OLLH'
            WHEN pv1_1_3_4_1_1 = 'MARH' THEN 'MARH'
            WHEN pv1_1_3_4_1_1 = 'MEMH' THEN 'MEMH'
            WHEN pv1_1_3_4_1_1 = 'VMG' AND pv1_1_3_1_1_1 = 'WRADNHHW' THEN 'WRADNHHW-VMG'
            WHEN pv1_1_3_4_1_1 = 'VORH' THEN 'VORH'
            WHEN pv1_1_3_4_1_1 = 'WILH' THEN 'WILH'
            ELSE NULL
         END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.VIRTUA.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(department_code) AS department_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.VIRTUA.VIRTUA_PARSED
GROUP BY 1 ORDER BY 1;
