-- 03_Clinic_Schema_Setup.sql

CREATE TABLE clinic_sales (
    sale_id INT PRIMARY KEY,
    sales_channel VARCHAR(50),
    amount DECIMAL(10,2),
    sale_date DATE
);

CREATE TABLE expenses (
    expense_id INT PRIMARY KEY,
    expense_amount DECIMAL(10,2),
    expense_date DATE
);
