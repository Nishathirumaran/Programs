SELECT COUNT(*) AS total_rows FROM credit_risk_cleaned;

DESCRIBE credit_risk_cleaned;

SELECT
    loan_status,
    COUNT(*) AS total_loans,
    ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM credit_risk_cleaned), 2) AS percentage
FROM credit_risk_cleaned
GROUP BY loan_status
ORDER BY loan_status;

SELECT
    loan_grade,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY loan_grade
ORDER BY default_rate DESC;

SELECT
    loan_intent,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY loan_intent
ORDER BY default_rate DESC;

SELECT
    person_home_ownership,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY person_home_ownership
ORDER BY default_rate DESC;

SELECT CASE
        WHEN person_emp_length < 1 THEN 'Less than 1 year'
        WHEN person_emp_length < 3 THEN '1-2 years'
        WHEN person_emp_length < 5 THEN '3-4 years'
        WHEN person_emp_length < 10 THEN '5-9 years'
        ELSE '10+ years'
    END AS employment_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
WHERE person_emp_length IS NOT NULL
GROUP BY employment_group
ORDER BY default_rate DESC;

SELECT CASE
        WHEN person_income < 30000 THEN 'Below 30K'
        WHEN person_income < 60000 THEN '30K-60K'
        WHEN person_income < 100000 THEN '60K-100K'
        ELSE '100K+'
    END AS income_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY income_group
ORDER BY default_rate DESC;

SELECT CASE
        WHEN loan_int_rate < 10 THEN 'Below 10%'
        WHEN loan_int_rate < 15 THEN '10%-15%'
        WHEN loan_int_rate < 20 THEN '15%-20%'
        ELSE '20%+'
    END AS interest_rate_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
WHERE loan_int_rate IS NOT NULL
GROUP BY interest_rate_group
ORDER BY default_rate DESC;

SELECT
    CASE
        WHEN loan_percent_income < 0.10 THEN 'Below 10%'
        WHEN loan_percent_income < 0.20 THEN '10%-20%'
        WHEN loan_percent_income < 0.30 THEN '20%-30%'
        ELSE '30%+'
    END AS loan_income_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY loan_income_group
ORDER BY default_rate DESC;

SELECT
    CASE
        WHEN person_age < 25 THEN 'Below 25'
        WHEN person_age < 35 THEN '25-34'
        WHEN person_age < 45 THEN '35-44'
        WHEN person_age < 55 THEN '45-54'
        ELSE '55+'
    END AS age_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY age_group
ORDER BY default_rate DESC;

SELECT CASE
        WHEN cb_person_cred_hist_length < 3 THEN 'Below 3 years'
        WHEN cb_person_cred_hist_length < 5 THEN '3-4 years'
        WHEN cb_person_cred_hist_length < 10 THEN '5-9 years'
        ELSE '10+ years'
    END AS credit_history_group,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY credit_history_group
ORDER BY default_rate DESC;

SELECT
    cb_person_default_on_file,
    COUNT(*) AS total_loans,
    SUM(loan_status = 1) AS defaulted_loans,
    ROUND(SUM(loan_status = 1) * 100.0 / COUNT(*), 2) AS default_rate
FROM credit_risk_cleaned
GROUP BY cb_person_default_on_file
ORDER BY default_rate DESC;