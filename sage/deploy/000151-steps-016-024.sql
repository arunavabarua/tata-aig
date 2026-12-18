-- Step 16 of 25 (event 151, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT CAST(count(*) AS INT) AS id, 'gold read' AS note FROM tata_aig_lakehouse.gold.dim_policy
;

-- Step 17 of 25 (event 152, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT CAST(count(*) AS INT) AS id, 'silver read' AS note FROM tata_aig_lakehouse.silver.policy
;

-- Step 18 of 25 (event 153, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT CAST(count(*) AS INT) AS id, 'bronze read' AS note FROM tata_aig_lakehouse.bronze.genesis_policy
;

-- Step 19 of 25 (event 155, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT CAST(count(*) AS INT) AS id, 'genesis read' AS note FROM information_schema.tables
;

-- Step 20 of 25 (event 160, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT CAST(count(*) AS INT) AS id, 'bancs tables' AS note FROM information_schema.tables WHERE table_schema NOT IN ('information_schema','pg_catalog')
;

-- Step 21 of 25 (event 161, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT 0 AS id, left(string_agg(table_schema || '.' || table_name, ','), 400) AS note FROM information_schema.tables WHERE table_schema NOT IN ('information_schema','pg_catalog')
;

-- Step 22 of 25 (event 162, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT 0 AS id, left(string_agg(table_schema || '.' || table_name, ','), 400) AS note FROM information_schema.tables WHERE table_schema NOT IN ('information_schema','pg_catalog')
;

-- Step 23 of 25 (event 165, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT CAST(count(*) AS INT) AS id, 'genesis.policy' AS note FROM genesis.policy
;

-- Step 24 of 25 (event 166, target_load)
-- Source query only. The cross-database load must be orchestrated separately.
SELECT CAST(count(*) AS INT) AS id, 'bc.broker' AS note FROM brokerconnect.broker
;
