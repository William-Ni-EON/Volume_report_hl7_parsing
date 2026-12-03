-- Query ID: 01c69c84-020a-dec3-0003-9be3012826fe
-- Run by WILLIAMNI on 2026-08-24 13:52:09 PDT, 1,079,485 rows inserted
INSERT INTO EHRHUB.BAPTIST.BAPTIST_PARSED (
  message_id, timestamp, facility_code, procedure_code, procedure_name,
  department_code, mrn, ordering_provider_npi, ordering_provider_first_name,
  ordering_provider_last_name, visit_patient_class, exam_id, date_performed
)
WITH facility_cte AS (
  SELECT
    message_id,
    timestamp,
    CASE
      WHEN pv1_1_3_4_1_1 = 'BHPAD' AND pv1_1_3_1_1_1 IN ('PADIMGCT', 'PADIMGDEX', 'PADIMGMAM', 'PADIMGMRI', 'PADIMGPET', 'PADIMGUS', 'PADBICTR') THEN 'PADIC'
      WHEN pv1_1_3_4_1_1 = 'BHPAD' AND pv1_1_3_1_1_1 IN ('PADSHICT', 'PADSHIUS', 'PADSHIXR') THEN 'PADIDM'
      WHEN pv1_1_3_4_1_1 = 'BHHAR' THEN 'BHHAR'
      WHEN pv1_1_3_4_1_1 = 'BHLAG' AND pv1_1_3_1_1_1 = 'LAGCWOOD' THEN 'LAGIC'
      WHEN pv1_1_3_4_1_1 = 'BHLOU' AND pv1_1_3_1_1_1 = 'LOUCT' THEN 'BHLOU'
      WHEN pv1_1_3_4_1_1 = 'BHLOU' AND pv1_1_3_1_1_1 = 'LOUPET' THEN 'LPET'
      WHEN pv1_1_3_4_1_1 = 'BHLOU' AND pv1_1_3_1_1_1 IN ('LOUCTE', 'LOUDEX', 'LOUDEXE', 'LOUDEXM', 'LOUMAME', 'LOUMRIE', 'LOURADE') THEN 'LEDC'
      WHEN pv1_1_3_4_1_1 = 'BHLOU' AND pv1_1_3_1_1_1 IN ('LOUCTUCM', 'LOUMAMUCM', 'LOUMRIUCM', 'LOUMTOWN', 'LOUUSUCM') THEN 'LMDC'
      WHEN pv1_1_3_4_1_1 = 'BHMAD' AND pv1_1_3_1_1_1 IN ('MADCTP', 'MADPDE', 'MADMAMP', 'MADUSP', 'MADRADP') THEN 'MADCTP'
      WHEN pv1_1_3_4_1_1 = 'BHLEX' AND pv1_1_3_1_1_1 IN ('LEXALYSH', 'LEXBCALYS', 'LEXCTALYS', 'LEXMRALYS', 'LEXUSALYS') THEN 'LEXALY'
      WHEN pv1_1_3_4_1_1 = 'BHLEX' AND pv1_1_3_1_1_1 IN ('LEXBCBRAN', 'LEXBCRIC', 'LEXBRAN1', 'LEXBRAN2', 'LEXCTBRAN', 'LEXUSBRAN') THEN 'LEXBRA'
      WHEN pv1_1_3_4_1_1 = 'BHLEX' AND pv1_1_3_1_1_1 IN ('LEXBEAUM', 'LEXDXBE') THEN 'LEXBEA'
      WHEN pv1_1_3_4_1_1 = 'BHLEX' AND pv1_1_3_1_1_1 IN ('LEXCTGEOR', 'LEXGEORG') THEN 'LEXGEO'
      WHEN pv1_1_3_4_1_1 = 'BHLEX' AND pv1_1_3_1_1_1 IN ('LEXCTRIC', 'LEXRICHM') THEN 'LEXRIC'
      WHEN pv1_1_3_4_1_1 = 'BHLEX' AND pv1_1_3_1_1_1 IN ('LEXCTSTH', 'LEXMRISTH', 'LEXSOUTH', 'LEXUSSO') THEN 'LEXSOU'
      WHEN pv1_1_3_4_1_1 = 'BHRIC' THEN 'BHRIC'
      WHEN pv1_1_3_4_1_1 = 'BHCOR' THEN 'BHCOR'
      WHEN pv1_1_3_4_1_1 = 'BHFLO' AND pv1_1_3_1_1_1 = 'FLOPET' THEN 'FLOPET'
      WHEN pv1_1_3_4_1_1 = 'BHFLO' AND pv1_1_3_1_1_1 IN ('FLOCTC', 'FLODEXC', 'FLOMAMC', 'FLOUSC', 'FLOXRC') THEN 'FLOCTC'
      WHEN pv1_1_3_4_1_1 = 'BHPAD' AND pv1_1_3_1_1_1 NOT IN ('PADIMGCT', 'PADIMGDEX', 'PADIMGMAM', 'PADIMGMRI', 'PADIMGPET', 'PADIMGUS', 'PADBICTR', 'PADSHICT', 'PADSHIUS', 'PADSHIXR') THEN 'BHPAD'
      WHEN pv1_1_3_4_1_1 = 'BHLAG' AND COALESCE(pv1_1_3_1_1_1, '') != 'LAGCWOOD' THEN 'BHLAG'
      WHEN pv1_1_3_4_1_1 = 'BHMAD' AND pv1_1_3_1_1_1 NOT IN ('MADCTP', 'MADPDE', 'MADMAMP', 'MADUSP', 'MADRADP') THEN 'BHMAD'
      WHEN pv1_1_3_4_1_1 = 'BHLEX' AND pv1_1_3_1_1_1 NOT IN ('LEXALYSH', 'LEXBCALYS', 'LEXCTALYS', 'LEXMRALYS', 'LEXUSALYS', 'LEXBCBRAN', 'LEXBCRIC', 'LEXBRAN1', 'LEXBRAN2', 'LEXCTBRAN', 'LEXUSBRAN', 'LEXBEAUM', 'LEXDXBE', 'LEXCTGEOR', 'LEXGEORG', 'LEXCTRIC', 'LEXRICHM', 'LEXCTSTH', 'LEXMRISTH', 'LEXSOUTH', 'LEXUSSO') THEN 'BHLEX'
      WHEN pv1_1_3_4_1_1 = 'BHFLO' AND pv1_1_3_1_1_1 NOT IN ('FLOPET', 'FLOCTC', 'FLODEXC', 'FLOMAMC', 'FLOUSC', 'FLOXRC') THEN 'BHFLO'
      ELSE NULL
    END AS facility_code,
    obr_1_24_1_1_1,
    obr_1_27_4_1_1,
    obr_1_3_1_1_1,
    obr_1_4_1_1_1,
    obr_1_4_2_1_1,
    pid_1_3_1_1_1
  FROM EHRHUB.BAPTIST.HL7_MESSAGES
)
SELECT
  message_id,
  timestamp,
  facility_code,
  obr_1_4_1_1_1 AS procedure_code,
  obr_1_4_2_1_1 AS procedure_name,
  obr_1_24_1_1_1 AS department_code,
  pid_1_3_1_1_1 AS mrn,
  NULL AS ordering_provider_npi,
  NULL AS ordering_provider_first_name,
  NULL AS ordering_provider_last_name,
  NULL AS visit_patient_class,
  obr_1_3_1_1_1 AS exam_id,
  obr_1_27_4_1_1 AS date_performed
FROM facility_cte;
