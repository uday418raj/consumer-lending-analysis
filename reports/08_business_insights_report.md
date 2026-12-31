# Business Insights and Decision Intelligence

## Executive summary

The portfolio contains 270,299 loans. The most important reporting
choice is the risk denominator: the approved resolved-loan bad-loan rate
is 18.96%, compared with 6.61% when unresolved loans are included. Gross
principal loss is concentrated in debt consolidation and credit card
lending, while 60-month loans show materially weaker observed repayment
and higher bad-loan rates than 36-month loans. The supplied binary
high-risk flag identifies a smaller group with a higher bad-loan rate
and a larger share of funded exposure than its share of loan count.
Current delinquency totals 5,614 loans and \$93.45 million in funded
exposure, although the customer identifier export needs repair before
the watchlist is operationally usable.

Across the 13 approved business questions, every registered query has a
usable result set. BQ-010 is partial for operational use because
customer identifiers are exported as binary values. The remaining
results support descriptive analysis, subject to the assumptions and
limitations below.

## Ranked findings

### INS-001 \| BQ-002 \| KPI-002

**SQ IDs:** SQ-002; SQ-002_1 (second result set alias) **Finding:** The
resolved-loan headline bad-loan rate is 18.96%, versus 6.61% when all
loans are used as the denominator. **Supporting values:** 270,299 total
loans; 17,863 bad loans; 94,224 resolved loans; 18.96% resolved bad-loan
rate; 6.61% all-loan bad-loan rate; 12.35 percentage-point gap. Current
loans: 170,461 (63.06%); Fully Paid: 76,361 (28.25%); Charged Off:
17,851 (6.60%); delinquent statuses total 5,614 (2.08%); Default: 12.
**Business meaning:** Including unresolved open loans materially dilutes
the observed bad-loan rate. The resolved-loan denominator is the more
decision-useful headline measure under the approved definition.
**Confidence:** High **Limitation:** This is a snapshot of current
loan_status values. It does not show payment history, future defaults or
transition timing. **Recommended action:** Priority P1. Use the 18.96%
resolved-loan rate as the headline risk KPI and show 6.61% only as the
denominator comparison. Owner: Not supplied.

### INS-002 \| BQ-008 \| KPI-008

**SQ IDs:** SQ-008 **Finding:** Debt consolidation accounts for 64.72%
of gross principal lost; debt consolidation plus credit card account for
84.19%. **Supporting values:** Debt consolidation: 152,285 loans;
\$2,494,261,400 funded; 20.26% bad-loan rate; \$181,014,850 gross
principal lost (64.72%). Credit card: 64,477 loans; \$1,004,262,500
funded; 15.96% bad-loan rate; \$54,440,100 gross principal lost
(19.47%). Small business has a 27.19% bad-loan rate and 1.48% of gross
principal lost. **Business meaning:** Gross principal loss is
concentrated in the two largest purpose categories by funded scale.
Small business has a higher observed bad-loan rate but contributes much
less total gross principal lost. **Confidence:** High **Limitation:**
Gross principal lost is funded amount on Charged Off/Default loans, not
net credit loss. Recoveries, collateral proceeds and recovery costs are
unavailable. **Recommended action:** Priority P1. Review debt
consolidation and credit card separately for portfolio concentration and
risk controls; review small business as a high-rate, lower-scale
segment. Do not infer a policy change from these descriptive results
alone. Owner: Not supplied.

### INS-003 \| BQ-012 \| KPI-012

**SQ IDs:** SQ-012 **Finding:** 60-month loans show a 31.43% bad-loan
rate versus 15.02% for 36-month loans, a 16.41 percentage-point
difference. **Supporting values:** 36 months: 189,772 loans; 84.98%
repayment; 15.02% bad-loan rate; \$2,494.69 average scheduled interest.
60 months: 80,527 loans; 68.57% repayment; 31.43% bad-loan rate;
\$9,478.64 average scheduled interest. **Business meaning:** The
longer-term segment has higher scheduled interest but also substantially
weaker observed repayment and higher bad-loan rates. Higher contractual
interest is not evidence of higher realized revenue or profitability.
**Confidence:** High **Limitation:** Scheduled interest is a contractual
estimate assuming the full term, not realized interest revenue. The
comparison is descriptive and does not establish that term causes
default. **Recommended action:** Priority P1. Review 60-month
originations with credit-risk and product teams, using repayment and
bad-loan rates alongside scheduled interest. Owner: Not supplied.

