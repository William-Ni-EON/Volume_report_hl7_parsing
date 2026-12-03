--##################################################################
-- VOLUME REPORTS - ALL COHORTS
-- pancreas, liver, aaa, adrenal, breast, cac, lcs, lung, renal, taa, thyroid
-- Q1 2026 (1/1/2026 - 3/31/2026)
-- Sites: uchealth (universityofcoloradohealth) / baptist / lifepoint (lpnt)
--
-- Before running, confirm the items flagged in the new cohorts:
--   * taa, aaa : 'Status Post' keyed off placeholder column `status_post`
--   * lung     : max_measure is cm; CASE converts to mm (x10) before bucketing
--   * lcs      : wired to lung_rads_category, bare '4' folded into 4X
--   * cac      : wired to calcium_score_verbal
-- Only open item: taa/aaa 'Status Post' - search 'TODO'.
--
-- PATIENT COUNTS: unique-patient tables count DISTINCT (mrn, measure) with NO
--   latest-exam de-dup. A patient with two different measures in the quarter is
--   counted once per distinct measure (lcs/cac de-dup on their category column).
--
-- NOTE: the liver PATIENT inserts below select FROM <schema>.vw_pancreas
--       (carried over verbatim from the original). If that is a copy-paste
--       slip it should read vw_liver. Left unchanged here.
--##################################################################

--==================================================================
-- ORIGINAL COHORTS (pancreas, liver) - unchanged from Volume_reports.sql
--==================================================================
--drop table datamart.vr_pancreas_exam;
create table datamart.vr_pancreas_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,size_0_15cm	int
	,size_15_25cm	int
	,size_25_40cm	int
	,size_40cm_gr	int
	,negative		int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_pancreas_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_15cm
	,size_15_25cm
	,size_25_40cm
	,size_40cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1.5 then '0 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 4 then '2.5 - 4 cm'
           when max_measure >=4 then '>= 4 cm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_pancreas
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1.5 cm') AS "0 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 4 cm') AS "2.5 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '>= 4 cm') AS ">= 4 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_pancreas_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_15cm
	,size_15_25cm
	,size_25_40cm
	,size_40cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1.5 then '0 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 4 then '2.5 - 4 cm'
           when max_measure >=4 then '>= 4 cm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
    baptist.vw_pancreas
where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1.5 cm') AS "0 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 4 cm') AS "2.5 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '>= 4 cm') AS ">= 4 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_pancreas_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_15cm
	,size_15_25cm
	,size_25_40cm
	,size_40cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1.5 then '0 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 4 then '2.5 - 4 cm'
           when max_measure >=4 then '>= 4 cm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
    lpnt.vw_pancreas
where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1.5 cm') AS "0 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 4 cm') AS "2.5 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '>= 4 cm') AS ">= 4 cm",
--    MAX(percentage) FILTER (WHERE interval = 'Negative') AS "Negative",
--    MAX(percentage) FILTER (WHERE interval = '0 - 1.5 cm') AS "0 - 1.5 cm",
--    MAX(percentage) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
--    MAX(percentage) FILTER (WHERE interval = '2.5 - 4 cm') AS  "2.5 - 4 cm",
--    MAX(percentage) FILTER (WHERE interval = '>= 4 cm') AS ">= 4 cm"
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

 --patient level
--drop table datamart.vr_pancreas_patient;
create table datamart.vr_pancreas_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,size_0_15cm	int
	,size_15_25cm	int
	,size_25_40cm	int
	,size_40cm_gr	int
	,negative		int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_pancreas_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_15cm
	,size_15_25cm
	,size_25_40cm
	,size_40cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >= 0   AND max_measure < 1.5 THEN '0 - 1.5 cm'
            WHEN max_measure >= 1.5 AND max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 4   THEN '2.5 - 4 cm'
            WHEN max_measure >= 4                          THEN '>= 4 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_pancreas
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative')     AS negative,
    MAX(counts) FILTER (WHERE interval = '0 - 1.5 cm')   AS size_0_15cm,
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS size_15_25cm,
    MAX(counts) FILTER (WHERE interval = '2.5 - 4 cm')   AS size_25_40cm,
    MAX(counts) FILTER (WHERE interval = '>= 4 cm')      AS size_40cm_gr,
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_pancreas_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_15cm
	,size_15_25cm
	,size_25_40cm
	,size_40cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >= 0   AND max_measure < 1.5 THEN '0 - 1.5 cm'
            WHEN max_measure >= 1.5 AND max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 4   THEN '2.5 - 4 cm'
            WHEN max_measure >= 4                          THEN '>= 4 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_pancreas
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative')     AS negative,
    MAX(counts) FILTER (WHERE interval = '0 - 1.5 cm')   AS size_0_15cm,
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS size_15_25cm,
    MAX(counts) FILTER (WHERE interval = '2.5 - 4 cm')   AS size_25_40cm,
    MAX(counts) FILTER (WHERE interval = '>= 4 cm')      AS size_40cm_gr,
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_pancreas_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_15cm
	,size_15_25cm
	,size_25_40cm
	,size_40cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >= 0   AND max_measure < 1.5 THEN '0 - 1.5 cm'
            WHEN max_measure >= 1.5 AND max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 4   THEN '2.5 - 4 cm'
            WHEN max_measure >= 4                          THEN '>= 4 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_pancreas
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative')     AS negative,
    MAX(counts) FILTER (WHERE interval = '0 - 1.5 cm')   AS size_0_15cm,
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS size_15_25cm,
    MAX(counts) FILTER (WHERE interval = '2.5 - 4 cm')   AS size_25_40cm,
    MAX(counts) FILTER (WHERE interval = '>= 4 cm')      AS size_40cm_gr,
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

--Liver
--exam
select * from universityofcoloradohealth.vw_liver where has_measure is true;

--drop table datamart.vr_liver_exam;
create table datamart.vr_liver_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,size_0_1cm	int
	,size_1_15cm	int
	,size_15cm_gr	int
	,negative		int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_liver_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_15cm
	,size_15cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >= 1.5 then '>= 1.5 cm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_liver
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
	Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 1.5 cm') AS ">= 1.5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_liver_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_15cm
	,size_15cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >= 1.5 then '>= 1.5 cm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_liver
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
	Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 1.5 cm') AS ">= 1.5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;
