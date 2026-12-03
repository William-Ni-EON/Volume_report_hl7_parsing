-- Build EHRHUB.SARASOTA.SARASOTA_PARSED from EHRHUB.SARASOTA.HL7_MESSAGES.
-- Facility derived from PV1-3.1 (point of care, pv1_1_3_1_1_1).
-- NOTE: VTRG, VECA and VECB appear in both the 'venice' and 'venicemain' lists; CASE takes the
--       first match, so those rows are always 'venice'.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.SARASOTA.SARASOTA_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.SARASOTA.SARASOTA_PARSED;

INSERT INTO EHRHUB.SARASOTA.SARASOTA_PARSED (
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
            WHEN pv1_1_3_1_1_1 IN ('BBP', 'BDT', 'BHF', 'BAC', 'BPM', 'BCT1') THEN 'blackburn'
            WHEN pv1_1_3_1_1_1 IN ('UPW', 'UPTCT1', 'WI1', 'UCT1', 'UAC') THEN 'universtyparkway'
            WHEN pv1_1_3_1_1_1 IN ('VTRG', 'VCT1', 'VAC', 'VECB', 'VECA', 'VNW', 'VNA') THEN 'venice'
            WHEN pv1_1_3_1_1_1 IN ('ICT1', 'OCR', 'ICR', 'IPT', 'IAM', 'IMD', 'IAC', 'IPM') THEN 'ifam'
            WHEN pv1_1_3_1_1_1 IN ('NPN', 'NEN', 'NCT1', 'NPT', 'NPA', 'NEP', '8TA', 'NCT2') THEN 'ambulatory'
            WHEN pv1_1_3_1_1_1 IN ('HAC', 'HHA', 'HHW', 'HCT1', 'HPM') THEN 'heritage'
            WHEN pv1_1_3_1_1_1 IN ('CVO', 'MAM', 'COP', 'EEG', 'CAN', '6TA', 'DP', 'RHP', 'LAB', 'RPO', 'SP', 'XET', '4NW',
                                   'SMI', 'ACC', 'CAP', '1EF', 'ENDO', 'EKG', '3SO', 'SCU', 'DI', 'SUR', 'VPS', '7WT', '1EY',
                                   'SI', 'ER', '1EG', 'NCS', '1EE', '1EH', '1EW', 'SMHUNIT', 'CCL', 'AP', 'MEC', '4RT', 'CAR',
                                   'CWH', 'GCS', 'CVD', 'CDU', 'BPH', 'SMHO', '141', 'RR', 'MAC', '8WT', 'SCT2', 'BAR', 'EDS',
                                   'SEG', 'SHP', '5NW', 'MTO', 'CCS', 'BP1', 'ECC', '2SH', 'SAP', 'PSR', '1EB', 'SML', 'POS',
                                   'SCT3', 'ZLB', 'NUC', 'OPP', 'SMD', 'LAC', 'RPP', 'RPM', 'SLA', '1EA', '1EJ', 'DTS', 'CSP',
                                   'OEC', 'SEECMI', 'RAD', 'AI', 'PTR', 'HMO', 'SCT1', 'LTH', 'PSN', 'SIR', '1EK', 'ESA', 'PUL',
                                   'HBC', '1EC', 'MOR', 'MRI', 'ESP', '2WT', 'PAT', 'BAY', 'SMH', '1ED', 'MDA', 'LCB') THEN 'sarasotamemorial'
            WHEN pv1_1_3_1_1_1 IN ('2NOR', '2NPP', '2NRR', '2SW1', '2SW2', '2SW3', '4CT1', '4NE1', '4NE2', '4NW1', '4NW2',
                                   '4SW1', '4SW2', '5NE1', '5NE2', '5NW1', '5NW2', '5SW1', '5SW2', 'ONPP', 'ONRR', 'OSW1',
                                   'OSW3', 'OVEA', 'OVRP', 'VCCL', 'VCVD', 'VDNU', 'VECA', 'VECB', 'VEDI', 'VEDS', 'VEEG',
                                   'VEN', 'VFTR', 'VLAB', 'VLCB', 'VMCA', 'VMCC', 'VML', 'VNUC', 'VPAT', 'VPUL', 'VRPM',
                                   'VRPP', 'VSTL', 'VTRG', 'VZLB', 'ZVV', 'OCT1') THEN 'venicemain'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.SARASOTA.HL7_MESSAGES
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
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.SARASOTA.SARASOTA_PARSED
GROUP BY 1 ORDER BY 1;
