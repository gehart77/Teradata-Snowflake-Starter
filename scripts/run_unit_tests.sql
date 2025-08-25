-- Example unit test harness for translated SQL using TEMP tables
CREATE TEMP TABLE src(id NUMBER, amount NUMBER);
INSERT INTO src VALUES (1,10),(2,20);
-- TODO: call translated SQL and assert expected outputs
