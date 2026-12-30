-- ============================================================
-- MYSQL FINAL DATA LOAD VALIDATION
-- Generated automatically by the integrated Python pipeline
-- Execute in MySQL Workbench AFTER schema creation and data loading.
--
-- Query blocks: 8
-- 1. Table row counts
-- 2. NULL summary
-- 3. Exact duplicate rows
-- 4. Primary-key integrity
-- 5. Foreign-key integrity
-- 6. UNIQUE-key integrity
-- 7. Schema / data-type validation
-- 8. DESCRIBE tables
-- ============================================================

USE `goldman_sachs`;

-- ============================================================
-- QUERY 1: Table row counts
-- PURPOSE: Confirm that data has been loaded into every expected table.
-- SEVERITY: ERROR
-- ============================================================
SELECT 'customer' AS table_name, COUNT(*) AS row_count FROM `customer`
UNION ALL
SELECT 'loan' AS table_name, COUNT(*) AS row_count FROM `loan`
UNION ALL
SELECT 'state_region' AS table_name, COUNT(*) AS row_count FROM `state_region`;

-- ============================================================
-- QUERY 2: NULL summary
-- PURPOSE: Check whether unexpected NULL values appeared during MySQL loading.
-- SEVERITY: WARNING
-- ============================================================
SELECT 'customer' AS table_name, 'customer_id' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`customer_id` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`customer_id` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'emp_title' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`emp_title` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`emp_title` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'emp_length' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`emp_length` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`emp_length` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'home_ownership' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`home_ownership` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`home_ownership` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'annual_income' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`annual_income` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`annual_income` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'annual_income_joint' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`annual_income_joint` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`annual_income_joint` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'verification_status' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`verification_status` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`verification_status` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'zip_code' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`zip_code` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`zip_code` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'address_state' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`address_state` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`address_state` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'avg_current_balance' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`avg_current_balance` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`avg_current_balance` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'customer' AS table_name, 'total_current_balance' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`total_current_balance` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`total_current_balance` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `customer`
UNION ALL
SELECT 'loan' AS table_name, 'loan_id' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`loan_id` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`loan_id` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'customer_id' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`customer_id` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`customer_id` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'loan_status' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`loan_status` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`loan_status` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'loan_amount' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`loan_amount` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`loan_amount` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'state' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`state` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`state` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'region' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`region` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`region` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'funded_amount' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`funded_amount` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`funded_amount` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'term_months' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`term_months` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`term_months` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'interest_rate' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`interest_rate` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`interest_rate` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'installment' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`installment` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`installment` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'grade' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`grade` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`grade` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'issue_date' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`issue_date` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`issue_date` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'issue_year' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`issue_year` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`issue_year` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'payment_plan' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`payment_plan` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`payment_plan` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'type' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`type` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`type` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'purpose' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`purpose` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`purpose` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'description' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`description` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`description` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `loan`
UNION ALL
SELECT 'state_region' AS table_name, 'state' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`state` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`state` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `state_region`
UNION ALL
SELECT 'state_region' AS table_name, 'subregion' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`subregion` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`subregion` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `state_region`
UNION ALL
SELECT 'state_region' AS table_name, 'region' AS column_name, COUNT(*) AS total_rows, COALESCE(SUM(`region` IS NULL), 0) AS null_count, ROUND(100.0 * COALESCE(SUM(`region` IS NULL), 0) / NULLIF(COUNT(*), 0), 2) AS null_pct FROM `state_region`;

