-- Build EHRHUB.ARDENT.ARDENT_PARSED from EHRHUB.ARDENT.HL7_MESSAGES.
-- Facility derived from PV1-3.4 (pv1_1_3_4_1_1).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.ARDENT.ARDENT_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.ARDENT.ARDENT_PARSED;

INSERT INTO EHRHUB.ARDENT.ARDENT_PARSED (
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
            WHEN pv1_1_3_4_1_1 = '51UTHN' THEN 'UTHTN'
            WHEN pv1_1_3_4_1_1 = '50UTHT' THEN 'UTHT'
            WHEN pv1_1_3_4_1_1 = '50UTHA' THEN 'UTHA'
            WHEN pv1_1_3_4_1_1 = '50UTHC' THEN 'UTHC'
            WHEN pv1_1_3_4_1_1 = '50UTHH' THEN 'UTHH'
            WHEN pv1_1_3_4_1_1 = '50UTHJ' THEN 'UTHJ'
            WHEN pv1_1_3_4_1_1 = '50UTHP' THEN 'UTHP'
            WHEN pv1_1_3_4_1_1 = '50UTHQ' THEN 'UTHQ'
            WHEN pv1_1_3_4_1_1 = '2BMC'   THEN 'BMC'
            WHEN pv1_1_3_4_1_1 = '2HHC'   THEN 'HHCL'
            WHEN pv1_1_3_4_1_1 = '2CRH'   THEN 'HHCU'
            WHEN pv1_1_3_4_1_1 = '2HEN'   THEN 'HHH'
            WHEN pv1_1_3_4_1_1 = '2HHP'   THEN 'HHP'
            WHEN pv1_1_3_4_1_1 = '2HHS'   THEN 'HHS'
            WHEN pv1_1_3_4_1_1 = '2HMC'   THEN 'HMC'
            WHEN pv1_1_3_4_1_1 = '2TSS'   THEN 'TSSH'
            WHEN pv1_1_3_4_1_1 = '42MMC'  THEN 'MMC'
            WHEN pv1_1_3_4_1_1 = '43PVC'  THEN 'PVMC'
            WHEN pv1_1_3_4_1_1 = '40UKH'  THEN 'UKSF'
            WHEN pv1_1_3_4_1_1 = '41PMC'  THEN 'PMC'
            WHEN pv1_1_3_4_1_1 = '1LMC'   THEN 'LMC'
            WHEN pv1_1_3_4_1_1 = '1RRH'   THEN 'LRHROS'
            WHEN pv1_1_3_4_1_1 = '1LRH'   THEN 'LRH'
            WHEN pv1_1_3_4_1_1 = '1LWS'   THEN 'LWH'
            WHEN pv1_1_3_4_1_1 = '1LWH'   THEN 'LWOM'
            WHEN pv1_1_3_4_1_1 = '3BSA'   THEN 'BSAH'
            WHEN pv1_1_3_4_1_1 = '3HCC'   THEN 'HCC'
            WHEN pv1_1_3_4_1_1 = '3PAN'   THEN 'PSHAIC'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.ARDENT.HL7_MESSAGES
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
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(mrn) AS mrn,
       COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.ARDENT.ARDENT_PARSED
GROUP BY 1 ORDER BY 1;
