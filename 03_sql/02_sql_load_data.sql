-- ==================================================
-- MYSQL DATA LOADING SCRIPT
-- ==================================================

USE `goldman_sachs`;

SET FOREIGN_KEY_CHECKS = 0;

-- TABLE: customer
LOAD DATA LOCAL INFILE 'D:/Projects/goldman_sachs/03_mysql/csv/customer.csv'
INTO TABLE `customer`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@load_0, @load_1, @load_2, @load_3, @load_4, @load_5, @load_6, @load_7, @load_8, @load_9, @load_10)
SET
    `customer_id` = NULLIF(@load_0, ''),
    `emp_title` = NULLIF(@load_1, ''),
    `emp_length` = NULLIF(@load_2, ''),
    `home_ownership` = NULLIF(@load_3, ''),
    `annual_income` = NULLIF(@load_4, ''),
    `annual_income_joint` = NULLIF(@load_5, ''),
    `verification_status` = NULLIF(@load_6, ''),
    `zip_code` = NULLIF(@load_7, ''),
    `address_state` = NULLIF(@load_8, ''),
    `avg_current_balance` = NULLIF(@load_9, ''),
    `total_current_balance` = NULLIF(@load_10, '');

-- TABLE: state_region
LOAD DATA LOCAL INFILE 'D:/Projects/goldman_sachs/03_mysql/csv/state_region.csv'
INTO TABLE `state_region`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@load_0, @load_1, @load_2)
SET
    `state` = NULLIF(@load_0, ''),
    `subregion` = NULLIF(@load_1, ''),
    `region` = NULLIF(@load_2, '');

-- TABLE: loan
LOAD DATA LOCAL INFILE 'D:/Projects/goldman_sachs/03_mysql/csv/loan.csv'
INTO TABLE `loan`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(@load_0, @load_1, @load_2, @load_3, @load_4, @load_5, @load_6, @load_7, @load_8, @load_9, @load_10, @load_11, @load_12, @load_13, @load_14, @load_15, @load_16)
SET
    `loan_id` = NULLIF(@load_0, ''),
    `customer_id` = NULLIF(@load_1, ''),
    `loan_status` = NULLIF(@load_2, ''),
    `loan_amount` = NULLIF(@load_3, ''),
    `state` = NULLIF(@load_4, ''),
    `region` = NULLIF(@load_5, ''),
    `funded_amount` = NULLIF(@load_6, ''),
    `term_months` = NULLIF(@load_7, ''),
    `interest_rate` = NULLIF(@load_8, ''),
    `installment` = NULLIF(@load_9, ''),
    `grade` = NULLIF(@load_10, ''),
    `issue_date` = NULLIF(@load_11, ''),
    `issue_year` = NULLIF(@load_12, ''),
    `payment_plan` = NULLIF(@load_13, ''),
    `type` = NULLIF(@load_14, ''),
    `purpose` = NULLIF(@load_15, ''),
    `description` = NULLIF(@load_16, '');

SET FOREIGN_KEY_CHECKS = 1;
