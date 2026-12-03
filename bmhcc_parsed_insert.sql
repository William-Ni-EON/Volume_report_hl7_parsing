-- Build EHRHUB.BMHCC.BMHCC_PARSED from EHRHUB.BMHCC.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1), with PV1-3.1 for CVTS and JK.
-- NOTE: 'TBD' appears for BCCBA, BCCBO, EMIC and NEMSIC; only the first (BCCBA) can ever match.
--       Anything not matched falls through to BMHUCO (catch-all), so facility_code is never NULL.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.BMHCC.BMHCC_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.BMHCC.BMHCC_PARSED;

INSERT INTO EHRHUB.BMHCC.BMHCC_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'AN' THEN 'BARMCN'
            WHEN msh_1_4_1_1_1 = 'AS' THEN 'BARMCS'
            WHEN msh_1_4_1_1_1 = 'BCCBR' THEN 'BCCB'
            WHEN msh_1_4_1_1_1 = 'TBD' THEN 'BCCBA'
            WHEN msh_1_4_1_1_1 = 'TBD' THEN 'BCCBO'
            WHEN msh_1_4_1_1_1 = 'BCCV' THEN 'BCCC'
            WHEN msh_1_4_1_1_1 = 'BCS' THEN 'BCCDE'
            WHEN msh_1_4_1_1_1 = 'BCDY' THEN 'BCCDY'
            WHEN msh_1_4_1_1_1 = 'BCCGR' THEN 'BCCG'
            WHEN msh_1_4_1_1_1 = 'GTONC' THEN 'BCCGT'
            WHEN msh_1_4_1_1_1 = 'BCM' THEN 'BCCM'
            WHEN msh_1_4_1_1_1 = 'BBCOX' THEN 'BCCNMS'
            WHEN msh_1_4_1_1_1 = 'GTONS' THEN 'BCCS'
            WHEN msh_1_4_1_1_1 = 'BMGUC' THEN 'BCCUCRC'
            WHEN msh_1_4_1_1_1 = 'NEABL' THEN 'BLYCL'
            WHEN msh_1_4_1_1_1 = 'BMCBR' THEN 'BMGBRPC'
            WHEN msh_1_4_1_1_1 = 'BCMBY' THEN 'BMGBYPC'
            WHEN msh_1_4_1_1_1 = 'BMCCL' THEN 'BMGCLPC'
            WHEN msh_1_4_1_1_1 = 'CVTS' AND pv1_1_3_1_1_1 = 'CVTS' THEN 'BMGCTS'
            WHEN msh_1_4_1_1_1 = 'BMCDW' THEN 'BMGDOPC'
            WHEN msh_1_4_1_1_1 = 'DESPC' THEN 'BMGDPC'
            WHEN msh_1_4_1_1_1 = 'FHFP' THEN 'BMGFHFP'
            WHEN msh_1_4_1_1_1 = 'MIM' THEN 'BMGMG'
            WHEN msh_1_4_1_1_1 = 'BMCMS' THEN 'BMGMSPC'
            WHEN msh_1_4_1_1_1 = 'BMCNT' THEN 'BMGNOPC'
            WHEN msh_1_4_1_1_1 = 'OCC' THEN 'BMGOPCC'
            WHEN msh_1_4_1_1_1 = 'BPPC' THEN 'BMGPEARL'
            WHEN msh_1_4_1_1_1 = 'BMCR' THEN 'BMGREPC'
            WHEN msh_1_4_1_1_1 = 'BMCRC' THEN 'BMGRICH'
            WHEN msh_1_4_1_1_1 = 'DCFP' THEN 'BMGTDC'
            WHEN msh_1_4_1_1_1 = 'TROM' THEN 'BMGTROM'
            WHEN msh_1_4_1_1_1 = 'TROP' THEN 'BMGTROP'
            WHEN msh_1_4_1_1_1 = 'AT' THEN 'BMHA'
            WHEN msh_1_4_1_1_1 = 'BOON' THEN 'BMHB'
            WHEN msh_1_4_1_1_1 = 'CALH' THEN 'BMHCA'
            WHEN msh_1_4_1_1_1 = 'HUNT' THEN 'BMHCC'
            WHEN msh_1_4_1_1_1 = 'CVL' THEN 'BMHCO'
            WHEN msh_1_4_1_1_1 = 'CRIT' THEN 'BMHCR'
            WHEN msh_1_4_1_1_1 = 'DESH' THEN 'BMHD'
            WHEN msh_1_4_1_1_1 = 'GTR' THEN 'BMHGT'
            WHEN msh_1_4_1_1_1 = 'LK' THEN 'BMHL'
            WHEN msh_1_4_1_1_1 = 'MEMPH' THEN 'BMHM'
            WHEN msh_1_4_1_1_1 = 'OXFH' THEN 'BMHNM'
            WHEN msh_1_4_1_1_1 = 'TIPH' THEN 'BMHT'
            WHEN msh_1_4_1_1_1 = 'UCH' THEN 'BMHUCI'
            WHEN msh_1_4_1_1_1 = 'WOM' THEN 'BMHW'
            WHEN msh_1_4_1_1_1 = 'YZ' THEN 'BMHY'
            WHEN msh_1_4_1_1_1 = 'MMC' THEN 'BMMCOR'
            WHEN msh_1_4_1_1_1 = 'NEABR' THEN 'BRCL'
            WHEN msh_1_4_1_1_1 = 'CVTS' AND pv1_1_3_1_1_1 = 'CVUS' THEN 'CARDVSC'
            WHEN msh_1_4_1_1_1 = 'COVWS' THEN 'COVWS'
            WHEN msh_1_4_1_1_1 = 'NEACV' THEN 'CVCL'
            WHEN msh_1_4_1_1_1 = 'MSIS' THEN 'DESIC'
            WHEN msh_1_4_1_1_1 = 'BMPC' THEN 'DESWC'
            WHEN msh_1_4_1_1_1 = 'ECM' THEN 'ECM'
            WHEN msh_1_4_1_1_1 = 'ECS' THEN 'ECS'
            WHEN msh_1_4_1_1_1 = 'TBD' THEN 'EMIC'
            WHEN msh_1_4_1_1_1 = 'FINN' THEN 'FINNMA'
            WHEN msh_1_4_1_1_1 = 'FPA' THEN 'FPGA'
            WHEN msh_1_4_1_1_1 = 'FPB' THEN 'FPGB'
            WHEN msh_1_4_1_1_1 = 'FPCVL' THEN 'FPGCOL'
            WHEN msh_1_4_1_1_1 = 'FPCDA' THEN 'FPGCOR'
            WHEN msh_1_4_1_1_1 = 'FPWO' THEN 'FPGO'
            WHEN msh_1_4_1_1_1 = 'FPP' THEN 'FPGP'
            WHEN msh_1_4_1_1_1 = 'FPW' THEN 'FPGW'
            WHEN msh_1_4_1_1_1 = 'NEAHL' THEN 'HILLCL'
            WHEN msh_1_4_1_1_1 = 'HUMFP' THEN 'HUMFP'
            WHEN msh_1_4_1_1_1 = 'JSURG' THEN 'JERSP'
            WHEN msh_1_4_1_1_1 = 'JK' AND pv1_1_3_1_1_1 = 'JMADR' THEN 'JKMADR'
            WHEN msh_1_4_1_1_1 = 'LIGHT' THEN 'LTCL'
            WHEN msh_1_4_1_1_1 = 'MEMBC' THEN 'MBC'
            WHEN msh_1_4_1_1_1 = 'JK' THEN 'MBMC'
            WHEN msh_1_4_1_1_1 = 'MEMPC' THEN 'MEMPCA'
            WHEN msh_1_4_1_1_1 = 'BMFM' THEN 'MFMM'
            WHEN msh_1_4_1_1_1 = 'MFMS' THEN 'MFMS'
            WHEN msh_1_4_1_1_1 = 'MLM' THEN 'MLP'
            WHEN msh_1_4_1_1_1 = 'MLPS' THEN 'MLPS'
            WHEN msh_1_4_1_1_1 = 'JRANR' THEN 'MSBMCRR'
            WHEN msh_1_4_1_1_1 = 'NAMG' THEN 'NAMG'
            WHEN msh_1_4_1_1_1 = 'NEAM' THEN 'NEABCL'
            WHEN msh_1_4_1_1_1 = 'NEACA' THEN 'NEABFCC'
            WHEN msh_1_4_1_1_1 = 'NEAH' THEN 'NEABMH'
            WHEN msh_1_4_1_1_1 = 'TBD' THEN 'NEMSIC'
            WHEN msh_1_4_1_1_1 = 'NEAN' THEN 'NEWCL'
            WHEN msh_1_4_1_1_1 = 'NEAOS' THEN 'OSCCL'
            WHEN msh_1_4_1_1_1 = 'OXDG' THEN 'OXDG'
            WHEN msh_1_4_1_1_1 IN ('NEAP', 'NEAPR') THEN 'PARCL'
            WHEN msh_1_4_1_1_1 = 'NEARW' THEN 'RWCL'
            WHEN msh_1_4_1_1_1 = 'SFP' THEN 'SHFP'
            WHEN msh_1_4_1_1_1 = 'SGS' THEN 'SHGS'
            WHEN msh_1_4_1_1_1 = 'OMMC' THEN 'SHOMMC'
            WHEN msh_1_4_1_1_1 = 'NEATR' THEN 'TRUCL'
            WHEN msh_1_4_1_1_1 = 'WHCCC' THEN 'WHCCC'
            WHEN msh_1_4_1_1_1 = 'BSAM' THEN 'WHCM'
            WHEN msh_1_4_1_1_1 = 'WHCUC' THEN 'WHCUC'
            WHEN msh_1_4_1_1_1 = 'NWUR' THEN 'WINCL'
            WHEN msh_1_4_1_1_1 = 'NWDR' THEN 'WOODCL'
            -- BMHUCO: no match criteria (all wildcard)
            WHEN TRUE THEN 'BMHUCO'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.BMHCC.HL7_MESSAGES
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
FROM EHRHUB.BMHCC.BMHCC_PARSED
GROUP BY 1 ORDER BY 1;