select site_id, count(*) from vr_liver_exam group by site_id;

--Patient
--drop table datamart.vr_liver_patient;
create table datamart.vr_liver_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,size_0_1cm		int
	,size_1_15cm	int
	,size_15cm_gr	int
	,negative		int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_liver_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_15cm
	,size_15cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >= 0   AND max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >= 1 AND max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >= 1.5                     THEN '>= 1.5 cm'
            WHEN max_measure < 0                        THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_pancreas
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') 	AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') 	AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') 	AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 1.5 cm') 	AS ">= 1.5 cm",
    SUM(counts)                                        	AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_liver_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_15cm
	,size_15cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >= 0   AND max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >= 1 AND max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >= 1.5                     THEN '>= 1.5 cm'
            WHEN max_measure < 0                        THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_pancreas
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') 	AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') 	AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') 	AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 1.5 cm') 	AS ">= 1.5 cm",
    SUM(counts)                                        	AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
-- ADDITIONAL COHORTS
--==================================================================


--==================================================================
--RENAL
--==================================================================
--exam
--drop table datamart.vr_renal_exam;
create table datamart.vr_renal_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_1cm	int
	,size_1_2cm	int
	,size_2_3cm	int
	,size_3cm_gr	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_renal_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 2 then '1 - 2 cm'
           when max_measure >=2 and max_measure < 3 then '2 - 3 cm'
           when max_measure >=3 then '>= 3 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_renal
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_renal_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 2 then '1 - 2 cm'
           when max_measure >=2 and max_measure < 3 then '2 - 3 cm'
           when max_measure >=3 then '>= 3 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_renal
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_renal_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 2 then '1 - 2 cm'
           when max_measure >=2 and max_measure < 3 then '2 - 3 cm'
           when max_measure >=3 then '>= 3 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_renal
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_renal_patient;
create table datamart.vr_renal_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_1cm	int
	,size_1_2cm	int
	,size_2_3cm	int
	,size_3cm_gr	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_renal_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >=1 and max_measure < 2 THEN '1 - 2 cm'
            WHEN max_measure >=2 and max_measure < 3 THEN '2 - 3 cm'
            WHEN max_measure >=3 THEN '>= 3 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_renal
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_renal_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >=1 and max_measure < 2 THEN '1 - 2 cm'
            WHEN max_measure >=2 and max_measure < 3 THEN '2 - 3 cm'
            WHEN max_measure >=3 THEN '>= 3 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_renal
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_renal_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >=1 and max_measure < 2 THEN '1 - 2 cm'
            WHEN max_measure >=2 and max_measure < 3 THEN '2 - 3 cm'
            WHEN max_measure >=3 THEN '>= 3 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_renal
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--ADRENAL
--==================================================================
--exam
--drop table datamart.vr_adrenal_exam;
create table datamart.vr_adrenal_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_1cm	int
	,size_1_2cm	int
	,size_2_3cm	int
	,size_3cm_gr	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_adrenal_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 2 then '1 - 2 cm'
           when max_measure >=2 and max_measure < 3 then '2 - 3 cm'
           when max_measure >=3 then '>= 3 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_adrenal
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_adrenal_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 2 then '1 - 2 cm'
           when max_measure >=2 and max_measure < 3 then '2 - 3 cm'
           when max_measure >=3 then '>= 3 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_adrenal
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_adrenal_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 1 then '0 - 1 cm'
           when max_measure >=1 and max_measure < 2 then '1 - 2 cm'
           when max_measure >=2 and max_measure < 3 then '2 - 3 cm'
           when max_measure >=3 then '>= 3 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_adrenal
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_adrenal_patient;
create table datamart.vr_adrenal_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_1cm	int
	,size_1_2cm	int
	,size_2_3cm	int
	,size_3cm_gr	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_adrenal_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >=1 and max_measure < 2 THEN '1 - 2 cm'
            WHEN max_measure >=2 and max_measure < 3 THEN '2 - 3 cm'
            WHEN max_measure >=3 THEN '>= 3 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_adrenal
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_adrenal_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >=1 and max_measure < 2 THEN '1 - 2 cm'
            WHEN max_measure >=2 and max_measure < 3 THEN '2 - 3 cm'
            WHEN max_measure >=3 THEN '>= 3 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_adrenal
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_adrenal_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_1cm
	,size_1_2cm
	,size_2_3cm
	,size_3cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 1 THEN '0 - 1 cm'
            WHEN max_measure >=1 and max_measure < 2 THEN '1 - 2 cm'
            WHEN max_measure >=2 and max_measure < 3 THEN '2 - 3 cm'
            WHEN max_measure >=3 THEN '>= 3 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_adrenal
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 1 cm') AS "0 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 2 cm') AS "1 - 2 cm",
    MAX(counts) FILTER (WHERE interval = '2 - 3 cm') AS "2 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '>= 3 cm') AS ">= 3 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--THYROID
