/*
PROJECT: Consumer Finance | MySQL 8.0
Inputs: 03 data type mapping, 04 relationship model, 05 approved business questions.
All 13 BQs are marked Approved. OD-01 through OD-10 were answered "use default suggestions".
All statements are read-only. No set-combination operators are used.
*/

-- ============================================================
-- SQ-001 | BQ-001 | KPI-001
-- Purpose: Regional borrower profile and prime/sub-prime loan mix.
-- Grain: One row per loan.region.
-- Assumptions: loan.region is the approved region field; customer count is distinct.
-- ============================================================
WITH regional_base AS (
    SELECT
        l.region,
        l.loan_id,
        l.grade,
        c.customer_id,
        c.annual_income
    FROM loan AS l
    INNER JOIN customer AS c
        ON l.customer_id = c.customer_id
),
regional_metrics AS (
    SELECT
        region,
        COUNT(DISTINCT customer_id) AS unique_customers,
        ROUND(AVG(annual_income),2) AS avg_annual_income_usd,
        COUNT(loan_id) AS total_loans,
        SUM(CASE WHEN grade IN ('A', 'B') THEN 1 ELSE 0 END) AS prime_loans,
        SUM(CASE WHEN grade IN ('E', 'F', 'G') THEN 1 ELSE 0 END) AS subprime_loans
    FROM regional_base
    GROUP BY region
)
SELECT
    region,
    unique_customers,
    avg_annual_income_usd,
    total_loans,
    ROUND(100.0 * prime_loans / NULLIF(total_loans, 0), 2) AS prime_share_pct,
    ROUND(100.0 * subprime_loans / NULLIF(total_loans, 0), 2) AS subprime_share_pct
FROM regional_metrics
ORDER BY prime_share_pct DESC, region;


-- ============================================================
-- SQ-002 | BQ-002 | KPI-002
-- Purpose: Loan status mix.
-- Grain: One row per loan_status.
-- Assumptions: Status definitions are used exactly as approved.
-- ============================================================
WITH portfolio_totals AS (
    SELECT COUNT(*) AS all_loans
    FROM loan
)
SELECT
    l.loan_status,
    COUNT(*) AS loan_count,
    ROUND(100.0 * COUNT(*) / NULLIF(MAX(pt.all_loans), 0), 2) AS share_of_all_loans_pct
FROM loan AS l
CROSS JOIN portfolio_totals AS pt
GROUP BY l.loan_status
ORDER BY loan_count DESC, l.loan_status;

-- SQ-002 | BQ-002 | KPI-002 | Portfolio denominator comparison.
-- Grain: One portfolio row.
WITH portfolio_totals AS (
    SELECT
        COUNT(*) AS all_loans,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loans,
        SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loans
    FROM loan
)
SELECT
    all_loans,
    bad_loans,
    resolved_loans,
    ROUND(100.0 * bad_loans / NULLIF(all_loans, 0), 2) AS bad_loan_rate_all_loans_pct,
    ROUND(100.0 * bad_loans / NULLIF(resolved_loans, 0), 2) AS bad_loan_rate_resolved_pct,
    'All-loan denominator includes unresolved open loans; resolved denominator excludes them.' AS denominator_explanation
FROM portfolio_totals;


-- ============================================================
-- SQ-003 | BQ-003 | KPI-003
-- Purpose: Test supplied binary high-risk definition against bad-loan outcomes.
-- Grain: One row per risk_flag.
-- Assumptions: High if grade E-G OR PTI > 15% OR currently delinquent.
-- ============================================================
WITH borrower_loan AS (
    SELECT
        l.loan_id,
        l.grade,
        l.loan_status,
        l.funded_amount,
        l.installment,
        c.annual_income,
        l.installment * 12.0 / NULLIF(c.annual_income, 0) AS pti_ratio
    FROM loan AS l
    INNER JOIN customer AS c
        ON l.customer_id = c.customer_id
),
risk_flagged AS (
    SELECT
        *,
        CASE
            WHEN grade IN ('E', 'F', 'G')
              OR pti_ratio > 0.15
              OR loan_status IN ('In Grace Period', 'Late (16-30 days)', 'Late (31-120 days)')
            THEN 'High'
            ELSE 'Other'
        END AS risk_flag
    FROM borrower_loan
)
SELECT
    risk_flag,
    COUNT(*) AS loan_count,
    SUM(funded_amount) AS total_funded_amount_usd,
    SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loan_count,
    SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loan_count,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END), 0),
        2
    ) AS bad_loan_rate_resolved_pct
