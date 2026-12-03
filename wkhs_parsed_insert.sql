-- Build EHRHUB.WKHS.WKHS_PARSED from EHRHUB.WKHS.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1) combined with PV1-3.1 (point of care).
-- date_performed comes from PV1-44 (admit date/time).
-- NOTE (2026-11-12): WKHS.HL7_MESSAGES is empty (2025 rows deleted, no 2026 export yet).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.WKHS.WKHS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.WKHS.WKHS_PARSED;

INSERT INTO EHRHUB.WKHS.WKHS_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'REH' AND pv1_1_3_1_1_1 IN (
                     'DIAL', 'PT', 'PTCANCTR', 'R2T1', 'R2T2', 'R3T1', 'SI', 'R4T1') THEN 'REH'
            WHEN msh_1_4_1_1_1 = 'WIK' AND pv1_1_3_1_1_1 IN (
                     'ALEX', 'AMB', 'ANGIO', 'CATH', 'CLMO', 'CREH', 'CT', 'DIAB', 'DIALINP', 'DS',
                     'E1EC', 'E2ISH', 'E2LC', 'EEG', 'EKG', 'ER', 'EYES', 'GI', 'HEMONC', 'HEMONCOMF',
                     'HICL', 'LAB', 'MAB', 'MABL', 'MG', 'MRI', 'N1AC', 'N1AM', 'N1DS', 'N1ED',
                     'N1IC', 'N2CC', 'N2CL', 'N2DS', 'N2E1', 'N2GI', 'N2N1', 'N2W1', 'N3E1', 'N3N1',
                     'N3W1', 'N4E1', 'N4W1', 'N5IC', 'N5W1', 'NACAMEDCLI', 'NCARDCLI', 'NCRAD', 'NN4M', 'NONIN',
                     'NPA', 'NPET', 'NPRE', 'NRADTH', 'NUCM', 'NXFR', 'PIERRE', 'PRECATH', 'PREOP OUT', 'PTVACCINE',
                     'PULREH', 'QCNWOOD', 'RT', 'RTC', 'RTC1', 'SCREEN', 'TEMPEAST', 'TOBACCOW', 'US', 'VENVACCINE',
                     'WKHDNKCNCR', 'WKLVAD', 'WKSPECPEDS', 'WND/OSTO', 'XRAY', 'ZCONV') THEN 'WIK'
            WHEN msh_1_4_1_1_1 = 'WKB' AND pv1_1_3_1_1_1 IN (
                     'ACBO', 'B1AM', 'B1ED', 'B1GI', 'B2CL', 'B2DS', 'B2IC', 'B2LD', 'B2N1', 'B2NY',
                     'B2W1', 'B2W2', 'B2W3', 'B3C2', 'B3CD', 'B3N1', 'B3N2', 'B3W1', 'B3W2', 'B4W1',
                     'B4W2', 'B4W3', 'BMS', 'BPAV', 'BPRE', 'BPVS', 'BXFR', 'CATHB', 'CREHB', 'CTB',
                     'DIABB', 'DIALB', 'DSB', 'EEGB', 'ERB', 'GASB', 'GIB', 'HYPERB', 'L&DOB', 'LABB',
                     'LABSWAN', 'MGB', 'MOB2', 'MRIB', 'NONINVB', 'NPAB', 'NUCMB', 'ONSYB', 'PREOP OUTB', 'PTB',
                     'PULREHB', 'QCB', 'QSTOCK', 'RTB', 'SLEEPB', 'USB', 'WKMAXISURB', 'XRAYB', 'XRSWAN') THEN 'WKB'
            WHEN msh_1_4_1_1_1 = 'WKB' AND pv1_1_3_1_1_1 IN (
                     'CTBOP', 'MRIBOP', 'USBOP', 'XRAYBOP') THEN 'WKBP'
            WHEN msh_1_4_1_1_1 = 'WKCC' AND pv1_1_3_1_1_1 IN (
                     'CHEMO', 'CLAB', 'N4M', 'PET', 'RADTH', 'REGCAN', 'WKCCHEMONC') THEN 'WKCC'
            WHEN msh_1_4_1_1_1 = 'WKP' AND pv1_1_3_1_1_1 IN (
                     'ANGIOP', 'BHCP', 'CARDCLINP', 'CATHP', 'CHEMOP', 'CREHP', 'CTP', 'DIABP', 'DIALP', 'DSP',
                     'EEGP', 'ERP', 'GIP', 'L&DOP', 'LABP', 'LIVEOAK', 'LIVEOAK1', 'LIVEOAK2', 'MGP', 'MRIP',
                     'NONINVP', 'NPAP', 'NUCMP', 'ONSYP', 'OXP', 'P1AM', 'P1ED', 'P1X', 'P2CC', 'P2DS',
                     'P3LD', 'P4CL', 'P4E1', 'P4W1', 'P5E1', 'P5IC', 'P5W1', 'P6E1', 'P6NY', 'P6T1',
                     'P6W1', 'P6WOP', 'P7E1', 'P7GI', 'P7W1', 'P8ISH', 'P8LC', 'P8T1', 'PAS', 'POLAB',
                     'PPOR', 'PPRE', 'PREOP OUTP', 'PTP', 'PULREHP', 'PXFR', 'QCF', 'QCP', 'RADTHP', 'RTP',
                     'SIP', 'SLEEPP', 'UROCLINICP', 'USP', 'XRAYP', 'YCP') THEN 'WKP'
            WHEN msh_1_4_1_1_1 = 'WKB' AND pv1_1_3_1_1_1 IN (
                     'XRPALM', 'USPALM', 'MGPALM', 'QCPALM', 'LABPALM') THEN 'WKPH'
            WHEN msh_1_4_1_1_1 = 'WKP' AND pv1_1_3_1_1_1 IN (
                     'PCO', 'PM3', 'PMO', 'PMS', 'PUO', 'PXO') THEN 'WKPI'
            WHEN msh_1_4_1_1_1 = 'WKQCARE' AND pv1_1_3_1_1_1 IN (
                     'WKQCB', 'WKQCF', 'WKQCN', 'WKQCP', 'WKQCPALM', 'WKQCS', 'WKQCSTOCK') THEN 'WKQCARE'
            WHEN msh_1_4_1_1_1 = 'WKS' AND pv1_1_3_1_1_1 IN (
                     'APUSO', 'ARCOS', 'AUDIO', 'BEM', 'BM.OLD', 'CTS', 'DIABS', 'DIALS', 'DSS', 'EEGS',
                     'ERS', 'GIS', 'GISOP', 'HYPERS', 'L&DO', 'LABPC', 'LABS', 'LDAPUO', 'MGS', 'MRIS',
                     'NPAS', 'NUCMS', 'OXS', 'OXS2', 'PREOP OUTS', 'PROFEVAL', 'PTS', 'QCS', 'RTS', 'S1AM',
                     'S1D2', 'S1DS', 'S1ED', 'S2AP', 'S2E1', 'S2E2', 'S2E3', 'S2IC', 'S2LD', 'S3AP',
                     'S3E1', 'S3NY', 'S3W1', 'S4GI', 'S4NI', 'S4PI', 'S5E1', 'S5PI', 'SPRE', 'SSIM',
                     'SSMPS', 'SXFR', 'UROCLINIC', 'USS', 'WHCS', 'WKMAXISURG', 'WKPEDENT', 'WKSOPIV', 'XRAYS') THEN 'WKS'
            ELSE NULL
         END AS facility_code
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_44_1_1_1
    FROM EHRHUB.WKHS.HL7_MESSAGES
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
    ,pv1_1_44_1_1_1 AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.WKHS.WKHS_PARSED
GROUP BY 1 ORDER BY 1;