--==================================================================
--exam
--drop table datamart.vr_thyroid_exam;
create table datamart.vr_thyroid_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_05cm	int
	,size_05_1cm	int
	,size_1_15cm	int
	,size_15_25cm	int
	,size_25_5cm	int
	,size_5cm_gr	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_thyroid_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 0.5 then '0 - 0.5 cm'
           when max_measure >=0.5 and max_measure < 1 then '0.5 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 5 then '2.5 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_thyroid
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_thyroid_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 0.5 then '0 - 0.5 cm'
           when max_measure >=0.5 and max_measure < 1 then '0.5 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 5 then '2.5 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_thyroid
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_thyroid_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 0.5 then '0 - 0.5 cm'
           when max_measure >=0.5 and max_measure < 1 then '0.5 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 5 then '2.5 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_thyroid
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_thyroid_patient;
create table datamart.vr_thyroid_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_05cm	int
	,size_05_1cm	int
	,size_1_15cm	int
	,size_15_25cm	int
	,size_25_5cm	int
	,size_5cm_gr	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_thyroid_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 0.5 THEN '0 - 0.5 cm'
            WHEN max_measure >=0.5 and max_measure < 1 THEN '0.5 - 1 cm'
            WHEN max_measure >=1 and max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >=1.5 and max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >=2.5 and max_measure < 5 THEN '2.5 - 5 cm'
            WHEN max_measure >=5 THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_thyroid
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_thyroid_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 0.5 THEN '0 - 0.5 cm'
            WHEN max_measure >=0.5 and max_measure < 1 THEN '0.5 - 1 cm'
            WHEN max_measure >=1 and max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >=1.5 and max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >=2.5 and max_measure < 5 THEN '2.5 - 5 cm'
            WHEN max_measure >=5 THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_thyroid
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_thyroid_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 0.5 THEN '0 - 0.5 cm'
            WHEN max_measure >=0.5 and max_measure < 1 THEN '0.5 - 1 cm'
            WHEN max_measure >=1 and max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >=1.5 and max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >=2.5 and max_measure < 5 THEN '2.5 - 5 cm'
            WHEN max_measure >=5 THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_thyroid
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--BREAST
--==================================================================
--exam
--drop table datamart.vr_breast_exam;
create table datamart.vr_breast_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_05cm	int
	,size_05_1cm	int
	,size_1_15cm	int
	,size_15_25cm	int
	,size_25_5cm	int
	,size_5cm_gr	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_breast_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 0.5 then '0 - 0.5 cm'
           when max_measure >=0.5 and max_measure < 1 then '0.5 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 5 then '2.5 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_breast
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_breast_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 0.5 then '0 - 0.5 cm'
           when max_measure >=0.5 and max_measure < 1 then '0.5 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 5 then '2.5 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_breast
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_breast_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           when max_measure >=0 and max_measure < 0.5 then '0 - 0.5 cm'
           when max_measure >=0.5 and max_measure < 1 then '0.5 - 1 cm'
           when max_measure >=1 and max_measure < 1.5 then '1 - 1.5 cm'
           when max_measure >=1.5 and max_measure < 2.5 then '1.5 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 5 then '2.5 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_breast
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_breast_patient;
create table datamart.vr_breast_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_05cm	int
	,size_05_1cm	int
	,size_1_15cm	int
	,size_15_25cm	int
	,size_25_5cm	int
	,size_5cm_gr	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_breast_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 0.5 THEN '0 - 0.5 cm'
            WHEN max_measure >=0.5 and max_measure < 1 THEN '0.5 - 1 cm'
            WHEN max_measure >=1 and max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >=1.5 and max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >=2.5 and max_measure < 5 THEN '2.5 - 5 cm'
            WHEN max_measure >=5 THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_breast
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_breast_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 0.5 THEN '0 - 0.5 cm'
            WHEN max_measure >=0.5 and max_measure < 1 THEN '0.5 - 1 cm'
            WHEN max_measure >=1 and max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >=1.5 and max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >=2.5 and max_measure < 5 THEN '2.5 - 5 cm'
            WHEN max_measure >=5 THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_breast
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_breast_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_05cm
	,size_05_1cm
	,size_1_15cm
	,size_15_25cm
	,size_25_5cm
	,size_5cm_gr
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            WHEN max_measure >=0 and max_measure < 0.5 THEN '0 - 0.5 cm'
            WHEN max_measure >=0.5 and max_measure < 1 THEN '0.5 - 1 cm'
            WHEN max_measure >=1 and max_measure < 1.5 THEN '1 - 1.5 cm'
            WHEN max_measure >=1.5 and max_measure < 2.5 THEN '1.5 - 2.5 cm'
            WHEN max_measure >=2.5 and max_measure < 5 THEN '2.5 - 5 cm'
            WHEN max_measure >=5 THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_breast
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 0.5 cm') AS "0 - 0.5 cm",
    MAX(counts) FILTER (WHERE interval = '0.5 - 1 cm') AS "0.5 - 1 cm",
    MAX(counts) FILTER (WHERE interval = '1 - 1.5 cm') AS "1 - 1.5 cm",
    MAX(counts) FILTER (WHERE interval = '1.5 - 2.5 cm') AS "1.5 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 5 cm') AS "2.5 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--TAA