FROM risk_flagged
GROUP BY risk_flag
ORDER BY CASE risk_flag WHEN 'High' THEN 1 ELSE 2 END;


-- ============================================================
-- SQ-004 | BQ-004 | KPI-004
-- Purpose: Rank eligible states by resolved-loan bad rate and compare pricing/amount.
-- Grain: One row per eligible state; low/high ranks identify both tails.
-- Assumptions: At least 500 loans; ROW_NUMBER returns exactly five per tail where possible.
-- ============================================================
WITH state_metrics AS (
    SELECT
        state,
        COUNT(*) AS loan_count,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loans,
        SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loans,
        ROUND(AVG(loan_amount),2) AS avg_loan_amount_usd,
        round(100*AVG(interest_rate),2) AS avg_interest_rate
    FROM loan
    GROUP BY state
    HAVING COUNT(*) >= 500
),
state_rates AS (
    SELECT
        *,
        round(100.0 * bad_loans / NULLIF(resolved_loans, 0),2) AS bad_loan_rate_pct
    FROM state_metrics
),
ranked_states AS (
    SELECT
        *,
        ROW_NUMBER() OVER (ORDER BY bad_loan_rate_pct ASC, state) AS lowest_rate_rank,
        ROW_NUMBER() OVER (ORDER BY bad_loan_rate_pct DESC, state) AS highest_rate_rank
    FROM state_rates
)
SELECT
    state,
    loan_count,
    bad_loan_rate_pct,
    avg_loan_amount_usd,
    avg_interest_rate,
    lowest_rate_rank,
    highest_rate_rank,
    CASE
        WHEN lowest_rate_rank <= 5 THEN 'LOWEST_5'
        WHEN highest_rate_rank <= 5 THEN 'HIGHEST_5'
    END AS state_group
FROM ranked_states
WHERE lowest_rate_rank <= 5 OR highest_rate_rank <= 5
ORDER BY state_group, bad_loan_rate_pct;


-- ============================================================
-- SQ-005 | BQ-005 | KPI-005
-- Purpose: Annual originations/funding growth and 2015-2019 purpose funding growth.
-- Grain: Annual row; separate purpose row for endpoint comparison.
-- Assumptions: Compare endpoints only when both years exist and 2015 base > 0.
-- ============================================================
WITH annual_totals AS (
    SELECT
        issue_year,
        COUNT(*) AS loan_count,
        SUM(funded_amount) AS funded_amount_usd
    FROM loan
    GROUP BY issue_year
),
annual_growth AS (
    SELECT
        issue_year,
        loan_count,
        funded_amount_usd,
        LAG(loan_count) OVER (ORDER BY issue_year) AS prior_year_loan_count,
        LAG(funded_amount_usd) OVER (ORDER BY issue_year) AS prior_year_funded_amount
    FROM annual_totals
)
SELECT
    issue_year,
    loan_count,
    funded_amount_usd,
    ROUND(100.0 * (loan_count - prior_year_loan_count) / NULLIF(prior_year_loan_count, 0), 2) AS loan_count_yoy_growth_pct,
    ROUND(100.0 * (funded_amount_usd - prior_year_funded_amount) / NULLIF(prior_year_funded_amount, 0), 2) AS funded_amount_yoy_growth_pct
FROM annual_growth
ORDER BY issue_year;

