-- Build EHRHUB.HSHS.HSHS_PARSED from EHRHUB.HSHS.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1). SJH uses a different OBR field layout.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.HSHS.HSHS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.HSHS.HSHS_PARSED;

INSERT INTO EHRHUB.HSHS.HSHS_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'SJS'  THEN 'SJS'
            WHEN msh_1_4_1_1_1 = 'GSS'  THEN 'GSS'
            WHEN msh_1_4_1_1_1 = 'HFG'  THEN 'HFG'
            WHEN msh_1_4_1_1_1 = 'SAE'  THEN 'SAE'
            WHEN msh_1_4_1_1_1 = 'SEO'  THEN 'SEO'
            WHEN msh_1_4_1_1_1 = 'SFL'  THEN 'SFL'
            WHEN msh_1_4_1_1_1 = 'SJH'  THEN 'SJH'
            WHEN msh_1_4_1_1_1 = 'SMD'  THEN 'SMD'
            WHEN msh_1_4_1_1_1 = 'SVGB' THEN 'SVGB'
            WHEN msh_1_4_1_1_1 = 'SNS'  THEN 'SNS'
            WHEN msh_1_4_1_1_1 = 'SCO'  THEN 'SCO'
            WHEN msh_1_4_1_1_1 = 'SHEC' THEN 'SHEC'
            WHEN msh_1_4_1_1_1 = 'SJCF' THEN 'SJCF'
            WHEN msh_1_4_1_1_1 = 'SJB'  THEN 'SJB'
            WHEN msh_1_4_1_1_1 = 'SMGB' THEN 'SMGB'
            ELSE NULL
         END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_24_1_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM EHRHUB.HSHS.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_4_1_1_1
        WHEN facility_code = 'SJH' THEN obr_1_4_2_1_1
        ELSE NULL
     END AS procedure_code
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_4_2_1_1
        WHEN facility_code = 'SJH' THEN obr_1_4_3_1_1
        ELSE NULL
     END AS procedure_name
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_24_1_1_1
        ELSE NULL
     END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,CASE WHEN facility_code = 'SJH' THEN obr_1_16_1_1_1 ELSE NULL END AS ordering_provider_npi
    ,CASE WHEN facility_code = 'SJH' THEN obr_1_16_3_1_1 ELSE NULL END AS ordering_provider_first_name
    ,CASE WHEN facility_code = 'SJH' THEN obr_1_16_2_1_1 ELSE NULL END AS ordering_provider_last_name
    ,CASE WHEN facility_code = 'SJH' THEN pv1_1_2_1_1_1 ELSE NULL END AS visit_patient_class
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_3_1_1_1
        WHEN facility_code = 'SJH' THEN obr_1_2_1_1_1
        ELSE NULL
     END AS exam_id
    ,obr_1_6_1_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(department_code) AS department_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       COUNT(ordering_provider_npi) AS npi, MIN(date_performed), MAX(date_performed)
FROM EHRHUB.HSHS.HSHS_PARSED
GROUP BY 1 ORDER BY 1;
