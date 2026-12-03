-- Build EHRHUB.ASPIRUS.ASPIRUS_PARSED from EHRHUB.ASPIRUS.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.ASPIRUS.ASPIRUS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.ASPIRUS.ASPIRUS_PARSED;

INSERT INTO EHRHUB.ASPIRUS.ASPIRUS_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'ARHADH'  THEN 'DOCC'
            WHEN msh_1_4_1_1_1 = 'ADS'     THEN 'DSH'
            WHEN msh_1_4_1_1_1 = 'AER'     THEN 'ERH'
            WHEN msh_1_4_1_1_1 = 'HYM'     THEN 'HYMC'
            WHEN msh_1_4_1_1_1 = 'AIRH1'   THEN 'IRH'
            WHEN msh_1_4_1_1_1 = 'AIWH1'   THEN 'IWH'
            WHEN msh_1_4_1_1_1 = 'AKH1'    THEN 'KEWH'
            WHEN msh_1_4_1_1_1 = 'ALH1'    THEN 'LANH'
            WHEN msh_1_4_1_1_1 = 'AMH1'    THEN 'MEDH'
            WHEN msh_1_4_1_1_1 = 'AMR'     THEN 'MERH'
            WHEN msh_1_4_1_1_1 = 'AOH1'    THEN 'ONTH'
            WHEN msh_1_4_1_1_1 = 'APH'     THEN 'PLOH'
            WHEN msh_1_4_1_1_1 = 'ARRC1'   THEN 'RHCL'
            WHEN msh_1_4_1_1_1 = 'ARN'     THEN 'RHIH'
            WHEN msh_1_4_1_1_1 = 'ARHH'    THEN 'RIVH'
            WHEN msh_1_4_1_1_1 = 'ASP'     THEN 'SPH'
            WHEN msh_1_4_1_1_1 = 'ASH'     THEN 'STAH'
            WHEN msh_1_4_1_1_1 = 'ATH'     THEN 'TOMH'
            WHEN msh_1_4_1_1_1 = 'AWC3D'   THEN 'WAUC'
            WHEN msh_1_4_1_1_1 = 'WH'      THEN 'WAUH'
            WHEN msh_1_4_1_1_1 = 'AWCWEST' THEN 'WCC'
            WHEN msh_1_4_1_1_1 = 'AWC'     THEN 'WESC'
            WHEN msh_1_4_1_1_1 = 'WHAI'    THEN 'WIC'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.ASPIRUS.HL7_MESSAGES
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
FROM EHRHUB.ASPIRUS.ASPIRUS_PARSED
GROUP BY 1 ORDER BY 1;