--NOTE: 'Status Post' is a non-size category. The `status_post` column below is a
--placeholder - point it at the real flag in the view before running.
--The patient query now reads status_post straight from the view (no CTE), so once
--the column name is correct in the CASE it resolves with no other changes.
--==================================================================
--exam
--drop table datamart.vr_taa_exam;
create table datamart.vr_taa_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_25cm	int
	,size_25_3cm	int
	,size_3_4cm	int
	,size_4_5cm	int
	,size_5cm_gr	int
	,status_post	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_taa_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- TODO: confirm how 'Status Post' (post-repair / post-graft) is flagged in this view.
           --       Replace `status_post` below with the real column / condition.
           when status_post is true then 'Status Post'
           when max_measure >=0 and max_measure < 2.5 then '0 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 3 then '2.5 - 3 cm'
           when max_measure >=3 and max_measure < 4 then '3 - 4 cm'
           when max_measure >=4 and max_measure < 5 then '4 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_taa
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_taa_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- TODO: confirm how 'Status Post' (post-repair / post-graft) is flagged in this view.
           --       Replace `status_post` below with the real column / condition.
           when status_post is true then 'Status Post'
           when max_measure >=0 and max_measure < 2.5 then '0 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 3 then '2.5 - 3 cm'
           when max_measure >=3 and max_measure < 4 then '3 - 4 cm'
           when max_measure >=4 and max_measure < 5 then '4 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_taa
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_taa_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- TODO: confirm how 'Status Post' (post-repair / post-graft) is flagged in this view.
           --       Replace `status_post` below with the real column / condition.
           when status_post is true then 'Status Post'
           when max_measure >=0 and max_measure < 2.5 then '0 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 3 then '2.5 - 3 cm'
           when max_measure >=3 and max_measure < 4 then '3 - 4 cm'
           when max_measure >=4 and max_measure < 5 then '4 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_taa
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_taa_patient;
create table datamart.vr_taa_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_25cm	int
	,size_25_3cm	int
	,size_3_4cm	int
	,size_4_5cm	int
	,size_5cm_gr	int
	,status_post	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_taa_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- TODO: confirm how 'Status Post' is flagged; replace `status_post` below.
            WHEN status_post is true                       THEN 'Status Post'
            WHEN max_measure >= 0   AND max_measure < 2.5 THEN '0 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 3   THEN '2.5 - 3 cm'
            WHEN max_measure >= 3   AND max_measure < 4   THEN '3 - 4 cm'
            WHEN max_measure >= 4   AND max_measure < 5   THEN '4 - 5 cm'
            WHEN max_measure >= 5                          THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_taa
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_taa_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- TODO: confirm how 'Status Post' is flagged; replace `status_post` below.
            WHEN status_post is true                       THEN 'Status Post'
            WHEN max_measure >= 0   AND max_measure < 2.5 THEN '0 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 3   THEN '2.5 - 3 cm'
            WHEN max_measure >= 3   AND max_measure < 4   THEN '3 - 4 cm'
            WHEN max_measure >= 4   AND max_measure < 5   THEN '4 - 5 cm'
            WHEN max_measure >= 5                          THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_taa
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_taa_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- TODO: confirm how 'Status Post' is flagged; replace `status_post` below.
            WHEN status_post is true                       THEN 'Status Post'
            WHEN max_measure >= 0   AND max_measure < 2.5 THEN '0 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 3   THEN '2.5 - 3 cm'
            WHEN max_measure >= 3   AND max_measure < 4   THEN '3 - 4 cm'
            WHEN max_measure >= 4   AND max_measure < 5   THEN '4 - 5 cm'
            WHEN max_measure >= 5                          THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_taa
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--AAA
--NOTE: 'Status Post' is a non-size category. The `status_post` column below is a
--placeholder - point it at the real flag in the view before running.
--The patient query now reads status_post straight from the view (no CTE), so once
--the column name is correct in the CASE it resolves with no other changes.
--==================================================================
--exam
--drop table datamart.vr_aaa_exam;
create table datamart.vr_aaa_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_25cm	int
	,size_25_3cm	int
	,size_3_4cm	int
	,size_4_5cm	int
	,size_5cm_gr	int
	,status_post	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_aaa_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- TODO: confirm how 'Status Post' (post-repair / post-graft) is flagged in this view.
           --       Replace `status_post` below with the real column / condition.
           when status_post is true then 'Status Post'
           when max_measure >=0 and max_measure < 2.5 then '0 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 3 then '2.5 - 3 cm'
           when max_measure >=3 and max_measure < 4 then '3 - 4 cm'
           when max_measure >=4 and max_measure < 5 then '4 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_aaa
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_aaa_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- TODO: confirm how 'Status Post' (post-repair / post-graft) is flagged in this view.
           --       Replace `status_post` below with the real column / condition.
           when status_post is true then 'Status Post'
           when max_measure >=0 and max_measure < 2.5 then '0 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 3 then '2.5 - 3 cm'
           when max_measure >=3 and max_measure < 4 then '3 - 4 cm'
           when max_measure >=4 and max_measure < 5 then '4 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_aaa
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_aaa_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- TODO: confirm how 'Status Post' (post-repair / post-graft) is flagged in this view.
           --       Replace `status_post` below with the real column / condition.
           when status_post is true then 'Status Post'
           when max_measure >=0 and max_measure < 2.5 then '0 - 2.5 cm'
           when max_measure >=2.5 and max_measure < 3 then '2.5 - 3 cm'
           when max_measure >=3 and max_measure < 4 then '3 - 4 cm'
           when max_measure >=4 and max_measure < 5 then '4 - 5 cm'
           when max_measure >=5 then '>= 5 cm'
           when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_aaa
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_aaa_patient;
create table datamart.vr_aaa_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_0_25cm	int
	,size_25_3cm	int
	,size_3_4cm	int
	,size_4_5cm	int
	,size_5cm_gr	int
	,status_post	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_aaa_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- TODO: confirm how 'Status Post' is flagged; replace `status_post` below.
            WHEN status_post is true                       THEN 'Status Post'
            WHEN max_measure >= 0   AND max_measure < 2.5 THEN '0 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 3   THEN '2.5 - 3 cm'
            WHEN max_measure >= 3   AND max_measure < 4   THEN '3 - 4 cm'
            WHEN max_measure >= 4   AND max_measure < 5   THEN '4 - 5 cm'
            WHEN max_measure >= 5                          THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_aaa
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_aaa_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- TODO: confirm how 'Status Post' is flagged; replace `status_post` below.
            WHEN status_post is true                       THEN 'Status Post'
            WHEN max_measure >= 0   AND max_measure < 2.5 THEN '0 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 3   THEN '2.5 - 3 cm'
            WHEN max_measure >= 3   AND max_measure < 4   THEN '3 - 4 cm'
            WHEN max_measure >= 4   AND max_measure < 5   THEN '4 - 5 cm'
            WHEN max_measure >= 5                          THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_aaa
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_aaa_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_0_25cm
	,size_25_3cm
	,size_3_4cm
	,size_4_5cm
	,size_5cm_gr
	,status_post
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- TODO: confirm how 'Status Post' is flagged; replace `status_post` below.
            WHEN status_post is true                       THEN 'Status Post'
            WHEN max_measure >= 0   AND max_measure < 2.5 THEN '0 - 2.5 cm'
            WHEN max_measure >= 2.5 AND max_measure < 3   THEN '2.5 - 3 cm'
            WHEN max_measure >= 3   AND max_measure < 4   THEN '3 - 4 cm'
            WHEN max_measure >= 4   AND max_measure < 5   THEN '4 - 5 cm'
            WHEN max_measure >= 5                          THEN '>= 5 cm'
            WHEN max_measure < 0                           THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_aaa
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '0 - 2.5 cm') AS "0 - 2.5 cm",
    MAX(counts) FILTER (WHERE interval = '2.5 - 3 cm') AS "2.5 - 3 cm",
    MAX(counts) FILTER (WHERE interval = '3 - 4 cm') AS "3 - 4 cm",
    MAX(counts) FILTER (WHERE interval = '4 - 5 cm') AS "4 - 5 cm",
    MAX(counts) FILTER (WHERE interval = '>= 5 cm') AS ">= 5 cm",
    MAX(counts) FILTER (WHERE interval = 'Status Post') AS "Status Post",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--LUNG
