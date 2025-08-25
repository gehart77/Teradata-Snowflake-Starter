-- Compare aggregates side by side
WITH src AS (
  SELECT COUNT(*) AS rows, MIN(<col>) AS min_c, MAX(<col>) AS max_c FROM <SRC_DB>.<SRC_SCHEMA>.<SRC_TABLE>
),
tgt AS (
  SELECT COUNT(*) AS rows, MIN(<col>) AS min_c, MAX(<col>) AS max_c FROM <TGT_DB>.<TGT_SCHEMA>.<TGT_TABLE>
)
SELECT 'rows' AS check, src.rows AS source, tgt.rows AS target, (src.rows = tgt.rows) AS match FROM src, tgt
UNION ALL
SELECT 'min(<col>)', src.min_c, tgt.min_c, (src.min_c = tgt.min_c) FROM src, tgt
UNION ALL
SELECT 'max(<col>)', src.max_c, tgt.max_c, (src.max_c = tgt.max_c) FROM src, tgt;