-- SQ-005 | BQ-005 | KPI-005 | Purpose funded-amount growth, 2015 vs 2019.
-- Grain: One row per purpose.
WITH purpose_endpoints AS (
    SELECT
        purpose,
        SUM(CASE WHEN issue_year = 2015 THEN funded_amount ELSE 0 END) AS funded_2015,
        SUM(CASE WHEN issue_year = 2019 THEN funded_amount ELSE 0 END) AS funded_2019,
        SUM(CASE WHEN issue_year = 2015 THEN 1 ELSE 0 END) AS loans_2015,
        SUM(CASE WHEN issue_year = 2019 THEN 1 ELSE 0 END) AS loans_2019
    FROM loan
    WHERE issue_year IN (2015, 2019)
    GROUP BY purpose
)
SELECT
    purpose,
    loans_2015,
    funded_2015 AS funded_amount_2015_usd,
    loans_2019,
    funded_2019 AS funded_amount_2019_usd,
    ROUND(100.0 * (funded_2019 - funded_2015) / NULLIF(funded_2015, 0), 2) AS funded_amount_growth_2015_2019_pct
FROM purpose_endpoints
WHERE loans_2015 > 0 AND loans_2019 > 0 AND funded_2015 > 0
ORDER BY funded_amount_growth_2015_2019_pct DESC, purpose;


-- ============================================================
-- SQ-006 | BQ-006 | KPI-006
-- Purpose: Compare repayment and bad-loan rates by home ownership and verification.
-- Grain: One row per segment value; two result sets preserve separate dimensions.
-- Assumptions: Repayment/bad rates use resolved loans as denominator.
-- ============================================================
WITH joined_loans AS (
    SELECT
        c.home_ownership,
        c.verification_status,
        l.loan_amount,
        l.loan_status
    FROM loan AS l
    INNER JOIN customer AS c
        ON l.customer_id = c.customer_id
)
SELECT
    home_ownership AS segment,
    COUNT(*) AS loan_count,
    round(AVG(loan_amount),2) AS avg_loan_amount_usd,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END), 0),
        2
    ) AS repayment_rate_pct,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END), 0),
        2
    ) AS bad_loan_rate_pct
FROM joined_loans
GROUP BY home_ownership
ORDER BY loan_count DESC;

-- SQ-006 | BQ-006 | KPI-006 | Verification status result set.
WITH joined_loans AS (
    SELECT
        c.verification_status,
        l.loan_amount,
        l.loan_status
    FROM loan AS l
    INNER JOIN customer AS c
        ON l.customer_id = c.customer_id
)
SELECT
    verification_status AS segment,
    COUNT(*) AS loan_count,
    round(AVG(loan_amount),2) AS avg_loan_amount_usd,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END), 0),
        2
    ) AS repayment_rate_pct,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END), 0),
        2
    ) AS bad_loan_rate_pct
FROM joined_loans
GROUP BY verification_status
ORDER BY loan_count DESC;


-- ============================================================
-- SQ-007 | BQ-007 | KPI-007
-- Purpose: Average interest rate by grade, purpose, and region; grade-level risk/pricing.
-- Grain: Three result sets, each at its own dimension grain.
-- Assumptions: Interest rate displayed in stored units; no rescaling.
-- ============================================================
-- Result set 1: by grade, including bad-loan rate.
WITH grade_metrics AS (
    SELECT
        grade,
        round(100*AVG(interest_rate),2) AS avg_interest_rate,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loans,
        SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loans
    FROM loan
    GROUP BY grade
)
SELECT
    grade,
    avg_interest_rate,
    ROUND(100.0 * bad_loans / NULLIF(resolved_loans, 0), 2) AS bad_loan_rate_pct
FROM grade_metrics
ORDER BY grade;

-- Result set 2: by purpose.
WITH purpose_pricing AS (
    SELECT purpose, round(100*AVG(interest_rate),2) AS avg_interest_rate
    FROM loan
    GROUP BY purpose
)
SELECT purpose, avg_interest_rate
FROM purpose_pricing
ORDER BY avg_interest_rate DESC, purpose;

-- Result set 3: by region.
WITH region_pricing AS (
    SELECT region, round(100*AVG(interest_rate),2) AS avg_interest_rate
    FROM loan
    GROUP BY region
)
SELECT region, avg_interest_rate
FROM region_pricing
ORDER BY avg_interest_rate DESC, region;


