-- Example Snowflake DDL template produced by the DDL Mapper
CREATE OR REPLACE TABLE <db>.<schema>.<table_name> (
  id NUMBER,
  created_at TIMESTAMP_NTZ,
  value NUMBER
);
-- Consider CLUSTER BY (<column>) only for large, range-scanned tables.
