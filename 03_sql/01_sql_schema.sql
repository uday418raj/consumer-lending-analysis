-- ==================================================
-- UNIVERSAL MYSQL DATABASE SCHEMA
-- Generated automatically by Python
-- ==================================================

CREATE DATABASE IF NOT EXISTS `goldman_sachs` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE `goldman_sachs`;

-- Disable FK checks while rebuilding the schema.
SET FOREIGN_KEY_CHECKS = 0;


SET FOREIGN_KEY_CHECKS = 1;

-- TABLE: customer
CREATE TABLE `customer` (
    `customer_id` VARCHAR(500),
    `emp_title` VARCHAR(150),
    `emp_length` TINYINT,
    `home_ownership` VARCHAR(50),
    `annual_income` DECIMAL(11,4),
    `annual_income_joint` DECIMAL(16,9),
    `verification_status` VARCHAR(50),
    `zip_code` VARCHAR(50),
    `address_state` VARCHAR(50),
    `avg_current_balance` MEDIUMINT,
    `total_current_balance` INT,
    PRIMARY KEY (`customer_id`)
)
ENGINE=InnoDB
DEFAULT CHARACTER SET utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- TABLE: state_region
CREATE TABLE `state_region` (
    `state` VARCHAR(50),
    `subregion` VARCHAR(100),
    `region` VARCHAR(50),
    PRIMARY KEY (`state`)
)
ENGINE=InnoDB
DEFAULT CHARACTER SET utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- TABLE: loan
CREATE TABLE `loan` (
    `loan_id` MEDIUMINT,
    `customer_id` VARCHAR(500),
    `loan_status` VARCHAR(100),
    `loan_amount` MEDIUMINT,
    `state` VARCHAR(50),
    `region` VARCHAR(50),
    `funded_amount` MEDIUMINT,
    `term_months` TINYINT,
    `interest_rate` DECIMAL(5,4),
    `installment` DECIMAL(6,2),
    `grade` VARCHAR(50),
    `issue_date` DATE,
    `issue_year` SMALLINT,
    `payment_plan` BOOLEAN,
    `type` VARCHAR(50),
    `purpose` VARCHAR(100),
    `description` VARCHAR(150),
    PRIMARY KEY (`loan_id`)
    -- CONSTRAINT `uq_loan_customer_id` UNIQUE (`customer_id`),
   --  CONSTRAINT `uq_loan_customer_id_issue_date` UNIQUE (`customer_id`, `issue_date`),
    -- CONSTRAINT `uq_loan_customer_id_payment_plan` UNIQUE (`customer_id`, `payment_plan`),
   --  CONSTRAINT `uq_loan_customer_id_type` UNIQUE (`customer_id`, `type`)
)
ENGINE=InnoDB
DEFAULT CHARACTER SET utf8mb4
COLLATE=utf8mb4_unicode_ci;

-- ==================================================
-- FOREIGN KEY RELATIONSHIPS
-- ==================================================
ALTER TABLE `loan` ADD CONSTRAINT `fk_loan_customer_id` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`) ON UPDATE CASCADE ON DELETE RESTRICT;
ALTER TABLE `loan` ADD CONSTRAINT `fk_loan_state` FOREIGN KEY (`state`) REFERENCES `state_region` (`state`) ON UPDATE CASCADE ON DELETE RESTRICT;