-- ============================================================
-- SQ-008 | BQ-008 | KPI-008
-- Purpose: Rank loan purposes by scale, bad-loan rate and gross principal lost share.
-- Grain: One row per purpose.
-- Assumptions: Principal lost = funded amount for bad loans; no recoveries available.
-- ============================================================
WITH purpose_metrics AS (
    SELECT
        purpose,
        COUNT(*) AS loan_count,
        SUM(funded_amount) AS funded_amount_usd,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loans,
        SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loans,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN funded_amount ELSE 0 END) AS gross_principal_lost_usd
    FROM loan
    GROUP BY purpose
),
portfolio_loss AS (
    SELECT SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN funded_amount ELSE 0 END) AS total_gross_principal_lost_usd
    FROM loan
)
SELECT
    pm.purpose,
    pm.loan_count,
    pm.funded_amount_usd,
    RANK() OVER (ORDER BY pm.loan_count DESC) AS loan_count_rank,
    RANK() OVER (ORDER BY pm.funded_amount_usd DESC) AS funded_amount_rank,
    ROUND(100.0 * pm.bad_loans / NULLIF(pm.resolved_loans, 0), 2) AS bad_loan_rate_pct,
    pm.gross_principal_lost_usd,
    ROUND(100.0 * pm.gross_principal_lost_usd / NULLIF(pl.total_gross_principal_lost_usd, 0), 2) AS share_of_total_principal_lost_pct
FROM purpose_metrics AS pm
CROSS JOIN portfolio_loss AS pl
ORDER BY funded_amount_rank, pm.purpose;


-- ============================================================
-- SQ-009 | BQ-009 | KPI-009
-- Purpose: Compare affordability and bad-loan outcomes across five income bands.
-- Grain: One row per income band.
-- Assumptions: Bands are [0,45k), [45k,60k), [60k,75k), [75k,100k), [100k,+inf).
-- ============================================================
WITH borrower_loans AS (
    SELECT
        c.annual_income,
        l.loan_amount,
        l.interest_rate,
        l.installment,
        l.loan_status,
        CASE
            WHEN c.annual_income < 45000 THEN '1. Under $45k'
            WHEN c.annual_income < 60000 THEN '2. $45k-$60k'
            WHEN c.annual_income < 75000 THEN '3. $60k-$75k'
            WHEN c.annual_income < 100000 THEN '4. $75k-$100k'
            WHEN c.annual_income >= 100000 THEN '5. $100k+'
            ELSE 'Not available'
        END AS income_band,
        l.installment * 12.0 / NULLIF(c.annual_income, 0) AS pti_ratio
    FROM loan AS l
    INNER JOIN customer AS c
        ON l.customer_id = c.customer_id
)
SELECT
    income_band,
    COUNT(*) AS loan_count,
    round(AVG(loan_amount),2) AS avg_loan_amount_usd,
    round(100*AVG(interest_rate),2) AS avg_interest_rate,
    round(100*AVG(pti_ratio),2) AS avg_pti_ratio,
    ROUND(
        100.0 * SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END)
        / NULLIF(SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END), 0),
        2
    ) AS bad_loan_rate_pct
FROM borrower_loans
GROUP BY income_band
ORDER BY income_band;


-- ============================================================
-- SQ-010 | BQ-010 | KPI-010
-- Purpose: Top delinquent loans per state and funded exposure by status.
-- Grain: Loan-level ranked within state; separate status exposure result set.
-- Assumptions: DENSE_RANK may return >10 rows per state on ties; funded amount is exposure.
-- ============================================================
WITH delinquent_loans AS (
    SELECT
        l.loan_id,
        c.customer_id,
        l.state,
        l.grade,
        l.loan_amount,
        l.installment,
        l.funded_amount,
        l.loan_status,
        c.annual_income,
        round(100*l.installment * 12.0 / NULLIF(c.annual_income, 0),2) AS pti_ratio,
        CASE l.loan_status
            WHEN 'Late (31-120 days)' THEN 1
            WHEN 'Late (16-30 days)' THEN 2
            WHEN 'In Grace Period' THEN 3
        END AS severity_order
    FROM loan AS l
    INNER JOIN customer AS c
        ON l.customer_id = c.customer_id
    WHERE l.loan_status IN ('In Grace Period', 'Late (16-30 days)', 'Late (31-120 days)')
),
ranked_delinquencies AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY state
            ORDER BY severity_order, funded_amount DESC
        ) AS state_priority_rank
    FROM delinquent_loans
)
SELECT
    loan_id,
    customer_id,
    state,
    grade,
    loan_amount,
    installment,
    pti_ratio,
    loan_status,
    funded_amount,
    state_priority_rank