--NOTE: lung nodules are reported in mm. The CASE assumes max_measure is stored in mm.
--If this view stores max_measure in cm like the others, switch thresholds to 0.6 / 0.8 / 1.0.
--==================================================================
--exam
--drop table datamart.vr_lung_exam;
create table datamart.vr_lung_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_lt6mm	int
	,size_6_8mm	int
	,size_8_10mm	int
	,size_gt10mm	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_lung_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_lt6mm
	,size_6_8mm
	,size_8_10mm
	,size_gt10mm
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- max_measure is stored in cm; convert to mm (x10) before bucketing.
           when max_measure >=0 and max_measure * 10 < 6 then '< 6 mm'
           when max_measure * 10 >=6 and max_measure * 10 < 8 then '6 - 8 mm'
           when max_measure * 10 >=8 and max_measure * 10 <= 10 then '8 - 10 mm'
           when max_measure * 10 >10 then '> 10 mm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_lung
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '< 6 mm') AS "< 6 mm",
    MAX(counts) FILTER (WHERE interval = '6 - 8 mm') AS "6 - 8 mm",
    MAX(counts) FILTER (WHERE interval = '8 - 10 mm') AS "8 - 10 mm",
    MAX(counts) FILTER (WHERE interval = '> 10 mm') AS "> 10 mm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_lung_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_lt6mm
	,size_6_8mm
	,size_8_10mm
	,size_gt10mm
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- max_measure is stored in cm; convert to mm (x10) before bucketing.
           when max_measure >=0 and max_measure * 10 < 6 then '< 6 mm'
           when max_measure * 10 >=6 and max_measure * 10 < 8 then '6 - 8 mm'
           when max_measure * 10 >=8 and max_measure * 10 <= 10 then '8 - 10 mm'
           when max_measure * 10 >10 then '> 10 mm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_lung
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '< 6 mm') AS "< 6 mm",
    MAX(counts) FILTER (WHERE interval = '6 - 8 mm') AS "6 - 8 mm",
    MAX(counts) FILTER (WHERE interval = '8 - 10 mm') AS "8 - 10 mm",
    MAX(counts) FILTER (WHERE interval = '> 10 mm') AS "> 10 mm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_lung_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_lt6mm
	,size_6_8mm
	,size_8_10mm
	,size_gt10mm
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- max_measure is stored in cm; convert to mm (x10) before bucketing.
           when max_measure >=0 and max_measure * 10 < 6 then '< 6 mm'
           when max_measure * 10 >=6 and max_measure * 10 < 8 then '6 - 8 mm'
           when max_measure * 10 >=8 and max_measure * 10 <= 10 then '8 - 10 mm'
           when max_measure * 10 >10 then '> 10 mm'
        when max_measure <0 then 'Negative'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_lung
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '< 6 mm') AS "< 6 mm",
    MAX(counts) FILTER (WHERE interval = '6 - 8 mm') AS "6 - 8 mm",
    MAX(counts) FILTER (WHERE interval = '8 - 10 mm') AS "8 - 10 mm",
    MAX(counts) FILTER (WHERE interval = '> 10 mm') AS "> 10 mm",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_lung_patient;
create table datamart.vr_lung_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,negative	int
	,size_lt6mm	int
	,size_6_8mm	int
	,size_8_10mm	int
	,size_gt10mm	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_lung_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_lt6mm
	,size_6_8mm
	,size_8_10mm
	,size_gt10mm
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- max_measure is stored in cm; convert to mm (x10) before bucketing.
            WHEN max_measure >= 0  AND max_measure * 10 < 6  THEN '< 6 mm'
            WHEN max_measure * 10 >= 6  AND max_measure * 10 < 8  THEN '6 - 8 mm'
            WHEN max_measure * 10 >= 8  AND max_measure * 10 <= 10 THEN '8 - 10 mm'
            WHEN max_measure * 10 > 10                   THEN '> 10 mm'
            WHEN max_measure < 0                         THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM universityofcoloradohealth.vw_lung
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '< 6 mm') AS "< 6 mm",
    MAX(counts) FILTER (WHERE interval = '6 - 8 mm') AS "6 - 8 mm",
    MAX(counts) FILTER (WHERE interval = '8 - 10 mm') AS "8 - 10 mm",
    MAX(counts) FILTER (WHERE interval = '> 10 mm') AS "> 10 mm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_lung_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_lt6mm
	,size_6_8mm
	,size_8_10mm
	,size_gt10mm
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- max_measure is stored in cm; convert to mm (x10) before bucketing.
            WHEN max_measure >= 0  AND max_measure * 10 < 6  THEN '< 6 mm'
            WHEN max_measure * 10 >= 6  AND max_measure * 10 < 8  THEN '6 - 8 mm'
            WHEN max_measure * 10 >= 8  AND max_measure * 10 <= 10 THEN '8 - 10 mm'
            WHEN max_measure * 10 > 10                   THEN '> 10 mm'
            WHEN max_measure < 0                         THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM baptist.vw_lung
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '< 6 mm') AS "< 6 mm",
    MAX(counts) FILTER (WHERE interval = '6 - 8 mm') AS "6 - 8 mm",
    MAX(counts) FILTER (WHERE interval = '8 - 10 mm') AS "8 - 10 mm",
    MAX(counts) FILTER (WHERE interval = '> 10 mm') AS "> 10 mm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_lung_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,negative
	,size_lt6mm
	,size_6_8mm
	,size_8_10mm
	,size_gt10mm
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- max_measure is stored in cm; convert to mm (x10) before bucketing.
            WHEN max_measure >= 0  AND max_measure * 10 < 6  THEN '< 6 mm'
            WHEN max_measure * 10 >= 6  AND max_measure * 10 < 8  THEN '6 - 8 mm'
            WHEN max_measure * 10 >= 8  AND max_measure * 10 <= 10 THEN '8 - 10 mm'
            WHEN max_measure * 10 > 10                   THEN '> 10 mm'
            WHEN max_measure < 0                         THEN 'Negative'
        END AS interval,
        COUNT(DISTINCT (mrn, max_measure)) AS counts   -- unique patient+max_measure; two different max_measure values count as 2 patients
    FROM lpnt.vw_lung
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Negative') AS "Negative",
    MAX(counts) FILTER (WHERE interval = '< 6 mm') AS "< 6 mm",
    MAX(counts) FILTER (WHERE interval = '6 - 8 mm') AS "6 - 8 mm",
    MAX(counts) FILTER (WHERE interval = '8 - 10 mm') AS "8 - 10 mm",
    MAX(counts) FILTER (WHERE interval = '> 10 mm') AS "> 10 mm",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--LCS (Lung-RADS)
