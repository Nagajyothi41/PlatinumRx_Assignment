-- 04_Clinic_Queries.sql

-- Q1: Revenue by channel
SELECT sales_channel, SUM(amount) AS total_revenue
FROM clinic_sales
GROUP BY sales_channel;

-- Q3: Monthly Profit/Loss
SELECT 
    MONTH(s.sale_date) AS month,
    SUM(s.amount) - COALESCE(SUM(e.expense_amount),0) AS profit_loss
FROM clinic_sales s
LEFT JOIN expenses e 
ON MONTH(s.sale_date) = MONTH(e.expense_date)
GROUP BY MONTH(s.sale_date);
