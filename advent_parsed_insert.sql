-- Build EHRHUB.ADVENT.ADVENT_PARSED from EHRHUB.ADVENT.HL7_MESSAGES.
-- Facilities: advent-ocala-yearly-YYYY -> 'ocala', advent-rao-yearly-YYYY -> 'rao'.
-- NOTE: obr_1_7_1_1_1 is empty for ocala in the 2026 export, so ocala date_performed is NULL.
--       Candidate ocala fields with data: obr_1_36_1_1_1, orc_1_9_1_1_1, obr_1_6_1_1_1.

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

CREATE TABLE IF NOT EXISTS EHRHUB.ADVENT.ADVENT_PARSED LIKE EHRHUB.BAPTIST.BAPTIST_PARSED;

-- Full rebuild: clear existing rows so re-running does not duplicate
TRUNCATE TABLE EHRHUB.ADVENT.ADVENT_PARSED;

INSERT INTO EHRHUB.ADVENT.ADVENT_PARSED (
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
            WHEN index_name LIKE 'advent-ocala%' THEN 'ocala'
            WHEN index_name LIKE 'advent-rao%' THEN 'rao'
            ELSE NULL
         END AS facility_code
        ,obr_1_20_1_1_1
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM EHRHUB.ADVENT.HL7_MESSAGES
)
SELECT
     message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,CASE
        WHEN facility_code = 'ocala' THEN obr_1_4_3_1_1
        WHEN facility_code = 'rao' THEN obr_1_24_1_1_1
        ELSE NULL
     END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,CASE
        WHEN facility_code = 'ocala' THEN obr_1_3_1_1_1
        WHEN facility_code = 'rao' THEN obr_1_20_1_1_1
        ELSE NULL
     END AS exam_id
    ,CASE
        WHEN facility_code = 'ocala' THEN obr_1_7_1_1_1
        WHEN facility_code = 'rao' THEN obr_1_27_4_1_1
        ELSE NULL
     END AS date_performed
FROM facility_cte;

-- Verify
SELECT facility_code, COUNT(*) AS n, COUNT(exam_id) AS exam_id, COUNT(date_performed) AS date_performed,
       MIN(date_performed), MAX(date_performed)
FROM EHRHUB.ADVENT.ADVENT_PARSED
GROUP BY 1 ORDER BY 1;
