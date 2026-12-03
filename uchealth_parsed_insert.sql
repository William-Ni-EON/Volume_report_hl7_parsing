-- Query ID: 01c6a097-030a-f51e-0003-9be3012b35d6
-- Run by WILLIAMNI on 2026-08-25 07:15:09 PDT, 2,236,885 rows inserted
-- This is the CURRENT load: it ran right after TRUNCATE TABLE (07:14:07), replacing the
-- 2026-08-24 13:55 load (01c69c87-020a-df49-0003-9be30128076e, 1,121,562 rows).
-- Differences vs. your version:
--   * Source is EHRHUB.UCHEALTH.HL7_MESSAGES (yours: uchealth.hl7_parsed)
--   * No date filter (yours / the 08-24 load: timestamp >= '2026-04-01')
INSERT INTO EHRHUB.UCHEALTH.UCHEALTH_PARSED (
  message_id, timestamp, facility_code, procedure_code, procedure_name,
  department_code, mrn, ordering_provider_npi, ordering_provider_first_name,
  ordering_provider_last_name, visit_patient_class, exam_id, date_performed
)
WITH facility_cte AS (
  SELECT
    message_id,
    timestamp,
    CASE
      WHEN pv1_1_3_4_1_1 = 'BFH' THEN 'Broomfield'
      WHEN pv1_1_3_4_1_1 = 'IMGSV' AND pv1_1_3_1_1_1 = 'DIV-BRRD' THEN 'Broomfield'
      WHEN pv1_1_3_4_1_1 = 'IMGSV' AND pv1_1_3_1_1_1 IN ('DIV-CCMCORAD', 'RAD-CCMCBRST', 'RAD-CCMCCT', 'RAD-CCMCECHO', 'RAD-CCMCMR', 'RAD-CCMCNUC', 'RAD-CCMCPET', 'RAD-CCMCRAD', 'RAD-CCMCST', 'RAD-CCMCUS', 'RAD-CCMCVASC') THEN 'CCIC'
      WHEN pv1_1_3_4_1_1 = 'IMGSO' AND pv1_1_3_1_1_1 IN ('RAD-EVCT', 'RAD-EVDIAG', 'RAD-EVMAMMO', 'RAD-EVMRI', 'RAD-EVUS') THEN 'Eastview'
      WHEN pv1_1_3_4_1_1 = 'FOU' THEN 'Fountain'
      WHEN pv1_1_3_4_1_1 = 'IMGSO' AND pv1_1_3_1_1_1 IN ('RAD-GVMCCT', 'RAD-GVMCDEXA', 'RAD-GVMCMR', 'RAD-GVMCOCT', 'RAD-GVMCORAD', 'RAD-GVMCRAD', 'RAD-GVMCUS') THEN 'GMC'
      WHEN pv1_1_3_4_1_1 = 'GRH' THEN 'GRH'
      WHEN pv1_1_3_4_1_1 = 'GVH' THEN 'Grandview'
      WHEN pv1_1_3_4_1_1 IN ('MCR P', 'MSO') AND pv1_1_3_1_1_1 IN ('HIC-HCAT', 'HIC-HMRI', 'HIC-HRAD', 'HIC-HUS') THEN 'HCIC'
      WHEN pv1_1_3_4_1_1 = 'IMGSV' AND pv1_1_3_1_1_1 IN ('HRMC-HRMCORDIAG', 'HRMC-HRMCRADMAM') THEN 'HRH'
      WHEN pv1_1_3_4_1_1 = 'HRH' THEN 'HRH'
      WHEN pv1_1_3_4_1_1 = 'IMGSO' AND pv1_1_3_1_1_1 IN ('RAD-INTQCT', 'RAD-INTQMAMM', 'RAD-INTQMRI', 'RAD-INTQORTRAD', 'RAD-INTQRADDIA', 'RAD-INTQUS') THEN 'Interquest'
      WHEN pv1_1_3_4_1_1 = 'UCHOS' AND pv1_1_3_1_1_1 = 'RLOW' THEN 'LIC'
      WHEN pv1_1_3_4_1_1 = 'IMGSV' AND pv1_1_3_1_1_1 IN ('RAD-LPMCCT', 'RAD-LPMCCVLAB', 'RAD-LPMCDEXA', 'RAD-LPMCMAMMO', 'RAD-LPMCMRI', 'RAD-LPMCNUC', 'RAD-LPMCPET', 'RAD-LPMCRAD', 'RAD-LPMCUS') THEN 'LPH'
      WHEN pv1_1_3_4_1_1 IN ('LEDF', 'LPH') THEN 'LPH'
      WHEN pv1_1_3_4_1_1 IN ('LTASC', 'UCHLT') THEN 'LTIC'
      WHEN pv1_1_3_4_1_1 = 'CHLON' THEN 'Longmont'
      WHEN pv1_1_3_4_1_1 IN ('MCRH', 'MCROS') THEN 'MCR'
      WHEN pv1_1_3_4_1_1 IN ('CHCOR', 'MHC P', 'MHCBR', 'MHCCS', 'MHCH', 'MHCOS') THEN 'MHC'
      WHEN pv1_1_3_4_1_1 IN ('MHNH', 'MHNOS') THEN 'MHN'
      WHEN pv1_1_3_4_1_1 = 'MWG' THEN 'Meadowgrass'
      WHEN pv1_1_3_4_1_1 = 'PPRHH' THEN 'PPRH'
      WHEN pv1_1_3_4_1_1 IN ('HARED', 'P MTC', 'P PEN', 'PVH P', 'PVHH', 'PVHOS') THEN 'PVH'
      WHEN pv1_1_3_4_1_1 = 'POW' THEN 'Powers'
      WHEN pv1_1_3_4_1_1 = 'MHCPP' THEN 'Printers'
      WHEN pv1_1_3_4_1_1 = 'IMGSV' AND pv1_1_3_1_1_1 IN ('DIV-IVMR', 'RAD-STNGTMAM') THEN 'UCH'
      WHEN pv1_1_3_4_1_1 IN ('AMI', 'CEDAR', 'COM', 'CUCN', 'EDAMC', 'EDARV', 'EDBRO', 'EDT12', 'GVY', 'LITT', 'UCHIS') THEN 'UCH'
      WHEN pv1_1_3_4_1_1 = 'MCRWG' THEN 'WGIC'
      WHEN pv1_1_3_4_1_1 = 'WOOD' THEN 'Woodmen'
      WHEN pv1_1_3_4_1_1 IN ('YVMC', 'YVMCOS', 'YVMCOSWY') AND pv1_1_3_1_1_1 IN ('YVMC-BAGGSPRIMCARE', 'YVMC-BAGGSRAD', 'YVMC-BH', 'YVMC-CRAIGCARD', 'YVMC-CRAIGLAB', 'YVMC-CRAIGOB', 'YVMC-CRAIGPRIMCARE', 'YVMC-CRAIGSPORT', 'YVMC-EHS', 'YVMC-ENDOP', 'YVMC-ENT', 'YVMC-HAYDENSPORT', 'YVMC-MDVLYSPRT', 'YVMC-MOFFATPC', 'YVMC-NEURO', 'YVMC-OAKCKSPORT', 'YVMC-OBRADUS', 'YVMC-PEDCARD', 'YVMC-PEDCARDUS', 'YVMC-PLASSURG', 'YVMC-RHEUM', 'YVMC-STEAMBTFNE', 'YVMC-STEAMBTOB', 'YVMC-STEAMBTOLDTWN', 'YVMC-STEAMBTPRIMCARE', 'YVMC-STEAMBTSPORT', 'YVMC-VAC', 'YVMC-WHREHAB', 'YVMC-YVLB', 'YVMC-YVMCBIRTH', 'YVMC-YVMCCARD', 'YVMC-YVMCCARDREHAB', 'YVMC-YVMCCT', 'YVMC-YVMCCVLAB', 'YVMC-YVMCED', 'YVMC-YVMCEMPHLTH', 'YVMC-YVMCHEMEONC', 'YVMC-YVMCINTEGMED', 'YVMC-YVMCLAB', 'YVMC-YVMCLABX', 'YVMC-YVMCLACT', 'YVMC-YVMCLDSCH', 'YVMC-YVMCMED', 'YVMC-YVMCMPA', 'YVMC-YVMCMPAPH2', 'YVMC-YVMCMRI', 'YVMC-YVMCNUCMED', 'YVMC-YVMCNUTR', 'YVMC-YVMCONCOP', 'YVMC-YVMCOR', 'YVMC-YVMCOT', 'YVMC-YVMCPACU', 'YVMC-YVMCPAINMGMT', 'YVMC-YVMCPERIOP', 'YVMC-YVMCPH2', 'YVMC-YVMCPREOP', 'YVMC-YVMCPT', 'YVMC-YVMCPULMREHAB', 'YVMC-YVMCRAD', 'YVMC-YVMCRADMAM', 'YVMC-YVMCRT', 'YVMC-YVMCSCHED', 'YVMC-YVMCSCN', 'YVMC-YVMCSLEEPLB', 'YVMC-YVMCSLPMD', 'YVMC-YVMCST', 'YVMC-YVMCUC', 'YVMC-YVMCUCRAD', 'YVMC-YVMCUS', 'YVMC-YVMCWORK') THEN 'YVMC'
      WHEN pv1_1_3_4_1_1 IN ('MCR P', 'MSO') AND pv1_1_3_1_1_1 NOT IN ('HIC-HCAT', 'HIC-HMRI', 'HIC-HRAD', 'HIC-HUS') THEN 'MCR'
      WHEN pv1_1_3_4_1_1 = 'UCHOS' AND COALESCE(pv1_1_3_1_1_1, '') != 'RLOW' THEN 'UCH'
      ELSE NULL
    END AS facility_code,
    obr_1_24_1_1_1,
    obr_1_27_4_1_1,
    obr_1_27_5_1_1,
    obr_1_3_1_1_1,
    obr_1_4_1_1_1,
    obr_1_4_2_1_1,
    pid_1_3_1_1_1
  FROM EHRHUB.UCHEALTH.HL7_MESSAGES
)
SELECT
  message_id,
  timestamp,
  facility_code,
  obr_1_4_1_1_1 AS procedure_code,
  obr_1_4_2_1_1 AS procedure_name,
  CASE
    WHEN facility_code IN ('Broomfield', 'CCIC', 'Eastview', 'Fountain', 'GRH', 'Grandview', 'HCIC', 'HRH', 'Interquest', 'LIC', 'LPH', 'LTIC', 'Longmont', 'MCR', 'MHC', 'MHN', 'Meadowgrass', 'PPRH', 'PVH', 'Powers', 'Printers', 'UCH', 'WGIC', 'Woodmen', 'YVMC') THEN obr_1_24_1_1_1
    WHEN facility_code = 'GMC' THEN NULL
    ELSE NULL
  END AS department_code,
  pid_1_3_1_1_1 AS mrn,
  NULL AS ordering_provider_npi,
  NULL AS ordering_provider_first_name,
  NULL AS ordering_provider_last_name,
  NULL AS visit_patient_class,
  obr_1_3_1_1_1 AS exam_id,
  CASE
    WHEN facility_code IN ('Broomfield', 'CCIC', 'Eastview', 'Fountain', 'GRH', 'Grandview', 'HCIC', 'HRH', 'Interquest', 'LIC', 'LPH', 'LTIC', 'Longmont', 'MCR', 'MHC', 'MHN', 'Meadowgrass', 'PPRH', 'PVH', 'Powers', 'Printers', 'UCH', 'WGIC', 'Woodmen', 'YVMC') THEN obr_1_27_4_1_1
    WHEN facility_code = 'GMC' THEN obr_1_27_5_1_1
    ELSE NULL
  END AS date_performed
FROM facility_cte;