-- ============================================================
-- QUERY 3: Exact duplicate rows
-- PURPOSE: Check whether duplicate records appeared during MySQL loading.
-- SEVERITY: WARNING
-- ============================================================
SELECT 'customer' AS table_name, COUNT(*) AS duplicate_groups, COALESCE(SUM(n - 1), 0) AS duplicate_extra_rows FROM (SELECT `customer_id`, `emp_title`, `emp_length`, `home_ownership`, `annual_income`, `annual_income_joint`, `verification_status`, `zip_code`, `address_state`, `avg_current_balance`, `total_current_balance`, COUNT(*) AS n FROM `customer` GROUP BY `customer_id`, `emp_title`, `emp_length`, `home_ownership`, `annual_income`, `annual_income_joint`, `verification_status`, `zip_code`, `address_state`, `avg_current_balance`, `total_current_balance` HAVING COUNT(*) > 1) AS d
UNION ALL
SELECT 'loan' AS table_name, COUNT(*) AS duplicate_groups, COALESCE(SUM(n - 1), 0) AS duplicate_extra_rows FROM (SELECT `loan_id`, `customer_id`, `loan_status`, `loan_amount`, `state`, `region`, `funded_amount`, `term_months`, `interest_rate`, `installment`, `grade`, `issue_date`, `issue_year`, `payment_plan`, `type`, `purpose`, `description`, COUNT(*) AS n FROM `loan` GROUP BY `loan_id`, `customer_id`, `loan_status`, `loan_amount`, `state`, `region`, `funded_amount`, `term_months`, `interest_rate`, `installment`, `grade`, `issue_date`, `issue_year`, `payment_plan`, `type`, `purpose`, `description` HAVING COUNT(*) > 1) AS d
UNION ALL
SELECT 'state_region' AS table_name, COUNT(*) AS duplicate_groups, COALESCE(SUM(n - 1), 0) AS duplicate_extra_rows FROM (SELECT `state`, `subregion`, `region`, COUNT(*) AS n FROM `state_region` GROUP BY `state`, `subregion`, `region` HAVING COUNT(*) > 1) AS d;

-- ============================================================
-- QUERY 4: Primary-key integrity
-- PURPOSE: Verify that primary keys are populated and unique.
-- SEVERITY: ERROR
-- ============================================================
SELECT 'customer' AS table_name, 'customer_id' AS primary_key, COUNT(*) AS total_rows, COALESCE(SUM(`customer_id` IS NULL), 0) AS pk_null_rows, COUNT(*) - COUNT(DISTINCT CONCAT_WS(CHAR(31), `customer_id`)) AS duplicate_pk_difference FROM `customer`
UNION ALL
SELECT 'state_region' AS table_name, 'state' AS primary_key, COUNT(*) AS total_rows, COALESCE(SUM(`state` IS NULL), 0) AS pk_null_rows, COUNT(*) - COUNT(DISTINCT CONCAT_WS(CHAR(31), `state`)) AS duplicate_pk_difference FROM `state_region`
UNION ALL
SELECT 'loan' AS table_name, 'loan_id' AS primary_key, COUNT(*) AS total_rows, COALESCE(SUM(`loan_id` IS NULL), 0) AS pk_null_rows, COUNT(*) - COUNT(DISTINCT CONCAT_WS(CHAR(31), `loan_id`)) AS duplicate_pk_difference FROM `loan`;

-- ============================================================
-- QUERY 5: Foreign-key integrity
-- PURPOSE: Verify that child records reference valid parent records.
-- SEVERITY: ERROR
-- ============================================================
SELECT 'loan.customer_id -> customer.customer_id' AS relationship, COUNT(*) AS orphan_count FROM `loan` AS child LEFT JOIN `customer` AS parent ON child.`customer_id` = parent.`customer_id` WHERE child.`customer_id` IS NOT NULL AND parent.`customer_id` IS NULL
UNION ALL
SELECT 'loan.state -> state_region.state' AS relationship, COUNT(*) AS orphan_count FROM `loan` AS child LEFT JOIN `state_region` AS parent ON child.`state` = parent.`state` WHERE child.`state` IS NOT NULL AND parent.`state` IS NULL;