### INS-004 \| BQ-003 \| KPI-003

**SQ IDs:** SQ-003 **Finding:** The binary High-risk group represents
15.59% of loans but 20.23% of funded amount and has a 34.14% bad-loan
rate versus 16.15% for Other. **Supporting values:** High: 42,127 loans;
\$842,905,850 funded; 5,028 bad loans; 14,728 resolved loans; 34.14%
bad-loan rate. Other: 228,172 loans; \$3,323,166,550 funded; 12,835 bad
loans; 79,496 resolved loans; 16.15% bad-loan rate. High-risk bad-loan
rate is 17.99 percentage points higher. **Business meaning:** The
supplied binary flag separates a smaller segment with higher observed
bad-loan incidence and a larger share of funded exposure than its share
of loan count. **Confidence:** Medium **Limitation:** High-risk is the
approved binary rule (grade E--G OR PTI \>15% OR currently delinquent).
PTI is unavailable for zero/missing income. The requested three-tier
High/Medium/Low classification is not defined. Customer-to-loan
relationship assumptions also affect joined borrower attributes.
**Recommended action:** Priority P1. Use the binary flag for monitoring
only; validate the rule and review its components before
operationalizing. Do not invent Medium/Low tiers. Owner: Not supplied.

### INS-005 \| BQ-010 \| KPI-010

**SQ IDs:** SQ-010; SQ-010_1 (second result set alias) **Finding:**
There are 5,614 currently delinquent loans with \$93,449,575 in funded
exposure; Late (31--120 days) is the largest bucket. **Supporting
values:** Late (31--120 days): 3,174 loans; \$52,846,975 exposure. Late
(16--30 days): 802 loans; \$13,021,275. In Grace Period: 1,638 loans;
\$27,581,325. The state watchlist contains 814 unique loans across 50
states; 43 states have more than 10 rows because dense-rank ties are
retained. **Business meaning:** More than half of delinquent loan count
and funded exposure sits in the most severe supplied status bucket. The
ranked output is a review queue, not a measure of overdue balance or
expected loss. **Confidence:** Medium **Limitation:** Funded exposure is
not arrears or expected loss. DENSE_RANK ties expand the nominal top-10
list. The customer_id values in the result are exported as binary byte
strings rather than readable identifiers, so the watchlist is not ready
for direct customer-level operations. **Recommended action:** Priority
P1. Prioritize review of Late (31--120 days), decode/restore customer_id
to a usable identifier, and document tie handling before distributing
the watchlist. Owner: Not supplied.

### INS-006 \| BQ-009 \| KPI-009

**SQ IDs:** SQ-009 **Finding:** Bad-loan rate and average PTI decline
across the supplied income bands as income rises. **Supporting values:**
Under \$45k: 57,174 loans; average loan \$9,627.25; average interest
rate 13.90 stored units; average PTI 12.60; bad-loan rate 22.61%.
\$100k+: 62,190 loans; average loan \$21,677.95; average interest rate
12.24 stored units; average PTI 5.49; bad-loan rate 14.81%. **Business
meaning:** Lower-income bands show higher observed payment-to-income
ratios and bad-loan rates, while higher-income bands have larger average
loans and lower observed rates. **Confidence:** High **Limitation:**
This is a descriptive segment comparison, not a causal explanation.
Interest-rate units remain unconfirmed. PTI is a ratio as exported; do
not add a percent sign without validating its display convention.
**Recommended action:** Priority P1. Monitor bad-loan rate and PTI
together by income band; review the lower-income band as a segment for
further affordability analysis. Owner: Not supplied.

### INS-007 \| BQ-007 \| KPI-007

**SQ IDs:** SQ-007 **Finding:** Average stored interest rate and
bad-loan rate both rise across grades A to G. **Supporting values:**
Grade A: average interest rate 7.24 stored units and bad-loan rate
5.81%. Grade G: 28.39 stored units and 48.14%. The grade-level
bad-loan-rate spread is 42.33 percentage points. **Business meaning:**
The grade-level outputs show a strong descriptive gradient between
stored pricing and observed bad-loan incidence. **Confidence:** Medium
**Limitation:** The interest-rate storage convention is unresolved, so
values are reported in stored units only. Association does not establish
pricing adequacy or causation. **Recommended action:** Priority P2.
Validate the interest-rate unit and review grade-level pricing and
outcomes together before drawing pricing-policy conclusions. Owner: Not
supplied.

