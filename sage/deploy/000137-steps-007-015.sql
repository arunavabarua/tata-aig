-- Step 7 of 25 (event 137, target_write)
UPDATE tata_aig_lakehouse.gold.smoke_test_20261218 SET note = 'updated' WHERE id = 1
;

-- Step 8 of 25 (event 138, target_write)
UPDATE tata_aig_lakehouse.silver.smoke_test_20261218 SET note = 'updated' WHERE id = 1
;

-- Step 9 of 25 (event 139, target_write)
UPDATE tata_aig_lakehouse.bronze.smoke_test_20261218 SET note = 'updated' WHERE id = 1
;

-- Step 10 of 25 (event 140, target_write)
MERGE INTO tata_aig_lakehouse.gold.smoke_test_20261218 t USING (SELECT 2 AS id, 'merged' AS note) s ON t.id = s.id WHEN MATCHED THEN UPDATE SET note = s.note WHEN NOT MATCHED THEN INSERT (id, note) VALUES (s.id, s.note)
;

-- Step 11 of 25 (event 141, target_write)
ALTER TABLE tata_aig_lakehouse.gold.smoke_test_20261218 ADD COLUMN extra STRING
;

-- Step 12 of 25 (event 142, target_write)
DROP TABLE tata_aig_lakehouse.gold.smoke_test_20261218
;

-- Step 13 of 25 (event 143, target_write)
DROP TABLE tata_aig_lakehouse.silver.smoke_test_20261218
;

-- Step 14 of 25 (event 144, target_write)
DROP TABLE tata_aig_lakehouse.bronze.smoke_test_20261218
;

-- Step 15 of 25 (event 150, target_write)
CREATE TABLE tata_aig_lakehouse.gold.smoke_test_20261218 (id INT, note STRING)
;
