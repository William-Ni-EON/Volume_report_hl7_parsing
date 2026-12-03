-- ============================================================
-- Site: advent
-- Facilities: 2
-- Index: hl7-advent-ocala-yearly-2025
-- Index: hl7-advent-rao-yearly-2025
-- ============================================================
INSERT INTO advent_parsed (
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
            WHEN index_name = 'advent-ocala'
                THEN 'ocala'

            WHEN index_name = 'advent-rao'
                THEN 'rao'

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
    FROM advent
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

-- ============================================================
-- Site: ardent
-- Facilities: 28
-- Index: hl7-ardent-yearly-2025
-- ============================================================
INSERT INTO ardent_parsed (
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
            WHEN pv1_1_3_4_1_1 = '51UTHN'
                THEN 'UTHTN'

            WHEN pv1_1_3_4_1_1 = '50UTHT'
                THEN 'UTHT'

            WHEN pv1_1_3_4_1_1 = '50UTHA'
                THEN 'UTHA'

            WHEN pv1_1_3_4_1_1 = '50UTHC'
                THEN 'UTHC'

            WHEN pv1_1_3_4_1_1 = '50UTHH'
                THEN 'UTHH'

            WHEN pv1_1_3_4_1_1 = '50UTHJ'
                THEN 'UTHJ'

            WHEN pv1_1_3_4_1_1 = '50UTHP'
                THEN 'UTHP'

            WHEN pv1_1_3_4_1_1 = '50UTHQ'
                THEN 'UTHQ'

            WHEN pv1_1_3_4_1_1 = '2BMC'
                THEN 'BMC'

            WHEN pv1_1_3_4_1_1 = '2HHC'
                THEN 'HHCL'

            WHEN pv1_1_3_4_1_1 = '2CRH'
                THEN 'HHCU'

            WHEN pv1_1_3_4_1_1 = '2HEN'
                THEN 'HHH'

            WHEN pv1_1_3_4_1_1 = '2HHP'
                THEN 'HHP'

            WHEN pv1_1_3_4_1_1 = '2HHS'
                THEN 'HHS'

            WHEN pv1_1_3_4_1_1 = '2HMC'
                THEN 'HMC'

            WHEN pv1_1_3_4_1_1 = '2TSS'
                THEN 'TSSH'

            WHEN pv1_1_3_4_1_1 = '42MMC'
                THEN 'MMC'

            WHEN pv1_1_3_4_1_1 = '43PVC'
                THEN 'PVMC'

            WHEN pv1_1_3_4_1_1 = '40UKH'
                THEN 'UKSF'

            WHEN pv1_1_3_4_1_1 = '41PMC'
                THEN 'PMC'

            WHEN pv1_1_3_4_1_1 = '1LMC'
                THEN 'LMC'

            WHEN pv1_1_3_4_1_1 = '1RRH'
                THEN 'LRHROS'

            WHEN pv1_1_3_4_1_1 = '1LRH'
                THEN 'LRH'

            WHEN pv1_1_3_4_1_1 = '1LWS'
                THEN 'LWH'

            WHEN pv1_1_3_4_1_1 = '1LWH'
                THEN 'LWOM'

            WHEN pv1_1_3_4_1_1 = '3BSA'
                THEN 'BSAH'

            WHEN pv1_1_3_4_1_1 = '3HCC'
                THEN 'HCC'

            WHEN pv1_1_3_4_1_1 = '3PAN'
                THEN 'PSHAIC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM ardent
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

-- ============================================================
-- Site: ascension
-- Facilities: 72
-- Index: hl7-ascension-alabamabirmingham-yearly-2025
-- Index: alabamamobile
-- Index: evanhl7-ascension-evansville-yearly-2025sville
-- Index: hl7-ascension-evansville-yearly-2025
-- Index: hl7-ascension-floridajacksonville-yearly-2025
-- Index: hl7-ascension-floridapensecola-yearly-2025
-- Index: hl7-ascension-indianapolisindiana-yearly-2025
-- Index: hl7-ascension-michigandetroit-yearly-2025
-- Index: newyorkbinghamton
-- Index: hl7-ascension-oklahomtulsa-yearly-2025
-- Index: hl7-ascension-stthomas-yearly-2025
-- Index: wisconsinglenhl7-ascension-wisconsinglendalemilwaukee-yearly-2025dalemilwaukee
-- Index: hl7-ascension-wisconsinglendalemilwaukee-yearly-2025
-- Index: hl7-ascension-kansaswichita-yearly-2025
-- Index: hl7-ascension-texasaustin-yearly-2025
-- Index: kansaswichita
-- Index: indianapolisindiana
-- ============================================================
ALTER TABLE ascension
    ALTER COLUMN "timestamp" TYPE timestamp
    USING "timestamp"::timestamp;

SET maintenance_work_mem = '2GB';

SET max_parallel_workers_per_gather = 4;

CREATE INDEX idx_ascension_ts ON ascension (timestamp);

INSERT INTO ascension_parsed (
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
            WHEN index_name = 'ascension-alabamabirmingham'
                AND msh_1_4_1_1_1 = 'A'
                THEN 'SVTRUS'

            WHEN index_name = 'ascension-alabamabirmingham'
                AND msh_1_4_1_1_1 = 'B'
                THEN 'SVBLOU'

            WHEN index_name = 'ascension-alabamabirmingham'
                AND msh_1_4_1_1_1 = 'L'
                THEN 'SVCHIL'

            WHEN index_name = 'ascension-alabamabirmingham'
                AND msh_1_4_1_1_1 = 'M'
                THEN 'SVEAST'

            WHEN index_name = 'ascension-alabamabirmingham'
                AND msh_1_4_1_1_1 = 'S'
                AND pv1_1_3_1_1_1 IN ('ASH', 'CDH', 'CRH', 'DXH', 'CDS', 'EPH', 'GIH', 'ICH', 'OLH', 'RBH')
                THEN 'SVONIN'

            WHEN index_name = 'ascension-evansville'
                AND msh_1_4_1_1_1 = 'STVEOH'
                THEN 'STVEOH'

            WHEN index_name = 'ascension-evansville'
                AND msh_1_4_1_1_1 = 'STVEVN'
                THEN 'STVEVN'

            WHEN index_name = 'ascension-evansville'
                AND msh_1_4_1_1_1 = 'STVWAR'
                THEN 'STVWAR'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '11'
                AND pv1_1_3_1_1_1 = 'OIFS'
                THEN '11OIFS'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '11'
                AND pv1_1_3_1_1_1 = 'OISJ'
                THEN '11OISJ'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '11'
                AND pv1_1_3_1_1_1 = 'OIMA'
                THEN '11OIMA'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '11'
                AND pv1_1_3_1_1_1 = 'OIWS'
                THEN '11OIWS'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '11'
                AND pv1_1_3_1_1_1 = 'OIOP'
                THEN '11OIOP'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '11'
                AND pv1_1_3_1_1_1 = 'OITC'
                THEN '11OITC'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '20'
                AND pv1_1_3_1_1_1 = 'OIRM'
                THEN '20OIRM'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '25'
                AND pv1_1_3_1_1_1 = 'OICC'
                THEN '25OICC'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '31'
                THEN '00031'

            WHEN index_name = 'ascension-floridapensecola'
                AND msh_1_4_1_1_1 = '21'
                AND pv1_1_3_1_1_1 = 'GCSP Optimal Summit'
                THEN 'OptImgSum'

            WHEN index_name = 'ascension-floridapensecola'
                AND msh_1_4_1_1_1 = '21'
                AND pv1_1_3_1_1_1 = 'GCSP TIGER PT'
                THEN 'OptImgTP'

            WHEN index_name = 'ascension-floridapensecola'
                AND msh_1_4_1_1_1 = '21'
                AND pv1_1_3_1_1_1 = 'GCSP PERDIDO'
                THEN 'OptImgPer'

            WHEN index_name = 'ascension-floridapensecola'
                AND msh_1_4_1_1_1 = '21'
                AND pv1_1_3_1_1_1 = 'GCSP Milestone'
                THEN 'OptImgMil'

            WHEN index_name = 'ascension-floridapensecola'
                AND msh_1_4_1_1_1 = '42'
                THEN 'SHBay'

            WHEN index_name = 'ascension-floridapensecola'
                AND msh_1_4_1_1_1 = '22'
                THEN 'SHEC'

            WHEN index_name = 'ascension-michigandetroit'
                AND msh_1_4_1_1_1 = 'O'
                THEN 'O'

            WHEN index_name = 'ascension-michigandetroit'
                AND msh_1_4_1_1_1 = 'P'
                THEN 'P'

            WHEN index_name = 'ascension-michigandetroit'
                AND msh_1_4_1_1_1 = 'S'
                THEN 'S'

            WHEN index_name = 'ascension-michigandetroit'
                AND msh_1_4_1_1_1 = 'V'
                THEN 'V'

            WHEN index_name = 'ascension-oklahomtulsa'
                AND msh_1_4_1_1_1 = 'SJS'
                THEN 'SJS'

            WHEN index_name = 'ascension-oklahomtulsa'
                AND msh_1_4_1_1_1 = 'SJO'
                THEN 'SJO'

            WHEN index_name = 'ascension-oklahomtulsa'
                AND msh_1_4_1_1_1 = 'SJBA'
                THEN 'SJBA'

            WHEN index_name = 'ascension-oklahomtulsa'
                AND msh_1_4_1_1_1 = 'SJMC'
                AND pv1_1_3_4_1_1 = '1'
                AND pv1_1_3_1_1_1 = 'RME'
                THEN '01RME'

            WHEN index_name = 'ascension-oklahomtulsa'
                AND msh_1_4_1_1_1 = 'JPMC'
                AND pv1_1_3_4_1_1 = 'JPMCMAIN'
                THEN 'JPMC'

            WHEN index_name = 'ascension-oklahomtulsa'
                AND msh_1_4_1_1_1 = 'JPMC'
                AND pv1_1_3_4_1_1 = 'JPIC'
                THEN 'JPIC'

            WHEN index_name = 'ascension-stthomas'
                AND msh_1_5_1_1_1 IN ('ATHENA', 'DataConnect')
                THEN 'otpimaging'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'EMH'
                THEN 'EMH'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'SFH'
                THEN 'SFH'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'FRK'
                THEN 'FRK'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'ASH'
                THEN 'ASH'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'SEHP'
                THEN 'SEHP'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'MERP'
                THEN 'MERP'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'CALP'
                THEN 'CALP'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'CSMO'
                THEN 'CSMO'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'SJH'
                AND pv1_1_3_8_1_1 = 'BRNDR'
                THEN 'BRNDR'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'SJH'
                AND pv1_1_3_8_1_1 = 'TOSA'
                THEN 'TOSA'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'CSMM'
                AND pv1_1_3_8_1_1 = 'GMC'
                THEN 'GMC'

            WHEN index_name = 'ascension-kansaswichita'
                AND pv1_1_3_4_1_1 = 'VCHF'
                THEN 'VCHF'

            WHEN index_name = 'ascension-kansaswichita'
                AND pv1_1_3_4_1_1 = 'VCHT'
                THEN 'VCHT'

            WHEN index_name = 'ascension-kansaswichita'
                AND pv1_1_3_4_1_1 = 'VAIT'
                THEN 'VAIT'

            WHEN index_name = 'ascension-kansaswichita'
                AND pv1_1_3_4_1_1 = 'V122'
                THEN 'V122'

            WHEN index_name = 'ascension-kansaswichita'
                AND pv1_1_3_4_1_1 = 'V133'
                THEN 'V133'

            WHEN index_name = 'ascension-kansaswichita'
                AND pv1_1_3_4_1_1 = 'VCHJ'
                AND pv1_1_3_1_1_1 IN ('VCHJ ED', 'VCHJ ED W', 'VCHJ ED Hold', 'VCHJ ED W Hold')
                THEN 'VCHJED'

            WHEN index_name = 'ascension-texasaustin'
                AND msh_1_4_1_1_1 = 'SHC'
                THEN 'SHH'

            WHEN index_name = 'ascension-texasaustin'
                AND msh_1_4_1_1_1 = 'SWC'
                THEN 'SWH'

            WHEN index_name = 'ascension-texasaustin'
                AND msh_1_4_1_1_1 = 'SMC'
                THEN 'SMCA'

            WHEN index_name = 'ascension-michigandetroit'
                AND msh_1_4_1_1_1 = 'J'
                AND pv1_1_3_4_1_1 = 'J26M'
                THEN 'J26M'

            WHEN index_name = 'kansaswichita'
                AND msh_1_4_1_1_1 = 'MKS'
                THEN 'MKS'

            WHEN index_name = 'kansaswichita'
                AND msh_1_4_1_1_1 = 'OIS'
                THEN 'OIS'

            WHEN index_name = 'kansaswichita'
                AND msh_1_4_1_1_1 = 'WKS'
                THEN 'WKS'

            WHEN index_name = 'indianapolisindiana'
                AND msh_1_4_1_1_1 = 'STVAND'
                THEN 'STVAND'

            WHEN index_name = 'indianapolisindiana'
                AND msh_1_4_1_1_1 = 'STVCAR'
                THEN 'STVCAR'

            WHEN index_name = 'indianapolisindiana'
                AND msh_1_4_1_1_1 = 'STVKOK'
                THEN 'STVKOK'

            WHEN index_name = 'indianapolisindiana'
                AND msh_1_4_1_1_1 = 'STVMCN'
                THEN 'STVMCN'

            WHEN index_name = 'indianapolisindiana'
                AND msh_1_4_1_1_1 = 'STVONC'
                THEN 'STVONC'

            WHEN index_name = 'indianapolisindiana'
                AND msh_1_4_1_1_1 = 'STVWOM'
                THEN 'STVWOM'

            WHEN index_name = 'indianapolisindiana'
                AND msh_1_4_1_1_1 = 'STVZOC'
                THEN 'STVZOC'

            WHEN index_name = 'ascension-alabamabirmingham'
                AND msh_1_4_1_1_1 = 'S'
                AND pv1_1_3_1_1_1 NOT IN ('ASH', 'CDH', 'CRH', 'DXH', 'CDS', 'EPH', 'GIH', 'ICH', 'OLH', 'RBH')
                THEN 'SVBIRM'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '11'
                AND pv1_1_3_1_1_1 NOT IN ('OIFS', 'OISJ', 'OIMA', 'OIWS', 'OIOP', 'OITC')
                THEN '00011'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '20'
                AND COALESCE(pv1_1_3_1_1_1, '') != 'OIRM'
                THEN '00020'

            WHEN index_name = 'ascension-floridajacksonville'
                AND msh_1_4_1_1_1 = '25'
                AND COALESCE(pv1_1_3_1_1_1, '') != 'OICC'
                THEN '00025'

            WHEN index_name = 'ascension-floridapensecola'
                AND msh_1_4_1_1_1 = '21'
                AND pv1_1_3_1_1_1 NOT IN ('GCSP Optimal Summit', 'GCSP TIGER PT', 'GCSP PERDIDO', 'GCSP Milestone')
                THEN 'SHPen'

            WHEN index_name = 'ascension-michigandetroit'
                AND msh_1_4_1_1_1 = 'J'
                AND COALESCE(pv1_1_3_4_1_1, '') != 'J26M'
                THEN 'J'

            WHEN index_name = 'ascension-oklahomtulsa'
                AND msh_1_4_1_1_1 = 'SJMC'
                AND pv1_1_3_4_1_1 = '1'
                AND COALESCE(pv1_1_3_1_1_1, '') != 'RME'
                THEN '1'

            WHEN index_name = 'ascension-stthomas'
                AND pv1_1_3_4_1_1 IN ('STH', 'ST. THOMAS')
                AND msh_1_5_1_1_1 NOT IN ('ATHENA', 'DataConnect')
                THEN 'stthomas'

            WHEN index_name = 'ascension-stthomas'
                AND pv1_1_3_4_1_1 = 'MTMC'
                AND msh_1_5_1_1_1 NOT IN ('ATHENA', 'DataConnect')
                THEN 'rutherford'

            WHEN index_name = 'ascension-stthomas'
                AND pv1_1_3_4_1_1 = 'BAPTIST HOSPITA'
                AND msh_1_5_1_1_1 NOT IN ('ATHENA', 'DataConnect')
                THEN 'midtown'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'SJH'
                AND pv1_1_3_8_1_1 NOT IN ('BRNDR', 'TOSA')
                THEN 'SJH'

            WHEN index_name = 'ascension-wisconsinglendalemilwaukee'
                AND pv1_1_3_4_1_1 = 'CSMM'
                AND COALESCE(pv1_1_3_8_1_1, '') != 'GMC'
                THEN 'CSMM'

            WHEN index_name = 'ascension-kansaswichita'
                AND pv1_1_3_4_1_1 = 'VCHJ'
                AND pv1_1_3_1_1_1 NOT IN ('VCHJ ED', 'VCHJ ED W', 'VCHJ ED Hold', 'VCHJ ED W Hold')
                THEN 'VCHJ'

            WHEN index_name = 'alabamamobile'
                THEN 'ProvMob'

            WHEN index_name = 'ascension-indianapolisindiana'
                THEN 'STVIND'

            WHEN index_name = 'newyorkbinghamton'
                THEN '130'

            ELSE NULL 
        END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_20_1_1_1
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_27_5_1_1
        ,obr_1_2_1_1_1
        ,obr_1_36_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_3_1_2_1
        ,obr_1_3_1_3_1
        ,obr_1_3_2_1_1
        ,obr_1_3_3_1_1
        ,obr_1_3_4_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,obr_1_7_1_1_1
        ,obr_1_8_1_1_1
        ,pid_1_2_1_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
        ,pv1_1_44_1_1_1
    FROM ascension
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'SHEC', 'J', 'O', 'P', 'S', 'V', '130', 'SJS', 'otpimaging', 'stthomas', 'midtown', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'GMC', 'CSMM', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M', 'WKS') THEN obr_1_4_1_1_1
        WHEN facility_code = 'STVIND' THEN obr_1_3_3_1_1
        WHEN facility_code IN ('rutherford', 'SJH') THEN obr_1_4_2_1_1
        WHEN facility_code IN ('MKS', 'OIS') THEN NULL
        WHEN facility_code IN ('STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN CONCAT(obr_1_3_1_2_1, obr_1_3_1_3_1)
        ELSE NULL
    END AS procedure_code
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'SHEC', 'J', 'O', 'P', 'S', 'V', '130', 'SJS', 'otpimaging', 'stthomas', 'midtown', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'GMC', 'CSMM', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'WKS') THEN obr_1_4_2_1_1
        WHEN facility_code = 'STVIND' THEN obr_1_4_1_1_1
        WHEN facility_code IN ('rutherford', 'SJH') THEN obr_1_4_3_1_1
        WHEN facility_code IN ('J26M', 'MKS', 'OIS', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN NULL
        ELSE NULL
    END AS procedure_name
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'SHEC', 'J', 'O', 'P', 'S', 'V', 'SJS', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'CSMM', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED') THEN obr_1_24_1_1_1
        WHEN facility_code = 'STVIND' THEN obr_1_3_2_1_1
        WHEN facility_code IN ('130', 'otpimaging', 'stthomas', 'midtown', 'SJH', 'GMC', 'J26M', 'MKS', 'OIS', 'WKS', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN NULL
        WHEN facility_code = 'rutherford' THEN obr_1_4_1_1_1
        ELSE NULL
    END AS department_code
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'STVIND', 'J', 'O', 'P', 'S', 'V', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN pid_1_2_1_1_1
        WHEN facility_code IN ('11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'SHEC', '130', 'SJS', 'otpimaging', 'stthomas', 'rutherford', 'midtown', 'SJH', 'GMC', 'MKS', 'OIS', 'WKS') THEN pid_1_3_1_1_1
        WHEN facility_code IN ('EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'CSMM') THEN NULL
        ELSE NULL
    END AS mrn
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'SHEC', 'STVIND', 'J', 'O', 'P', 'S', 'V', '130', 'SJS', 'rutherford', 'midtown', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'GMC', 'CSMM', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M', 'MKS', 'OIS', 'WKS', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN NULL
        WHEN facility_code IN ('otpimaging', 'stthomas', 'SJH') THEN obr_1_16_1_1_1
        ELSE NULL
    END AS ordering_provider_npi
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'SHEC', 'STVIND', 'J', 'O', 'P', 'S', 'V', '130', 'SJS', 'rutherford', 'midtown', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'GMC', 'CSMM', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M', 'MKS', 'OIS', 'WKS', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN NULL
        WHEN facility_code IN ('otpimaging', 'stthomas', 'SJH') THEN obr_1_16_3_1_1
        ELSE NULL
    END AS ordering_provider_first_name
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'SHEC', 'STVIND', 'J', 'O', 'P', 'S', 'V', '130', 'SJS', 'rutherford', 'midtown', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'GMC', 'CSMM', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M', 'MKS', 'OIS', 'WKS', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN NULL
        WHEN facility_code IN ('otpimaging', 'stthomas', 'SJH') THEN obr_1_16_2_1_1
        ELSE NULL
    END AS ordering_provider_last_name
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', 'STVEOH', 'STVEVN', 'STVWAR', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'SHEC', 'STVIND', 'J', 'O', 'P', 'S', 'V', '130', 'SJS', 'rutherford', 'midtown', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'GMC', 'CSMM', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M', 'MKS', 'OIS', 'WKS', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN NULL
        WHEN facility_code IN ('otpimaging', 'stthomas', 'SJH') THEN pv1_1_2_1_1_1
        ELSE NULL
    END AS visit_patient_class
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'SJH', 'CSMM', 'MKS', 'OIS', 'WKS') THEN obr_1_2_1_1_1
        WHEN facility_code IN ('ProvMob', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'STVIND', 'J', 'O', 'P', 'S', 'V', '130', 'otpimaging', 'stthomas', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M') THEN obr_1_20_1_1_1
        WHEN facility_code IN ('STVEOH', 'STVEVN', 'STVWAR', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN obr_1_3_4_1_1
        WHEN facility_code IN ('11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'SHEC', 'SJS', 'rutherford', 'midtown', 'GMC') THEN obr_1_3_1_1_1
        ELSE NULL
    END AS exam_id
    ,CASE
        WHEN facility_code IN ('SVTRUS', 'SVBLOU', 'SVCHIL', 'SVEAST', 'SVONIN', 'SVBIRM', 'ProvMob', '11OIFS', '11OISJ', '11OIMA', '11OIWS', '11OIOP', '11OITC', '00011', '20OIRM', '00020', '25OICC', '00025', '00031', 'OptImgSum', 'OptImgTP', 'OptImgPer', 'OptImgMil', 'SHPen', 'SHBay', 'STVIND', 'J', 'O', 'P', 'S', 'V', 'VCHF', 'VCHJ', 'VCHT', 'VAIT', 'V122', 'V133', 'VCHJED', 'J26M', 'STVAND', 'STVCAR', 'STVKOK', 'STVMCN', 'STVONC', 'STVWOM', 'STVZOC') THEN obr_1_7_1_1_1
        WHEN facility_code IN ('STVEOH', 'STVEVN', 'STVWAR', '130', 'otpimaging', 'stthomas', 'rutherford') THEN obr_1_27_4_1_1
        WHEN facility_code IN ('SHEC', 'SJS', 'SJH', 'MKS', 'OIS') THEN obr_1_6_1_1_1
        WHEN facility_code = 'midtown' THEN obr_1_8_1_1_1
        WHEN facility_code IN ('EMH', 'SFH', 'FRK', 'ASH', 'SEHP', 'MERP', 'CALP', 'CSMO', 'BRNDR', 'TOSA', 'CSMM') THEN obr_1_36_1_1_1
        WHEN facility_code = 'GMC' THEN obr_1_27_5_1_1
        WHEN facility_code = 'WKS' THEN pv1_1_44_1_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: aspirus
-- Facilities: 23
-- Index: hl7-aspirushealth-yearly-2025
-- ============================================================
INSERT INTO aspirus_parsed (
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
            WHEN msh_1_4_1_1_1 = 'ARHADH'
                THEN 'DOCC'

            WHEN msh_1_4_1_1_1 = 'ADS'
                THEN 'DSH'

            WHEN msh_1_4_1_1_1 = 'AER'
                THEN 'ERH'

            WHEN msh_1_4_1_1_1 = 'HYM'
                THEN 'HYMC'

            WHEN msh_1_4_1_1_1 = 'AIRH1'
                THEN 'IRH'

            WHEN msh_1_4_1_1_1 = 'AIWH1'
                THEN 'IWH'

            WHEN msh_1_4_1_1_1 = 'AKH1'
                THEN 'KEWH'

            WHEN msh_1_4_1_1_1 = 'ALH1'
                THEN 'LANH'

            WHEN msh_1_4_1_1_1 = 'AMH1'
                THEN 'MEDH'

            WHEN msh_1_4_1_1_1 = 'AMR'
                THEN 'MERH'

            WHEN msh_1_4_1_1_1 = 'AOH1'
                THEN 'ONTH'

            WHEN msh_1_4_1_1_1 = 'APH'
                THEN 'PLOH'

            WHEN msh_1_4_1_1_1 = 'ARRC1'
                THEN 'RHCL'

            WHEN msh_1_4_1_1_1 = 'ARN'
                THEN 'RHIH'

            WHEN msh_1_4_1_1_1 = 'ARHH'
                THEN 'RIVH'

            WHEN msh_1_4_1_1_1 = 'ASP'
                THEN 'SPH'

            WHEN msh_1_4_1_1_1 = 'ASH'
                THEN 'STAH'

            WHEN msh_1_4_1_1_1 = 'ATH'
                THEN 'TOMH'

            WHEN msh_1_4_1_1_1 = 'AWC3D'
                THEN 'WAUC'

            WHEN msh_1_4_1_1_1 = 'WH'
                THEN 'WAUH'

            WHEN msh_1_4_1_1_1 = 'AWCWEST'
                THEN 'WCC'

            WHEN msh_1_4_1_1_1 = 'AWC'
                THEN 'WESC'

            WHEN msh_1_4_1_1_1 = 'WHAI'
                THEN 'WIC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM aspirus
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

-- ============================================================
-- Site: baptist
-- Facilities: 24
-- Index: hl7-baptist-yearly-2025
-- ============================================================
INSERT INTO baptist_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'BHPAD'
                AND pv1_1_3_1_1_1 IN ('PADIMGCT', 'PADIMGDEX', 'PADIMGMAM', 'PADIMGMRI', 'PADIMGPET', 'PADIMGUS', 'PADBICTR')
                THEN 'PADIC'

            WHEN pv1_1_3_4_1_1 = 'BHPAD'
                AND pv1_1_3_1_1_1 IN ('PADSHICT', 'PADSHIUS', 'PADSHIXR')
                THEN 'PADIDM'

            WHEN pv1_1_3_4_1_1 = 'BHHAR'
                THEN 'BHHAR'

            WHEN pv1_1_3_4_1_1 = 'BHLAG'
                AND pv1_1_3_1_1_1 = 'LAGCWOOD'
                THEN 'LAGIC'

            WHEN pv1_1_3_4_1_1 = 'BHLOU'
                AND pv1_1_3_1_1_1 = 'LOUCT'
                THEN 'BHLOU'

            WHEN pv1_1_3_4_1_1 = 'BHLOU'
                AND pv1_1_3_1_1_1 = 'LOUPET'
                THEN 'LPET'

            WHEN pv1_1_3_4_1_1 = 'BHLOU'
                AND pv1_1_3_1_1_1 IN ('LOUCTE', 'LOUDEX', 'LOUDEXE', 'LOUDEXM', 'LOUMAME', 'LOUMRIE', 'LOURADE')
                THEN 'LEDC'

            WHEN pv1_1_3_4_1_1 = 'BHLOU'
                AND pv1_1_3_1_1_1 IN ('LOUCTUCM', 'LOUMAMUCM', 'LOUMRIUCM', 'LOUMTOWN', 'LOUUSUCM')
                THEN 'LMDC'

            WHEN pv1_1_3_4_1_1 = 'BHMAD'
                AND pv1_1_3_1_1_1 IN ('MADCTP', 'MADPDE', 'MADMAMP', 'MADUSP', 'MADRADP')
                THEN 'MADCTP'

            WHEN pv1_1_3_4_1_1 = 'BHLEX'
                AND pv1_1_3_1_1_1 IN ('LEXALYSH', 'LEXBCALYS', 'LEXCTALYS', 'LEXMRALYS', 'LEXUSALYS')
                THEN 'LEXALY'

            WHEN pv1_1_3_4_1_1 = 'BHLEX'
                AND pv1_1_3_1_1_1 IN ('LEXBCBRAN', 'LEXBCRIC', 'LEXBRAN1', 'LEXBRAN2', 'LEXCTBRAN', 'LEXUSBRAN')
                THEN 'LEXBRA'

            WHEN pv1_1_3_4_1_1 = 'BHLEX'
                AND pv1_1_3_1_1_1 IN ('LEXBEAUM', 'LEXDXBE')
                THEN 'LEXBEA'

            WHEN pv1_1_3_4_1_1 = 'BHLEX'
                AND pv1_1_3_1_1_1 IN ('LEXCTGEOR', 'LEXGEORG')
                THEN 'LEXGEO'

            WHEN pv1_1_3_4_1_1 = 'BHLEX'
                AND pv1_1_3_1_1_1 IN ('LEXCTRIC', 'LEXRICHM')
                THEN 'LEXRIC'

            WHEN pv1_1_3_4_1_1 = 'BHLEX'
                AND pv1_1_3_1_1_1 IN ('LEXCTSTH', 'LEXMRISTH', 'LEXSOUTH', 'LEXUSSO')
                THEN 'LEXSOU'

            WHEN pv1_1_3_4_1_1 = 'BHRIC'
                THEN 'BHRIC'

            WHEN pv1_1_3_4_1_1 = 'BHCOR'
                THEN 'BHCOR'

            WHEN pv1_1_3_4_1_1 = 'BHFLO'
                AND pv1_1_3_1_1_1 = 'FLOPET'
                THEN 'FLOPET'

            WHEN pv1_1_3_4_1_1 = 'BHFLO'
                AND pv1_1_3_1_1_1 IN ('FLOCTC', 'FLODEXC', 'FLOMAMC', 'FLOUSC', 'FLOXRC')
                THEN 'FLOCTC'

            WHEN pv1_1_3_4_1_1 = 'BHPAD'
                AND pv1_1_3_1_1_1 NOT IN ('PADIMGCT', 'PADIMGDEX', 'PADIMGMAM', 'PADIMGMRI', 'PADIMGPET', 'PADIMGUS', 'PADBICTR', 'PADSHICT', 'PADSHIUS', 'PADSHIXR')
                THEN 'BHPAD'

            WHEN pv1_1_3_4_1_1 = 'BHLAG'
                AND COALESCE(pv1_1_3_1_1_1, '') != 'LAGCWOOD'
                THEN 'BHLAG'

            WHEN pv1_1_3_4_1_1 = 'BHMAD'
                AND pv1_1_3_1_1_1 NOT IN ('MADCTP', 'MADPDE', 'MADMAMP', 'MADUSP', 'MADRADP')
                THEN 'BHMAD'

            WHEN pv1_1_3_4_1_1 = 'BHLEX'
                AND pv1_1_3_1_1_1 NOT IN ('LEXALYSH', 'LEXBCALYS', 'LEXCTALYS', 'LEXMRALYS', 'LEXUSALYS', 'LEXBCBRAN', 'LEXBCRIC', 'LEXBRAN1', 'LEXBRAN2', 'LEXCTBRAN', 'LEXUSBRAN', 'LEXBEAUM', 'LEXDXBE', 'LEXCTGEOR', 'LEXGEORG', 'LEXCTRIC', 'LEXRICHM', 'LEXCTSTH', 'LEXMRISTH', 'LEXSOUTH', 'LEXUSSO')
                THEN 'BHLEX'

            WHEN pv1_1_3_4_1_1 = 'BHFLO'
                AND pv1_1_3_1_1_1 NOT IN ('FLOPET', 'FLOCTC', 'FLODEXC', 'FLOMAMC', 'FLOUSC', 'FLOXRC')
                THEN 'BHFLO'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM baptist.hl7_messages
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: baptistmemorial
-- Facilities: 98
-- Index: hl7-baptistmemorialhealthcare-yearly-2025
-- ============================================================
INSERT INTO bmhcc_parsed (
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
            WHEN msh_1_4_1_1_1 = 'AN'
                THEN 'BARMCN'

            WHEN msh_1_4_1_1_1 = 'AS'
                THEN 'BARMCS'

            WHEN msh_1_4_1_1_1 = 'BCCBR'
                THEN 'BCCB'

            WHEN msh_1_4_1_1_1 = 'TBD'
                THEN 'BCCBA'

            WHEN msh_1_4_1_1_1 = 'TBD'
                THEN 'BCCBO'

            WHEN msh_1_4_1_1_1 = 'BCCV'
                THEN 'BCCC'

            WHEN msh_1_4_1_1_1 = 'BCS'
                THEN 'BCCDE'

            WHEN msh_1_4_1_1_1 = 'BCDY'
                THEN 'BCCDY'

            WHEN msh_1_4_1_1_1 = 'BCCGR'
                THEN 'BCCG'

            WHEN msh_1_4_1_1_1 = 'GTONC'
                THEN 'BCCGT'

            WHEN msh_1_4_1_1_1 = 'BCM'
                THEN 'BCCM'

            WHEN msh_1_4_1_1_1 = 'BBCOX'
                THEN 'BCCNMS'

            WHEN msh_1_4_1_1_1 = 'GTONS'
                THEN 'BCCS'

            WHEN msh_1_4_1_1_1 = 'BMGUC'
                THEN 'BCCUCRC'

            WHEN msh_1_4_1_1_1 = 'NEABL'
                THEN 'BLYCL'

            WHEN msh_1_4_1_1_1 = 'BMCBR'
                THEN 'BMGBRPC'

            WHEN msh_1_4_1_1_1 = 'BCMBY'
                THEN 'BMGBYPC'

            WHEN msh_1_4_1_1_1 = 'BMCCL'
                THEN 'BMGCLPC'

            WHEN msh_1_4_1_1_1 = 'CVTS'
                AND pv1_1_3_1_1_1 = 'CVTS'
                THEN 'BMGCTS'

            WHEN msh_1_4_1_1_1 = 'BMCDW'
                THEN 'BMGDOPC'

            WHEN msh_1_4_1_1_1 = 'DESPC'
                THEN 'BMGDPC'

            WHEN msh_1_4_1_1_1 = 'FHFP'
                THEN 'BMGFHFP'

            WHEN msh_1_4_1_1_1 = 'MIM'
                THEN 'BMGMG'

            WHEN msh_1_4_1_1_1 = 'BMCMS'
                THEN 'BMGMSPC'

            WHEN msh_1_4_1_1_1 = 'BMCNT'
                THEN 'BMGNOPC'

            WHEN msh_1_4_1_1_1 = 'OCC'
                THEN 'BMGOPCC'

            WHEN msh_1_4_1_1_1 = 'BPPC'
                THEN 'BMGPEARL'

            WHEN msh_1_4_1_1_1 = 'BMCR'
                THEN 'BMGREPC'

            WHEN msh_1_4_1_1_1 = 'BMCRC'
                THEN 'BMGRICH'

            WHEN msh_1_4_1_1_1 = 'DCFP'
                THEN 'BMGTDC'

            WHEN msh_1_4_1_1_1 = 'TROM'
                THEN 'BMGTROM'

            WHEN msh_1_4_1_1_1 = 'TROP'
                THEN 'BMGTROP'

            WHEN msh_1_4_1_1_1 = 'AT'
                THEN 'BMHA'

            WHEN msh_1_4_1_1_1 = 'BOON'
                THEN 'BMHB'

            WHEN msh_1_4_1_1_1 = 'CALH'
                THEN 'BMHCA'

            WHEN msh_1_4_1_1_1 = 'HUNT'
                THEN 'BMHCC'

            WHEN msh_1_4_1_1_1 = 'CVL'
                THEN 'BMHCO'

            WHEN msh_1_4_1_1_1 = 'CRIT'
                THEN 'BMHCR'

            WHEN msh_1_4_1_1_1 = 'DESH'
                THEN 'BMHD'

            WHEN msh_1_4_1_1_1 = 'GTR'
                THEN 'BMHGT'

            WHEN msh_1_4_1_1_1 = 'LK'
                THEN 'BMHL'

            WHEN msh_1_4_1_1_1 = 'MEMPH'
                THEN 'BMHM'

            WHEN msh_1_4_1_1_1 = 'OXFH'
                THEN 'BMHNM'

            WHEN msh_1_4_1_1_1 = 'TIPH'
                THEN 'BMHT'

            WHEN msh_1_4_1_1_1 = 'UCH'
                THEN 'BMHUCI'

            WHEN msh_1_4_1_1_1 = 'WOM'
                THEN 'BMHW'

            WHEN msh_1_4_1_1_1 = 'YZ'
                THEN 'BMHY'

            WHEN msh_1_4_1_1_1 = 'MMC'
                THEN 'BMMCOR'

            WHEN msh_1_4_1_1_1 = 'NEABR'
                THEN 'BRCL'

            WHEN msh_1_4_1_1_1 = 'CVTS'
                AND pv1_1_3_1_1_1 = 'CVUS'
                THEN 'CARDVSC'

            WHEN msh_1_4_1_1_1 = 'COVWS'
                THEN 'COVWS'

            WHEN msh_1_4_1_1_1 = 'NEACV'
                THEN 'CVCL'

            WHEN msh_1_4_1_1_1 = 'MSIS'
                THEN 'DESIC'

            WHEN msh_1_4_1_1_1 = 'BMPC'
                THEN 'DESWC'

            WHEN msh_1_4_1_1_1 = 'ECM'
                THEN 'ECM'

            WHEN msh_1_4_1_1_1 = 'ECS'
                THEN 'ECS'

            WHEN msh_1_4_1_1_1 = 'TBD'
                THEN 'EMIC'

            WHEN msh_1_4_1_1_1 = 'FINN'
                THEN 'FINNMA'

            WHEN msh_1_4_1_1_1 = 'FPA'
                THEN 'FPGA'

            WHEN msh_1_4_1_1_1 = 'FPB'
                THEN 'FPGB'

            WHEN msh_1_4_1_1_1 = 'FPCVL'
                THEN 'FPGCOL'

            WHEN msh_1_4_1_1_1 = 'FPCDA'
                THEN 'FPGCOR'

            WHEN msh_1_4_1_1_1 = 'FPWO'
                THEN 'FPGO'

            WHEN msh_1_4_1_1_1 = 'FPP'
                THEN 'FPGP'

            WHEN msh_1_4_1_1_1 = 'FPW'
                THEN 'FPGW'

            WHEN msh_1_4_1_1_1 = 'NEAHL'
                THEN 'HILLCL'

            WHEN msh_1_4_1_1_1 = 'HUMFP'
                THEN 'HUMFP'

            WHEN msh_1_4_1_1_1 = 'JSURG'
                THEN 'JERSP'

            WHEN msh_1_4_1_1_1 = 'JK'
                AND pv1_1_3_1_1_1 = 'JMADR'
                THEN 'JKMADR'

            WHEN msh_1_4_1_1_1 = 'LIGHT'
                THEN 'LTCL'

            WHEN msh_1_4_1_1_1 = 'MEMBC'
                THEN 'MBC'

            WHEN msh_1_4_1_1_1 = 'JK'
                THEN 'MBMC'

            WHEN msh_1_4_1_1_1 = 'MEMPC'
                THEN 'MEMPCA'

            WHEN msh_1_4_1_1_1 = 'BMFM'
                THEN 'MFMM'

            WHEN msh_1_4_1_1_1 = 'MFMS'
                THEN 'MFMS'

            WHEN msh_1_4_1_1_1 = 'MLM'
                THEN 'MLP'

            WHEN msh_1_4_1_1_1 = 'MLPS'
                THEN 'MLPS'

            WHEN msh_1_4_1_1_1 = 'JRANR'
                THEN 'MSBMCRR'

            WHEN msh_1_4_1_1_1 = 'NAMG'
                THEN 'NAMG'

            WHEN msh_1_4_1_1_1 = 'NEAM'
                THEN 'NEABCL'

            WHEN msh_1_4_1_1_1 = 'NEACA'
                THEN 'NEABFCC'

            WHEN msh_1_4_1_1_1 = 'NEAH'
                THEN 'NEABMH'

            WHEN msh_1_4_1_1_1 = 'TBD'
                THEN 'NEMSIC'

            WHEN msh_1_4_1_1_1 = 'NEAN'
                THEN 'NEWCL'

            WHEN msh_1_4_1_1_1 = 'NEAOS'
                THEN 'OSCCL'

            WHEN msh_1_4_1_1_1 = 'OXDG'
                THEN 'OXDG'

            WHEN msh_1_4_1_1_1 IN ('NEAP', 'NEAPR')
                THEN 'PARCL'

            WHEN msh_1_4_1_1_1 = 'NEARW'
                THEN 'RWCL'

            WHEN msh_1_4_1_1_1 = 'SFP'
                THEN 'SHFP'

            WHEN msh_1_4_1_1_1 = 'SGS'
                THEN 'SHGS'

            WHEN msh_1_4_1_1_1 = 'OMMC'
                THEN 'SHOMMC'

            WHEN msh_1_4_1_1_1 = 'NEATR'
                THEN 'TRUCL'

            WHEN msh_1_4_1_1_1 = 'WHCCC'
                THEN 'WHCCC'

            WHEN msh_1_4_1_1_1 = 'BSAM'
                THEN 'WHCM'

            WHEN msh_1_4_1_1_1 = 'WHCUC'
                THEN 'WHCUC'

            WHEN msh_1_4_1_1_1 = 'NWUR'
                THEN 'WINCL'

            WHEN msh_1_4_1_1_1 = 'NWDR'
                THEN 'WOODCL'

            -- BMHUCO: no match criteria (all wildcard)
            WHEN TRUE THEN 'BMHUCO'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM bmhcc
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

-- ============================================================
-- Site: centrastate
-- Facilities: 3
-- Index: hl7-centrastate-main-yearly-2025
-- Index: princeton
-- ============================================================
INSERT INTO centrastate_parsed (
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
            WHEN index_name = 'princeton'
                AND pv1_1_3_3_1_1 = '105'
                THEN 'freehold'

            WHEN index_name = 'princeton'
                AND pv1_1_3_3_1_1 = '107'
                THEN 'marlborough'

            WHEN index_name = 'centrastate-main'
                THEN 'centrastate'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM centrastate
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,CASE
        WHEN facility_code = 'centrastate' THEN NULL
        WHEN facility_code IN ('freehold', 'marlborough') THEN obr_1_24_1_1_1
        ELSE NULL
    END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,CASE
        WHEN facility_code = 'centrastate' THEN obr_1_3_1_1_1
        WHEN facility_code IN ('freehold', 'marlborough') THEN obr_1_2_1_1_1
        ELSE NULL
    END AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: christus
-- Facilities: 10
-- Index: hl7-christushealth-yearly-2025
-- ============================================================
INSERT INTO christus_parsed (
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
            WHEN pv1_1_3_7_1_1 = 'Douglas Trinity Clinic'
                THEN 'DOUG'

            WHEN pv1_1_3_7_1_1 = 'Herrington Ornelas Health Park'
                THEN 'HOHP'

            WHEN pv1_1_3_7_1_1 = 'Louis and Peaches Owen Heart Hospital'
                THEN 'LPOHH'

            WHEN pv1_1_3_7_1_1 = 'South Tyler Hospital'
                THEN 'MFHST'

            WHEN pv1_1_3_7_1_1 = 'Trinity Mother Frances'
                THEN 'MFHT'

            WHEN pv1_1_3_7_1_1 = 'RBC Ross Breast Center'
                THEN 'RBC'

            WHEN pv1_1_3_7_1_1 = 'Health Park Plaza'
                THEN 'TCHPP'

            WHEN pv1_1_3_7_1_1 = 'Manhatton Trinity Clinic'
                THEN 'TCMAN'

            WHEN pv1_1_3_7_1_1 = 'Broadway Commons Trinity Clinic'
                THEN 'TCSBC'

            WHEN pv1_1_3_7_1_1 = 'Orthopedics and Sports Medicine Institute'
                AND COALESCE(pv1_1_3_1_1_1, '') != 'RBC'
                THEN 'OSMI'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM christus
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

-- ============================================================
-- Site: chs
-- Facilities: 7
-- Index: hl7-communityhealthsystems-yearly-2025
-- ============================================================
INSERT INTO chs_parsed (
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
            WHEN pv1_1_3_4_1_1 IN ('INLH', 'IN Lutheran Hospital')
                THEN 'LHI'

            WHEN pv1_1_3_4_1_1 IN ('INDH', 'IN Dupont Hospital')
                THEN 'DH'

            WHEN pv1_1_3_4_1_1 IN ('INKC', 'N Lutheran Kosciusko Hospital')
                THEN 'KH'

            WHEN pv1_1_3_4_1_1 IN ('AZN', 'Northwest Medical Ctr', 'NORTHWEST MEDICAL CENTER')
                THEN 'NWC'

            WHEN pv1_1_3_4_1_1 IN ('AZH', 'NORTHWEST MEDICAL CENTER HOUGHTON', 'Northwest Medical Center Houghton')
                THEN 'NWCH'

            WHEN pv1_1_3_4_1_1 IN ('AZS', 'SAHUARITA MEDICAL CENTER', 'Northwest Medical Center Sahuarita')
                THEN 'NWCS'

            WHEN pv1_1_3_4_1_1 IN ('AZO', 'Oro Valley Hospital', 'ORO VALLEY HOSPITAL')
                THEN 'OVH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM chs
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
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: comhs
-- Facilities: 11
-- Index: hl7-communityhealthsystems-yearly-2025
-- ============================================================
INSERT INTO comhs_parsed (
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
            WHEN msh_1_4_1_1_1 = 'CIRO'
                THEN 'CIRO'

            WHEN msh_1_4_1_1_1 = 'CDC'
                THEN 'CDC'

            WHEN msh_1_4_1_1_1 = 'CH'
                THEN 'CH'

            WHEN msh_1_4_1_1_1 = 'SV'
                THEN 'SV'

            WHEN msh_1_4_1_1_1 = 'CS'
                THEN 'CS'

            WHEN msh_1_4_1_1_1 = 'NWIMG'
                THEN 'NWIMG'

            WHEN msh_1_4_1_1_1 = 'PTG'
                THEN 'PTG'

            WHEN msh_1_4_1_1_1 = 'SJ'
                THEN 'SJ'

            WHEN msh_1_4_1_1_1 = 'SC'
                THEN 'SC'

            WHEN msh_1_4_1_1_1 = 'SM'
                THEN 'SM'

            WHEN msh_1_4_1_1_1 = 'VHC'
                THEN 'VHC'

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
    FROM comhs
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
        WHEN facility_code = 'CH' THEN NULL
        ELSE NULL
    END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN NULL
        WHEN facility_code = 'CH' THEN obr_1_16_1_1_1
        ELSE NULL
    END AS ordering_provider_npi
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN NULL
        WHEN facility_code = 'CH' THEN obr_1_16_3_1_1
        ELSE NULL
    END AS ordering_provider_first_name
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN NULL
        WHEN facility_code = 'CH' THEN obr_1_16_2_1_1
        ELSE NULL
    END AS ordering_provider_last_name
    ,CASE
        WHEN facility_code IN ('CIRO', 'CDC', 'SV', 'CS', 'NWIMG', 'PTG', 'SJ', 'SC', 'SM', 'VHC') THEN NULL
        WHEN facility_code = 'CH' THEN pv1_1_2_1_1_1
        ELSE NULL
    END AS visit_patient_class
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

-- ============================================================
-- Site: community
-- Facilities: 1
-- Index: hl7-community-yearly-2025
-- ============================================================
INSERT INTO community_parsed (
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
            -- community: no match criteria (all wildcard)
            WHEN TRUE THEN 'community'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM community
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: dchs
-- Facilities: 1
-- Index: hl7-dchs-yearly-2025
-- ============================================================
INSERT INTO dchs_parsed (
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
            -- DCHS: no match criteria (all wildcard)
            WHEN TRUE THEN 'DCHS'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM dchs
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: deaconess
-- Facilities: 2
-- Index: hl7-deaconessmadisonville-yearly-2025
-- ============================================================
INSERT INTO deaconess_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'BDMADH'
                THEN 'BHDMAD'

            WHEN pv1_1_3_4_1_1 = 'BDCLIN'
                THEN 'BHDPOW'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_4_1_1
        ,pid_1_3_1_1_1
    FROM deaconess
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_4_4_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: elcamino
-- Facilities: 1
-- Index: hl7-elcamino-yearly-2025
-- ============================================================
INSERT INTO elcamino_parsed (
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
            -- elcamino: no match criteria (all wildcard)
            WHEN TRUE THEN 'elcamino'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM elcamino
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

-- ============================================================
-- Site: fmol
-- Facilities: 15
-- ============================================================
INSERT INTO fmol_parsed (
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
            WHEN obr_1_18_1_1_1 IN ('SENMIM', 'SEMRIIM', 'SECTIM')
                THEN 'SECTIM'

            WHEN obr_1_18_1_1_1 IN ('LICTIMG', 'LIHVNNMIMG', 'LIMRIIMG')
                THEN 'LICTIMG'

            WHEN obr_1_18_1_1_1 IN ('LKLICMRIIM', 'LKLICCTIMG')
                THEN 'LKLICCTIMG'

            WHEN obr_1_18_1_1_1 IN ('LKLSUPSXCT', 'LKLSUPSXNM', 'LKLSUPSXMR')
                THEN 'LKLSUPSXMR'

            WHEN obr_1_18_1_1_1 IN ('LKLSUNCCT', 'LKLSUNCPE', 'NBCTIMG')
                THEN 'NBCTIMG'

            WHEN obr_1_18_1_1_1 IN ('LKCTIMG', 'LKMORIMG', 'LKNMIMG', 'LKMRIIMG')
                THEN 'LKMRIIMG'

            WHEN obr_1_18_1_1_1 IN ('SDMRIIMG', 'SDICT', 'SDMMIMRI', 'SDMMICT', 'SDIMRI', 'SDNMING', 'SDDPCT', 'SDCTIMG')
                THEN 'SDCTIMG'

            WHEN obr_1_18_1_1_1 = 'LKAMRIMG'
                THEN 'LKAMRIMG'

            WHEN msh_1_3_1_1_1 = 'RAMSOFT'
                THEN 'LKAPTIMG'

            WHEN obr_1_18_1_1_1 = 'LKAPTIMG'
                THEN 'LKAPTIMG'

            WHEN obr_1_18_1_1_1 IN ('AHCT', 'AH RAD', 'AHUSIMG')
                THEN 'AHCT'

            WHEN obr_1_18_1_1_1 = 'LRCT'
                THEN 'LRCT'

            WHEN obr_1_18_1_1_1 = 'LRSMICT'
                THEN 'LRSMICT'

            WHEN obr_1_18_1_1_1 IN ('LRACCCT', 'LRACCMR')
                THEN 'LRACCCT'

            WHEN obr_1_18_1_1_1 IN ('ANXRIMG', 'ANCTIMG', 'ANUSIMG', 'ANBIMG', 'ANMRIIMG', 'ANNMIMG')
                THEN 'ANXRIMG'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM fmol
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: geisinger
-- Facilities: 13
-- Index: hl7-geisinger-yearly-2025
-- ============================================================
INSERT INTO geisinger_parsed (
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
            WHEN msh_1_4_1_1_1 IN ('GMC', 'KC1GMC', 'GCMC', 'GWV', 'GLH', 'GSWB', 'GSACH', 'GBH', 'GMCM', 'GJSH', 'KS', 'HZ')
                THEN 'ghs'

            WHEN msh_1_4_1_1_1 = 'ENDO_NOT_VALID'
                AND msh_1_6_1_1_1 IN ('Site 001001', 'Site 001010', 'Site 001011', 'Site 001015', 'Site 001023', 'Site 001004', 'Site 001017', 'Site 001006', 'Site 001012', 'Site 001016')
                THEN 'ghs'

            WHEN msh_1_4_1_1_1 = 'NOT_VALID'
                THEN 'geisinger'

            WHEN msh_1_4_1_1_1 = 'NOT_VALID'
                THEN 'nghs'

            WHEN msh_1_4_1_1_1 IN ('GMC', 'KC1GMC')
                THEN 'GMC'

            WHEN msh_1_4_1_1_1 = 'GCMC'
                THEN 'GCMC'

            WHEN msh_1_4_1_1_1 = 'GMV'
                THEN 'GMVMC'

            WHEN msh_1_4_1_1_1 = 'GLH'
                THEN 'GLHR'

            WHEN msh_1_4_1_1_1 = 'GSWB'
                THEN 'GSWB'

            WHEN msh_1_4_1_1_1 = 'GSACH'
                THEN 'GSACH'

            WHEN msh_1_4_1_1_1 = 'GBH'
                THEN 'GBH'

            WHEN msh_1_4_1_1_1 = 'GMCM'
                THEN 'GMCM'

            WHEN msh_1_4_1_1_1 = 'GJSH'
                THEN 'GJSH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_5_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM geisinger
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
    ,CASE
        WHEN facility_code IN ('ghs', 'geisinger', 'nghs', 'GMC', 'GMVMC', 'GLHR', 'GSWB', 'GSACH', 'GBH', 'GMCM', 'GJSH') THEN obr_1_27_5_1_1
        WHEN facility_code = 'GCMC' THEN obr_1_7_1_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: genesis
-- Facilities: 11
-- Index: hl7-genesis-yearly-2025
-- ============================================================
INSERT INTO genesis_parsed (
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
            WHEN pv1_1_3_4_1_1 IN ('1020', 'GBHL')
                THEN 'GH'

            WHEN pv1_1_3_4_1_1 = '1016'
                THEN 'GIH'

            WHEN pv1_1_3_4_1_1 = '1700'
                THEN 'NLI'

            WHEN pv1_1_3_4_1_1 = '1014'
                THEN 'GPCM'

            WHEN pv1_1_3_4_1_1 = '1013'
                THEN 'CHC'

            WHEN pv1_1_3_4_1_1 = '1030'
                THEN 'GCCC'

            WHEN pv1_1_3_4_1_1 = '1012'
                THEN 'GHCN'

            WHEN pv1_1_3_4_1_1 = '10120'
                THEN 'GIP'

            WHEN pv1_1_3_4_1_1 = '10111'
                THEN 'GIM'

            WHEN pv1_1_3_4_1_1 = '1053'
                THEN 'GBCC'

            WHEN pv1_1_3_4_1_1 = '10133'
                THEN 'GCMC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM genesis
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
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: hca-continental
-- Facilities: 10
-- Index: hl7-hca-yearly-2025
-- ============================================================
INSERT INTO hca_parsed (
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
            WHEN msh_1_4_1_1_1 = 'COCSR'
                THEN 'COCSR'

            WHEN msh_1_4_1_1_1 = 'COCAA'
                THEN 'COCAA'

            WHEN msh_1_4_1_1_1 = 'COCNB'
                THEN 'COCNB'

            WHEN msh_1_4_1_1_1 = 'COCUB'
                THEN 'COCUB'

            WHEN msh_1_4_1_1_1 = 'COCYE'
                THEN 'COCYE'

            WHEN msh_1_4_1_1_1 = 'COCWY'
                THEN 'COCWY'

            WHEN msh_1_4_1_1_1 = 'COCGHA'
                THEN 'COCGHA'

            WHEN msh_1_4_1_1_1 = 'COCZS'
                AND orc_1_13_1_1_1 = 'COCZS'
                AND orc_1_13_2_1_1 = 'BMER'
                THEN 'COCZS-BMER'

            WHEN msh_1_4_1_1_1 = 'COCZS'
                AND orc_1_13_1_1_1 = 'COCZS'
                AND orc_1_13_2_1_1 = 'SWER'
                THEN 'COCZS-SWER'

            WHEN msh_1_4_1_1_1 = 'COCZS'
                AND orc_1_13_2_1_1 NOT IN ('BMER', 'SWER')
                THEN 'COCZS'

            ELSE NULL 
        END AS facility_code
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_7_1_1_1
        ,obx_1_3_1_1_1
        ,pid_1_3_1_1_1
    FROM hca
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_4_3_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obx_1_3_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: hendricks
-- Facilities: 4
-- Index: hl7-hendricks-yearly-2025
-- ============================================================
INSERT INTO hendricks_parsed (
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
            WHEN pv1_1_3_4_1_1 IN ('HRHIA', 'AVN')
                THEN 'AVN'

            WHEN pv1_1_3_4_1_1 IN ('HRHCB', 'BRN')
                THEN 'BRN'

            WHEN pv1_1_3_4_1_1 IN ('HRHOD', 'DAN')
                THEN 'DAN'

            WHEN pv1_1_3_4_1_1 IN ('HRHIC', 'PLN')
                THEN 'PLN'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM hendricks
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

-- ============================================================
-- Site: henryford
-- Facilities: 12
-- Index: hl7-henryford-yearly-2025
-- ============================================================
INSERT INTO henryford_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'HFH'
                THEN 'HFH'

            WHEN pv1_1_3_4_1_1 = 'WBH'
                THEN 'WBH'

            WHEN pv1_1_3_4_1_1 = 'HFWH'
                THEN 'HFWH'

            WHEN pv1_1_3_4_1_1 = 'HFMH'
                THEN 'HFMH'

            WHEN pv1_1_3_4_1_1 = 'BROWNSTOWN'
                THEN 'BROWNSTOWN'

            WHEN pv1_1_3_4_1_1 = 'FAIRLANE'
                THEN 'FAIRLANE'

            WHEN pv1_1_3_4_1_1 = 'ST HGTS'
                THEN 'ST HGTS'

            WHEN pv1_1_3_4_1_1 = 'COTTAGE'
                THEN 'COTTAGE'

            WHEN pv1_1_3_4_1_1 = 'CHESTERFIELD'
                THEN 'CHESTERFIELD'

            WHEN pv1_1_3_4_1_1 = 'BLMT'
                THEN 'BLMT'

            WHEN pv1_1_3_4_1_1 = 'PMC'
                THEN 'PMC'

            WHEN pv1_1_3_4_1_1 = 'ROY'
                THEN 'ROY'

            ELSE NULL 
        END AS facility_code
        ,obr_1_20_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM henryford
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
        WHEN facility_code IN ('HFH', 'WBH', 'HFWH', 'HFMH', 'BROWNSTOWN', 'FAIRLANE', 'ST HGTS', 'COTTAGE', 'CHESTERFIELD', 'BLMT', 'ROY') THEN obr_1_20_1_1_1
        WHEN facility_code = 'PMC' THEN obr_1_2_1_1_1
        ELSE NULL
    END AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: holyredeemer
-- Facilities: 2
-- Index: hl7-holyredeemer-yearly-2025
-- ============================================================
INSERT INTO holyredeemer_parsed (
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
            WHEN pv1_1_10_1_1_1 IN ('HAH', 'TRN', 'FHC', 'ATU', 'RDC', 'SWC', 'CSR', 'OPD', 'MOU', 'NBN', 'ASC', 'DMH', 'SUR', 'NEB', 'M2A', 'INF', 'HUS', 'GER', 'CAT', 'EMR', 'M4B', 'BHC', 'HLT', 'SDS', 'INT', 'EXR', 'WHC', 'PUC', 'PDM', 'M1B', 'CCN', 'CTH', 'M2B', 'MAN', 'NTR', 'PRV', 'PAB', 'LFR', 'LF2', 'LF3', 'PET', 'WDC', 'PDS', 'PA8', 'TCU', 'M3B', 'MUD', 'VAN', 'CRD', 'SMD', 'ACU', 'HOS', 'SPC', 'SSU', 'OCH', 'OBV', 'POP', 'WCC', 'NIC', 'M3E', 'DIA', 'DYM', 'M3A', 'PUL', 'OBS', 'MRI', 'BDR', 'PAT', 'MPC', 'MED', 'M3C', 'PAF', 'M4A', 'RIC', 'LPC')
                THEN 'holyredeemer'

            WHEN pv1_1_10_1_1_1 = 'WAR'
                THEN 'warminster'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM holyredeemer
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

-- ============================================================
-- Site: hshs
-- Facilities: 15
-- Index: hl7-hshs-yearly-2025
-- ============================================================
INSERT INTO hshs_parsed (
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
            WHEN msh_1_4_1_1_1 = 'SJS'
                THEN 'SJS'

            WHEN msh_1_4_1_1_1 = 'GSS'
                THEN 'GSS'

            WHEN msh_1_4_1_1_1 = 'HFG'
                THEN 'HFG'

            WHEN msh_1_4_1_1_1 = 'SAE'
                THEN 'SAE'

            WHEN msh_1_4_1_1_1 = 'SEO'
                THEN 'SEO'

            WHEN msh_1_4_1_1_1 = 'SFL'
                THEN 'SFL'

            WHEN msh_1_4_1_1_1 = 'SJH'
                THEN 'SJH'

            WHEN msh_1_4_1_1_1 = 'SMD'
                THEN 'SMD'

            WHEN msh_1_4_1_1_1 = 'SVGB'
                THEN 'SVGB'

            WHEN msh_1_4_1_1_1 = 'SNS'
                THEN 'SNS'

            WHEN msh_1_4_1_1_1 = 'SCO'
                THEN 'SCO'

            WHEN msh_1_4_1_1_1 = 'SHEC'
                THEN 'SHEC'

            WHEN msh_1_4_1_1_1 = 'SJCF'
                THEN 'SJCF'

            WHEN msh_1_4_1_1_1 = 'SJB'
                THEN 'SJB'

            WHEN msh_1_4_1_1_1 = 'SMGB'
                THEN 'SMGB'

            ELSE NULL 
        END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_24_1_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM hshs
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_4_1_1_1
        WHEN facility_code = 'SJH' THEN obr_1_4_2_1_1
        ELSE NULL
    END AS procedure_code
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_4_2_1_1
        WHEN facility_code = 'SJH' THEN obr_1_4_3_1_1
        ELSE NULL
    END AS procedure_name
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_24_1_1_1
        WHEN facility_code = 'SJH' THEN NULL
        ELSE NULL
    END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN NULL
        WHEN facility_code = 'SJH' THEN obr_1_16_1_1_1
        ELSE NULL
    END AS ordering_provider_npi
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN NULL
        WHEN facility_code = 'SJH' THEN obr_1_16_3_1_1
        ELSE NULL
    END AS ordering_provider_first_name
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN NULL
        WHEN facility_code = 'SJH' THEN obr_1_16_2_1_1
        ELSE NULL
    END AS ordering_provider_last_name
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN NULL
        WHEN facility_code = 'SJH' THEN pv1_1_2_1_1_1
        ELSE NULL
    END AS visit_patient_class
    ,CASE
        WHEN facility_code IN ('SJS', 'GSS', 'HFG', 'SAE', 'SEO', 'SFL', 'SMD', 'SVGB', 'SNS', 'SCO', 'SHEC', 'SJCF', 'SJB', 'SMGB') THEN obr_1_3_1_1_1
        WHEN facility_code = 'SJH' THEN obr_1_2_1_1_1
        ELSE NULL
    END AS exam_id
    ,obr_1_6_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: hutchinson
-- Facilities: 1
-- Index: hl7-hutchinson-yearly-2025
-- ============================================================
INSERT INTO hutchinson_parsed (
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
            -- hutchinson: no match criteria (all wildcard)
            WHEN TRUE THEN 'hutchinson'

            ELSE NULL 
        END AS facility_code
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM hutchinson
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
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: inova
-- Facilities: 17
-- Index: hl7-inovahealthcareservices-yearly-2025
-- ============================================================
INSERT INTO inova_parsed (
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
            WHEN pv1_1_3_1_1_1 IN ('ICGVCT', 'ICGVDE', 'ICGVDR', 'ICGVMM', 'ICGVUS')
                AND pv1_1_3_7_1_1 = 'FH'
                THEN 'GAINS'

            WHEN pv1_1_3_7_1_1 = 'IHS'
                THEN 'FFAXH'

            WHEN pv1_1_3_1_1_1 IN ('AXIMCT', 'AHIDG', 'AXIMM', 'AXIMC', 'AXIUS')
                AND pv1_1_3_7_1_1 = 'AH'
                THEN 'MARKC'

            WHEN pv1_1_3_1_1_1 IN ('2ITC', '2IDC', '2IMC')
                AND pv1_1_3_7_1_1 = 'FOH'
                THEN 'ADVFO'

            WHEN pv1_1_3_7_1_1 = 'LH'
                THEN 'LDH'

            WHEN pv1_1_3_7_1_1 = 'MVH'
                THEN 'MVERH'

            WHEN pv1_1_3_7_1_1 = 'AA'
                THEN 'ASHHP'

            WHEN pv1_1_3_7_1_1 = 'AF'
                THEN 'FCER'

            WHEN pv1_1_3_7_1_1 = 'FSM'
                THEN 'HPFS'

            WHEN pv1_1_3_7_1_1 = 'CN'
                THEN 'LEEC'

            WHEN pv1_1_3_7_1_1 = 'AL'
                THEN 'LORHP'

            WHEN pv1_1_3_7_1_1 = 'AR'
                THEN 'RHER'

            WHEN pv1_1_3_7_1_1 = 'OK'
                THEN 'OAKC'

            WHEN pv1_1_3_7_1_1 = 'FXE'
                THEN 'SCHAR'

            WHEN pv1_1_3_7_1_1 = 'FH'
                AND pv1_1_3_1_1_1 NOT IN ('ICGVCT', 'ICGVDE', 'ICGVDR', 'ICGVMM', 'ICGVUS')
                THEN 'FFAXH'

            WHEN pv1_1_3_7_1_1 = 'AH'
                AND pv1_1_3_1_1_1 NOT IN ('AXIMCT', 'AHIDG', 'AXIMM', 'AXIMC', 'AXIUS')
                THEN 'ALXH'

            WHEN pv1_1_3_7_1_1 = 'FOH'
                AND pv1_1_3_1_1_1 NOT IN ('2ITC', '2IDC', '2IMC')
                THEN 'FAOKH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM inova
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

-- ============================================================
-- Site: intermountain
-- Facilities: 8
-- Index: hl7-intermountain-yearly-2025
-- ============================================================
INSERT INTO intermountain_parsed (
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
            WHEN msh_1_4_1_1_1 = 'EGSMC'
                THEN 'goodsam'

            WHEN msh_1_4_1_1_1 = 'EHRH'
                THEN 'holyrosary'

            WHEN msh_1_4_1_1_1 = 'ELMC'
                THEN 'lutheran'

            WHEN msh_1_4_1_1_1 = 'EPVB'
                THEN 'plattevalley'

            WHEN msh_1_4_1_1_1 = 'ESJB'
                THEN 'stjames'

            WHEN msh_1_4_1_1_1 = 'ESJH'
                THEN 'stjoseph'

            WHEN msh_1_4_1_1_1 = 'ESMG'
                THEN 'stmary'

            WHEN msh_1_4_1_1_1 IN ('ESVB', 'SVHN')
                THEN 'stvincent'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_2_1
    FROM intermountain
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_2_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: kootenai
-- Facilities: 3
-- Index: hl7-kootenai-yearly-2025
-- ============================================================
INSERT INTO kootenai_parsed (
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
            WHEN msh_1_4_1_1_1 = 'BOU'
                THEN 'BOU'

            WHEN msh_1_4_1_1_1 = 'BGH'
                THEN 'BGH'

            WHEN msh_1_4_1_1_1 = 'KH'
                THEN 'KH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM kootenai
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('BOU', 'BGH') THEN obr_1_4_2_1_1
        WHEN facility_code = 'KH' THEN obr_1_4_1_1_1
        ELSE NULL
    END AS procedure_code
    ,CASE
        WHEN facility_code IN ('BOU', 'BGH') THEN NULL
        WHEN facility_code = 'KH' THEN obr_1_4_2_1_1
        ELSE NULL
    END AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,CASE
        WHEN facility_code IN ('BOU', 'BGH') THEN obr_1_27_4_1_1
        WHEN facility_code = 'KH' THEN obr_1_7_1_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: lcmc
-- Facilities: 5
-- Index: hl7-louisianachildrensmedicalcenter-yearly-2025
-- ============================================================
INSERT INTO lcmc_parsed (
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
            WHEN msh_1_4_1_1_1 = 'EJ'
                THEN 'EJMC'

            WHEN msh_1_4_1_1_1 = 'UMC'
                THEN 'UMCNO'

            WHEN msh_1_4_1_1_1 = 'TI'
                AND pv1_1_3_1_1_1 IN ('TIRADPIMAM', 'TIRADPIMRI', 'TITPIC', 'TITPICXR', 'TITPICCT')
                THEN 'TPIC'

            WHEN msh_1_4_1_1_1 = 'TI'
                AND pv1_1_3_1_1_1 = 'TITICBRECLN'
                THEN 'TBCC'

            WHEN msh_1_4_1_1_1 = 'TI'
                AND pv1_1_3_1_1_1 NOT IN ('TIRADPIMAM', 'TIRADPIMRI', 'TITPIC', 'TITPICXR', 'TITPICCT', 'TITICBRECLN')
                THEN 'TINF'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM lcmc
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

-- ============================================================
-- Site: lifepoint
-- Facilities: 68
-- Index: westernplainsmedicalcomplex
-- Index: hl7-lpnt-clintonmemorial-yearly-2025
-- Index: hl7-lpnt-parisrcch-yearly-2025
-- Index: hl7-lpnt-springviewhospital-yearly-2025
-- Index: hl7-lpnt-strhswinchester-yearly-2025
-- Index: hl7-lpnt-conemaugh-yearly-2025
-- Index: hl7-lpnt-mariaparhammc-yearly-2025
-- Index: hl7-lpnt-flemingcounty-yearly-2025
-- Index: hl7-lpnt-losalamosmc-yearly-2025
-- Index: hl7-lpnt-livingstonregionalhighpointhealth-yearly-2025
-- Index: hl7-lpnt-andalusiaregionalhospital-yearly-2025
-- Index: coloradoplainsmc
-- Index: hl7-lpnt-stfrancishospital-yearly-2025
-- Index: hl7-lpnt-carolinapines-yearly-2025
-- Index: hl7-lpnt-trousdatemc-yearly-2025
-- Index: hl7-lpnt-palestineregionalmc-yearly-2025
-- Index: hl7-lpnt-wythecountycommunity-yearly-2025
-- Index: hl7-lpnt-nationalpark-yearly-2025
-- Index: hl7-lpnt-saline-yearly-2025
-- Index: hl7-lpnt-centralcarolina-yearly-2025
-- Index: hl7-lpnt-sagewesthealthcare-yearly-2025
-- Index: hl7-lpnt-communitymc-yearly-2025
-- Index: hl7-lpnt-memorialmclascruces-yearly-2025
-- Index: hl7-lpnt-lourdes-yearly-2025
-- Index: hl7-lpnt-trioshealth-yearly-2025
-- Index: hl7-lpnt-sumnerregionalmc-yearly-2025
-- Index: hl7-lpnt-wilsonmc-yearly-2025
-- Index: hl7-lpnt-personmemorialhospital-yearly-2025morialhospital
-- Index: hl7-lpnt-ennisregionalmc-yearly-2025
-- Index: hl7-lpnt-fauquierhealth-yearly-2025
-- Index: hl7-lpnt-castleviewhospital-yearly-2025
-- Index: hl7-lpnt-uphealthportagehealth-yearly-2025
-- Index: hl7-lpnt-uphealthbellmemorial-yearly-2025
-- Index: hl7-lpnt-sovahhealthmartinsville-yearly-2025
-- Index: hl7-lpnt-meadowviewregionalmc-yearly-2025
-- Index: hl7-lpnt-uphealthmarquettehealth-yearly-2025
-- Index: hl7-lpnt-riverviewregionalmc-yearly-2025
-- Index: hl7-lpnt-ashleyregionalmc-yearly-2025
-- Index: hl7-lpnt-namcandshoalsrcch-yearly-2025
-- Index: clarkmemorialhospital
-- Index: hl7-lpnt-fryeregional-yearly-2025
-- Index: hl7-lpnt-bourboncommunityhospital-yearly-2025
-- Index: hl7-lpnt-clinchvalleymc-yearly-2025
-- Index: hl7-lpnt-lakecumberlandrh-yearly-2025
-- Index: hl7-lpnt-loganregionalmc-yearly-2025
-- Index: loganmemorialhospital
-- Index: hl7-lpnt-clarkregionalmc-yearly-2025
-- Index: hl7-lpnt-bolivarmc-yearly-2025
-- Index: hl7-lpnt-twincountyregionalhealthcare-yearly-2025
-- Index: hl7-lpnt-harrisregional-yearly-2025
-- Index: hl7-lpnt-valleyviewmc-yearly-2025
-- Index: hl7-lpnt-georgetowncommunity-yearly-2025
-- Index: hl7-lpnt-swaincommunityhospital-yearly-2025
-- Index: hl7-lpnt-lakehvasuregionalmc-yearly-2025
-- Index: hl7-lpnt-starrregionalmc-yearly-2025
-- Index: scottmemorialhospital
-- Index: hl7-lpnt-strhspulaski-yearly-2025
-- Index: hl7-lpnt-sovahhealthdanvillemc-yearly-2025
-- Index: hl7-lpnt-vaughanregionalmc-yearly-2025
-- Index: hl7-lpnt-jacksonpurchasemc-yearly-2025
-- Index: hl7-lpnt-bluegrasscommunityhospital-yearly-2025
-- Index: hl7-lpnt-northeasternnevadaregioanlhospital-yearly-2025
-- Index: hl7-lpnt-parkviewregionalhospital-yearly-2025
-- Index: hl7-lpnt-ottumwarcch-yearly-2025
-- Index: hl7-lpnt-stjoseph-yearly-2025
-- Index: hl7-lpnt-southwesternmc-yearly-2025
-- Index: hl7-lpnt-rutherfordregionalhealthsystem-yearly-2025
-- Index: hl7-lpnt-canyonvistarcch-yearly-2025
-- Index: hl7-lpnt-watertownregional-yearly-2025
-- Index: hl7-lpnt-raleighgeneralhospital-yearly-2025
-- Index: hl7-lpnt-haywoodregional-yearly-2025
-- Index: hl7-lpnt-williamettevalley-yearly-2025
-- Index: hl7-lpnt-stmary-yearly-2025
-- ============================================================
INSERT INTO lifepoint_parsed (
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
            WHEN index_name = 'lpnt-clintonmemorial'
                AND pv1_1_3_4_1_1 IN ('CLARK MEMORIAL SELLERSBURG', 'HUNTER STATION')
                THEN 'hunterstation'

            WHEN index_name = 'lpnt-conemaugh'
                AND msh_1_3_1_1_1 = '16912'
                THEN 'miners'

            WHEN index_name = 'lpnt-conemaugh'
                AND msh_1_3_1_1_1 = '16911'
                THEN 'meyersdale'

            WHEN index_name = 'lpnt-conemaugh'
                AND msh_1_3_1_1_1 = '16555'
                THEN 'nason'

            WHEN index_name = 'lpnt-conemaugh'
                AND msh_1_3_1_1_1 = '16910'
                THEN 'memorial'

            WHEN index_name = 'lpnt-namcandshoalsrcch'
                AND msh_1_4_1_1_1 = 'ECM'
                THEN 'northalabamamedicalcenter'

            WHEN index_name = 'clarkmemorialhospital'
                AND pv1_1_3_4_1_1 IN ('CLARK MEMORIAL HOSPITAL', 'CLARK MEMORIAL HEALTH', 'CMH')
                THEN 'clarkmemorial'

            WHEN index_name = 'lpnt-starrregionalmc'
                AND msh_1_4_1_1_1 = 'ETOWAH'
                THEN 'etowah'

            WHEN index_name = 'lpnt-starrregionalmc'
                AND msh_1_4_1_1_1 = 'ATHENS'
                THEN 'athens'

            WHEN index_name = 'lpnt-namcandshoalsrcch'
                AND msh_1_4_1_1_1 = 'SHO'
                THEN 'shoalashospital'

            WHEN index_name = 'lpnt-clintonmemorial'
                AND pv1_1_3_1_1_1 = 'SPC'
                THEN 'sportscenter'

            WHEN index_name = 'westernplainsmedicalcomplex'
                THEN 'westernplains'

            WHEN index_name = 'lpnt-parisrcch'
                THEN 'parisregional'

            WHEN index_name = 'lpnt-springviewhospital'
                THEN 'springview'

            WHEN index_name = 'lpnt-strhswinchester'
                THEN 'winchester'

            WHEN index_name = 'lpnt-mariaparhammc'
                THEN 'mariaparham'

            WHEN index_name = 'lpnt-flemingcounty'
                THEN 'flemingcounty'

            WHEN index_name = 'lpnt-losalamosmc'
                THEN 'losalamos'

            WHEN index_name = 'lpnt-livingstonregionalhighpointhealth'
                THEN 'livingstonregional'

            WHEN index_name = 'lpnt-andalusiaregionalhospital'
                THEN 'andalusia'

            WHEN index_name = 'coloradoplainsmc'
                THEN 'coloradoplains'

            WHEN index_name = 'lpnt-stfrancishospital'
                THEN 'stfrancis'

            WHEN index_name = 'lpnt-carolinapines'
                THEN 'carolinapines'

            WHEN index_name = 'lpnt-trousdatemc'
                THEN 'trousdale'

            WHEN index_name = 'lpnt-palestineregionalmc'
                THEN 'palestineregional'

            WHEN index_name = 'lpnt-wythecountycommunity'
                THEN 'wythecounty'

            WHEN index_name = 'lpnt-nationalpark'
                THEN 'nationalpark'

            WHEN index_name = 'lpnt-saline'
                THEN 'salinememorialhospital'

            WHEN index_name = 'lpnt-centralcarolina'
                THEN 'centralcarolina'

            WHEN index_name = 'lpnt-sagewesthealthcare'
                THEN 'sagewest'

            WHEN index_name = 'lpnt-communitymc'
                THEN 'community'

            WHEN index_name = 'lpnt-memorialmclascruces'
                THEN 'lascruces'

            WHEN index_name = 'lpnt-lourdes'
                THEN 'lourdes'

            WHEN index_name = 'lpnt-trioshealth'
                THEN 'trios'

            WHEN index_name = 'lpnt-sumnerregionalmc'
                THEN 'sumnerregional'

            WHEN index_name = 'lpnt-wilsonmc'
                THEN 'wilsonmc'

            WHEN index_name = 'lpnt-personmemorialhospital'
                THEN 'personmemorial'

            WHEN index_name = 'lpnt-ennisregionalmc'
                THEN 'ennisregional'

            WHEN index_name = 'lpnt-fauquierhealth'
                THEN 'fauquier'

            WHEN index_name = 'lpnt-castleviewhospital'
                THEN 'castleview'

            WHEN index_name = 'lpnt-uphealthportagehealth'
                THEN 'portage'

            WHEN index_name = 'lpnt-uphealthbellmemorial'
                THEN 'bellmemorial'

            WHEN index_name = 'lpnt-sovahhealthmartinsville'
                THEN 'sovahhealth'

            WHEN index_name = 'lpnt-meadowviewregionalmc'
                THEN 'meadowview'

            WHEN index_name = 'lpnt-uphealthmarquettehealth'
                THEN 'marquettememorial'

            WHEN index_name = 'lpnt-riverviewregionalmc'
                THEN 'riverview'

            WHEN index_name = 'lpnt-strhswinchester'
                THEN 'lawrenceburg'

            WHEN index_name = 'lpnt-ashleyregionalmc'
                THEN 'ashley'

            WHEN index_name = 'lpnt-fryeregional'
                THEN 'fryeregional'

            WHEN index_name = 'lpnt-bourboncommunityhospital'
                THEN 'bourbon'

            WHEN index_name = 'lpnt-clinchvalleymc'
                THEN 'clinchvalley'

            WHEN index_name = 'lpnt-lakecumberlandrh'
                THEN 'lakecumberland'

            WHEN index_name = 'lpnt-loganregionalmc'
                THEN 'loganregional'

            WHEN index_name = 'loganmemorialhospital'
                THEN 'loganmemorial'

            WHEN index_name = 'lpnt-clarkregionalmc'
                THEN 'clarkregional'

            WHEN index_name = 'lpnt-bolivarmc'
                THEN 'bolivarmc'

            WHEN index_name = 'lpnt-twincountyregionalhealthcare'
                THEN 'twincounty'

            WHEN index_name = 'lpnt-harrisregional'
                THEN 'harrisregional'

            WHEN index_name = 'lpnt-valleyviewmc'
                THEN 'valleyview'

            WHEN index_name = 'lpnt-georgetowncommunity'
                THEN 'georgetown'

            WHEN index_name = 'lpnt-swaincommunityhospital'
                THEN 'swaincommunity'

            WHEN index_name = 'lpnt-lakehvasuregionalmc'
                THEN 'lakehavasuregional'

            WHEN index_name = 'scottmemorialhospital'
                THEN 'scottmemorial'

            WHEN index_name = 'lpnt-strhspulaski'
                THEN 'pulaski'

            WHEN index_name = 'lpnt-sovahhealthdanvillemc'
                THEN 'sovahhealthdanville'

            WHEN index_name = 'lpnt-vaughanregionalmc'
                THEN 'vaughnregional'

            WHEN index_name = 'lpnt-jacksonpurchasemc'
                THEN 'jacksonpurchase'

            WHEN index_name = 'lpnt-bluegrasscommunityhospital'
                THEN 'bluegrass'

            WHEN index_name = 'lpnt-northeasternnevadaregioanlhospital'
                THEN 'northeastnevada'

            WHEN index_name = 'lpnt-parkviewregionalhospital'
                THEN 'parkview'

            WHEN index_name = 'lpnt-ottumwarcch'
                THEN 'ottumwaregionalmedicalhealthcenter'

            WHEN index_name = 'lpnt-stjoseph'
                THEN 'stjoseph'

            WHEN index_name = 'lpnt-southwesternmc'
                THEN 'southwestern'

            WHEN index_name = 'lpnt-rutherfordregionalhealthsystem'
                THEN 'rutherford'

            WHEN index_name = 'lpnt-canyonvistarcch'
                THEN 'canyonvistamedicalcenter'

            WHEN index_name = 'lpnt-watertownregional'
                THEN 'watertown'

            WHEN index_name = 'lpnt-raleighgeneralhospital'
                THEN 'raleigh'

            WHEN index_name = 'lpnt-haywoodregional'
                THEN 'haywood'

            WHEN index_name = 'lpnt-williamettevalley'
                THEN 'williamette'

            WHEN index_name = 'lpnt-stmary'
                THEN 'saintmary'

            WHEN index_name = 'lpnt-clintonmemorial'
                AND COALESCE(pv1_1_3_1_1_1, '') != 'SPC'
                THEN 'clintonmemorial'

            ELSE NULL 
        END AS facility_code
        ,obr_1_20_1_1_1
        ,obr_1_24_1_1_1
        ,obr_1_27_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,obr_1_7_1_1_1
        ,orc_1_2_1_1_1
        ,orc_1_3_1_1_1
        ,orc_1_4_1_1_1
        ,orc_1_4_2_1_1
        ,orc_1_9_1_1_1
        ,pid_1_2_1_1_1
        ,pid_1_3_1_1_1
        ,pid_1_3_1_2_1
    FROM lifepoint.hl7_messages
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('westernplains', 'springview', 'flemingcounty', 'losalamos', 'livingstonregional', 'andalusia', 'coloradoplains', 'stfrancis', 'palestineregional', 'wythecounty', 'nationalpark', 'salinememorialhospital', 'centralcarolina', 'sagewest', 'community', 'lascruces', 'clintonmemorial', 'trios', 'wilsonmc', 'ennisregional', 'castleview', 'portage', 'sovahhealth', 'meadowview', 'marquettememorial', 'lawrenceburg', 'ashley', 'fryeregional', 'clinchvalley', 'lakecumberland', 'loganregional', 'loganmemorial', 'bolivarmc', 'twincounty', 'harrisregional', 'valleyview', 'georgetown', 'swaincommunity', 'lakehavasuregional', 'etowah', 'athens', 'vaughnregional', 'jacksonpurchase', 'bluegrass', 'northeastnevada', 'parkview', 'stjoseph', 'canyonvistamedicalcenter', 'raleigh', 'haywood', 'sportscenter') THEN obr_1_4_1_1_1
        WHEN facility_code IN ('parisregional', 'fauquier') THEN orc_1_4_1_1_1
        WHEN facility_code IN ('carolinapines', 'trousdale', 'lourdes', 'sumnerregional', 'personmemorial', 'bellmemorial', 'riverview', 'northalabamamedicalcenter', 'scottmemorial', 'shoalashospital', 'ottumwaregionalmedicalhealthcenter', 'southwestern', 'rutherford', 'williamette', 'saintmary') THEN obr_1_4_2_1_1
        ELSE NULL
    END AS procedure_code
    ,CASE
        WHEN facility_code IN ('westernplains', 'springview', 'flemingcounty', 'losalamos', 'livingstonregional', 'andalusia', 'coloradoplains', 'stfrancis', 'palestineregional', 'wythecounty', 'nationalpark', 'salinememorialhospital', 'centralcarolina', 'sagewest', 'community', 'lascruces', 'clintonmemorial', 'trios', 'wilsonmc', 'ennisregional', 'castleview', 'portage', 'sovahhealth', 'meadowview', 'marquettememorial', 'lawrenceburg', 'ashley', 'fryeregional', 'clinchvalley', 'lakecumberland', 'loganregional', 'loganmemorial', 'bolivarmc', 'twincounty', 'harrisregional', 'valleyview', 'georgetown', 'swaincommunity', 'lakehavasuregional', 'etowah', 'athens', 'vaughnregional', 'jacksonpurchase', 'bluegrass', 'northeastnevada', 'parkview', 'stjoseph', 'canyonvistamedicalcenter', 'raleigh', 'haywood', 'sportscenter') THEN obr_1_4_2_1_1
        WHEN facility_code IN ('parisregional', 'fauquier') THEN orc_1_4_2_1_1
        WHEN facility_code IN ('carolinapines', 'trousdale', 'lourdes', 'sumnerregional', 'personmemorial', 'bellmemorial', 'riverview', 'scottmemorial', 'ottumwaregionalmedicalhealthcenter', 'southwestern', 'rutherford', 'williamette', 'saintmary') THEN obr_1_4_3_1_1
        WHEN facility_code IN ('northalabamamedicalcenter', 'shoalashospital') THEN NULL
        ELSE NULL
    END AS procedure_name
    ,CASE
        WHEN facility_code IN ('westernplains', 'springview', 'flemingcounty', 'losalamos', 'livingstonregional', 'andalusia', 'coloradoplains', 'palestineregional', 'wythecounty', 'nationalpark', 'sagewest', 'lascruces', 'clintonmemorial', 'ennisregional', 'castleview', 'portage', 'sovahhealth', 'meadowview', 'lawrenceburg', 'ashley', 'clinchvalley', 'lakecumberland', 'loganregional', 'loganmemorial', 'bolivarmc', 'valleyview', 'georgetown', 'lakehavasuregional', 'etowah', 'athens', 'vaughnregional', 'jacksonpurchase', 'bluegrass', 'northeastnevada', 'parkview', 'raleigh', 'sportscenter') THEN obr_1_4_3_1_1
        WHEN facility_code IN ('parisregional', 'carolinapines', 'trousdale', 'lourdes', 'sumnerregional', 'personmemorial', 'fauquier', 'bellmemorial', 'riverview', 'northalabamamedicalcenter', 'scottmemorial', 'shoalashospital', 'ottumwaregionalmedicalhealthcenter', 'southwestern', 'rutherford', 'williamette', 'saintmary') THEN obr_1_4_1_1_1
        WHEN facility_code IN ('stfrancis', 'centralcarolina', 'community', 'trios', 'wilsonmc', 'marquettememorial', 'fryeregional', 'twincounty', 'harrisregional', 'swaincommunity', 'stjoseph', 'canyonvistamedicalcenter', 'haywood') THEN obr_1_24_1_1_1
        WHEN facility_code = 'salinememorialhospital' THEN NULL
        ELSE NULL
    END AS department_code
    ,CASE
        WHEN facility_code IN ('westernplains', 'springview', 'flemingcounty', 'losalamos', 'livingstonregional', 'andalusia', 'coloradoplains', 'stfrancis', 'carolinapines', 'trousdale', 'palestineregional', 'wythecounty', 'nationalpark', 'salinememorialhospital', 'centralcarolina', 'sagewest', 'community', 'lascruces', 'clintonmemorial', 'lourdes', 'trios', 'wilsonmc', 'personmemorial', 'ennisregional', 'castleview', 'portage', 'bellmemorial', 'sovahhealth', 'meadowview', 'marquettememorial', 'riverview', 'lawrenceburg', 'ashley', 'northalabamamedicalcenter', 'fryeregional', 'clinchvalley', 'lakecumberland', 'loganregional', 'loganmemorial', 'bolivarmc', 'harrisregional', 'valleyview', 'georgetown', 'swaincommunity', 'lakehavasuregional', 'etowah', 'athens', 'scottmemorial', 'shoalashospital', 'vaughnregional', 'jacksonpurchase', 'bluegrass', 'northeastnevada', 'parkview', 'ottumwaregionalmedicalhealthcenter', 'southwestern', 'rutherford', 'canyonvistamedicalcenter', 'raleigh', 'sportscenter', 'williamette', 'saintmary') THEN pid_1_3_1_1_1
        WHEN facility_code IN ('parisregional', 'sumnerregional', 'fauquier', 'haywood') THEN NULL
        WHEN facility_code = 'twincounty' THEN pid_1_2_1_1_1
        WHEN facility_code = 'stjoseph' THEN pid_1_3_1_2_1
        ELSE NULL
    END AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,CASE
        WHEN facility_code IN ('westernplains', 'springview', 'carolinapines', 'wythecounty', 'nationalpark', 'community', 'lascruces', 'clintonmemorial', 'lourdes', 'trios', 'sumnerregional', 'personmemorial', 'fauquier', 'bellmemorial', 'sovahhealth', 'meadowview', 'northalabamamedicalcenter', 'clinchvalley', 'lakecumberland', 'loganregional', 'twincounty', 'harrisregional', 'swaincommunity', 'scottmemorial', 'shoalashospital', 'vaughnregional', 'jacksonpurchase', 'stjoseph', 'southwestern', 'canyonvistamedicalcenter', 'raleigh', 'haywood', 'sportscenter', 'williamette', 'saintmary') THEN obr_1_2_1_1_1
        WHEN facility_code = 'parisregional' THEN orc_1_3_1_1_1
        WHEN facility_code IN ('flemingcounty', 'losalamos', 'livingstonregional', 'andalusia', 'coloradoplains', 'palestineregional', 'sagewest', 'ennisregional', 'castleview', 'lawrenceburg', 'ashley', 'loganmemorial', 'bolivarmc', 'valleyview', 'georgetown', 'lakehavasuregional', 'etowah', 'athens', 'bluegrass', 'northeastnevada', 'parkview') THEN obr_1_20_1_1_1
        WHEN facility_code IN ('stfrancis', 'trousdale', 'salinememorialhospital', 'centralcarolina', 'portage', 'marquettememorial', 'riverview', 'fryeregional', 'ottumwaregionalmedicalhealthcenter', 'rutherford') THEN obr_1_3_1_1_1
        WHEN facility_code = 'wilsonmc' THEN orc_1_2_1_1_1
        ELSE NULL
    END AS exam_id
    ,CASE
        WHEN facility_code IN ('westernplains', 'springview', 'losalamos', 'stfrancis', 'trousdale', 'palestineregional', 'wythecounty', 'nationalpark', 'salinememorialhospital', 'centralcarolina', 'community', 'lascruces', 'clintonmemorial', 'lourdes', 'personmemorial', 'ennisregional', 'fauquier', 'portage', 'bellmemorial', 'sovahhealth', 'meadowview', 'riverview', 'northalabamamedicalcenter', 'fryeregional', 'loganregional', 'loganmemorial', 'valleyview', 'georgetown', 'shoalashospital', 'vaughnregional', 'jacksonpurchase', 'ottumwaregionalmedicalhealthcenter', 'canyonvistamedicalcenter', 'raleigh', 'sportscenter') THEN obr_1_7_1_1_1
        WHEN facility_code IN ('parisregional', 'sumnerregional', 'wilsonmc', 'clinchvalley', 'lakecumberland') THEN obr_1_6_1_1_1
        WHEN facility_code = 'flemingcounty' THEN orc_1_9_1_1_1
        WHEN facility_code IN ('livingstonregional', 'andalusia', 'coloradoplains', 'sagewest', 'castleview', 'lawrenceburg', 'ashley', 'bolivarmc', 'lakehavasuregional', 'etowah', 'athens', 'bluegrass', 'northeastnevada', 'parkview') THEN obr_1_27_1_1_1
        WHEN facility_code IN ('carolinapines', 'trios', 'marquettememorial', 'twincounty', 'harrisregional', 'swaincommunity', 'scottmemorial', 'stjoseph', 'southwestern', 'rutherford', 'haywood', 'williamette', 'saintmary') THEN obr_1_27_4_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: limamemorial
-- Facilities: 4
-- Index: hl7-limamemorial-yearly-2025
-- ============================================================
INSERT INTO lmhs_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'LIM'
                THEN 'LIM'

            WHEN pv1_1_3_4_1_1 = 'WHC'
                THEN 'WHC'

            WHEN pv1_1_3_4_1_1 = 'WPK'
                THEN 'WPK'

            WHEN pv1_1_3_4_1_1 = 'MP'
                THEN 'MP'

            ELSE NULL 
        END AS facility_code
        ,obr_1_21_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,pid_1_3_1_1_1
    FROM lmhs
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_2_1_1 AS procedure_code
    ,obr_1_4_3_1_1 AS procedure_name
    ,obr_1_21_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: logan (KRHC)
-- Facilities: 7
-- ============================================================
INSERT INTO krhc_parsed (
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
            WHEN msh_1_6_1_1_1 IN ('CFC', 'HCNW', 'URO', 'SLCH', 'BCH', 'BSFM', 'NOSM', 'FHC', 'WDC', 'NWFM', 'NSC', 'FVOC', 'KAL', 'PHC', 'MPC', 'WSMC', 'EVC')
                THEN 'HCNW'

            WHEN msh_1_6_1_1_1 IN ('NVH', 'EPC', 'GMA')
                THEN 'NVH'

            WHEN msh_1_6_1_1_1 = 'SJLH'
                THEN 'SJLH'

            WHEN msh_1_6_1_1_1 = 'PMC'
                THEN 'PMC'

            WHEN msh_1_6_1_1_1 IN ('BHC', 'MRC', 'LMC', 'TMC', 'PCH', 'MMC')
                THEN 'MMC'

            WHEN msh_1_6_1_1_1 IN ('HSC', 'CFVH', 'FFM')
                THEN 'CFVH'

            WHEN msh_1_6_1_1_1 = 'NRMC'
                THEN 'NRMC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
    FROM krhc
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,CASE
        WHEN facility_code IN ('HCNW', 'NVH', 'SJLH', 'CFVH', 'NRMC') THEN obr_1_4_3_1_1
        WHEN facility_code IN ('PMC', 'MMC') THEN NULL
        ELSE NULL
    END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,CASE
        WHEN facility_code IN ('HCNW', 'NVH', 'SJLH', 'CFVH', 'NRMC') THEN obr_1_6_1_1_1
        WHEN facility_code IN ('PMC', 'MMC') THEN obr_1_27_4_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: majorhealth (mhp)
-- Facilities: 1
-- Index: hl7-majorhealth-yearly-2025
-- ============================================================
INSERT INTO mhp_parsed (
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
            WHEN msh_1_4_1_1_1 = 'MAJ'
                THEN 'MAJHP'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,pid_1_3_1_1_1
    FROM mhp
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,CONCAT(obr_1_4_1_1_1, '-', obr_1_4_2_1_1) AS procedure_code
    ,obr_1_4_3_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: mdanderson
-- Facilities: 4
-- Index: hl7-mdanderson-yearly-2025
-- ============================================================
INSERT INTO mdanderson_parsed (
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
            WHEN pv1_1_3_4_1_1 IN ('CABI', 'ROC', 'DUNC', 'DIB', 'MAIN', 'MAYS', 'PTC')
                THEN 'main'

            WHEN pv1_1_3_4_1_1 IN ('REGWH', 'DIWH')
                THEN 'westhouston'

            WHEN pv1_1_3_4_1_1 = 'REGLC'
                THEN 'leaguecity'

            WHEN pv1_1_3_4_1_1 = 'REGWL'
                THEN 'woodland'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,pid_1_3_1_1_1
    FROM mdanderson
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_1_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: memorialohio (memorial1)
-- Facilities: 4
-- Index: hl7-memorialhospital-yearly-2025
-- ============================================================
INSERT INTO memorial1_parsed (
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
            WHEN pv1_1_3_1_1_1 IN ('07CT', '07DR', '07FL', '07NM', '07FO', '07MR', '07MY', '07PS', '07RA', '07US', '07ED', '07EE', '07EH', '07PA', '07IL', '07OC', '07RT', '07PE', 'LUHLWI', '07OM', '07EF', '07NS', '07IA', '07OB', '07LIPC', '07POC', '07PL', '07FR', '07RG', '07MA', '07IF', '07CS', 'RHCCTS', 'REM', 'EICU')
                THEN 'MEMHOSP'

            WHEN pv1_1_3_1_1_1 IN ('07CC', '07DC', '07DUCC', '07MC', '07MG', '07RO', '07UC', '07BD', '07FG')
                THEN 'MEMCG'

            WHEN pv1_1_3_1_1_1 = '07DD'
                THEN 'MEMDMC'

            WHEN pv1_1_3_1_1_1 IN ('07DORU', '07DU', '07DUCU', '07MB', '07UG', '07FMU', '07UU')
                THEN 'MEMURB'

            ELSE NULL 
        END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM memorial1
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: mercybaltimore
-- Facilities: 4
-- Index: hl7-mercybaltimore-yearly-2025
-- ============================================================
INSERT INTO mercy_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'MMC'
                THEN 'MMC'

            WHEN pv1_1_3_4_1_1 = 'OPP'
                THEN 'OPP'

            WHEN pv1_1_3_4_1_1 = 'LPP'
                THEN 'LPP'

            WHEN pv1_1_3_4_1_1 = 'GPP'
                THEN 'GPP'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM mercy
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
        WHEN facility_code = 'MMC' THEN obr_1_2_1_1_1
        WHEN facility_code IN ('OPP', 'LPP', 'GPP') THEN obr_1_3_1_1_1
        ELSE NULL
    END AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: metro
-- Facilities: 1
-- Index: hl7-metro-yearly-2025
-- ============================================================
INSERT INTO metro_parsed (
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
            -- metro: no match criteria (all wildcard)
            WHEN TRUE THEN 'metro'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM metro
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: musc
-- Facilities: 15
-- Index: hl7-musc-yearly-2025
-- ============================================================
INSERT INTO musc_parsed (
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
            WHEN obr_1_19_1_1_1 IN ('02CHCT', 'CMCT')
                THEN 'CMCT'

            WHEN obr_1_19_1_1_1 IN ('A1EL', 'ARCT', '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD', '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI', 'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR', '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR', 'RADTEST1')
                THEN 'downtown'

            WHEN obr_1_19_1_1_1 IN ('03FLCT', 'FMCT')
                THEN 'FMCT'

            WHEN obr_1_19_1_1_1 IN ('04LNCT', '04LNPET', 'LMCT')
                THEN 'LMCT'

            WHEN obr_1_19_1_1_1 IN ('05MNCT', 'MMCT')
                THEN 'MMCT'

            WHEN obr_1_19_1_1_1 IN ('HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG', 'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT', '01CHSHECT')
                THEN 'mountpleasant'

            WHEN obr_1_19_1_1_1 IN ('NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV', '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD', 'MRIN', '01CHSHNMR')
                THEN 'northcharleston'

            WHEN obr_1_19_1_1_1 IN ('06BRCT', 'RADLAKE')
                THEN 'RADLAKE'

            WHEN obr_1_19_1_1_1 IN ('04LNIMGCR', '04LNIMGCT', 'RCTC')
                THEN 'RCTC'

            WHEN obr_1_19_1_1_1 IN ('CTHW', '01CHSHWCT')
                THEN 'westashley'

            WHEN msh_1_4_2_1_1 = 'CDT'
                AND obr_1_19_1_1_1 NOT IN ('02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT', 'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT', '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD', '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI', 'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR', '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR', 'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG', 'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT', '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV', '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD', 'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT')
                THEN 'CDT'

            WHEN msh_1_4_2_1_1 = 'CNE'
                AND obr_1_19_1_1_1 NOT IN ('02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT', 'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT', '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD', '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI', 'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR', '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR', 'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG', 'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT', '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV', '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD', 'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT')
                THEN 'CNE'

            WHEN msh_1_4_2_1_1 = 'KER'
                AND obr_1_19_1_1_1 NOT IN ('02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT', 'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT', '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD', '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI', 'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR', '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR', 'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG', 'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT', '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV', '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD', 'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT')
                THEN 'KER'

            WHEN pv1_1_3_4_1_1 = 'MBEI'
                AND obr_1_19_1_1_1 NOT IN ('02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT', 'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT', '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD', '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI', 'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR', '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR', 'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG', 'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT', '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV', '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD', 'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT')
                AND COALESCE(msh_1_4_2_1_1, '') != 'KER'
                THEN 'BARN'

            WHEN pv1_1_3_4_1_1 = 'MOBH'
                AND obr_1_19_1_1_1 NOT IN ('02CHCT', 'CMCT', '03FLCT', 'FMCT', '04LNCT', '04LNPET', 'LMCT', '05MNCT', 'MMCT', '06BRCT', 'RADLAKE', '04LNIMGCR', '04LNIMGCT', 'RCTC', 'A1EL', 'ARCT', '01CHSARTCT', 'ARMR', '01CHSARTMR', 'ARUS', '01CHSARTUS', 'ARNU', '01CHSARTNM', 'ARAD', '01CHSARTCR', 'A3IR', '01CHSARTXAVIR', 'AHVE', 'R7R', '01CHSRTCR', 'KN715', 'RRDI', 'RRCT', '01CHSRTCT', 'RRMR', '01CHSRTMR', 'MRPI', 'MRCT', '01CHSMHCT', 'MRMR', '01CHSMHMR', 'MRUS', '01CHSMHUS', 'MRNU', '01CHSMHNM', 'MRPE', 'RSCH', 'U3PR', 'RADTEST1', 'HIRV', '01CHSHEXAVIR', 'HENM', '01CHSHENM', 'HECHO', 'HEM', '01CHSHEMG', 'HEMRI', '01CHSHEMR', 'HEUS', '01CHSHEUS', 'HEX', '01CHSHECR', 'HEBD', 'HECT', '01CHSHECT', 'NCS', '01CHSHNCT', 'NCSE', 'NCSM', '01CHSHNMG', 'NCSNS', 'NCSUV', '01CHSHNUS', 'NRA', '01CHSHNXAVIR', 'NCSX', '01CHSHNNM', 'IRCN', 'DEXN', '01CHSHNBD', 'MRIN', '01CHSHNMR', 'CTHW', '01CHSHWCT')
                AND COALESCE(msh_1_4_2_1_1, '') != 'KER'
                THEN 'ORBG'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM musc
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

-- ============================================================
-- Site: nuvance
-- Facilities: 8
-- Index: hl7-nuvancehealth-east-yearly-2025
-- Index: hl7-nuvancehealth-west-yearly-2025
-- ============================================================
INSERT INTO nuvance_parsed (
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
            WHEN index_name = 'nuvancehealth-east'
                AND msh_1_4_1_1_1 = 'DH'
                THEN 'DH'

            WHEN index_name = 'nuvancehealth-east'
                AND msh_1_4_1_1_1 = 'NH'
                THEN 'NH'

            WHEN index_name = 'nuvancehealth-east'
                AND msh_1_4_1_1_1 = 'WCHNA'
                THEN 'WCHNA'

            WHEN index_name = 'nuvancehealth-west'
                AND msh_1_4_1_1_1 = 'VBMC'
                THEN 'VBMC'

            WHEN index_name = 'nuvancehealth-west'
                AND msh_1_4_1_1_1 = 'NDH'
                THEN 'NDH'

            WHEN index_name = 'nuvancehealth-west'
                AND msh_1_4_1_1_1 = 'PHC'
                THEN 'PHC'

            WHEN index_name = 'nuvancehealth-west'
                AND msh_1_4_1_1_1 = 'SH'
                THEN 'SH'

            WHEN index_name = 'nuvancehealth-east'
                AND msh_1_4_1_1_1 = 'NMH'
                THEN 'NMH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM nuvance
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

-- ============================================================
-- Site: owensboro
-- Facilities: 6
-- Index: hl7-owensboro-yearly-2025
-- ============================================================
INSERT INTO owensboro_parsed (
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
            WHEN msh_1_4_1_1_1 = 'OHRH'
                THEN 'OHRH'

            WHEN msh_1_4_1_1_1 = 'OHMHP'
                THEN 'OHMHP'

            WHEN msh_1_4_1_1_1 = 'OHMCH'
                THEN 'OHMCH'

            WHEN msh_1_4_1_1_1 = 'OHHHP'
                THEN 'OHHHP'

            WHEN msh_1_4_1_1_1 = 'OHMUHP'
                THEN 'OHMUHP'

            WHEN msh_1_4_1_1_1 IN ('OHTLSB', 'OHTL')
                THEN 'OHTL'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM owensboro
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: phhealth
-- Facilities: 1
-- Index: hl7-phhealth-yearly-2025
-- ============================================================
INSERT INTO phhealth_parsed (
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
            -- dubois: no match criteria (all wildcard)
            WHEN TRUE THEN 'dubois'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM phhealth
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: riaco (not used)
-- Facilities: 7
-- ============================================================
INSERT INTO riaco_parsed (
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
            WHEN pv1_1_3_1_1_1 = 'Aurora'
                THEN 'aurora'

            WHEN pv1_1_3_1_1_1 = 'Centrum'
                THEN 'centrum'

            WHEN pv1_1_3_1_1_1 = 'Golden Lakewood'
                THEN 'goldenlakewood'

            WHEN pv1_1_3_1_1_1 = 'Littleton'
                THEN 'littleton'

            WHEN pv1_1_3_1_1_1 = 'Lone Tree'
                THEN 'lonetree'

            WHEN pv1_1_3_1_1_1 = 'Parker'
                THEN 'isjparker'

            WHEN pv1_1_3_1_1_1 = 'Southwest'
                THEN 'southwesthealthpark'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_4_1_1
        ,obr_1_4_5_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM riaco
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_4_1_1 AS procedure_code
    ,obr_1_4_5_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: riverviewhealth (RVH)
-- Facilities: 5
-- Index: hl7-riverview-yearly-2025
-- ============================================================
INSERT INTO rvh_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'RVHH'
                THEN 'RVHH'

            WHEN pv1_1_3_4_1_1 = 'RVHW'
                THEN 'RVHW'

            WHEN pv1_1_3_4_1_1 = 'RVHF'
                THEN 'RVHF'

            WHEN pv1_1_3_4_1_1 = 'RVHC'
                THEN 'RVHC'

            WHEN pv1_1_3_4_1_1 = 'RVHZ'
                THEN 'RVHZ'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM rvh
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

-- ============================================================
-- Site: roswell
-- Facilities: 3
-- Index: hl7-roswellpark-yearly-2025
-- ============================================================
INSERT INTO roswell_parsed (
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
            WHEN pv1_1_3_1_1_1 IN ('NA', 'OL', 'TL', '8W', '5E', '6W', 'ICU', '7W', '5W', '5N', 'CPK', 'NFC', 'BRC', 'URC', 'HNC', 'INF', 'BMC', 'CRC', 'DNC', 'DEC', 'EMC', 'GSC', 'GYC', 'LEC', 'MEC', 'NSC', 'SCC', 'PEC', 'RTH', 'STC', 'THC', 'TAC', 'HEM', '3WC', 'PST', 'DUR', 'RCC', 'PHY', 'OTH', 'ESS', 'MAM', 'REG', '2WC', 'NMD', 'RAD', 'ATC', 'BCW', 'EC', 'MM', 'SC', 'KM', 'MB', 'BGH', 'FS', 'CM', 'NG', 'OCH', 'BMG', 'OGH', 'PTH', 'ATCB', '6E', '7E', '7N', 'MRO', 'CAT', 'MRI', 'CPP', 'RSO', 'HLA')
                THEN 'RPCC'

            WHEN pv1_1_3_1_1_1 IN ('MAT', 'NOR', 'BLA', 'RIV', 'BRO', 'BAR', 'DOA', 'OLE', 'SAL', 'CUB', 'HOU', 'JAM', 'DUN', 'NIA', 'BEN', 'LOC', 'HER', 'ELM', 'BAI', 'JAE', 'MCT')
                THEN 'EDDY'

            WHEN pv1_1_3_1_1_1 IN ('PCL', 'PCR', 'PCI', 'PCP')
                THEN 'SBAC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM roswell
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: rwj
-- Facilities: 10
-- Index: hl7-rwjbh-yearly-2025
-- ============================================================
INSERT INTO rwj_parsed (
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
            WHEN msh_1_4_1_1_1 IN ('SBMC', 'CBMC', 'ACC')
                THEN 'rwj'

            WHEN msh_1_4_1_1_1 = 'JCMC'
                THEN 'JCMC'

            WHEN msh_1_4_1_1_1 = 'MMC'
                THEN 'MMC'

            WHEN msh_1_4_1_1_1 = 'MSC'
                THEN 'MSC'

            WHEN msh_1_4_1_1_1 = 'CMC'
                THEN 'CMC'

            WHEN msh_1_4_1_1_1 = 'HAM'
                THEN 'HAM'

            WHEN msh_1_4_1_1_1 = 'NBI'
                THEN 'NBI'

            WHEN msh_1_4_1_1_1 = 'SOM'
                THEN 'SOM'

            WHEN msh_1_4_1_1_1 = 'NBUH'
                THEN 'NBUH'

            WHEN msh_1_4_1_1_1 = 'CMMC'
                THEN 'CMMC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM rwj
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
        WHEN facility_code IN ('rwj', 'JCMC', 'MSC', 'CMC', 'HAM', 'NBI', 'SOM', 'NBUH', 'CMMC') THEN obr_1_3_1_1_1
        WHEN facility_code = 'MMC' THEN obr_1_2_1_1_1
        ELSE NULL
    END AS exam_id
    ,CASE
        WHEN facility_code = 'rwj' THEN obr_1_7_1_1_1
        WHEN facility_code IN ('JCMC', 'MMC', 'MSC', 'CMC', 'HAM', 'NBI', 'SOM', 'NBUH', 'CMMC') THEN obr_1_27_4_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: salinas (not used)
-- Facilities: 3
-- ============================================================
INSERT INTO salinas_parsed (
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
            WHEN pv1_1_3_1_1_1 = 'CVDC'
                THEN 'ryanRanch'

            WHEN pv1_1_3_1_1_1 IN ('SVIMGABT', 'SVIMGBRN')
                THEN 'salinasimagingcenter'

            WHEN pv1_1_3_1_1_1 NOT IN ('CVDC', 'SVIMGABT', 'SVIMGBRN')
                THEN 'salinasvalley'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM salinas
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,CASE
        WHEN facility_code IN ('ryanRanch', 'salinasvalley') THEN obr_1_4_2_1_1
        WHEN facility_code = 'salinasimagingcenter' THEN obr_1_4_1_1_1
        ELSE NULL
    END AS procedure_code
    ,CASE
        WHEN facility_code = 'ryanRanch' THEN obr_1_4_3_1_1
        WHEN facility_code = 'salinasimagingcenter' THEN obr_1_4_2_1_1
        WHEN facility_code = 'salinasvalley' THEN obr_1_4_1_1_1
        ELSE NULL
    END AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,CASE
        WHEN facility_code IN ('ryanRanch', 'salinasvalley') THEN obr_1_7_1_1_1
        WHEN facility_code = 'salinasimagingcenter' THEN obr_1_27_4_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: sarasota
-- Facilities: 8
-- Index: hl7-sarasota-yearly-2025
-- ============================================================
INSERT INTO sarasota_parsed (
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
            WHEN pv1_1_3_1_1_1 IN ('BBP', 'BDT', 'BHF', 'BAC', 'BPM', 'BCT1')
                THEN 'blackburn'

            WHEN pv1_1_3_1_1_1 IN ('UPW', 'UPTCT1', 'WI1', 'UCT1', 'UAC')
                THEN 'universtyparkway'

            WHEN pv1_1_3_1_1_1 IN ('VTRG', 'VCT1', 'VAC', 'VECB', 'VECA', 'VNW', 'VNA')
                THEN 'venice'

            WHEN pv1_1_3_1_1_1 IN ('ICT1', 'OCR', 'ICR', 'IPT', 'IAM', 'IMD', 'IAC', 'IPM')
                THEN 'ifam'

            WHEN pv1_1_3_1_1_1 IN ('NPN', 'NEN', 'NCT1', 'NPT', 'NPA', 'NEP', '8TA', 'NCT2')
                THEN 'ambulatory'

            WHEN pv1_1_3_1_1_1 IN ('HAC', 'HHA', 'HHW', 'HCT1', 'HPM')
                THEN 'heritage'

            WHEN pv1_1_3_1_1_1 IN ('CVO', 'MAM', 'COP', 'EEG', 'CAN', '6TA', 'DP', 'RHP', 'LAB', 'RPO', 'SP', 'XET', '4NW', 'SMI', 'ACC', 'CAP', '1EF', 'ENDO', 'EKG', '3SO', 'SCU', 'DI', 'SUR', 'VPS', '7WT', '1EY', 'SI', 'ER', '1EG', 'NCS', '1EE', '1EH', '1EW', 'SMHUNIT', 'CCL', 'AP', 'MEC', '4RT', 'CAR', 'CWH', 'GCS', 'CVD', 'CDU', 'BPH', 'SMHO', '141', 'RR', 'MAC', '8WT', 'SCT2', 'BAR', 'EDS', 'SEG', 'SHP', '5NW', 'MTO', 'CCS', 'BP1', 'ECC', '2SH', 'SAP', 'PSR', '1EB', 'SML', 'POS', 'SCT3', 'ZLB', 'NUC', 'OPP', 'SMD', 'LAC', 'RPP', 'RPM', 'SLA', '1EA', '1EJ', 'DTS', 'CSP', 'OEC', 'SEECMI', 'RAD', 'AI', 'PTR', 'HMO', 'SCT1', 'LTH', 'PSN', 'SIR', '1EK', 'ESA', 'PUL', 'HBC', '1EC', 'MOR', 'MRI', 'ESP', '2WT', 'PAT', 'BAY', 'SMH', '1ED', 'MDA', 'LCB')
                THEN 'sarasotamemorial'

            WHEN pv1_1_3_1_1_1 IN ('2NOR', '2NPP', '2NRR', '2SW1', '2SW2', '2SW3', '4CT1', '4NE1', '4NE2', '4NW1', '4NW2', '4SW1', '4SW2', '5NE1', '5NE2', '5NW1', '5NW2', '5SW1', '5SW2', 'ONPP', 'ONRR', 'OSW1', 'OSW3', 'OVEA', 'OVRP', 'VCCL', 'VCVD', 'VDNU', 'VECA', 'VECB', 'VEDI', 'VEDS', 'VEEG', 'VEN', 'VFTR', 'VLAB', 'VLCB', 'VMCA', 'VMCC', 'VML', 'VNUC', 'VPAT', 'VPUL', 'VRPM', 'VRPP', 'VSTL', 'VTRG', 'VZLB', 'ZVV', 'OCT1')
                THEN 'venicemain'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM sarasota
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

-- ============================================================
-- Site: saratoga
-- Facilities: 3
-- ============================================================
INSERT INTO saratoga_parsed (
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
            WHEN msh_1_4_1_1_1 IN ('TSH', 'SAA')
                THEN 'TSH'

            WHEN msh_1_4_1_1_1 = 'HCP'
                THEN 'HCP'

            WHEN msh_1_4_1_1_1 = 'WMA'
                THEN 'WMA'

            ELSE NULL 
        END AS facility_code
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM saratoga
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_2_1_1 AS procedure_code
    ,obr_1_4_3_1_1 AS procedure_name
    ,obr_1_4_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: sphealth
-- Facilities: 1
-- Index: hl7-sphealth-yearly-2025
-- ============================================================
INSERT INTO sphealth_parsed (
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
            -- sphealth: no match criteria (all wildcard)
            WHEN TRUE THEN 'sphealth'

            ELSE NULL 
        END AS facility_code
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_7_1_1_1
        ,pid_1_3_1_1_1
    FROM sphealth
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_4_3_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_7_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: stelizabeth (not used)
-- Facilities: 10
-- ============================================================
INSERT INTO stelizabeth_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'ALE'
                THEN 'ALE'

            WHEN pv1_1_3_4_1_1 = 'COV'
                THEN 'COV'

            WHEN pv1_1_3_4_1_1 = 'DBN'
                THEN 'DBN'

            WHEN pv1_1_3_4_1_1 = 'EDG'
                THEN 'EDG'

            WHEN pv1_1_3_4_1_1 = 'FLO'
                THEN 'FLO'

            WHEN pv1_1_3_4_1_1 = 'FTT'
                THEN 'FTT'

            WHEN pv1_1_3_4_1_1 = 'GRT'
                THEN 'GRT'

            WHEN pv1_1_3_4_1_1 = 'HEB'
                THEN 'HEB'

            WHEN pv1_1_3_4_1_1 = 'IND'
                THEN 'IND'

            WHEN pv1_1_3_4_1_1 = 'OWN'
                THEN 'OWN'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM stelizabeth
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: stillwater
-- Facilities: 9
-- Index: hl7-stillwater-yearly-2025
-- ============================================================
INSERT INTO stillwater_parsed (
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
            WHEN msh_1_4_1_1_1 = 'BLK'
                AND pv1_1_3_1_1_1 IN ('BLED', 'ED HOLD')
                THEN 'BLK'

            WHEN msh_1_4_1_1_1 = 'BRH'
                AND pv1_1_3_1_1_1 = 'B.ED'
                THEN 'BLK'

            WHEN msh_1_4_1_1_1 = 'PMH'
                AND pv1_1_3_1_1_1 = 'PMD'
                THEN 'PMH'

            WHEN msh_1_4_1_1_1 = 'STW'
                AND pv1_1_3_1_1_1 = 'ED'
                THEN 'STW'

            WHEN msh_1_4_1_1_1 = 'STW'
                AND pv1_1_3_1_1_1 = 'SCCPET'
                THEN 'SCC'

            WHEN msh_1_4_1_1_1 = 'SMPC'
                AND pv1_1_3_1_1_1 = 'RAD.CUSH'
                THEN 'CPC'

            WHEN msh_1_4_1_1_1 = 'STW'
                AND pv1_1_3_1_1_1 = 'WOMENS 1ST'
                THEN 'WF'

            WHEN msh_1_4_1_1_1 = 'STW'
                AND pv1_1_3_1_1_1 = 'ORTHOK'
                THEN 'OOS'

            WHEN msh_1_4_1_1_1 = 'STW'
                AND pv1_1_3_1_1_1 = 'SMPC'
                THEN 'PC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_18_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM stillwater
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_2_1_1 AS procedure_code
    ,obr_1_4_3_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_18_1_1_1 AS exam_id
    ,obr_1_6_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: stjosephcandler (not used)
-- Facilities: 4
-- Index: hl7-sjc-yearly-2025
-- ============================================================
INSERT INTO stjosephcandler_parsed (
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
            WHEN msh_1_4_1_1_1 = 'SGA'
                AND pv1_1_3_1_1_1 IN ('PLR CT', 'PLR MAMMO', 'PLR MRI', 'PLR US', 'PLR XRAY')
                THEN 'SJCIP'

            WHEN msh_1_4_1_1_1 = 'CAN'
                AND pv1_1_3_1_1_1 IN ('C BLUFIMAG', 'C BLUFECHO', 'MRIBLUFF')
                THEN 'SJCIB'

            WHEN msh_1_4_1_1_1 = 'SGA'
                AND pv1_1_3_1_1_1 NOT IN ('PLR CT', 'PLR MAMMO', 'PLR MRI', 'PLR US', 'PLR XRAY')
                THEN 'SJH'

            WHEN msh_1_4_1_1_1 = 'CAN'
                AND pv1_1_3_1_1_1 NOT IN ('C BLUFIMAG', 'C BLUFECHO', 'MRIBLUFF')
                THEN 'CH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_4_3_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM stjosephcandler
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_2_1_1 AS procedure_code
    ,obr_1_4_3_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_6_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: stluke (not used)
-- Facilities: 16
-- ============================================================
INSERT INTO stluke_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'A'
                THEN 'Anderson'

            WHEN pv1_1_3_4_1_1 = 'BSRAD'
                THEN 'Blue'

            WHEN pv1_1_3_4_1_1 = 'ACRH'
                THEN 'County'

            WHEN pv1_1_3_4_1_1 = 'S'
                THEN 'East'

            WHEN pv1_1_3_4_1_1 = 'H'
                THEN 'Hedrick'

            WHEN pv1_1_3_4_1_1 = 'L'
                AND pv1_1_3_1_1_1 IN ('MPI CT', 'MPI XRAY', 'MPI US', 'MPI MRI')
                THEN 'Imaging'

            WHEN pv1_1_3_4_1_1 = 'L'
                AND pv1_1_3_1_1_1 IN ('SLH CT', 'SLH IR', 'SLH MRI', 'SLH NUC MED', 'SLH PET', 'SLH XRAY')
                THEN 'Kansas'

            WHEN pv1_1_3_4_1_1 = 'KSLEA'
                THEN 'Leawood'

            WHEN pv1_1_3_4_1_1 = 'KSLEG'
                THEN 'Legends'

            WHEN pv1_1_3_4_1_1 = 'MFRAD'
                THEN 'Mission'

            WHEN pv1_1_3_4_1_1 = 'B'
                THEN 'North'

            WHEN pv1_1_3_4_1_1 = 'KSROE'
                THEN 'Park'

            WHEN pv1_1_3_4_1_1 = 'SCKMS'
                THEN 'Shoal'

            WHEN pv1_1_3_4_1_1 = 'V'
                THEN 'Smithville'

            WHEN pv1_1_3_4_1_1 = 'J'
                THEN 'South'

            WHEN pv1_1_3_4_1_1 = 'W'
                THEN 'Wright'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM stluke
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

-- ============================================================
-- Site: tidelands
-- Facilities: 5
-- Index: hl7-tidelands-yearly-2025
-- ============================================================
INSERT INTO tidelands_parsed (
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
            WHEN pv1_1_3_1_1_1 = 'THIMGMPE'
                THEN 'THIMGMPE'

            WHEN pv1_1_3_1_1_1 = 'THIMGLB'
                THEN 'THIMGLB'

            WHEN pv1_1_3_1_1_1 = 'THIMGMC'
                THEN 'THIMGMC'

            WHEN pv1_1_3_1_1_1 = 'TGMHPL'
                THEN 'TGMHPL'

            WHEN pv1_1_3_1_1_1 = 'TWCHPL'
                THEN 'TWCHPL'

            ELSE NULL 
        END AS facility_code
        ,obr_1_16_1_1_1
        ,obr_1_16_2_1_1
        ,obr_1_16_3_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_2_1_1_1
    FROM tidelands
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,obr_1_16_1_1_1 AS ordering_provider_npi
    ,obr_1_16_3_1_1 AS ordering_provider_first_name
    ,obr_1_16_2_1_1 AS ordering_provider_last_name
    ,pv1_1_2_1_1_1 AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: ucinci (not used)
-- Facilities: 5
-- Index: hl7-universityofcincinnatihealth-yearly-2025
-- ============================================================
INSERT INTO ucinci_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'DRAKE'
                THEN 'drakecenter'

            WHEN pv1_1_3_4_1_1 = 'WCH'
                THEN 'westchester'

            WHEN pv1_1_3_4_1_1 = 'UCMC'
                THEN 'ucmcradiology'

            WHEN pv1_1_3_4_1_1 = 'MID'
                THEN 'midtown'

            WHEN pv1_1_3_4_1_1 = 'UHRW'
                THEN 'ridgeway'

            ELSE NULL 
        END AS facility_code
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,obr_1_8_1_1_1
        ,pid_1_3_1_1_1
    FROM ucinci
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
    ,obr_1_8_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: ucohealth
-- Facilities: 32
-- Index: hl7-universityofcoloradohealth-yearly-2025
-- ============================================================
INSERT INTO uchealth_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'BFH'
                THEN 'Broomfield'

            WHEN pv1_1_3_4_1_1 = 'IMGSV'
                AND pv1_1_3_1_1_1 = 'DIV-BRRD'
                THEN 'Broomfield'

            WHEN pv1_1_3_4_1_1 = 'IMGSV'
                AND pv1_1_3_1_1_1 IN ('DIV-CCMCORAD', 'RAD-CCMCBRST', 'RAD-CCMCCT', 'RAD-CCMCECHO', 'RAD-CCMCMR', 'RAD-CCMCNUC', 'RAD-CCMCPET', 'RAD-CCMCRAD', 'RAD-CCMCST', 'RAD-CCMCUS', 'RAD-CCMCVASC')
                THEN 'CCIC'

            WHEN pv1_1_3_4_1_1 = 'IMGSO'
                AND pv1_1_3_1_1_1 IN ('RAD-EVCT', 'RAD-EVDIAG', 'RAD-EVMAMMO', 'RAD-EVMRI', 'RAD-EVUS')
                THEN 'Eastview'

            WHEN pv1_1_3_4_1_1 = 'FOU'
                THEN 'Fountain'

            WHEN pv1_1_3_4_1_1 = 'IMGSO'
                AND pv1_1_3_1_1_1 IN ('RAD-GVMCCT', 'RAD-GVMCDEXA', 'RAD-GVMCMR', 'RAD-GVMCOCT', 'RAD-GVMCORAD', 'RAD-GVMCRAD', 'RAD-GVMCUS')
                THEN 'GMC'

            WHEN pv1_1_3_4_1_1 = 'GRH'
                THEN 'GRH'

            WHEN pv1_1_3_4_1_1 = 'GVH'
                THEN 'Grandview'

            WHEN pv1_1_3_4_1_1 IN ('MCR P', 'MSO')
                AND pv1_1_3_1_1_1 IN ('HIC-HCAT', 'HIC-HMRI', 'HIC-HRAD', 'HIC-HUS')
                THEN 'HCIC'

            WHEN pv1_1_3_4_1_1 = 'IMGSV'
                AND pv1_1_3_1_1_1 IN ('HRMC-HRMCORDIAG', 'HRMC-HRMCRADMAM')
                THEN 'HRH'

            WHEN pv1_1_3_4_1_1 = 'HRH'
                THEN 'HRH'

            WHEN pv1_1_3_4_1_1 = 'IMGSO'
                AND pv1_1_3_1_1_1 IN ('RAD-INTQCT', 'RAD-INTQMAMM', 'RAD-INTQMRI', 'RAD-INTQORTRAD', 'RAD-INTQRADDIA', 'RAD-INTQUS')
                THEN 'Interquest'

            WHEN pv1_1_3_4_1_1 = 'UCHOS'
                AND pv1_1_3_1_1_1 = 'RLOW'
                THEN 'LIC'

            WHEN pv1_1_3_4_1_1 = 'IMGSV'
                AND pv1_1_3_1_1_1 IN ('RAD-LPMCCT', 'RAD-LPMCCVLAB', 'RAD-LPMCDEXA', 'RAD-LPMCMAMMO', 'RAD-LPMCMRI', 'RAD-LPMCNUC', 'RAD-LPMCPET', 'RAD-LPMCRAD', 'RAD-LPMCUS')
                THEN 'LPH'

            WHEN pv1_1_3_4_1_1 IN ('LEDF', 'LPH')
                THEN 'LPH'

            WHEN pv1_1_3_4_1_1 IN ('LTASC', 'UCHLT')
                THEN 'LTIC'

            WHEN pv1_1_3_4_1_1 = 'CHLON'
                THEN 'Longmont'

            WHEN pv1_1_3_4_1_1 IN ('MCRH', 'MCROS')
                THEN 'MCR'

            WHEN pv1_1_3_4_1_1 IN ('CHCOR', 'MHC P', 'MHCBR', 'MHCCS', 'MHCH', 'MHCOS')
                THEN 'MHC'

            WHEN pv1_1_3_4_1_1 IN ('MHNH', 'MHNOS')
                THEN 'MHN'

            WHEN pv1_1_3_4_1_1 = 'MWG'
                THEN 'Meadowgrass'

            WHEN pv1_1_3_4_1_1 = 'PPRHH'
                THEN 'PPRH'

            WHEN pv1_1_3_4_1_1 IN ('HARED', 'P MTC', 'P PEN', 'PVH P', 'PVHH', 'PVHOS')
                THEN 'PVH'

            WHEN pv1_1_3_4_1_1 = 'POW'
                THEN 'Powers'

            WHEN pv1_1_3_4_1_1 = 'MHCPP'
                THEN 'Printers'

            WHEN pv1_1_3_4_1_1 = 'IMGSV'
                AND pv1_1_3_1_1_1 IN ('DIV-IVMR', 'RAD-STNGTMAM')
                THEN 'UCH'

            WHEN pv1_1_3_4_1_1 IN ('AMI', 'CEDAR', 'COM', 'CUCN', 'EDAMC', 'EDARV', 'EDBRO', 'EDT12', 'GVY', 'LITT', 'UCHIS')
                THEN 'UCH'

            WHEN pv1_1_3_4_1_1 = 'MCRWG'
                THEN 'WGIC'

            WHEN pv1_1_3_4_1_1 = 'WOOD'
                THEN 'Woodmen'

            WHEN pv1_1_3_4_1_1 IN ('YVMC', 'YVMCOS', 'YVMCOSWY')
                AND pv1_1_3_1_1_1 IN ('YVMC-BAGGSPRIMCARE', 'YVMC-BAGGSRAD', 'YVMC-BH', 'YVMC-CRAIGCARD', 'YVMC-CRAIGLAB', 'YVMC-CRAIGOB', 'YVMC-CRAIGPRIMCARE', 'YVMC-CRAIGSPORT', 'YVMC-EHS', 'YVMC-ENDOP', 'YVMC-ENT', 'YVMC-HAYDENSPORT', 'YVMC-MDVLYSPRT', 'YVMC-MOFFATPC', 'YVMC-NEURO', 'YVMC-OAKCKSPORT', 'YVMC-OBRADUS', 'YVMC-PEDCARD', 'YVMC-PEDCARDUS', 'YVMC-PLASSURG', 'YVMC-RHEUM', 'YVMC-STEAMBTFNE', 'YVMC-STEAMBTOB', 'YVMC-STEAMBTOLDTWN', 'YVMC-STEAMBTPRIMCARE', 'YVMC-STEAMBTSPORT', 'YVMC-VAC', 'YVMC-WHREHAB', 'YVMC-YVLB', 'YVMC-YVMCBIRTH', 'YVMC-YVMCCARD', 'YVMC-YVMCCARDREHAB', 'YVMC-YVMCCT', 'YVMC-YVMCCVLAB', 'YVMC-YVMCED', 'YVMC-YVMCEMPHLTH', 'YVMC-YVMCHEMEONC', 'YVMC-YVMCINTEGMED', 'YVMC-YVMCLAB', 'YVMC-YVMCLABX', 'YVMC-YVMCLACT', 'YVMC-YVMCLDSCH', 'YVMC-YVMCMED', 'YVMC-YVMCMPA', 'YVMC-YVMCMPAPH2', 'YVMC-YVMCMRI', 'YVMC-YVMCNUCMED', 'YVMC-YVMCNUTR', 'YVMC-YVMCONCOP', 'YVMC-YVMCOR', 'YVMC-YVMCOT', 'YVMC-YVMCPACU', 'YVMC-YVMCPAINMGMT', 'YVMC-YVMCPERIOP', 'YVMC-YVMCPH2', 'YVMC-YVMCPREOP', 'YVMC-YVMCPT', 'YVMC-YVMCPULMREHAB', 'YVMC-YVMCRAD', 'YVMC-YVMCRADMAM', 'YVMC-YVMCRT', 'YVMC-YVMCSCHED', 'YVMC-YVMCSCN', 'YVMC-YVMCSLEEPLB', 'YVMC-YVMCSLPMD', 'YVMC-YVMCST', 'YVMC-YVMCUC', 'YVMC-YVMCUCRAD', 'YVMC-YVMCUS', 'YVMC-YVMCWORK')
                THEN 'YVMC'

            WHEN pv1_1_3_4_1_1 IN ('MCR P', 'MSO')
                AND pv1_1_3_1_1_1 NOT IN ('HIC-HCAT', 'HIC-HMRI', 'HIC-HRAD', 'HIC-HUS')
                THEN 'MCR'

            WHEN pv1_1_3_4_1_1 = 'UCHOS'
                AND COALESCE(pv1_1_3_1_1_1, '') != 'RLOW'
                THEN 'UCH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_27_5_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM uchealth.hl7_messages
    where "timestamp"::timestamp >= TIMESTAMP '2026-04-01'
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,CASE
        WHEN facility_code IN ('Broomfield', 'CCIC', 'Eastview', 'Fountain', 'GRH', 'Grandview', 'HCIC', 'HRH', 'Interquest', 'LIC', 'LPH', 'LTIC', 'Longmont', 'MCR', 'MHC', 'MHN', 'Meadowgrass', 'PPRH', 'PVH', 'Powers', 'Printers', 'UCH', 'WGIC', 'Woodmen', 'YVMC') THEN obr_1_24_1_1_1
        WHEN facility_code = 'GMC' THEN NULL
        ELSE NULL
    END AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,CASE
        WHEN facility_code IN ('Broomfield', 'CCIC', 'Eastview', 'Fountain', 'GRH', 'Grandview', 'HCIC', 'HRH', 'Interquest', 'LIC', 'LPH', 'LTIC', 'Longmont', 'MCR', 'MHC', 'MHN', 'Meadowgrass', 'PPRH', 'PVH', 'Powers', 'Printers', 'UCH', 'WGIC', 'Woodmen', 'YVMC') THEN obr_1_27_4_1_1
        WHEN facility_code = 'GMC' THEN obr_1_27_5_1_1
        ELSE NULL
    END AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: uhsvalley (not used)
-- Facilities: 4
-- Index: hl7-uhsvalley-yearly-2025
-- ============================================================
INSERT INTO uhsvalley_parsed (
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
            WHEN msh_1_4_1_1_1 = 'VHM'
                THEN 'VHM'

            WHEN msh_1_4_1_1_1 = 'TVH'
                THEN 'TVH'

            WHEN pv1_1_10_1_1_1 = 'MED'
                AND msh_1_6_1_1_1 = 'GEORGEWASHINGTONUNIVERSITY'
                THEN 'GWU'

            WHEN pv1_1_10_1_1_1 = 'KIC'
                AND msh_1_6_1_1_1 = 'GEORGEWASHINGTONUNIVERSITY'
                THEN 'GWUIC'

            ELSE NULL 
        END AS facility_code
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_6_1_1_1
        ,pid_1_3_1_1_1
    FROM uhsvalley
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_1_1_1 AS procedure_name
    ,NULL AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_2_1_1_1 AS exam_id
    ,obr_1_6_1_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: valleyregional (vrh)
-- Facilities: 1
-- Index: hl7-valleyregional-yearly-2025
-- ============================================================
INSERT INTO vrh_parsed (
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
            -- VRH: no match criteria (all wildcard)
            WHEN TRUE THEN 'VRH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_21_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM vrh
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_21_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_4_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: virtua
-- Facilities: 9
-- Index: hl7-virtua-yearly-2025
-- ============================================================
INSERT INTO virtua_parsed (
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
            WHEN pv1_1_3_4_1_1 = 'BERH'
                THEN 'BERH'

            WHEN pv1_1_3_4_1_1 = 'CAMH'
                THEN 'CAMH'

            WHEN pv1_1_3_4_1_1 = 'VMG'
                AND pv1_1_3_1_1_1 = 'LRADCHHW'
                THEN 'LRADCHHW-VMG'

            WHEN pv1_1_3_4_1_1 = 'OLLH'
                THEN 'OLLH'

            WHEN pv1_1_3_4_1_1 = 'MARH'
                THEN 'MARH'

            WHEN pv1_1_3_4_1_1 = 'MEMH'
                THEN 'MEMH'

            WHEN pv1_1_3_4_1_1 = 'VMG'
                AND pv1_1_3_1_1_1 = 'WRADNHHW'
                THEN 'WRADNHHW-VMG'

            WHEN pv1_1_3_4_1_1 = 'VORH'
                THEN 'VORH'

            WHEN pv1_1_3_4_1_1 = 'WILH'
                THEN 'WILH'

            ELSE NULL 
        END AS facility_code
        ,obr_1_24_1_1_1
        ,obr_1_27_4_1_1
        ,obr_1_3_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM virtua
)
SELECT
    message_id
    ,timestamp
    ,facility_code
    ,obr_1_4_1_1_1 AS procedure_code
    ,obr_1_4_2_1_1 AS procedure_name
    ,obr_1_24_1_1_1 AS department_code
    ,pid_1_3_1_1_1 AS mrn
    ,NULL AS ordering_provider_npi
    ,NULL AS ordering_provider_first_name
    ,NULL AS ordering_provider_last_name
    ,NULL AS visit_patient_class
    ,obr_1_3_1_1_1 AS exam_id
    ,obr_1_27_4_1_1 AS date_performed
FROM facility_cte;

-- ============================================================
-- Site: wakemed
-- Facilities: 10
-- Index: hl7-wakemed-yearly-2025
-- ============================================================
INSERT INTO wakemed_parsed (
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
            WHEN pv1_1_3_4_1_1 = '36''
                THEN 'MPC'

            WHEN pv1_1_3_4_1_1 = '10040''
                THEN 'WHP'

            WHEN pv1_1_3_4_1_1 = 'RR'
                THEN 'RR'

            WHEN pv1_1_3_4_1_1 = 'P'
                THEN 'WMRMP'

            WHEN pv1_1_3_4_1_1 = 'M'
                THEN 'WMBCH'

            WHEN pv1_1_3_4_1_1 = 'Q'
                THEN 'WMGH'

            WHEN pv1_1_3_4_1_1 = 'I'
                THEN 'WMAH'

            WHEN pv1_1_3_4_1_1 = 'N'
                THEN 'WMN'

            WHEN pv1_1_3_4_1_1 = '8''
                THEN 'WMC'

            WHEN pv1_1_3_4_1_1 = '1''
                THEN 'WMR'

            ELSE NULL 
        END AS facility_code
        ,obr_1_27_4_1_1
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
    FROM wakemed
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

-- ============================================================
-- Site: willisknighton (wkhs)
-- Facilities: 10
-- Index: hl7-willisknighton-yearly-2025
-- ============================================================
INSERT INTO wkhs_parsed (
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
            WHEN msh_1_4_1_1_1 = 'REH'
                AND pv1_1_3_1_1_1 IN ('DIAL', 'PT', 'PTCANCTR', 'R2T1', 'R2T2', 'R3T1', 'SI', 'R4T1')
                THEN 'REH'

            WHEN msh_1_4_1_1_1 = 'WIK'
                AND pv1_1_3_1_1_1 IN ('ALEX', 'AMB', 'ANGIO', 'CATH', 'CLMO', 'CREH', 'CT', 'DIAB', 'DIALINP', 'DS', 'E1EC', 'E2ISH', 'E2LC', 'EEG', 'EKG', 'ER', 'EYES', 'GI', 'HEMONC', 'HEMONCOMF', 'HICL', 'LAB', 'MAB', 'MABL', 'MG', 'MRI', 'N1AC', 'N1AM', 'N1DS', 'N1ED', 'N1IC', 'N2CC', 'N2CL', 'N2DS', 'N2E1', 'N2GI', 'N2N1', 'N2W1', 'N3E1', 'N3N1', 'N3W1', 'N4E1', 'N4W1', 'N5IC', 'N5W1', 'NACAMEDCLI', 'NCARDCLI', 'NCRAD', 'NN4M', 'NONIN', 'NPA', 'NPET', 'NPRE', 'NRADTH', 'NUCM', 'NXFR', 'PIERRE', 'PRECATH', 'PREOP OUT', 'PTVACCINE', 'PULREH', 'QCNWOOD', 'RT', 'RTC', 'RTC1', 'SCREEN', 'TEMPEAST', 'TOBACCOW', 'US', 'VENVACCINE', 'WKHDNKCNCR', 'WKLVAD', 'WKSPECPEDS', 'WND/OSTO', 'XRAY', 'ZCONV')
                THEN 'WIK'

            WHEN msh_1_4_1_1_1 = 'WKB'
                AND pv1_1_3_1_1_1 IN ('ACBO', 'B1AM', 'B1ED', 'B1GI', 'B2CL', 'B2DS', 'B2IC', 'B2LD', 'B2N1', 'B2NY', 'B2W1', 'B2W2', 'B2W3', 'B3C2', 'B3CD', 'B3N1', 'B3N2', 'B3W1', 'B3W2', 'B4W1', 'B4W2', 'B4W3', 'BMS', 'BPAV', 'BPRE', 'BPVS', 'BXFR', 'CATHB', 'CREHB', 'CTB', 'DIABB', 'DIALB', 'DSB', 'EEGB', 'ERB', 'GASB', 'GIB', 'HYPERB', 'L&DOB', 'LABB', 'LABSWAN', 'MGB', 'MOB2', 'MRIB', 'NONINVB', 'NPAB', 'NUCMB', 'ONSYB', 'PREOP OUTB', 'PTB', 'PULREHB', 'QCB', 'QSTOCK', 'RTB', 'SLEEPB', 'USB', 'WKMAXISURB', 'XRAYB', 'XRSWAN')
                THEN 'WKB'

            WHEN msh_1_4_1_1_1 = 'WKB'
                AND pv1_1_3_1_1_1 IN ('CTBOP', 'MRIBOP', 'USBOP', 'XRAYBOP')
                THEN 'WKBP'

            WHEN msh_1_4_1_1_1 = 'WKCC'
                AND pv1_1_3_1_1_1 IN ('CHEMO', 'CLAB', 'N4M', 'PET', 'RADTH', 'REGCAN', 'WKCCHEMONC')
                THEN 'WKCC'

            WHEN msh_1_4_1_1_1 = 'WKP'
                AND pv1_1_3_1_1_1 IN ('ANGIOP', 'BHCP', 'CARDCLINP', 'CATHP', 'CHEMOP', 'CREHP', 'CTP', 'DIABP', 'DIALP', 'DSP', 'EEGP', 'ERP', 'GIP', 'L&DOP', 'LABP', 'LIVEOAK', 'LIVEOAK1', 'LIVEOAK2', 'MGP', 'MRIP', 'NONINVP', 'NPAP', 'NUCMP', 'ONSYP', 'OXP', 'P1AM', 'P1ED', 'P1X', 'P2CC', 'P2DS', 'P3LD', 'P4CL', 'P4E1', 'P4W1', 'P5E1', 'P5IC', 'P5W1', 'P6E1', 'P6NY', 'P6T1', 'P6W1', 'P6WOP', 'P7E1', 'P7GI', 'P7W1', 'P8ISH', 'P8LC', 'P8T1', 'PAS', 'POLAB', 'PPOR', 'PPRE', 'PREOP OUTP', 'PTP', 'PULREHP', 'PXFR', 'QCF', 'QCP', 'RADTHP', 'RTP', 'SIP', 'SLEEPP', 'UROCLINICP', 'USP', 'XRAYP', 'YCP')
                THEN 'WKP'

            WHEN msh_1_4_1_1_1 = 'WKB'
                AND pv1_1_3_1_1_1 IN ('XRPALM', 'USPALM', 'MGPALM', 'QCPALM', 'LABPALM')
                THEN 'WKPH'

            WHEN msh_1_4_1_1_1 = 'WKP'
                AND pv1_1_3_1_1_1 IN ('PCO', 'PM3', 'PMO', 'PMS', 'PUO', 'PXO')
                THEN 'WKPI'

            WHEN msh_1_4_1_1_1 = 'WKQCARE'
                AND pv1_1_3_1_1_1 IN ('WKQCB', 'WKQCF', 'WKQCN', 'WKQCP', 'WKQCPALM', 'WKQCS', 'WKQCSTOCK')
                THEN 'WKQCARE'

            WHEN msh_1_4_1_1_1 = 'WKS'
                AND pv1_1_3_1_1_1 IN ('APUSO', 'ARCOS', 'AUDIO', 'BEM', 'BM.OLD', 'CTS', 'DIABS', 'DIALS', 'DSS', 'EEGS', 'ERS', 'GIS', 'GISOP', 'HYPERS', 'L&DO', 'LABPC', 'LABS', 'LDAPUO', 'MGS', 'MRIS', 'NPAS', 'NUCMS', 'OXS', 'OXS2', 'PREOP OUTS', 'PROFEVAL', 'PTS', 'QCS', 'RTS', 'S1AM', 'S1D2', 'S1DS', 'S1ED', 'S2AP', 'S2E1', 'S2E2', 'S2E3', 'S2IC', 'S2LD', 'S3AP', 'S3E1', 'S3NY', 'S3W1', 'S4GI', 'S4NI', 'S4PI', 'S5E1', 'S5PI', 'SPRE', 'SSIM', 'SSMPS', 'SXFR', 'UROCLINIC', 'USS', 'WHCS', 'WKMAXISURG', 'WKPEDENT', 'WKSOPIV', 'XRAYS')
                THEN 'WKS'

            ELSE NULL 
        END AS facility_code
        ,obr_1_2_1_1_1
        ,obr_1_4_1_1_1
        ,obr_1_4_2_1_1
        ,pid_1_3_1_1_1
        ,pv1_1_44_1_1_1
    FROM wkhs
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