--NOTE: LCS buckets are Lung-RADS categories (from lung_rads_category), NOT sizes.
--Bare '4' is folded into the 4X bucket; 'N/A' and NULL map to 'Not Reported'.
--==================================================================
--exam
--drop table datamart.vr_lcs_exam;
create table datamart.vr_lcs_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,not_reported	int
	,rads_0	int
	,rads_1	int
	,rads_2	int
	,rads_3	int
	,rads_4a	int
	,rads_4b	int
	,rads_4x	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_lcs_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,rads_0
	,rads_1
	,rads_2
	,rads_3
	,rads_4a
	,rads_4b
	,rads_4x
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- Lung-RADS from lung_rads_category. Bare '4' folds into 4X;
           --   'N/A' and NULL fall through to 'Not Reported'.
           when lung_rads_category = '0'  then '0'
           when lung_rads_category = '1'  then '1'
           when lung_rads_category = '2'  then '2'
           when lung_rads_category = '3'  then '3'
           when lung_rads_category = '4A' then '4A'
           when lung_rads_category = '4B' then '4B'
           when lung_rads_category in ('4X','4') then '4X'
           else 'Not Reported'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_lcs
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = '0') AS "0",
    MAX(counts) FILTER (WHERE interval = '1') AS "1",
    MAX(counts) FILTER (WHERE interval = '2') AS "2",
    MAX(counts) FILTER (WHERE interval = '3') AS "3",
    MAX(counts) FILTER (WHERE interval = '4A') AS "4A",
    MAX(counts) FILTER (WHERE interval = '4B') AS "4B",
    MAX(counts) FILTER (WHERE interval = '4X') AS "4X",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_lcs_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,rads_0
	,rads_1
	,rads_2
	,rads_3
	,rads_4a
	,rads_4b
	,rads_4x
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- Lung-RADS from lung_rads_category. Bare '4' folds into 4X;
           --   'N/A' and NULL fall through to 'Not Reported'.
           when lung_rads_category = '0'  then '0'
           when lung_rads_category = '1'  then '1'
           when lung_rads_category = '2'  then '2'
           when lung_rads_category = '3'  then '3'
           when lung_rads_category = '4A' then '4A'
           when lung_rads_category = '4B' then '4B'
           when lung_rads_category in ('4X','4') then '4X'
           else 'Not Reported'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_lcs
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = '0') AS "0",
    MAX(counts) FILTER (WHERE interval = '1') AS "1",
    MAX(counts) FILTER (WHERE interval = '2') AS "2",
    MAX(counts) FILTER (WHERE interval = '3') AS "3",
    MAX(counts) FILTER (WHERE interval = '4A') AS "4A",
    MAX(counts) FILTER (WHERE interval = '4B') AS "4B",
    MAX(counts) FILTER (WHERE interval = '4X') AS "4X",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_lcs_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,rads_0
	,rads_1
	,rads_2
	,rads_3
	,rads_4a
	,rads_4b
	,rads_4x
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- Lung-RADS from lung_rads_category. Bare '4' folds into 4X;
           --   'N/A' and NULL fall through to 'Not Reported'.
           when lung_rads_category = '0'  then '0'
           when lung_rads_category = '1'  then '1'
           when lung_rads_category = '2'  then '2'
           when lung_rads_category = '3'  then '3'
           when lung_rads_category = '4A' then '4A'
           when lung_rads_category = '4B' then '4B'
           when lung_rads_category in ('4X','4') then '4X'
           else 'Not Reported'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_lcs
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = '0') AS "0",
    MAX(counts) FILTER (WHERE interval = '1') AS "1",
    MAX(counts) FILTER (WHERE interval = '2') AS "2",
    MAX(counts) FILTER (WHERE interval = '3') AS "3",
    MAX(counts) FILTER (WHERE interval = '4A') AS "4A",
    MAX(counts) FILTER (WHERE interval = '4B') AS "4B",
    MAX(counts) FILTER (WHERE interval = '4X') AS "4X",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_lcs_patient;
