-- ============================================================================
-- PROJECT: CMS Medicare Inpatient Cost & Reimbursement Analysis (2011 vs. 2015)
-- AUTHOR: Diaunsee Young
-- TOOL: Google BigQuery (Standard SQL)
-- ============================================================================

-- 1. DATA QUALITY & SCHEMA VALIDATION (PROCESS)
-- Purpose: Check total row counts, unique hospitals, diagnosis breadth, and null values.
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT provider_id) AS unique_hospitals,
    COUNT(DISTINCT drg_definition) AS unique_diagnoses,
    COUNT(DISTINCT provider_state) AS total_states,
    COUNTIF(average_covered_charges IS NULL) AS null_charges,
    COUNTIF(average_medicare_payments IS NULL) AS null_payments
FROM `bigquery-public-data.cms_medicare.inpatient_charges_2015`;


-- 2. TOP 10 DIAGNOSES BY UNREIMBURSED COST GAP (ANALYZE)
-- Purpose: Identify high-volume procedures (>10,000 cases) with the widest gap
-- between hospital billed charges and actual Medicare payments.
SELECT
    SPLIT(drg_definition, ' - ')[SAFE_OFFSET(0)] AS drg_code,
    SPLIT(drg_definition, ' - ')[SAFE_OFFSET(1)] AS diagnosis_name,
    SUM(total_discharges) AS total_cases,
    ROUND(AVG(average_covered_charges), 2) AS avg_hospital_charge,
    ROUND(AVG(average_total_payments), 2) AS avg_total_paid,
    ROUND(AVG(average_medicare_payments), 2) AS avg_medicare_paid,
    ROUND(AVG(average_covered_charges - average_total_payments), 2) AS avg_unreimbursed_gap,
    ROUND(SAFE_DIVIDE(AVG(average_medicare_payments), AVG(average_covered_charges)) * 100, 1) AS medicare_reimbursement_pct
FROM `bigquery-public-data.cms_medicare.inpatient_charges_2015`
GROUP BY drg_definition
HAVING total_cases > 10000
ORDER BY avg_unreimbursed_gap DESC
LIMIT 10;


-- 3. MULTI-YEAR SUMMARY TABLE FOR DATA STUDIO VISUALIZATION (SHARE)
-- Purpose: Combine 2011 and 2015 inpatient tables using UNION ALL and clean DRG strings
-- to power the interactive Data Studio dashboard.
WITH combined_years AS (
    SELECT 2011 AS report_year, drg_definition, provider_state, provider_city, total_discharges, average_covered_charges, average_total_payments, average_medicare_payments
    FROM `bigquery-public-data.cms_medicare.inpatient_charges_2011`
    UNION ALL
    SELECT 2015 AS report_year, drg_definition, provider_state, provider_city, total_discharges, average_covered_charges, average_total_payments, average_medicare_payments
    FROM `bigquery-public-data.cms_medicare.inpatient_charges_2015`
)
SELECT
    report_year,
    provider_state,
    SPLIT(drg_definition, ' - ')[SAFE_OFFSET(0)] AS drg_code,
    SPLIT(drg_definition, ' - ')[SAFE_OFFSET(1)] AS diagnosis_name,
    SUM(total_discharges) AS total_discharges,
    ROUND(AVG(average_covered_charges), 2) AS avg_charge,
    ROUND(AVG(average_total_payments), 2) AS avg_total_payment,
    ROUND(AVG(average_medicare_payments), 2) AS avg_medicare_payment,
    ROUND(AVG(average_covered_charges - average_total_payments), 2) AS avg_unreimbursed_gap
FROM combined_years
GROUP BY 1, 2, 3, 4;
