-- Build EHRHUB.VRH.VRH_PARSED from EHRHUB.VRH.HL7_MESSAGES.
-- Single facility: every row is 'VRH' (no match criteria).
-- procedure_code from OBR-21, procedure_name from OBR-4.2, department_code from OBR-4.1.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.VRH.VRH_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.VRH.VRH_PARSED;

INSERT INTO EHRHUB.VRH.VRH_PARSED (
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
        -- VRH: no match criteria (all wildcard)
        ,'VRH' AS facility_code
        ,obr_1_21_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.VRH.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_21_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_4_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(procedure_name) AS procedure_name,
       COUNT(department_code) AS department_code, COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id,
       COUNT(date_performed) AS date_performed, MIN(date_performed), MAX(date_performed)
FROM EHRHUB.VRH.VRH_PARSED
GROUP BY 1 ORDER BY 1;
