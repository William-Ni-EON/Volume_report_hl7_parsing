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
	timestamp between '1/1/2026' and '3/31/2026'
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
where timestamp between '1/1/2026' and '3/31/2026'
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
where timestamp between '1/1/2026' and '3/31/2026'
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
WITH latest_exam AS (
    -- one row per patient per group: their most recent exam
    SELECT
        mrn,
        facility_name,
        procedure_name,
        procedure_code,
        max_measure,
        ROW_NUMBER() OVER (
            PARTITION BY mrn, facility_name, procedure_name, procedure_code
            ORDER BY "timestamp" DESC, exam_id DESC   -- exam_id breaks ties
        ) AS rn
    FROM universityofcoloradohealth.vw_pancreas
    where timestamp between '1/1/2026' and '3/31/2026'
),
base_query AS (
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
        COUNT(DISTINCT mrn) AS counts          -- patients, not exams
    FROM latest_exam
    WHERE rn = 1                               -- keep only the latest exam
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        Interval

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
WITH latest_exam AS (
    -- one row per patient per group: their most recent exam
    SELECT
        mrn,
        facility_name,
        procedure_name,
        procedure_code,
        max_measure,
        ROW_NUMBER() OVER (
            PARTITION BY mrn, facility_name, procedure_name, procedure_code
            ORDER BY "timestamp" DESC, exam_id DESC   -- exam_id breaks ties
        ) AS rn
    FROM baptist.vw_pancreas
    where timestamp between '1/1/2026' and '3/31/2026'
),
base_query AS (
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
        COUNT(DISTINCT mrn) AS counts          -- patients, not exams
    FROM latest_exam
    WHERE rn = 1                               -- keep only the latest exam
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        Interval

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
WITH latest_exam AS (
    -- one row per patient per group: their most recent exam
    SELECT
        mrn,
        facility_name,
        procedure_name,
        procedure_code,
        max_measure,
        ROW_NUMBER() OVER (
            PARTITION BY mrn, facility_name, procedure_name, procedure_code
            ORDER BY "timestamp" DESC, exam_id DESC   -- exam_id breaks ties
        ) AS rn
    FROM lpnt.vw_pancreas
    where timestamp between '1/1/2026' and '3/31/2026'
),
base_query AS (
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
        COUNT(DISTINCT mrn) AS counts          -- patients, not exams
    FROM latest_exam
    WHERE rn = 1                               -- keep only the latest exam
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        Interval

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
	timestamp between '1/1/2026' and '3/31/2026'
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
	timestamp between '1/1/2026' and '3/31/2026'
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
WITH latest_exam AS (
    -- one row per patient per group: their most recent exam
    SELECT
        mrn,
        facility_name,
        procedure_name,
        procedure_code,
        max_measure,
        ROW_NUMBER() OVER (
            PARTITION BY mrn, facility_name, procedure_name, procedure_code
            ORDER BY "timestamp" DESC, exam_id DESC   -- exam_id breaks ties
        ) AS rn
    FROM universityofcoloradohealth.vw_pancreas
    where timestamp between '1/1/2026' and '3/31/2026'
),
base_query AS (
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
        COUNT(DISTINCT mrn) AS counts          -- patients, not exams
    FROM latest_exam
    WHERE rn = 1                               -- keep only the latest exam
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        Interval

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
WITH latest_exam AS (
    -- one row per patient per group: their most recent exam
    SELECT
        mrn,
        facility_name,
        procedure_name,
        procedure_code,
        max_measure,
        ROW_NUMBER() OVER (
            PARTITION BY mrn, facility_name, procedure_name, procedure_code
            ORDER BY "timestamp" DESC, exam_id DESC   -- exam_id breaks ties
        ) AS rn
    FROM baptist.vw_pancreas
    where timestamp between '1/1/2026' and '3/31/2026'
),
base_query AS (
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
        COUNT(DISTINCT mrn) AS counts          -- patients, not exams
    FROM latest_exam
    WHERE rn = 1                               -- keep only the latest exam
    GROUP BY
        facility_name,
        procedure_name,
        procedure_code,
        Interval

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