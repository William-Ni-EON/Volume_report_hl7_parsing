-- Load HL7 export CSVs for every site folder under s3://eon-snowflake-source/ehrhub/<site>/
-- into EHRHUB.<SITE>.HL7_MESSAGES. Creates the schema, stage and table for each new site.
-- Same positional mapping as uchealth/baptist/lifepoint *_hl7_messages_load.sql
-- (56 or 59 file cols -> 57 table cols, INDEX_NAME = index without 'hl7-').
-- No FORCE: re-running skips files already loaded, so it is safe to re-run when new files arrive.
-- Sites already loaded by their own scripts are skipped (skip_sites below).
-- Afterwards each new site still needs its own <site>_parsed_insert.sql (site-specific facility mapping).

USE ROLE EON_INTEGRATION_ADMIN;
USE WAREHOUSE COMPUTE_WH;

-- 1) Root stage (one-time)
CREATE STAGE IF NOT EXISTS EHRHUB.PUBLIC.EHRHUB_SOURCE_STAGE
  URL = 's3://eon-snowflake-source/ehrhub/'
  STORAGE_INTEGRATION = EON_S3;

CREATE FILE FORMAT IF NOT EXISTS EHRHUB.PUBLIC.HL7_CSV
  TYPE = CSV SKIP_HEADER = 1 FIELD_OPTIONALLY_ENCLOSED_BY = '"' ESCAPE_UNENCLOSED_FIELD = NONE
  NULL_IF = ('\\N') EMPTY_FIELD_AS_NULL = TRUE;

-- 2) Remove 2025 export rows (MESSAGE_ID/TIMESTAMP/CLIENT_ID mostly empty) from all non-skipped sites
EXECUTE IMMEDIATE $$
DECLARE
  skip_schemas ARRAY DEFAULT ARRAY_CONSTRUCT('UCHEALTH', 'UCHEALTH_TEST', 'BAPTIST', 'LIFEPOINT', 'LPNT');
  summary VARCHAR DEFAULT '';
  c CURSOR FOR SELECT table_schema FROM EHRHUB.INFORMATION_SCHEMA.TABLES WHERE table_name = 'HL7_MESSAGES' ORDER BY 1;
BEGIN
  FOR r IN c DO
    IF (NOT ARRAY_CONTAINS(r.table_schema::VARIANT, skip_schemas)) THEN
      EXECUTE IMMEDIATE 'DELETE FROM EHRHUB.' || r.table_schema || '.HL7_MESSAGES WHERE index LIKE ''hl7-%-2025''';
      IF (SQLROWCOUNT > 0) THEN
        summary := summary || r.table_schema || ': ' || SQLROWCOUNT || ' deleted; ';
      END IF;
    END IF;
  END FOR;
  RETURN IFF(summary = '', 'Nothing to delete', summary);
END;
$$;

-- 3) Discover + load
EXECUTE IMMEDIATE $$
DECLARE
  skip_sites ARRAY DEFAULT ARRAY_CONSTRUCT('uchealth', 'uchealth_test', 'baptist', 'lifepoint', 'lpnt');
  batch VARCHAR DEFAULT '';          -- optional export batch filter, e.g. '_20261102_064629'
  pattern VARCHAR;
  site VARCHAR;
  sch VARCHAR;
  stg VARCHAR;
  good_rows NUMBER;
  sample_rows NUMBER;
  rows_loaded NUMBER;
  summary VARCHAR DEFAULT '';
  rs RESULTSET;