### INS-008 \| BQ-004 \| KPI-004

**SQ IDs:** SQ-004 **Finding:** Among the reported states meeting the
500-loan threshold, bad-loan rates range from 8.54% to 25.44%.
**Supporting values:** Lowest: ID, 616 loans, 8.54% bad-loan rate,
\$15,542.57 average loan amount, 13.39 average interest-rate stored
units. Highest: MS, 1,500 loans, 25.44%, \$14,843.27 average loan
amount, 13.44 stored units. Difference: 16.90 percentage points.
**Business meaning:** Observed state-level risk varies materially in the
selected tails, while the two extreme states have similar average loan
amounts and stored interest-rate values. **Confidence:** Medium
**Limitation:** Only the five lowest and five highest states are
returned, not the full eligible-state distribution. Interest-rate units
are unconfirmed. State-level association is not causal. **Recommended
action:** Priority P2. Review the high-rate state tail and compare
state-level borrower/loan mix before considering targeted follow-up.
Owner: Not supplied.

### INS-009 \| BQ-005 \| KPI-005

**SQ IDs:** SQ-005 **Finding:** Annual originations reached 51,737 loans
and \$852,355,425 funded in 2019, the highest values in the reported
2012--2019 period. **Supporting values:** 2012: 2,594 loans and
\$35,467,575 funded. 2019: 51,737 loans and \$852,355,425 funded. In
2016, loan count grew 3.46% while funded amount declined 0.13%; in 2019,
loan count grew 4.87% and funded amount grew 7.64%. **Business
meaning:** The portfolio expanded substantially over the period, but
loan volume and funded amount did not move identically every year.
**Confidence:** High **Limitation:** YoY growth uses the previous
available issue_year row. The series ends in 2019 and does not establish
current performance or explain growth drivers. **Recommended action:**
Priority P2. Use annual loan count and funded amount together in
origination reviews; investigate years where volume and funding diverge.
Owner: Not supplied.

### INS-010 \| BQ-005 \| KPI-005

**SQ IDs:** SQ-005_1 (second result set alias) **Finding:** House had
the fastest 2015--2019 funded-amount growth at 245.08%, followed by
renewable_energy at 108.17%. **Supporting values:** House: funded amount
rose from \$2,174,950 (149 loans) in 2015 to \$7,505,350 (489 loans) in
2019. Renewable_energy: \$196,475 (22 loans) to \$409,000 (28 loans).
**Business meaning:** These purposes have the highest endpoint growth
percentages, but their 2015 bases were small compared with the largest
purpose categories. **Confidence:** Medium **Limitation:** This is a
two-endpoint comparison, not an intervening trend. Small 2015 bases
amplify percentage growth; categories with zero/missing base cannot
yield a valid growth rate. **Recommended action:** Priority P3. Treat
these as growth signals for validation, not as standalone allocation
priorities; compare absolute funded amount and loan counts. Owner: Not
supplied.

### INS-011 \| BQ-006 \| KPI-006

**SQ IDs:** SQ-006 **Finding:** Mortgage borrowers have a lower bad-loan
rate than Rent borrowers in the home-ownership result set. **Supporting
values:** Mortgage: 133,354 loans; \$17,107.62 average loan; 83.72%
repayment; 16.28% bad-loan rate. Rent: 105,663 loans; \$13,519.86
average loan; 77.72% repayment; 22.28% bad-loan rate. Own: 30,927 loans;
80.55% repayment; 19.45% bad-loan rate. **Business meaning:** The larger
Mortgage and Rent segments differ in observed repayment and bad-loan
rates. These differences can guide further segment review, not causal
conclusions. **Confidence:** Medium **Limitation:** The result has a
generic segment column; execution metadata identifies this result set as
home ownership. Tiny categories (Any: 349; Other: 4; null: 2) should not
drive decisions. Borrower joins rely on the one-loan-per-customer
assumption. **Recommended action:** Priority P2. Monitor Mortgage, Rent
and Own separately; validate the small and null categories and confirm
the customer-to-loan relationship. Owner: Not supplied.

### INS-012 \| BQ-006 \| KPI-006

