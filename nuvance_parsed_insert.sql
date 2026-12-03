-- Build EHRHUB.NUVANCEHEALTH.NUVANCE_PARSED from EHRHUB.NUVANCEHEALTH.HL7_MESSAGES.
-- Facility from index_name (east/west) + MSH-4. The '-yearly-YYYY' suffix used by the current
-- exports is stripped so the CASE matches the base index name.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.NUVANCEHEALTH.NUVANCE_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.NUVANCEHEALTH.NUVANCE_PARSED;

INSERT INTO EHRHUB.NUVANCEHEALTH.NUVANCE_PARSED (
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
            WHEN index_name = 'nuvancehealth-east' AND msh_1_4_1_1_1 = 'DH'    THEN 'DH'
            WHEN index_name = 'nuvancehealth-east' AND msh_1_4_1_1_1 = 'NH'    THEN 'NH'
            WHEN index_name = 'nuvancehealth-east' AND msh_1_4_1_1_1 = 'WCHNA' THEN 'WCHNA'
            WHEN index_name = 'nuvancehealth-west' AND msh_1_4_1_1_1 = 'VBMC'  THEN 'VBMC'
            WHEN index_name = 'nuvancehealth-west' AND msh_1_4_1_1_1 = 'NDH'   THEN 'NDH'
            WHEN index_name = 'nuvancehealth-west' AND msh_1_4_1_1_1 = 'PHC'   THEN 'PHC'
            WHEN index_name = 'nuvancehealth-west' AND msh_1_4_1_1_1 = 'SH'    THEN 'SH'
            WHEN index_name = 'nuvancehealth-east' AND msh_1_4_1_1_1 = 'NMH'   THEN 'NMH'
            ELSE NULL
         END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM (SELECT * REPLACE (REGEXP_REPLACE(index_name, '-yearly-[0-9]{4}$', '') AS index_name)
          FROM EHRHUB.NUVANCEHEALTH.HL7_MESSAGES)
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
    ,CASE
        WHEN facility_code IN ('DH', 'NH', 'WCHNA', 'NMH') THEN obr_1_2_1_1_1
        WHEN facility_code IN ('VBMC', 'NDH', 'PHC', 'SH') THEN obr_1_3_1_1_1
        ELSE NULL
     END AS exam_id
    ,CASE
        WHEN facility_code IN ('DH', 'VBMC', 'NDH', 'PHC', 'SH') THEN obr_1_7_1_1_1
        WHEN facility_code IN ('NH', 'WCHNA', 'NMH') THEN obr_1_27_4_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(procedure_code) AS procedure_code,
       COUNT(mrn) AS mrn, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.NUVANCEHEALTH.NUVANCE_PARSED
GROUP BY 1 ORDER BY 1;
