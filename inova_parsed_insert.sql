-- Build EHRHUB.INOVA.INOVA_PARSED from EHRHUB.INOVA.HL7_MESSAGES.
-- Facility derived from PV1-3.7 (building), with PV1-3.1 (point of care) splitting FH, AH and FOH.
-- NOTE: the FH/AH/FOH fallback branches use NOT IN on pv1_1_3_1_1_1, so rows where that field
--       is NULL get facility_code NULL (NULL comparison).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.INOVA.INOVA_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.INOVA.INOVA_PARSED;

INSERT INTO EHRHUB.INOVA.INOVA_PARSED (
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
            WHEN pv1_1_3_1_1_1 IN ('ICGVCT', 'ICGVDE', 'ICGVDR', 'ICGVMM', 'ICGVUS') AND pv1_1_3_7_1_1 = 'FH' THEN 'GAINS'
            WHEN pv1_1_3_7_1_1 = 'IHS' THEN 'FFAXH'
            WHEN pv1_1_3_1_1_1 IN ('AXIMCT', 'AHIDG', 'AXIMM', 'AXIMC', 'AXIUS') AND pv1_1_3_7_1_1 = 'AH' THEN 'MARKC'
            WHEN pv1_1_3_1_1_1 IN ('2ITC', '2IDC', '2IMC') AND pv1_1_3_7_1_1 = 'FOH' THEN 'ADVFO'
            WHEN pv1_1_3_7_1_1 = 'LH'  THEN 'LDH'
            WHEN pv1_1_3_7_1_1 = 'MVH' THEN 'MVERH'
            WHEN pv1_1_3_7_1_1 = 'AA'  THEN 'ASHHP'
            WHEN pv1_1_3_7_1_1 = 'AF'  THEN 'FCER'
            WHEN pv1_1_3_7_1_1 = 'FSM' THEN 'HPFS'
            WHEN pv1_1_3_7_1_1 = 'CN'  THEN 'LEEC'
            WHEN pv1_1_3_7_1_1 = 'AL'  THEN 'LORHP'
            WHEN pv1_1_3_7_1_1 = 'AR'  THEN 'RHER'
            WHEN pv1_1_3_7_1_1 = 'OK'  THEN 'OAKC'
            WHEN pv1_1_3_7_1_1 = 'FXE' THEN 'SCHAR'
            WHEN pv1_1_3_7_1_1 = 'FH'  AND pv1_1_3_1_1_1 NOT IN ('ICGVCT', 'ICGVDE', 'ICGVDR', 'ICGVMM', 'ICGVUS') THEN 'FFAXH'
            WHEN pv1_1_3_7_1_1 = 'AH'  AND pv1_1_3_1_1_1 NOT IN ('AXIMCT', 'AHIDG', 'AXIMM', 'AXIMC', 'AXIUS') THEN 'ALXH'
            WHEN pv1_1_3_7_1_1 = 'FOH' AND pv1_1_3_1_1_1 NOT IN ('2ITC', '2IDC', '2IMC') THEN 'FAOKH'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.INOVA.HL7_MESSAGES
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
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.INOVA.INOVA_PARSED
GROUP BY 1 ORDER BY 1;