**SQ IDs:** SQ-006_1 (second result set alias) **Finding:**
Verification-status bad-loan rates range from 13.73% for Not Verified to
23.02% for Verified. **Supporting values:** Source Verified: 105,373
loans; 80.08% repayment; 19.92% bad-loan rate. Not Verified: 97,851;
86.27%; 13.73%. Verified: 67,075; 76.98%; 23.02%. **Business meaning:**
The Verified segment has the highest observed bad-loan rate and lowest
repayment rate among the three verification groups. The result is a
segment association, not evidence that verification causes worse
outcomes. **Confidence:** Medium **Limitation:** The result is
descriptive and depends on the declared customer-to-loan join. The
dataset does not include verification method, decision rules or other
underwriting controls needed to explain the difference. **Recommended
action:** Priority P2. Review the verification process and borrower mix
behind each segment before changing verification policy. Owner: Not
supplied.

### INS-013 \| BQ-007 \| KPI-007

**SQ IDs:** SQ-007_1; SQ-007_2 (second and third result set aliases)
**Finding:** Average stored interest-rate values vary less by region
than by purpose in the returned cuts. **Supporting values:** Purpose:
wedding 17.36 (highest), renewable_energy 15.33, small_business 15.22
stored units. Region: South 13.17; Midwest 13.02; Northeast 13.02; West
13.02. **Business meaning:** The returned purpose cut shows wider
descriptive spread than the region cut; the regional averages are
tightly grouped. **Confidence:** Medium **Limitation:** Interest-rate
units are unconfirmed. The purpose and region outputs contain averages
only, with no sample counts or risk rates in these result sets.
**Recommended action:** Priority P3. Validate interest-rate units and
add sample counts/risk context before using purpose or region pricing
differences in decisions. Owner: Not supplied.

### INS-014 \| BQ-011 \| KPI-011

**SQ IDs:** SQ-011 **Finding:** Bad-loan rate rises from 14.46% in the
lowest loan-amount quartile to 21.99% in the highest quartile.
**Supporting values:** Q1: 67,575 loans; \$348,830,525 funded; average
rate 12.42 stored units; bad-loan rate 14.46%; loan amount
\$1,000--\$8,000. Q4: 67,574 loans; \$1,958,143,050 funded; average rate
13.64; bad-loan rate 21.99%; loan amount \$20,325--\$40,000. **Business
meaning:** Larger loan-size quartiles carry more funded exposure and
higher observed bad-loan rates in this result. **Confidence:** Medium
**Limitation:** NTILE(4) uses loan_amount then loan_id, so equal loan
amounts can be split across quartiles; \$8,000 appears as both Q1
maximum and Q2 minimum. Interest-rate units are unconfirmed.
**Recommended action:** Priority P2. Monitor loan-size quartiles with
funded exposure and bad-loan rate together; document the tie-splitting
rule in reporting. Owner: Not supplied.

### INS-015 \| BQ-001 \| KPI-001

**SQ IDs:** SQ-001 **Finding:** West has the highest prime-loan share at
51.38%; South has the lowest at 49.72% and the highest sub-prime share
at 7.12%. **Supporting values:** West: 69,137 unique customers; average
annual income \$81,719.19; prime 51.38%; sub-prime 6.67%. South: 97,683;
\$79,384.77; prime 49.72%; sub-prime 7.12%. Northeast has the highest
average annual income at \$82,397.76; Midwest the lowest at \$73,935.27.
**Business meaning:** Regional differences in prime/sub-prime mix are
modest in percentage terms, while South is the largest borrower region
and has the weakest prime share among the four. **Confidence:** Medium
**Limitation:** Unique customer count equals total loans in each region,
consistent with the one-loan-per-customer assumption but not an
independent validation of the business rule. Region is sourced from
loan.region. **Recommended action:** Priority P3. Use regional mix as a
monitoring cut, and confirm the one-loan-per-customer assumption before
treating unique customer counts as definitive. Owner: Not supplied.

### INS-016 \| BQ-013 \| KPI-013

**SQ IDs:** SQ-013 **Finding:** For the 2019 vintage, grade D has a
21.75% bad-loan rate versus 6.14% for grade A; grades E--G have very
small 2019 samples. **Supporting values:** 2019: Grade A 16,335 loans
and 6.14% bad-loan rate; Grade D 7,472 and 21.75%; Grade E 345 and
0.00%; Grade F 6 and 0.00%; Grade G 1 and 0.00%. The result covers 56
year-grade rows across 2012--2019. **Business meaning:** The 2019 cohort
shows a grade-level risk gradient for the larger A--D groups. Zero
bad-loan rates for E--G are not meaningful evidence of better
performance because the samples are extremely small and the vintage is
recent. **Confidence:** Medium **Limitation:** Vintage cohorts have
different seasoning. There is no observation/as-of date, payment history
or roll-rate data to establish fully matured performance. **Recommended
action:** Priority P2. Track cohort outcomes by issue year and grade as
they mature; suppress or flag very small grade-vintage cells before
comparison. Owner: Not supplied.

