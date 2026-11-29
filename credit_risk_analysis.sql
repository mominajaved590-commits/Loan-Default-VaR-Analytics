-- Consumer Credit Risk & Portfolio Tail-Risk Analysis (N = 32,581 Loans)
-- Author: Momina Javed | MS Statistics

-- 1. Portfolio Summary & Default Rate by Credit Grade
SELECT 
    loan_grade,
    COUNT(*) AS total_loans,
    SUM(loan_amnt) AS total_exposure_usd,
    ROUND(AVG(loan_int_rate), 2) AS avg_interest_rate,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct,
    ROUND(SUM(CASE WHEN loan_status = 1 THEN loan_amnt * 0.60 ELSE 0 END), 2) AS expected_loss_usd
FROM credit_risk_dataset
GROUP BY loan_grade
ORDER BY loan_grade;

-- 2. Default Rate & Expected Loss by Loan Purpose (Intent)
SELECT 
    loan_intent,
    COUNT(*) AS loan_count,
    SUM(loan_amnt) AS total_exposure_usd,
    ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct,
    ROUND(SUM(CASE WHEN loan_status = 1 THEN loan_amnt * 0.60 ELSE 0 END), 2) AS expected_loss_usd
FROM credit_risk_dataset
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;

-- 3. High-Risk Borrower Concentration (Prior Default on File + High Debt-to-Income)
SELECT 
    cb_person_default_on_file AS prior_default_flag,
    COUNT(*) AS borrower_count,
    ROUND(AVG(loan_percent_income) * 100, 2) AS avg_dti_pct,
    ROUND(AVG(loan_status) * 100, 2) AS current_default_rate_pct
FROM credit_risk_dataset
GROUP BY cb_person_default_on_file;

-- 4. Data Quality & Anomaly Audit Check
SELECT 
    COUNT(*) AS total_records,
    SUM(CASE WHEN person_emp_length IS NULL THEN 1 ELSE 0 END) AS missing_emp_length,
    SUM(CASE WHEN loan_int_rate IS NULL THEN 1 ELSE 0 END) AS missing_interest_rate,
    SUM(CASE WHEN person_age > 100 THEN 1 ELSE 0 END) AS age_outliers
FROM credit_risk_dataset;
