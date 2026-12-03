-- Build EHRHUB.COMHS.COMHS_PARSED from EHRHUB.COMHS.HL7_MESSAGES.
-- Facility derived from MSH-4 (msh_1_4_1_1_1). CH uses a different OBR field layout.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.COMHS.COMHS_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.COMHS.COMHS_PARSED;

INSERT INTO EHRHUB.COMHS.COMHS_PARSED (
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
            WHEN msh_1_4_1_1_1 = 'CIRO'  THEN 'CIRO'
            WHEN msh_1_4_1_1_1 = 'CDC'   THEN 'CDC'
            WHEN msh_1_4_1_1_1 = 'CH'    THEN 'CH'
            WHEN msh_1_4_1_1_1 = 'SV'    THEN 'SV'
            WHEN msh_1_4_1_1_1 = 'CS'    THEN 'CS'
            WHEN msh_1_4_1_1_1 = 'NWIMG' THEN 'NWIMG'
            WHEN msh_1_4_1_1_1 = 'PTG'   THEN 'PTG'
            WHEN msh_1_4_1_1_1 = 'SJ'    THEN 'SJ'
            WHEN msh_1_4_1_1_1 = 'SC'    THEN 'SC'
            WHEN msh_1_4_1_1_1 = 'SM'    THEN 'SM'
            WHEN msh_1_4_1_1_1 = 'VHC'   THEN 'VHC'
            ELSE NULL
         END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM EHRHUB.COMHS.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN obr_1_4_1_1_1
        WHEN facility_code = 'CH' THEN obr_1_4_2_1_1
        ELSE NULL
     END AS procedure_code
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN obr_1_4_2_1_1
        WHEN facility_code = 'CH' THEN obr_1_4_3_1_1
        ELSE NULL
     END AS procedure_name
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN obr_1_4_3_1_1
        ELSE NULL
     END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,CASE WHEN facility_code = 'CH' THEN obr_1_16_1_1_1 ELSE NULL END AS ordering_provider_npi
    ,CASE WHEN facility_code = 'CH' THEN obr_1_16_3_1_1 ELSE NULL END AS ordering_provider_first_name
    ,CASE WHEN facility_code = 'CH' THEN obr_1_16_2_1_1 ELSE NULL END AS ordering_provider_last_name
    ,CASE WHEN facility_code = 'CH' THEN pv1_1_2_1_1_1 ELSE NULL END AS visit_patient_class
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN obr_1_3_1_1_1
        WHEN facility_code = 'CH' THEN obr_1_2_1_1_1
        ELSE NULL
     END AS exam_id
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN obr_1_27_4_1_1
        WHEN facility_code = 'CH' THEN obr_1_6_1_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code, COUNT(mrn) AS mrn,
       COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       COUNT(ordering_provider_npi) AS npi, MIN(date_performed), MAX(date_performed)
FROM EHRHUB.COMHS.COMHS_PARSED
GROUP BY 1 ORDER BY 1;
