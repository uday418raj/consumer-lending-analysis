# Consumer Lending – MySQL Analysis

## 1. Overview

This folder contains the MySQL database schema, data loading scripts, post-load validation queries, and business analysis queries developed for the Consumer Lending project.

**Database:** MySQL 8.0

## 2. SQL Files

| File | Description |
|---|---|
| [01_sql_schema.sql](./01_sql_schema.sql) | Database and table schema creation |
| [02_sql_load_data.sql](./02_sql_load_data.sql) | Data loading scripts |
| [03_sql_post_load_validation.sql](./03_sql_post_load_validation.sql) | Post-load validation checks |
| [06_business_queries.sql](./06_business_queries.sql) | Business analysis queries |

## 3. SQL Workflow

1. Create the database and tables.
2. Load the prepared datasets.
3. Validate table row counts and data integrity.
4. Check primary key, foreign key, and unique key constraints.
5. Execute approved business analysis queries.
6. Review query outputs and business findings.

## 4. Validation Coverage

The post-load validation script includes:

- Table row counts
- NULL summary
- Exact duplicate checks
- Primary key integrity
- Foreign key integrity
- Unique key integrity
- Schema and data type validation
- Table structure inspection

## 5. Business Query Analysis

The business query file contains SQL analysis mapped to the approved business questions and KPI definitions.

The queries use SQL techniques including:

- Joins
- Aggregations
- Common Table Expressions (CTEs)
- Window functions
- Conditional calculations

## 6. Execution Environment

The SQL loading script references local CSV paths from the original development environment.

These paths are environment-specific and may require modification before execution on another computer.

The original datasets are not included in this repository.

## 7. Related Documentation

- [SQL Data Preparation Report](../07_documentation/02_SQL_Report.pdf)
- [SQL Data Type Mapping](../05_excel/reports/03_sql_data_type_mapping.xlsx)
- [SQL Relationship Model](../05_excel/reports/04_sql_relationship_model.xlsx)
- [Business Questions](../05_excel/reports/05_business_questions.xlsx)
- [Query Register](../05_excel/reports/06_query_register.xlsx)
- [Query Results](../05_excel/reports/07_query_results.xlsx)