## Coverage

  BQ ID    SQ IDs expected          SQ IDs received              Analysed
  -------- ------------------------ ---------------------------- ----------
  BQ-001   SQ-001                   SQ-001                       Full
  BQ-002   SQ-002 (2 result sets)   SQ-002; SQ-002_1             Full
  BQ-003   SQ-003                   SQ-003                       Full
  BQ-004   SQ-004                   SQ-004                       Full
  BQ-005   SQ-005 (2 result sets)   SQ-005; SQ-005_1             Full
  BQ-006   SQ-006 (2 result sets)   SQ-006; SQ-006_1             Full
  BQ-007   SQ-007 (3 result sets)   SQ-007; SQ-007_1; SQ-007_2   Full
  BQ-008   SQ-008                   SQ-008                       Full
  BQ-009   SQ-009                   SQ-009                       Full
  BQ-010   SQ-010 (2 result sets)   SQ-010; SQ-010_1             Partial
  BQ-011   SQ-011                   SQ-011                       Full
  BQ-012   SQ-012                   SQ-012                       Full
  BQ-013   SQ-013                   SQ-013                       Full

All 13 BQs are marked Approved in the replacement 05 workbook. No BQ was
placed in Not_Analysed because each has at least one usable registered
result set.

## Data limits and validation notes

1.  **Customer-to-loan assumption:** BQ-001, BQ-003, BQ-006, BQ-009 and
    BQ-010 use customer attributes joined through customer_id. The
    project relationship model assumes one loan per customer. Confirm
    this business rule before treating customer-level metrics as
    definitive.
2.  **Interest-rate units:** BQ-004, BQ-007, BQ-009 and BQ-011 return
    stored interest-rate values. The source convention is unresolved, so
    this report does not add a percent sign or rescale those values.
3.  **Risk definitions:** Bad loans are Charged Off or Default; resolved
    loans are Fully Paid, Charged Off or Default. Headline bad-loan rate
    uses bad loans / resolved loans. The High-risk result is binary
    only; no High/Medium/Low tiers are defined.
4.  **Collections:** Funded exposure is not overdue balance, arrears or
    expected loss. The SQ-010 watchlist has 814 rows across 50 states
    because DENSE_RANK ties are retained; 43 states have more than 10
    rows. customer_id is exported as binary byte strings and must be
    decoded before operational use.
5.  **Vintage maturity:** Issue-year and grade results are cohort
    snapshots. Cohorts have different seasoning and no payment history
    or observation date is supplied.
6.  **Purpose growth:** 2015--2019 growth is an endpoint comparison
    only. Small starting bases can create large percentage growth.
7.  **Quartile construction:** SQ-011 uses NTILE(4) ordered by
    loan_amount and loan_id. Equal loan amounts can split across
    buckets.
8.  **Small segment counts:** BQ-006 includes Any (349), Other (4) and a
    null segment (2) in the home-ownership output. Do not use the
    smallest categories for policy decisions.
9.  **Missing cells:** The result-quality tab reports two missing cells
    in the SQ-005 annual trend output (baseline YoY fields) and one
    missing cell in SQ-006. The SQ-005 baseline growth blank is expected
    for the first available year; the SQ-006 null segment is retained as
    a data-quality caveat.
10. **No causal claims or financial impact:** All segment comparisons
    are descriptive. No causal drivers, recoveries, net credit loss,
    realized revenue or profit are available.

## Unregistered result sheets

The following result tabs are not listed in the 06 query register and
are excluded from business findings: `Q020_Query`, `Q021_Query`,
`Q022_Query`, `Q023_Query`, `Q024_Query`, `Q025_Query`, `Q026_Query`,
`Q027_Query`, `Q028_Query`, `Q029_Query`, `Q030_Query`, and
`Q031_Query`. They appear to be execution/data-quality checks based on
their output fields, but they are not registered BQ result sets.