BEGIN
  pattern := '.*hl7-.*' || batch || '.*[.]csv';

  LIST @EHRHUB.PUBLIC.EHRHUB_SOURCE_STAGE PATTERN = '.*[.]csv';
  rs := (SELECT DISTINCT LOWER(SPLIT_PART(REGEXP_SUBSTR("name", 'ehrhub/(.*)$', 1, 1, 'e'), '/', 1)) AS site
         FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()))
         ORDER BY 1);

  FOR rec IN rs DO
    site := rec.site;
    IF (site IS NULL OR site = '' OR ARRAY_CONTAINS(site::VARIANT, skip_sites)) THEN
      CONTINUE;
    END IF;
    sch := 'EHRHUB.' || UPPER(REPLACE(site, '-', '_'));
    stg := sch || '.' || UPPER(REPLACE(site, '-', '_')) || '_STAGE';

    BEGIN
      EXECUTE IMMEDIATE 'CREATE SCHEMA IF NOT EXISTS ' || sch;
      EXECUTE IMMEDIATE 'CREATE STAGE IF NOT EXISTS ' || stg
        || ' URL = ''s3://eon-snowflake-source/ehrhub/' || site || '/'' STORAGE_INTEGRATION = EON_S3';
      EXECUTE IMMEDIATE 'CREATE TABLE IF NOT EXISTS ' || sch || '.HL7_MESSAGES LIKE EHRHUB.UCHEALTH.HL7_MESSAGES';

      -- Layout check. Both layouts share cols 1-55, only the index position differs:
      --   56 cols: index in col 56, nothing in col 57
      --   59 cols: cols 56-58 = messageId/timeStamp/clientId duplicates, index in col 59, nothing in col 60
      EXECUTE IMMEDIATE 'SELECT COUNT_IF(($56 LIKE ''hl7-%'' AND $57 IS NULL) OR ($59 LIKE ''hl7-%'' AND $60 IS NULL)), COUNT(*)'
        || ' FROM (SELECT $56, $57, $59, $60 FROM @' || stg
        || ' (PATTERN => ''' || pattern || ''', FILE_FORMAT => ''EHRHUB.PUBLIC.HL7_CSV'') LIMIT 1000)';
      SELECT $1, $2 INTO :good_rows, :sample_rows FROM TABLE(RESULT_SCAN(LAST_QUERY_ID()));

      IF (sample_rows = 0) THEN
        summary := summary || site || ': no matching files; ';
      ELSEIF (good_rows < sample_rows) THEN
        summary := summary || site || ': SKIPPED, layout mismatch (' || good_rows || '/' || sample_rows || ' sample rows OK); ';
      ELSE
        EXECUTE IMMEDIATE 'COPY INTO ' || sch || '.HL7_MESSAGES FROM (SELECT IFF($59 LIKE ''hl7-%'', $59, $56), $1, $2, $3, $4, '
          || 'REPLACE(IFF($59 LIKE ''hl7-%'', $59, $56), ''hl7-'', ''''), '
          || '$5, $6, $7, $8, $9, $10, $11, $12, $13, $14, $15, $16, $17, $18, $19, $20, $21, $22, $23, $24, $25, $26, $27, $28, '
          || '$29, $30, $31, $32, $33, $34, $35, $36, $37, $38, $39, $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $50, '
          || '$51, $52, $53, $54, $55 FROM @' || stg || ')'
          || ' PATTERN = ''' || pattern || ''''
          || ' FILE_FORMAT = (FORMAT_NAME = ''EHRHUB.PUBLIC.HL7_CSV'') ON_ERROR = ABORT_STATEMENT';
        rows_loaded := SQLROWCOUNT;
        summary := summary || site || ': ' || COALESCE(rows_loaded, 0) || ' rows loaded; ';
      END IF;
    EXCEPTION
      WHEN OTHER THEN
        summary := summary || site || ': ERROR ' || SQLERRM || '; ';
    END;
  END FOR;

  RETURN IFF(summary = '', 'No new sites found', summary);
END;
$$;

-- 4) Verify (lists every HL7_MESSAGES table; run the per-table check below for new schemas)
SELECT table_schema, row_count, last_altered
FROM EHRHUB.INFORMATION_SCHEMA.TABLES
WHERE table_name = 'HL7_MESSAGES'
ORDER BY 1;

-- Per new site (replace <SITE>):
-- SELECT index, COUNT(*) AS n, MIN(timestamp), MAX(timestamp),
--        COUNT(DISTINCT message_id) AS distinct_ids, COUNT_IF(message_id IS NULL) AS null_message_id
-- FROM EHRHUB.<SITE>.HL7_MESSAGES GROUP BY index ORDER BY index;