FROM ranked_delinquencies
WHERE state_priority_rank <= 10
ORDER BY state, state_priority_rank, funded_amount DESC, loan_id;

-- SQ-010 | BQ-010 | KPI-010 | Funded exposure by delinquency status.
WITH delinquent_exposure AS (
    SELECT
        loan_status,
        COUNT(*) AS delinquent_loan_count,
        SUM(funded_amount) AS funded_exposure_usd
    FROM loan
    WHERE loan_status IN ('In Grace Period', 'Late (16-30 days)', 'Late (31-120 days)')
    GROUP BY loan_status
)
SELECT
    loan_status,
    delinquent_loan_count,
    funded_exposure_usd
FROM delinquent_exposure
ORDER BY CASE loan_status
    WHEN 'Late (31-120 days)' THEN 1
    WHEN 'Late (16-30 days)' THEN 2
    WHEN 'In Grace Period' THEN 3
END;


-- ============================================================
-- SQ-011 | BQ-011 | KPI-011
-- Purpose: Compare risk and pricing across data-derived loan amount quartiles.
-- Grain: One row per NTILE quartile.
-- Assumptions: NTILE(4) over loan_amount; ties may create uneven bucket boundaries.
-- ============================================================
WITH loan_quartiles AS (
    SELECT
        loan_id,
        loan_amount,
        funded_amount,
        interest_rate,
        loan_status,
        NTILE(4) OVER (ORDER BY loan_amount, loan_id) AS loan_amount_quartile
    FROM loan
),
quartile_metrics AS (
    SELECT
        loan_amount_quartile,
        COUNT(*) AS loan_count,
        MIN(loan_amount) AS min_loan_amount_usd,
        MAX(loan_amount) AS max_loan_amount_usd,
        SUM(funded_amount) AS funded_amount_usd,
        round(100*AVG(interest_rate),2) AS avg_interest_rate,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loans,
        SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loans
    FROM loan_quartiles
    GROUP BY loan_amount_quartile
)
SELECT
    loan_amount_quartile,
    loan_count,
    min_loan_amount_usd,
    max_loan_amount_usd,
    funded_amount_usd,
    avg_interest_rate,
    ROUND(100.0 * bad_loans / NULLIF(resolved_loans, 0), 2) AS bad_loan_rate_pct
FROM quartile_metrics
ORDER BY loan_amount_quartile;


-- ============================================================
-- SQ-012 | BQ-012 | KPI-012
-- Purpose: Compare scheduled interest and loan outcomes by term.
-- Grain: One row per term_months.
-- Assumptions: Scheduled interest = installment * term_months - funded_amount.
-- ============================================================
WITH term_metrics AS (
    SELECT
        term_months,
        COUNT(*) AS loan_count,
        round(AVG(installment * term_months - funded_amount),2) AS avg_scheduled_interest_usd,
        SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid_loans,
        SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loans,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loans
    FROM loan
    GROUP BY term_months
)
SELECT
    term_months,
    loan_count,
    avg_scheduled_interest_usd,
    ROUND(100.0 * fully_paid_loans / NULLIF(resolved_loans, 0), 2) AS repayment_rate_pct,
    ROUND(100.0 * bad_loans / NULLIF(resolved_loans, 0), 2) AS bad_loan_rate_pct
FROM term_metrics
ORDER BY term_months;


