-- Build EHRHUB.CHRISTUS.CHRISTUS_PARSED from EHRHUB.CHRISTUS.HL7_MESSAGES.
-- Facility derived from PV1-3.7 (building name), with PV1-3.1 to exclude RBC from OSMI.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.CHRISTUS.CHRISTUS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.CHRISTUS.CHRISTUS_PARSED;

INSERT INTO EHRHUB.CHRISTUS.CHRISTUS_PARSED (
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
            WHEN pv1_1_3_7_1_1 = 'Douglas Trinity Clinic' THEN 'DOUG'
            WHEN pv1_1_3_7_1_1 = 'Herrington Ornelas Health Park' THEN 'HOHP'
            WHEN pv1_1_3_7_1_1 = 'Louis and Peaches Owen Heart Hospital' THEN 'LPOHH'
            WHEN pv1_1_3_7_1_1 = 'South Tyler Hospital' THEN 'MFHST'
            WHEN pv1_1_3_7_1_1 = 'Trinity Mother Frances' THEN 'MFHT'
            WHEN pv1_1_3_7_1_1 = 'RBC Ross Breast Center' THEN 'RBC'
            WHEN pv1_1_3_7_1_1 = 'Health Park Plaza' THEN 'TCHPP'
            WHEN pv1_1_3_7_1_1 = 'Manhatton Trinity Clinic' THEN 'TCMAN'
            WHEN pv1_1_3_7_1_1 = 'Broadway Commons Trinity Clinic' THEN 'TCSBC'
            WHEN pv1_1_3_7_1_1 = 'Orthopedics and Sports Medicine Institute' AND COALESCE(pv1_1_3_1_1_1, '') != 'RBC' THEN 'OSMI'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.CHRISTUS.HL7_MESSAGES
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
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(mrn) AS mrn,
       COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.CHRISTUS.CHRISTUS_PARSED
GROUP BY 1 ORDER BY 1;
