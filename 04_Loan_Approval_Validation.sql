USE BANKLOAN_ANALYSIS;

SELECT COUNT(*) AS total_rows FROM loan_approval_cleaned;

DESCRIBE loan_approval_cleaned;

SELECT
    loan_status,
    COUNT(*) AS total_applicants,
    ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM loan_approval_cleaned), 2) AS percentage
FROM loan_approval_cleaned
GROUP BY loan_status;

SELECT CASE
        WHEN cibil_score < 550 THEN 'Below 550'
        WHEN cibil_score < 650 THEN '550-649'
        WHEN cibil_score < 750 THEN '650-749'
        ELSE '750+'
    END AS cibil_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN loan_status = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN loan_status = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY cibil_group
ORDER BY MIN(cibil_score);

SELECT
    DISTINCT loan_status,
    COUNT(*) AS total
FROM loan_approval_cleaned
GROUP BY loan_status;

SELECT
    CONCAT('[', loan_status, ']') AS status_value,
    LENGTH(loan_status) AS status_length,
    COUNT(*) AS total
FROM loan_approval_cleaned
GROUP BY loan_status;

SELECT CASE
        WHEN cibil_score < 550 THEN 'Below 550'
        WHEN cibil_score < 650 THEN '550-649'
        WHEN cibil_score < 750 THEN '650-749'
        ELSE '750+'
    END AS cibil_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY cibil_group
ORDER BY MIN(cibil_score);

SELECT
    education,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY education
ORDER BY approval_rate DESC;

SELECT
    self_employed,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY self_employed
ORDER BY approval_rate DESC;

SELECT
    no_of_dependents,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY no_of_dependents
ORDER BY no_of_dependents;

SELECT CASE
        WHEN income_annum < 3000000 THEN 'Below 30 Lakhs'
        WHEN income_annum < 6000000 THEN '30-60 Lakhs'
        WHEN income_annum < 10000000 THEN '60 Lakhs-1 Crore'
        ELSE '1 Crore+'
    END AS income_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY income_group
ORDER BY MIN(income_annum);

SELECT CASE
        WHEN loan_amount < 1000000 THEN 'Below 10 Lakhs'
        WHEN loan_amount < 2000000 THEN '10-20 Lakhs'
        WHEN loan_amount < 3000000 THEN '20-30 Lakhs'
        ELSE '30 Lakhs+'
    END AS loan_amount_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY loan_amount_group
ORDER BY MIN(loan_amount);

SELECT
    loan_term,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)* 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_approval_cleaned
GROUP BY loan_term
ORDER BY loan_term;

SELECT
    CASE
        WHEN residential_assets_value < 5000000 THEN 'Below 50 Lakhs'
        WHEN residential_assets_value < 10000000 THEN '50 Lakhs-1 Crore'
        WHEN residential_assets_value < 20000000 THEN '1-2 Crores'
        ELSE '2 Crores+'
    END AS residential_asset_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(
        SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS approval_rate
FROM loan_approval_cleaned
GROUP BY residential_asset_group
ORDER BY MIN(residential_assets_value);

SELECT
    CASE
        WHEN commercial_assets_value < 5000000 THEN 'Below 50 Lakhs'
        WHEN commercial_assets_value < 10000000 THEN '50 Lakhs-1 Crore'
        WHEN commercial_assets_value < 20000000 THEN '1-2 Crores'
        ELSE '2 Crores+'
    END AS commercial_asset_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(
        SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS approval_rate
FROM loan_approval_cleaned
GROUP BY commercial_asset_group
ORDER BY MIN(commercial_assets_value);

SELECT CASE
        WHEN luxury_assets_value < 5000000 THEN 'Below 50 Lakhs'
        WHEN luxury_assets_value < 10000000 THEN '50 Lakhs-1 Crore'
        WHEN luxury_assets_value < 20000000 THEN '1-2 Crores'
        ELSE '2 Crores+'
    END AS luxury_asset_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(
        SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS approval_rate
FROM loan_approval_cleaned
GROUP BY luxury_asset_group
ORDER BY MIN(luxury_assets_value);

SELECT
    CASE
        WHEN bank_asset_value < 5000000 THEN 'Below 50 Lakhs'
        WHEN bank_asset_value < 10000000 THEN '50 Lakhs-1 Crore'
        WHEN bank_asset_value < 20000000 THEN '1-2 Crores'
        ELSE '2 Crores+'
    END AS bank_asset_group,
    COUNT(*) AS total_applicants,
    SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END) AS approved,
    SUM(CASE WHEN TRIM(loan_status) = 'Rejected' THEN 1 ELSE 0 END) AS rejected,
    ROUND(
        SUM(CASE WHEN TRIM(loan_status) = 'Approved' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS approval_rate
FROM loan_approval_cleaned
GROUP BY bank_asset_group
ORDER BY MIN(bank_asset_value);

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT loan_id) AS unique_loan_ids,
    COUNT(*) - COUNT(DISTINCT loan_id) AS duplicate_ids,
    SUM(loan_id IS NULL) AS missing_loan_id,
    SUM(cibil_score IS NULL) AS missing_cibil_score,
    SUM(income_annum IS NULL) AS missing_income,
    SUM(loan_amount IS NULL) AS missing_loan_amount,
    SUM(loan_status IS NULL OR TRIM(loan_status) = '') AS missing_loan_status
FROM loan_approval_cleaned;