-- Build EHRHUB.MEMORIAL1.MEMORIAL1_PARSED from EHRHUB.MEMORIAL1.HL7_MESSAGES.
-- Facility derived from PV1-3.1 (point of care, pv1_1_3_1_1_1).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.MEMORIAL1.MEMORIAL1_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.MEMORIAL1.MEMORIAL1_PARSED;

INSERT INTO EHRHUB.MEMORIAL1.MEMORIAL1_PARSED (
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
            WHEN pv1_1_3_1_1_1 IN ('07CT', '07DR', '07FL', '07NM', '07FO', '07MR', '07MY', '07PS', '07RA', '07US', '07ED',
                                   '07EE', '07EH', '07PA', '07IL', '07OC', '07RT', '07PE', 'LUHLWI', '07OM', '07EF', '07NS',
                                   '07IA', '07OB', '07LIPC', '07POC', '07PL', '07FR', '07RG', '07MA', '07IF', '07CS',
                                   'RHCCTS', 'REM', 'EICU') THEN 'MEMHOSP'
            WHEN pv1_1_3_1_1_1 IN ('07CC', '07DC', '07DUCC', '07MC', '07MG', '07RO', '07UC', '07BD', '07FG') THEN 'MEMCG'
            WHEN pv1_1_3_1_1_1 = '07DD' THEN 'MEMDMC'
            WHEN pv1_1_3_1_1_1 IN ('07DORU', '07DU', '07DUCU', '07MB', '07UG', '07FMU', '07UU') THEN 'MEMURB'
            ELSE NULL
         END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM EHRHUB.MEMORIAL1.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(mrn) AS mrn,
       COUNT(ordering_provider_npi) AS npi, COUNT(visit_patient_class) AS patient_class,
       COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.MEMORIAL1.MEMORIAL1_PARSED
GROUP BY 1 ORDER BY 1;