create table datamart.vr_lcs_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,not_reported	int
	,rads_0	int
	,rads_1	int
	,rads_2	int
	,rads_3	int
	,rads_4a	int
	,rads_4b	int
	,rads_4x	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_lcs_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,rads_0
	,rads_1
	,rads_2
	,rads_3
	,rads_4a
	,rads_4b
	,rads_4x
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- Bare '4' folds into 4X; 'N/A' and NULL fall through to 'Not Reported'.
            WHEN lung_rads_category = '0'  THEN '0'
            WHEN lung_rads_category = '1'  THEN '1'
            WHEN lung_rads_category = '2'  THEN '2'
            WHEN lung_rads_category = '3'  THEN '3'
            WHEN lung_rads_category = '4A' THEN '4A'
            WHEN lung_rads_category = '4B' THEN '4B'
            WHEN lung_rads_category IN ('4X','4') THEN '4X'
            ELSE 'Not Reported'
        END AS interval,
        COUNT(DISTINCT (mrn, lung_rads_category)) AS counts   -- unique patient+lung_rads_category; two different lung_rads_category values count as 2 patients
    FROM universityofcoloradohealth.vw_lcs
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = '0') AS "0",
    MAX(counts) FILTER (WHERE interval = '1') AS "1",
    MAX(counts) FILTER (WHERE interval = '2') AS "2",
    MAX(counts) FILTER (WHERE interval = '3') AS "3",
    MAX(counts) FILTER (WHERE interval = '4A') AS "4A",
    MAX(counts) FILTER (WHERE interval = '4B') AS "4B",
    MAX(counts) FILTER (WHERE interval = '4X') AS "4X",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_lcs_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,rads_0
	,rads_1
	,rads_2
	,rads_3
	,rads_4a
	,rads_4b
	,rads_4x
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- Bare '4' folds into 4X; 'N/A' and NULL fall through to 'Not Reported'.
            WHEN lung_rads_category = '0'  THEN '0'
            WHEN lung_rads_category = '1'  THEN '1'
            WHEN lung_rads_category = '2'  THEN '2'
            WHEN lung_rads_category = '3'  THEN '3'
            WHEN lung_rads_category = '4A' THEN '4A'
            WHEN lung_rads_category = '4B' THEN '4B'
            WHEN lung_rads_category IN ('4X','4') THEN '4X'
            ELSE 'Not Reported'
        END AS interval,
        COUNT(DISTINCT (mrn, lung_rads_category)) AS counts   -- unique patient+lung_rads_category; two different lung_rads_category values count as 2 patients
    FROM baptist.vw_lcs
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = '0') AS "0",
    MAX(counts) FILTER (WHERE interval = '1') AS "1",
    MAX(counts) FILTER (WHERE interval = '2') AS "2",
    MAX(counts) FILTER (WHERE interval = '3') AS "3",
    MAX(counts) FILTER (WHERE interval = '4A') AS "4A",
    MAX(counts) FILTER (WHERE interval = '4B') AS "4B",
    MAX(counts) FILTER (WHERE interval = '4X') AS "4X",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_lcs_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,rads_0
	,rads_1
	,rads_2
	,rads_3
	,rads_4a
	,rads_4b
	,rads_4x
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- Bare '4' folds into 4X; 'N/A' and NULL fall through to 'Not Reported'.
            WHEN lung_rads_category = '0'  THEN '0'
            WHEN lung_rads_category = '1'  THEN '1'
            WHEN lung_rads_category = '2'  THEN '2'
            WHEN lung_rads_category = '3'  THEN '3'
            WHEN lung_rads_category = '4A' THEN '4A'
            WHEN lung_rads_category = '4B' THEN '4B'
            WHEN lung_rads_category IN ('4X','4') THEN '4X'
            ELSE 'Not Reported'
        END AS interval,
        COUNT(DISTINCT (mrn, lung_rads_category)) AS counts   -- unique patient+lung_rads_category; two different lung_rads_category values count as 2 patients
    FROM lpnt.vw_lcs
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = '0') AS "0",
    MAX(counts) FILTER (WHERE interval = '1') AS "1",
    MAX(counts) FILTER (WHERE interval = '2') AS "2",
    MAX(counts) FILTER (WHERE interval = '3') AS "3",
    MAX(counts) FILTER (WHERE interval = '4A') AS "4A",
    MAX(counts) FILTER (WHERE interval = '4B') AS "4B",
    MAX(counts) FILTER (WHERE interval = '4X') AS "4X",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;


--==================================================================
--CALCIUM SCORE
--NOTE: severity tiers come from the calcium_score_verbal column (values: none,
--minimal, mild, moderate, severe, uncategorized, unknown). 'uncategorized',
--'unknown' and NULL map to 'Not Reported'.
--==================================================================
--exam
--drop table datamart.vr_cac_exam;
create table datamart.vr_cac_exam
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,not_reported	int
	,cac_none	int
	,cac_minimal	int
	,cac_mild	int
	,cac_moderate	int
	,cac_severe	int
	,total			int
	,quarter			char(2)
	,year			int
);
insert into vr_cac_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,cac_none
	,cac_minimal
	,cac_mild
	,cac_moderate
	,cac_severe
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- coronary calcium severity from calcium_score_verbal.
           --   'uncategorized', 'unknown' and NULL fall through to 'Not Reported'.
           when calcium_score_verbal = 'none'     then 'None'
           when calcium_score_verbal = 'minimal'  then 'Minimal'
           when calcium_score_verbal = 'mild'     then 'Mild'
           when calcium_score_verbal = 'moderate' then 'Moderate'
           when calcium_score_verbal = 'severe'   then 'Severe'
           else 'Not Reported'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	universityofcoloradohealth.vw_cac
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'uchealth',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = 'None') AS "None",
    MAX(counts) FILTER (WHERE interval = 'Minimal') AS "Minimal",
    MAX(counts) FILTER (WHERE interval = 'Mild') AS "Mild",
    MAX(counts) FILTER (WHERE interval = 'Moderate') AS "Moderate",
    MAX(counts) FILTER (WHERE interval = 'Severe') AS "Severe",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_cac_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,cac_none
	,cac_minimal
	,cac_mild
	,cac_moderate
	,cac_severe
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- coronary calcium severity from calcium_score_verbal.
           --   'uncategorized', 'unknown' and NULL fall through to 'Not Reported'.
           when calcium_score_verbal = 'none'     then 'None'
           when calcium_score_verbal = 'minimal'  then 'Minimal'
           when calcium_score_verbal = 'mild'     then 'Mild'
           when calcium_score_verbal = 'moderate' then 'Moderate'
           when calcium_score_verbal = 'severe'   then 'Severe'
           else 'Not Reported'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	baptist.vw_cac
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'baptist',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = 'None') AS "None",
    MAX(counts) FILTER (WHERE interval = 'Minimal') AS "Minimal",
    MAX(counts) FILTER (WHERE interval = 'Mild') AS "Mild",
    MAX(counts) FILTER (WHERE interval = 'Moderate') AS "Moderate",
    MAX(counts) FILTER (WHERE interval = 'Severe') AS "Severe",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

