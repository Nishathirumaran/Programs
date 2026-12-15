USE BANKLOAN_ANALYSIS;

SELECT
    COUNT(*) AS total_rows,
    COUNT(total_pymnt) AS non_null_payments,
    SUM(total_pymnt = 0) AS zero_payments,
    MIN(total_pymnt) AS min_payment,
    MAX(total_pymnt) AS max_payment
FROM lending_club_cleaned;

SELECT
    id,
    total_pymnt,
    total_rec_prncp,
    total_rec_int
FROM lending_club_cleaned
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    SUM(total_pymnt < total_rec_prncp) AS payment_less_than_principal,
    SUM(total_pymnt = total_rec_prncp + total_rec_int) AS matching_payment_total
FROM lending_club_cleaned;

SELECT
    COUNT(*) AS total_rows,
    SUM(total_pymnt > 100000) AS above_100000,
    SUM(total_pymnt < 0) AS negative_payments,
    AVG(total_pymnt) AS average_payment
FROM lending_club_cleaned;

SHOW CREATE TABLE lending_club_cleaned;

SHOW COLUMNS FROM lending_club_cleaned
LIKE 'total_pymnt';

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT id) AS unique_loan_ids,
    COUNT(*) - COUNT(DISTINCT id) AS duplicate_ids
FROM lending_club_cleaned;

SELECT
    SUM(id IS NULL) AS missing_id,
    SUM(loan_amnt IS NULL) AS missing_loan_amount,
    SUM(int_rate IS NULL) AS missing_interest_rate,
    SUM(grade IS NULL) AS missing_grade,
    SUM(annual_inc IS NULL) AS missing_annual_income,
    SUM(dti IS NULL) AS missing_dti,
    SUM(`default` IS NULL) AS missing_default_flag
FROM lending_club_cleaned;

SELECT
    `default`,
    COUNT(*) AS total_loans,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM lending_club_cleaned), 2) AS percentage
FROM lending_club_cleaned
GROUP BY `default`
ORDER BY `default`;

SELECT
    MIN(loan_amnt) AS minimum_loan,
    MAX(loan_amnt) AS maximum_loan,
    ROUND(AVG(loan_amnt), 2) AS average_loan
FROM lending_club_cleaned;


