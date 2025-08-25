-- Minimal DQ checks (Snowflake side)
SELECT COUNT(*) AS rowcount FROM <db>.<schema>.<table>;
SELECT MIN(<col>), MAX(<col>) FROM <db>.<schema>.<table>;
SELECT COUNT(DISTINCT <key_col>) FROM <db>.<schema>.<table>;
SELECT <dim>, SUM(<metric>) FROM <db>.<schema>.<table> GROUP BY 1;
