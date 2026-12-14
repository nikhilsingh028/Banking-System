
-- ==========================================
-- BANKING SYSTEM PROJECT
-- VIEWS AND INDEXES
-- PostgreSQL
-- ==========================================


-- ==========================================
-- PART A: VIEWS
-- ==========================================

-- Q1. Create Customer View
CREATE VIEW customer_view AS
SELECT cust_id, cust_name, cust_city
FROM customer;


-- Q2. Display Customer View
SELECT * FROM customer_view;


-- Q3. Create Account View
CREATE VIEW account_view AS
SELECT acc_id, cust_id, balance, acc_type
FROM account;


-- Q4. Display Savings Accounts
SELECT *
FROM account_view
WHERE acc_type = 'Savings';


-- Q5. Customer and Account Details View
CREATE VIEW customer_account_view AS
SELECT
    c.cust_id,
    c.cust_name,
    c.cust_city,
    a.acc_id,
    a.balance,
    a.acc_type
FROM customer c
JOIN account a
ON c.cust_id = a.cust_id;


-- Q6. Display Customer Account Details
SELECT * FROM customer_account_view;


-- Q7. Customer and Banker Details View
CREATE VIEW customer_banker_view AS
SELECT
    c.cust_id,
    c.cust_name,
    e.emp_name AS banker_name
FROM customer c
JOIN employee e
ON c.banker_id = e.emp_id;


-- Q8. Display Customer Banker Details
SELECT * FROM customer_banker_view;


-- Q9. Loan Details View
CREATE VIEW loan_details_view AS
SELECT
    c.cust_name,
    l.loan_no,
    l.loan_amt,
    b.branch_name
FROM customer c
JOIN loan l
ON c.cust_id = l.cust_id
JOIN branch b
ON l.branch_id = b.branch_id;


-- Q10. Display Loan Details
SELECT * FROM loan_details_view;


-- Q11. Customer Total Balance View
CREATE VIEW customer_balance_view AS
SELECT
    c.cust_id,
    c.cust_name,
    COALESCE(SUM(a.balance), 0) AS total_balance
FROM customer c
LEFT JOIN account a
ON c.cust_id = a.cust_id
GROUP BY c.cust_id, c.cust_name;


-- Q12. Customers Having Balance Above 50000
SELECT *
FROM customer_balance_view
WHERE total_balance > 50000;


-- Q13. Replace Existing View
CREATE OR REPLACE VIEW customer_view AS
SELECT
    cust_id,
    cust_name,
    cust_city,
    banker_id
FROM customer;


-- Q14. Rename a View
ALTER VIEW customer_view
RENAME TO customer_information_view;


-- Q15. Drop a View
DROP VIEW customer_information_view;


-- ==========================================
-- PART B: INDEXES
-- ==========================================

-- Q16. Index on Customer Name
CREATE INDEX idx_customer_name
ON customer(cust_name);


-- Q17. Search Customer by Name
SELECT *
FROM customer
WHERE cust_name = 'Nikhil Sharma';


-- Q18. Index on Customer City
CREATE INDEX idx_customer_city
ON customer(cust_city);


-- Q19. Index on Account Balance
CREATE INDEX idx_account_balance
ON account(balance);


-- Q20. Index on Loan Amount
CREATE INDEX idx_loan_amount
ON loan(loan_amt);


-- Q21. Index on Payment Date
CREATE INDEX idx_payment_date
ON loan_payment(payment_date);


-- Q22. Composite Index
CREATE INDEX idx_customer_city_name
ON customer(cust_city, cust_name);


-- Q23. Unique Index on Employee Phone
CREATE UNIQUE INDEX idx_employee_phone
ON employee(ph_no);


-- Q24. Display Account Table Indexes
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'account';


-- Q25. Drop Customer City Index
DROP INDEX idx_customer_city;


-- ==========================================
-- PART C: ADVANCED INDEX PRACTICE
-- ==========================================

-- Q26. Check Query Execution Plan
EXPLAIN
SELECT *
FROM customer
WHERE cust_name = 'Nikhil Sharma';


-- Q27. Check Actual Query Execution
EXPLAIN ANALYZE
SELECT *
FROM customer
WHERE cust_name = 'Nikhil Sharma';


-- ==========================================
-- END OF VIEWS AND INDEXES
-- ==========================================
