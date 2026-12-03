-- Load Baptist yearly HL7 export CSVs from S3 into EHRHUB.BAPTIST.HL7_MESSAGES.
-- Source: @EHRHUB.BAPTIST.BAPTIST_STAGE (s3://eon-snowflake-source/ehrhub/baptist/)
-- File headers (id, messageId, timeStamp, clientId, segmentDictionary.*, index) don't match
-- table column names, so columns are mapped by position. INDEX_NAME is derived from index
-- (e.g. 'hl7-baptist-yearly-2025' -> 'baptist-yearly-2025'), matching existing rows.
-- Update PATTERN for each new export. Run baptist_parsed_insert.sql afterwards.
-- NOTE: the 2025 export 20261029_101624 had only id/index populated; re-export before loading.

USE WAREHOUSE COMPUTE_WH;

-- 1) Pre-check: confirm the files actually carry data (expect non-NULL message_id/timestamp).
CREATE OR REPLACE TEMPORARY FILE FORMAT EHRHUB.BAPTIST.TMP_CSV
  TYPE = CSV SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"';

SELECT $1 AS id, $2 AS message_id, $3 AS timestamp, $54 AS pv1_3_4, $56 AS index
FROM @EHRHUB.BAPTIST.BAPTIST_STAGE
  (PATTERN => '.*hl7-baptist-yearly-2025_20261029_101624.*[.]csv',
   FILE_FORMAT => 'EHRHUB.BAPTIST.TMP_CSV')
LIMIT 10;

-- 2) Load.
COPY INTO EHRHUB.BAPTIST.HL7_MESSAGES
FROM (
  SELECT
    $56,                          -- INDEX
    $1,                           -- ID
    $2,                           -- MESSAGE_ID
    $3,                           -- TIMESTAMP
    $4,                           -- CLIENT_ID
    REPLACE($56, 'hl7-', ''),     -- INDEX_NAME
    $5, $6, $7, $8, $9,           -- MSH_*
    $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22, $23, $24, $25,
    $26, $27, $28, $29, $30, $31, $32, $33, $34, $35, $36,   -- OBR_*
    $37,                          -- OBX_1_3_1_1_1
    $38, $39, $40, $41, $42, $43, $44,                       -- ORC_*
    $45, $46, $47,                -- PID_*
    $48, $49, $50, $51, $52, $53, $54, $55                   -- PV1_*
  FROM @EHRHUB.BAPTIST.BAPTIST_STAGE
)
PATTERN = '.*hl7-baptist-yearly-2025_20261029_101624.*[.]csv'
FILE_FORMAT = (TYPE = CSV SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"'
               NULL_IF = ('\\N') EMPTY_FIELD_AS_NULL = TRUE)
FORCE = TRUE   -- files were previously loaded (then deleted); remove for first-time loads
ON_ERROR = ABORT_STATEMENT;

-- 3) Verify.
SELECT index, COUNT(*) AS n, MIN(timestamp), MAX(timestamp),
       COUNT(DISTINCT message_id) AS distinct_ids, COUNT_IF(message_id IS NULL) AS null_message_id
FROM EHRHUB.BAPTIST.HL7_MESSAGES
GROUP BY index;
