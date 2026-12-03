-- Build EHRHUB.FMOLHS.FMOL_PARSED from EHRHUB.FMOLHS.HL7_MESSAGES.
-- Facility derived from OBR-18 (obr_1_18_1_1_1); MSH-3 = 'RAMSOFT' maps to LKAPTIMG.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.FMOLHS.FMOL_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.FMOLHS.FMOL_PARSED;

INSERT INTO EHRHUB.FMOLHS.FMOL_PARSED (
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
            WHEN obr_1_18_1_1_1 IN ('SENMIM', 'SEMRIIM', 'SECTIM') THEN 'SECTIM'
            WHEN obr_1_18_1_1_1 IN ('LICTIMG', 'LIHVNNMIMG', 'LIMRIIMG') THEN 'LICTIMG'
            WHEN obr_1_18_1_1_1 IN ('LKLICMRIIM', 'LKLICCTIMG') THEN 'LKLICCTIMG'
            WHEN obr_1_18_1_1_1 IN ('LKLSUPSXCT', 'LKLSUPSXNM', 'LKLSUPSXMR') THEN 'LKLSUPSXMR'
            WHEN obr_1_18_1_1_1 IN ('LKLSUNCCT', 'LKLSUNCPE', 'NBCTIMG') THEN 'NBCTIMG'
            WHEN obr_1_18_1_1_1 IN ('LKCTIMG', 'LKMORIMG', 'LKNMIMG', 'LKMRIIMG') THEN 'LKMRIIMG'
            WHEN obr_1_18_1_1_1 IN ('SDMRIIMG', 'SDICT', 'SDMMIMRI', 'SDMMICT', 'SDIMRI', 'SDNMING', 'SDDPCT', 'SDCTIMG') THEN 'SDCTIMG'
            WHEN obr_1_18_1_1_1 = 'LKAMRIMG' THEN 'LKAMRIMG'
            WHEN msh_1_3_1_1_1 = 'RAMSOFT' THEN 'LKAPTIMG'
            WHEN obr_1_18_1_1_1 = 'LKAPTIMG' THEN 'LKAPTIMG'
            WHEN obr_1_18_1_1_1 IN ('AHCT', 'AH RAD', 'AHUSIMG') THEN 'AHCT'
            WHEN obr_1_18_1_1_1 = 'LRCT' THEN 'LRCT'
            WHEN obr_1_18_1_1_1 = 'LRSMICT' THEN 'LRSMICT'
            WHEN obr_1_18_1_1_1 IN ('LRACCCT', 'LRACCMR') THEN 'LRACCCT'
            WHEN obr_1_18_1_1_1 IN ('ANXRIMG', 'ANCTIMG', 'ANUSIMG', 'ANBIMG', 'ANMRIIMG', 'ANNMIMG') THEN 'ANXRIMG'
            ELSE NULL
         END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.FMOLHS.HL7_MESSAGES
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
FROM EHRHUB.FMOLHS.FMOL_PARSED
GROUP BY 1 ORDER BY 1;
