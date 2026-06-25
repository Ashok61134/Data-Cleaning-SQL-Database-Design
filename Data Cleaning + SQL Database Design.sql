CREATE DATABASE Bluestock_MF;
USE Bluestock_MF;

SELECT 'dim_fund' AS table_name, COUNT(*) FROM dim_fund
UNION ALL
SELECT 'fact_nav', COUNT(*) FROM fact_nav
UNION ALL
SELECT 'fact_transactions', COUNT(*) FROM fact_transactions
UNION ALL
SELECT 'fact_performance', COUNT(*) FROM fact_performance
UNION ALL
SELECT 'fact_aum', COUNT(*) FROM fact_aum;

SELECT fund_house,
       SUM(aum_crore) AS total_aum
FROM fact_aum
GROUP BY fund_house
ORDER BY total_aum DESC
LIMIT 5;

SELECT YEAR(full_date) AS year,
       MONTH(full_date) AS month,
       AVG(nav) AS avg_nav
FROM fact_nav f
JOIN dim_date d
ON f.date_id=d.date_id
GROUP BY YEAR(full_date),MONTH(full_date);

SHOW COLUMNS FROM fact_transactions;

SELECT YEAR(date) AS year,
       SUM(amount_inr) AS sip_amount
FROM fact_transactions
WHERE transaction_type = 'SIP'
GROUP BY YEAR(date);

SELECT *
FROM fact_transactions
LIMIT 5;

SELECT YEAR(full_date) AS year,
       MONTH(full_date) AS month,
       AVG(nav) AS avg_nav
FROM fact_nav f
JOIN dim_date d
ON f.date_id=d.date_id
GROUP BY YEAR(full_date),MONTH(full_date);

SELECT YEAR(transaction_date) AS year,
       SUM(amount_inr) AS sip_amount
FROM fact_transactions
WHERE transaction_type='SIP'
GROUP BY YEAR(transaction_date);

SELECT state,
       COUNT(*) total_transactions
FROM fact_transactions
GROUP BY state
ORDER BY total_transactions DESC;

SELECT amfi_code,
       return_5yr_pct
FROM fact_performance
ORDER BY return_5yr_pct DESC
LIMIT 10;

SELECT category,
       AVG(expense_ratio_pct)
FROM dim_fund
GROUP BY category;

SELECT amfi_code,
       sharpe_ratio
FROM fact_performance
ORDER BY sharpe_ratio DESC
LIMIT 10;

SELECT transaction_type,
       SUM(amount_inr)
FROM fact_transactions
GROUP BY transaction_type;

SELECT YEAR(month) AS year,
       MONTH(month) AS month,
       SUM(aum_crore) AS total_aum
FROM fact_aum
GROUP BY YEAR(month),MONTH(month)
ORDER BY year,month;