-- ============================================================
-- QUERY 6: Unique-key integrity
-- PURPOSE: Verify that declared UNIQUE KEY columns contain no duplicate non-NULL values.
-- SEVERITY: ERROR
-- ============================================================
SELECT 'loan' AS table_name, 'customer_id' AS unique_key, COUNT(*) AS total_rows, COALESCE(SUM(`customer_id` IS NULL), 0) AS null_count, COUNT(*) - COUNT(DISTINCT CONCAT_WS(CHAR(31), `customer_id`)) AS duplicate_difference FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'customer_id, issue_date' AS unique_key, COUNT(*) AS total_rows, COALESCE(SUM(`customer_id` IS NULL OR `issue_date` IS NULL), 0) AS null_count, COUNT(*) - COUNT(DISTINCT CONCAT_WS(CHAR(31), `customer_id`, `issue_date`)) AS duplicate_difference FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'customer_id, payment_plan' AS unique_key, COUNT(*) AS total_rows, COALESCE(SUM(`customer_id` IS NULL OR `payment_plan` IS NULL), 0) AS null_count, COUNT(*) - COUNT(DISTINCT CONCAT_WS(CHAR(31), `customer_id`, `payment_plan`)) AS duplicate_difference FROM `loan`
UNION ALL
SELECT 'loan' AS table_name, 'customer_id, type' AS unique_key, COUNT(*) AS total_rows, COALESCE(SUM(`customer_id` IS NULL OR `type` IS NULL), 0) AS null_count, COUNT(*) - COUNT(DISTINCT CONCAT_WS(CHAR(31), `customer_id`, `type`)) AS duplicate_difference FROM `loan`;

-- ============================================================
-- QUERY 7: Schema and data-type validation
-- PURPOSE: Confirm that loaded MySQL columns match the expected mapping.
-- SEVERITY: ERROR
-- ============================================================
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'customer_id' AS column_name, 'VARCHAR(500)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'customer_id' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'emp_title' AS column_name, 'VARCHAR(150)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'emp_title' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'emp_length' AS column_name, 'TINYINT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'emp_length' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'home_ownership' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'home_ownership' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'annual_income' AS column_name, 'DECIMAL(11,4)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'annual_income' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'annual_income_joint' AS column_name, 'DECIMAL(16,9)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'annual_income_joint' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'verification_status' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'verification_status' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'zip_code' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'zip_code' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'address_state' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'address_state' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'avg_current_balance' AS column_name, 'MEDIUMINT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'avg_current_balance' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'customer' AS table_name, 'total_current_balance' AS column_name, 'INT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'customer' AND COLUMN_NAME = 'total_current_balance' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'loan_id' AS column_name, 'MEDIUMINT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'loan_id' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'customer_id' AS column_name, 'VARCHAR(500)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'customer_id' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'loan_status' AS column_name, 'VARCHAR(100)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'loan_status' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'loan_amount' AS column_name, 'MEDIUMINT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'loan_amount' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'state' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'state' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'region' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'region' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'funded_amount' AS column_name, 'MEDIUMINT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'funded_amount' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'term_months' AS column_name, 'TINYINT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'term_months' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'interest_rate' AS column_name, 'DECIMAL(5,4)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'interest_rate' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'installment' AS column_name, 'DECIMAL(6,2)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'installment' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'grade' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'grade' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'issue_date' AS column_name, 'DATE' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'issue_date' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'issue_year' AS column_name, 'SMALLINT' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'issue_year' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'payment_plan' AS column_name, 'BOOLEAN' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'payment_plan' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'type' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'type' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'purpose' AS column_name, 'VARCHAR(100)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'purpose' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'loan' AS table_name, 'description' AS column_name, 'VARCHAR(150)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'loan' AND COLUMN_NAME = 'description' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'state_region' AS table_name, 'state' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'state_region' AND COLUMN_NAME = 'state' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'state_region' AS table_name, 'subregion' AS column_name, 'VARCHAR(100)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'state_region' AND COLUMN_NAME = 'subregion' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check
UNION ALL
SELECT type_check.table_name, type_check.column_name, type_check.expected_type, type_check.actual_type, CASE WHEN type_check.actual_type = type_check.expected_type THEN 'PASS' ELSE 'FAIL' END AS validation_status FROM (SELECT 'state_region' AS table_name, 'region' AS column_name, 'VARCHAR(50)' AS expected_type, COALESCE((SELECT UPPER(COLUMN_TYPE) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'state_region' AND COLUMN_NAME = 'region' LIMIT 1), 'COLUMN_NOT_FOUND') AS actual_type) AS type_check;

-- ============================================================
-- QUERY 8: DESCRIBE tables
-- PURPOSE: Review the actual structure, data types, NULL settings and key information of every loaded table.
-- SEVERITY: INFO
-- ============================================================
DESCRIBE `customer`;
DESCRIBE `loan`;
DESCRIBE `state_region`;