Metadata tabs `Execution_Summary`, `Result_Quality` and
`Business_Questions` are not business result sets. The result-quality
metadata labels two BQ-007 executions as `Q011_Query` and `Q012_Query`,
while the actual result tabs are `SQ-007_1` and `SQ-007_2`; their
BQ/KPI/source-query metadata and output grains align with the registered
second and third SQ-007 result sets. Similarly, suffix tabs `_1` are
mapped to additional result sets using execution metadata and output
columns.

## Not analysed

  -----------------------------------------------------------------------
  BQ ID                               Reason
  ----------------------------------- -----------------------------------
  None                                All 13 approved BQs have usable
                                      registered result sets. BQ-010 is
                                      Partial, not No, because the
                                      summary result is usable but the
                                      customer identifier field is not
                                      operationally readable.

  -----------------------------------------------------------------------

## Measurement plan

  -----------------------------------------------------------------------
  KPI                     How to track            Cadence
  ----------------------- ----------------------- -----------------------
  KPI-002 Portfolio       Track status counts,    Monthly; refresh after
  status and bad-loan     resolved-loan bad-loan  each portfolio extract.
  rates                   rate and all-loan       
                          comparison using the    
                          same approved status    
                          definitions and         
                          denominator logic.      

  KPI-008 Purpose         Track loan count,       Monthly.
  portfolio quality and   funded amount, resolved 
  gross principal loss    bad-loan rate and share 
                          of gross principal lost 
                          by purpose. Keep gross  
                          loss distinct from net  
                          loss.                   

  KPI-012 Loan-term       Track loan count,       Monthly; review by
  economics and           repayment rate,         origination cohort
  performance             resolved bad-loan rate  where possible.
                          and scheduled interest  
                          by term.                

  KPI-003 High-risk       Track High vs Other     Monthly.
  borrower performance    loan count, funded      
                          amount and resolved     
                          bad-loan rate; monitor  
                          the flag definition and 
                          missing PTI coverage.   

  KPI-010 Current         Track delinquent count  Weekly operational
  delinquency watchlist   and funded exposure by  review; monthly
  and exposure            status; validate        portfolio summary.
                          customer_id decoding    
                          and state-level tie     
                          handling before         
                          operational             
                          distribution.           

  KPI-009 Income-band     Track loan count,       Monthly.
  affordability and       average loan amount,    
  default                 stored interest rate,   
                          average PTI and         
                          resolved bad-loan rate  
                          by income band.         

  KPI-007 Pricing by      Track stored average    Monthly or each pricing
  grade, purpose and      interest-rate values    review.
  region                  with grade-level        
                          bad-loan rate; add unit 
                          validation before       
                          external presentation.  

  KPI-004 State-level     Track states meeting    Quarterly, or monthly
  risk and pricing        the 500-loan threshold, if state volumes
                          bad-loan rate and       support stable
                          average loan/pricing    comparisons.
                          values.                 

  KPI-005 Origination and Track annual loan       Monthly trend refresh;
  funded-amount growth    count, funded amount    annual strategy review.
                          and YoY growth; retain  
                          a separate 2015--2019   
                          purpose endpoint        
                          comparison.             

  KPI-006 Borrower        Track segment loan      Quarterly.
  segment repayment and   count, average loan     
  risk                    amount, repayment rate  
                          and resolved bad-loan   
                          rate by home ownership  
                          and verification        
                          status.                 

  KPI-011 Loan-size       Recalculate             Quarterly; keep
  quartile risk profile   data-derived quartiles  quartile method fixed
                          on each refresh; track  and documented.
                          funded amount, stored   
                          average interest rate   
                          and resolved bad-loan   
                          rate.                   

  KPI-001 Regional        Track unique customers, Quarterly.
  borrower and credit mix average annual income,  
                          prime and sub-prime     
                          shares by loan.region.  

  KPI-013 Origination     Track loan count,       Quarterly cohort
  vintage risk by grade   funded amount,          refresh.
                          repayment rate and      
                          resolved bad-loan rate  
                          by issue year and       
                          grade; flag             
                          immature/small cohorts. 
  -----------------------------------------------------------------------

**Ownership:** No responsible owners were supplied in the source
workbooks. Each action therefore states `Owner: Not supplied`; assign
accountable business owners before operational rollout.

## Method and scope

Used the replacement `05_business_questions(7).xlsx`,
`06_query_register.xlsx` and `07_query_results(3).xlsx`. Only the three
requested source files were used. The optional SQL file was not opened
because no result filter required investigation. Findings are based on
result values and execution/result-quality metadata; no SQL was rerun
and no Power BI measure was executed as part of this step.