insert into vr_cac_exam(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,cac_none
	,cac_minimal
	,cac_mild
	,cac_moderate
	,cac_severe
	,total
	,quarter
	,year
)
WITH base_query AS (
select
    facility_name,
    procedure_name,
    procedure_code,
    CASE
           -- coronary calcium severity from calcium_score_verbal.
           --   'uncategorized', 'unknown' and NULL fall through to 'Not Reported'.
           when calcium_score_verbal = 'none'     then 'None'
           when calcium_score_verbal = 'minimal'  then 'Minimal'
           when calcium_score_verbal = 'mild'     then 'Mild'
           when calcium_score_verbal = 'moderate' then 'Moderate'
           when calcium_score_verbal = 'severe'   then 'Severe'
           else 'Not Reported'
       END Interval,
    COUNT(distinct exam_id) AS Counts
FROM
	lpnt.vw_cac
where 
	timestamp >= '2026-01-01' and timestamp < '2026-04-01'
GROUP BY
    facility_name,
    procedure_name,
    procedure_code,
    Interval
ORDER BY
    facility_name
)
select
	'lifepoint',
    base_query.facility_name,
    procedure_name,
    procedure_code,

    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = 'None') AS "None",
    MAX(counts) FILTER (WHERE interval = 'Minimal') AS "Minimal",
    MAX(counts) FILTER (WHERE interval = 'Mild') AS "Mild",
    MAX(counts) FILTER (WHERE interval = 'Moderate') AS "Moderate",
    MAX(counts) FILTER (WHERE interval = 'Severe') AS "Severe",
	SUM(counts),
	'Q1',
	2026
FROM base_query
GROUP BY base_query.facility_name,procedure_name, procedure_code
ORDER BY base_query.facility_name;

--patient
--drop table datamart.vr_cac_patient;
create table datamart.vr_cac_patient
(
	id INT GENERATED ALWAYS AS IDENTITY 
	,site_id	varchar(50)
	,facility_name	varchar(255)
	,procedure_name	varchar(255)
	,procedure_code	varchar(255)
	,not_reported	int
	,cac_none	int
	,cac_minimal	int
	,cac_mild	int
	,cac_moderate	int
	,cac_severe	int
	,total			int
	,quarter		char(2)
	,year			int
);
insert into vr_cac_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,cac_none
	,cac_minimal
	,cac_mild
	,cac_moderate
	,cac_severe
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- 'uncategorized', 'unknown' and NULL fall through to 'Not Reported'.
            WHEN calcium_score_verbal = 'none'     THEN 'None'
            WHEN calcium_score_verbal = 'minimal'  THEN 'Minimal'
            WHEN calcium_score_verbal = 'mild'     THEN 'Mild'
            WHEN calcium_score_verbal = 'moderate' THEN 'Moderate'
            WHEN calcium_score_verbal = 'severe'   THEN 'Severe'
            ELSE 'Not Reported'
        END AS interval,
        COUNT(DISTINCT (mrn, calcium_score_verbal)) AS counts   -- unique patient+calcium_score_verbal; two different calcium_score_verbal values count as 2 patients
    FROM universityofcoloradohealth.vw_cac
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'uchealth',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = 'None') AS "None",
    MAX(counts) FILTER (WHERE interval = 'Minimal') AS "Minimal",
    MAX(counts) FILTER (WHERE interval = 'Mild') AS "Mild",
    MAX(counts) FILTER (WHERE interval = 'Moderate') AS "Moderate",
    MAX(counts) FILTER (WHERE interval = 'Severe') AS "Severe",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_cac_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,cac_none
	,cac_minimal
	,cac_mild
	,cac_moderate
	,cac_severe
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- 'uncategorized', 'unknown' and NULL fall through to 'Not Reported'.
            WHEN calcium_score_verbal = 'none'     THEN 'None'
            WHEN calcium_score_verbal = 'minimal'  THEN 'Minimal'
            WHEN calcium_score_verbal = 'mild'     THEN 'Mild'
            WHEN calcium_score_verbal = 'moderate' THEN 'Moderate'
            WHEN calcium_score_verbal = 'severe'   THEN 'Severe'
            ELSE 'Not Reported'
        END AS interval,
        COUNT(DISTINCT (mrn, calcium_score_verbal)) AS counts   -- unique patient+calcium_score_verbal; two different calcium_score_verbal values count as 2 patients
    FROM baptist.vw_cac
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'baptist',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = 'None') AS "None",
    MAX(counts) FILTER (WHERE interval = 'Minimal') AS "Minimal",
    MAX(counts) FILTER (WHERE interval = 'Mild') AS "Mild",
    MAX(counts) FILTER (WHERE interval = 'Moderate') AS "Moderate",
    MAX(counts) FILTER (WHERE interval = 'Severe') AS "Severe",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

insert into vr_cac_patient(
	site_id
	,facility_name
	,procedure_name
	,procedure_code
	,not_reported
	,cac_none
	,cac_minimal
	,cac_mild
	,cac_moderate
	,cac_severe
	,total
	,quarter
	,year
)
WITH base_query AS (
    SELECT
        facility_name,
        procedure_name,
        procedure_code,
        CASE
            -- 'uncategorized', 'unknown' and NULL fall through to 'Not Reported'.
            WHEN calcium_score_verbal = 'none'     THEN 'None'
            WHEN calcium_score_verbal = 'minimal'  THEN 'Minimal'
            WHEN calcium_score_verbal = 'mild'     THEN 'Mild'
            WHEN calcium_score_verbal = 'moderate' THEN 'Moderate'
            WHEN calcium_score_verbal = 'severe'   THEN 'Severe'
            ELSE 'Not Reported'
        END AS interval,
        COUNT(DISTINCT (mrn, calcium_score_verbal)) AS counts   -- unique patient+calcium_score_verbal; two different calcium_score_verbal values count as 2 patients
    FROM lpnt.vw_cac
    where timestamp >= '2026-01-01' and timestamp < '2026-04-01'
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        interval
)
SELECT
    'lifepoint',
    facility_name,
    procedure_name,
    procedure_code,
    MAX(counts) FILTER (WHERE interval = 'Not Reported') AS "Not Reported",
    MAX(counts) FILTER (WHERE interval = 'None') AS "None",
    MAX(counts) FILTER (WHERE interval = 'Minimal') AS "Minimal",
    MAX(counts) FILTER (WHERE interval = 'Mild') AS "Mild",
    MAX(counts) FILTER (WHERE interval = 'Moderate') AS "Moderate",
    MAX(counts) FILTER (WHERE interval = 'Severe') AS "Severe",
    SUM(counts)                                          AS total,
    'Q1',
    2026
FROM base_query
GROUP BY facility_name, procedure_name, procedure_code
ORDER BY facility_name;

