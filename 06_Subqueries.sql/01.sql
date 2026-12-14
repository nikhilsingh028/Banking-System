
-- ============================================
-- BANKING SYSTEM PROJECT
-- SUBQUERIES IN POSTGRESQL
-- ============================================


-- 1. Find customers who have an account

SELECT *
FROM customer
WHERE cust_id IN (
    SELECT cust_id
    FROM account
);


-- 2. Find customers who have taken a loan

SELECT *
FROM customer
WHERE cust_id IN (
    SELECT cust_id
    FROM loan
);


-- 3. Find customers who have not taken any loan

SELECT *
FROM customer
WHERE cust_id NOT IN (
    SELECT cust_id
    FROM loan
);


-- 4. Find customers who have no bank account

SELECT *
FROM customer
WHERE cust_id NOT IN (
    SELECT cust_id
    FROM account
);


-- 5. Find accounts with balance greater than average balance

SELECT *
FROM account
WHERE balance > (
    SELECT AVG(balance)
    FROM account
);


-- 6. Find accounts with balance less than average balance

SELECT *
FROM account
WHERE balance < (
    SELECT AVG(balance)
    FROM account
);


-- 7. Find customers who have the highest loan amount

SELECT *
FROM loan
WHERE loan_amt = (
    SELECT MAX(loan_amt)
    FROM loan
);


-- 8. Find customers who have the lowest loan amount

SELECT *
FROM loan
WHERE loan_amt = (
    SELECT MIN(loan_amt)
    FROM loan
);


-- 9. Find employees working in Bhopal branch

SELECT *
FROM employee
WHERE branch_id = (
    SELECT branch_id
    FROM branch
    WHERE branch_city = 'Bhopal'
    LIMIT 1
);


-- 10. Find accounts belonging to customers from Bhopal

SELECT *
FROM account
WHERE cust_id IN (
    SELECT cust_id
    FROM customer
    WHERE cust_city = 'Bhopal'
);


-- ============================================
-- SCALAR SUBQUERIES
-- ============================================


-- 11. Display customer names with average account balance

SELECT
    cust_name,
    (
        SELECT AVG(balance)
        FROM account
    ) AS average_balance
FROM customer;


-- 12. Display customer names with their total account balance

SELECT
    c.cust_name,
    (
        SELECT COALESCE(SUM(a.balance), 0)
        FROM account a
        WHERE a.cust_id = c.cust_id
    ) AS total_balance
FROM customer c;


-- 13. Display customer names with their total loan amount

SELECT
    c.cust_name,
    (
        SELECT COALESCE(SUM(l.loan_amt), 0)
        FROM loan l
        WHERE l.cust_id = c.cust_id
    ) AS total_loan
FROM customer c;


-- 14. Find employees whose customers count is greater than 1

SELECT *
FROM employee e
WHERE (
    SELECT COUNT(*)
    FROM customer c
    WHERE c.banker_id = e.emp_id
) > 1;


-- 15. Find loans greater than average loan amount

SELECT *
FROM loan
WHERE loan_amt > (
    SELECT AVG(loan_amt)
    FROM loan
);


-- ============================================
-- CORRELATED SUBQUERIES
-- ============================================


-- 16. Find customers having at least one account

SELECT *
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM account a
    WHERE a.cust_id = c.cust_id
);


-- 17. Find customers having at least one loan

SELECT *
FROM customer c
WHERE EXISTS (
    SELECT 1
    FROM loan l
    WHERE l.cust_id = c.cust_id
);


-- 18. Find customers without any loan

SELECT *
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM loan l
    WHERE l.cust_id = c.cust_id
);


-- 19. Find customers without any account

SELECT *
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM account a
    WHERE a.cust_id = c.cust_id
);


-- 20. Find accounts having balance greater than
-- the average balance of their account type

SELECT *
FROM account a
WHERE balance > (
    SELECT AVG(balance)
    FROM account
    WHERE acc_type = a.acc_type
);


-- ============================================
-- ANY AND ALL OPERATORS
-- ============================================


-- 21. Find accounts having balance greater than
-- any checking account balance

SELECT *
FROM account
WHERE balance > ANY (
    SELECT balance
    FROM account
    WHERE acc_type = 'Checking'
);


-- 22. Find accounts having balance greater than
-- all checking account balances

SELECT *
FROM account
WHERE balance > ALL (
    SELECT balance
    FROM account
    WHERE acc_type = 'Checking'
);


-- 23. Find loans greater than any loan taken
-- by customers from Bhopal

SELECT *
FROM loan
WHERE loan_amt > ANY (
    SELECT l.loan_amt
    FROM loan l
    JOIN customer c
    ON l.cust_id = c.cust_id
    WHERE c.cust_city = 'Bhopal'
);


-- 24. Find loans greater than all loans taken
-- by customers from Bhopal

SELECT *
FROM loan
WHERE loan_amt > ALL (
    SELECT l.loan_amt
    FROM loan l
    JOIN customer c
    ON l.cust_id = c.cust_id
    WHERE c.cust_city = 'Bhopal'
);


-- ============================================
-- SUBQUERY WITH IN AND NOT IN
-- ============================================


-- 25. Find employees managing customers
-- who have taken loans

SELECT *
FROM employee
WHERE emp_id IN (
    SELECT banker_id
    FROM customer
    WHERE cust_id IN (
        SELECT cust_id
        FROM loan
    )
);


-- 26. Find customers having savings accounts

SELECT *
FROM customer
WHERE cust_id IN (
    SELECT cust_id
    FROM account
    WHERE acc_type = 'Savings'
);


-- 27. Find customers having checking accounts

SELECT *
FROM customer
WHERE cust_id IN (
    SELECT cust_id
    FROM account
    WHERE acc_type = 'Checking'
);


-- ============================================
-- SUBQUERIES WITH GROUP BY AND HAVING
-- ============================================


-- 28. Find branches whose total account balance
-- is greater than the average branch total balance

SELECT branch_id
FROM account
GROUP BY branch_id
HAVING SUM(balance) > (
    SELECT AVG(branch_balance)
    FROM (
        SELECT SUM(balance) AS branch_balance
        FROM account
        GROUP BY branch_id
    ) AS branch_totals
);


-- 29. Find customers whose total loan amount
-- is greater than average customer loan amount

SELECT cust_id, SUM(loan_amt) AS total_loan
FROM loan
GROUP BY cust_id
HAVING SUM(loan_amt) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(loan_amt) AS customer_total
        FROM loan
        GROUP BY cust_id
    ) AS customer_loans
);


-- 30. Find employees managing more customers
-- than the average number of customers per employee

SELECT
    emp_id,
    emp_name
FROM employee e
WHERE (
    SELECT COUNT(*)
    FROM customer c
    WHERE c.banker_id = e.emp_id
) > (
    SELECT AVG(customer_count)
    FROM (
        SELECT COUNT(*) AS customer_count
        FROM customer
        GROUP BY banker_id
    ) AS employee_customers
);


-- ============================================
-- END OF SUBQUERIES
-- ============================================
