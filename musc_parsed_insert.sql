-- Build EHRHUB.MUSC.MUSC_PARSED from EHRHUB.MUSC.HL7_MESSAGES.
-- Facility derived from OBR-19 (obr_1_19_1_1_1) code lists; remaining rows by MSH-4.2 (CDT/CNE/KER)
-- or PV1-3.4 (MBEI -> BARN, MOBH -> ORBG).
-- NOTE: the fallback branches use NOT IN on obr_1_19_1_1_1, so rows where OBR-19 is NULL
--       get facility_code NULL (NULL comparison).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.MUSC.MUSC_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.MUSC.MUSC_PARSED;

INSERT INTO EHRHUB.MUSC.MUSC_PARSED (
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
            WHEN obr_1_19_1_1_1 IN ('02CHCT', 'CMCT') THEN 'CMCT'
            WHEN obr_1_19_1_1_1 IN ('A1EL', 'ARCT', '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU',
                                    '01CHSARTNM', 'ARAD', '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR',
                                    'KN715', 'RRDI', 'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT',
                                    '01CHSMHCT', 'MRMR', '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE',
                                    'RSCH', 'U3PR', 'RADTEST1') THEN 'downtown'
            WHEN obr_1_19_1_1_1 IN ('03FLCT', 'FMCT') THEN 'FMCT'
            WHEN obr_1_19_1_1_1 IN ('04LNCT', '04LNPET', 'LMCT') THEN 'LMCT'
            WHEN obr_1_19_1_1_1 IN ('05MNCT', 'MMCT') THEN 'MMCT'
            WHEN obr_1_19_1_1_1 IN ('HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG', 'HEMRI',
                                    '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT', '01CHSHECT') THEN 'mountpleasant'
            WHEN obr_1_19_1_1_1 IN ('NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV', '01CHSHNUS',
                                    'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD', 'MRIN',
                                    '01CHSHNMR') THEN 'northcharleston'
            WHEN obr_1_19_1_1_1 IN ('06BRCT', 'RADLAKE') THEN 'RADLAKE'
            WHEN obr_1_19_1_1_1 IN ('04LNIMGCR', '04LNIMGCT', 'RCTC') THEN 'RCTC'
            WHEN obr_1_19_1_1_1 IN ('CTHW', '01CHSHWCT') THEN 'westashley'
            WHEN msh_1_4_2_1_1 = 'CDT'
                 AND obr_1_19_1_1_1 NOT IN (
                     '02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT',
                     'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT',
                     '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD',
                     '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI',
                     'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR',
                     '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR',
                     'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG',
                     'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT',
                     '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV',
                     '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD',
                     'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT') THEN 'CDT'
            WHEN msh_1_4_2_1_1 = 'CNE'
                 AND obr_1_19_1_1_1 NOT IN (
                     '02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT',
                     'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT',
                     '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD',
                     '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI',
                     'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR',
                     '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR',
                     'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG',
                     'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT',
                     '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV',
                     '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD',
                     'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT') THEN 'CNE'
            WHEN msh_1_4_2_1_1 = 'KER'
                 AND obr_1_19_1_1_1 NOT IN (
                     '02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT',
                     'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT',
                     '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD',
                     '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI',
                     'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR',
                     '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR',
                     'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG',
                     'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT',
                     '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV',
                     '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD',
                     'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT') THEN 'KER'
            WHEN pv1_1_3_4_1_1 = 'MBEI'
                 AND obr_1_19_1_1_1 NOT IN (
                     '02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT',
                     'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT',
                     '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD',
                     '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI',
                     'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR',
                     '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR',
                     'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG',
                     'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT',
                     '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV',
                     '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD',
                     'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT')
                 AND COALESCE(msh_1_4_2_1_1, '') != 'KER' THEN 'BARN'
            WHEN pv1_1_3_4_1_1 = 'MOBH'
                 AND obr_1_19_1_1_1 NOT IN (
                     '02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT',
                     'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT',
                     '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD',
                     '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI',
                     'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR',
                     '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR',
                     'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG',
                     'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT',
                     '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV',
                     '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD',
                     'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT')
                 AND COALESCE(msh_1_4_2_1_1, '') != 'KER' THEN 'ORBG'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.MUSC.HL7_MESSAGES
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
    ,CASE
        WHEN facility_code IN ('BARN', 'CDT', 'CMCT', 'CNE', 'FMCT', 'KER', 'LMCT', 'MMCT', 'ORBG', 'RADLAKE', 'RCTC') THEN obr_1_27_4_1_1
        WHEN facility_code IN ('downtown', 'mountpleasant', 'northcharleston', 'westashley') THEN obr_1_7_1_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.MUSC.MUSC_PARSED
GROUP BY 1 ORDER BY 1;