-- ============================================================
-- SQ-013 | BQ-013 | KPI-013
-- Purpose: Compare origination vintage outcomes by issue year and grade.
-- Grain: One row per issue_year x grade.
-- Assumptions: Rates are point-in-time cohort outcomes; cohorts may have different seasoning.
-- ============================================================
WITH vintage_metrics AS (
    SELECT
        issue_year,
        grade,
        COUNT(*) AS loan_count,
        SUM(funded_amount) AS funded_amount_usd,
        SUM(CASE WHEN loan_status = 'Fully Paid' THEN 1 ELSE 0 END) AS fully_paid_loans,
        SUM(CASE WHEN loan_status IN ('Fully Paid', 'Charged Off', 'Default') THEN 1 ELSE 0 END) AS resolved_loans,
        SUM(CASE WHEN loan_status IN ('Charged Off', 'Default') THEN 1 ELSE 0 END) AS bad_loans
    FROM loan
    GROUP BY issue_year, grade
)
SELECT
    issue_year,
    grade,
    loan_count,
    funded_amount_usd,
    ROUND(100.0 * fully_paid_loans / NULLIF(resolved_loans, 0), 2) AS repayment_rate_pct,
    ROUND(100.0 * bad_loans / NULLIF(resolved_loans, 0), 2) AS bad_loan_rate_pct
FROM vintage_metrics
ORDER BY issue_year, grade;


-- ============================================================
-- SANITY CHECKS
-- Purpose: Validate source row counts, PK duplicates, join-key duplicates and orphans.
-- Grain: One row per check (separate labelled result sets).
-- ============================================================

-- SC-001: Table row counts.
SELECT 'customer' AS table_name, COUNT(*) AS row_count FROM customer;
SELECT 'loan' AS table_name, COUNT(*) AS row_count FROM loan;
SELECT 'state_region' AS table_name, COUNT(*) AS row_count FROM state_region;

-- SC-002: Duplicate customer primary keys.
SELECT customer_id, COUNT(*) AS duplicate_count
FROM customer
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC, customer_id;

-- SC-003: Duplicate loan primary keys.
SELECT loan_id, COUNT(*) AS duplicate_count
FROM loan
GROUP BY loan_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC, loan_id;

-- SC-004: Duplicate loan.customer_id join key (declared UNIQUE).
SELECT customer_id, COUNT(*) AS duplicate_count
FROM loan
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC, customer_id;

-- SC-005: Duplicate state_region primary keys.
SELECT state, COUNT(*) AS duplicate_count
FROM state_region
GROUP BY state
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC, state;

-- SC-006: Orphan loan.customer_id values.
SELECT l.customer_id, COUNT(*) AS affected_loan_rows
FROM loan AS l
LEFT JOIN customer AS c
    ON l.customer_id = c.customer_id
WHERE c.customer_id IS NULL
GROUP BY l.customer_id
ORDER BY affected_loan_rows DESC, l.customer_id;

-- SC-007: Orphan loan.state values against state_region.
SELECT l.state, COUNT(*) AS affected_loan_rows
FROM loan AS l
LEFT JOIN state_region AS sr
    ON l.state = sr.state
WHERE sr.state IS NULL
GROUP BY l.state
ORDER BY affected_loan_rows DESC, l.state;

-- SC-008: Missing or zero income affecting PTI calculations.
SELECT
    COUNT(*) AS total_customer_rows,
    SUM(CASE WHEN annual_income IS NULL THEN 1 ELSE 0 END) AS null_annual_income_rows,
    SUM(CASE WHEN annual_income = 0 THEN 1 ELSE 0 END) AS zero_annual_income_rows
FROM customer;

-- SC-009: Observed loan status values for exact-label validation.
SELECT loan_status, COUNT(*) AS loan_count
FROM loan
GROUP BY loan_status
ORDER BY loan_count DESC, loan_status;

-- SC-010: Observed issue-year coverage for 2015/2019 comparison.
SELECT
    MIN(issue_year) AS min_issue_year,
    MAX(issue_year) AS max_issue_year,
    SUM(CASE WHEN issue_year = 2015 THEN 1 ELSE 0 END) AS loans_2015,
    SUM(CASE WHEN issue_year = 2019 THEN 1 ELSE 0 END) AS loans_2019
FROM loan;
