
-- ============================================
-- BANKING SYSTEM PROJECT
-- COMPLETE SQL JOIN QUERIES
-- PostgreSQL
-- ============================================


-- 1. INNER JOIN
-- Display customer names with banker names

SELECT c.cust_id, c.cust_name,
       e.emp_name AS banker_name
FROM customer c
INNER JOIN employee e
ON c.banker_id = e.emp_id;


-- 2. INNER JOIN
-- Display customers with account details

SELECT c.cust_name, a.acc_id,
       a.balance, a.acc_type
FROM customer c
INNER JOIN account a
ON c.cust_id = a.cust_id;


-- 3. INNER JOIN
-- Display customers with loan details

SELECT c.cust_name, l.loan_no, l.loan_amt
FROM customer c
INNER JOIN loan l
ON c.cust_id = l.cust_id;


-- 4. INNER JOIN
-- Display loan details with payment information

SELECT l.loan_no, l.loan_amt,
       lp.payment_id, lp.payment_amt,
       lp.payment_date
FROM loan l
INNER JOIN loan_payment lp
ON l.loan_no = lp.loan_no;


-- 5. INNER JOIN
-- Display employees with branch names

SELECT e.emp_name, b.branch_name,
       b.branch_city
FROM employee e
INNER JOIN branch b
ON e.branch_id = b.branch_id;


-- ============================================
-- LEFT JOIN
-- ============================================


-- 6. Display all customers and account details

SELECT c.cust_name, a.acc_id, a.balance
FROM customer c
LEFT JOIN account a
ON c.cust_id = a.cust_id;


-- 7. Display all customers and loan details

SELECT c.cust_name, l.loan_no, l.loan_amt
FROM customer c
LEFT JOIN loan l
ON c.cust_id = l.cust_id;


-- 8. Display all employees and their customers

SELECT e.emp_name, c.cust_name
FROM employee e
LEFT JOIN customer c
ON e.emp_id = c.banker_id;


-- 9. Find customers who do not have loans

SELECT c.cust_id, c.cust_name
FROM customer c
LEFT JOIN loan l
ON c.cust_id = l.cust_id
WHERE l.loan_no IS NULL;


-- 10. Find customers who do not have accounts

SELECT c.cust_id, c.cust_name
FROM customer c
LEFT JOIN account a
ON c.cust_id = a.cust_id
WHERE a.acc_id IS NULL;


-- ============================================
-- RIGHT JOIN
-- ============================================


-- 11. Display all branches and their employees

SELECT b.branch_name, e.emp_name
FROM employee e
RIGHT JOIN branch b
ON e.branch_id = b.branch_id;


-- 12. Display all employees and their customers

SELECT e.emp_name, c.cust_name
FROM customer c
RIGHT JOIN employee e
ON c.banker_id = e.emp_id;


-- ============================================
-- FULL OUTER JOIN
-- ============================================


-- 13. Display all employees and customers

SELECT e.emp_name, c.cust_name
FROM employee e
FULL OUTER JOIN customer c
ON e.emp_id = c.banker_id;


-- 14. Display all branches and employees

SELECT b.branch_name, e.emp_name
FROM branch b
FULL OUTER JOIN employee e
ON b.branch_id = e.branch_id;


-- ============================================
-- CROSS JOIN
-- ============================================


-- 15. All possible customer and branch combinations

SELECT c.cust_name, b.branch_name
FROM customer c
CROSS JOIN branch b;


-- ============================================
-- SELF JOIN
-- ============================================


-- 16. Find employees working in the same branch

SELECT
    e1.emp_name AS employee1,
    e2.emp_name AS employee2,
    e1.branch_id
FROM employee e1
JOIN employee e2
ON e1.branch_id = e2.branch_id
AND e1.emp_id < e2.emp_id;


-- ============================================
-- MULTIPLE TABLE JOINS
-- ============================================


-- 17. Customer, banker and branch details

SELECT
    c.cust_name,
    e.emp_name AS banker_name,
    b.branch_name,
    b.branch_city
FROM customer c
JOIN employee e
ON c.banker_id = e.emp_id
JOIN branch b
ON e.branch_id = b.branch_id;


-- 18. Customer, account and branch details

SELECT
    c.cust_name,
    a.acc_id,
    a.balance,
    a.acc_type,
    b.branch_name
FROM customer c
JOIN account a
ON c.cust_id = a.cust_id
JOIN branch b
ON a.branch_id = b.branch_id;


-- 19. Customer, loan and payment details

SELECT
    c.cust_name,
    l.loan_no,
    l.loan_amt,
    lp.payment_amt,
    lp.payment_date
FROM customer c
JOIN loan l
ON c.cust_id = l.cust_id
JOIN loan_payment lp
ON l.loan_no = lp.loan_no;


-- 20. Customer, banker, loan and branch details

SELECT
    c.cust_name,
    e.emp_name AS banker_name,
    l.loan_no,
    l.loan_amt,
    b.branch_name
FROM customer c
JOIN employee e
ON c.banker_id = e.emp_id
JOIN loan l
ON c.cust_id = l.cust_id
JOIN branch b
ON l.branch_id = b.branch_id;


-- ============================================
-- JOINS WITH GROUP BY AND AGGREGATE FUNCTIONS
-- ============================================


-- 21. Find total accounts for each customer

SELECT
    c.cust_name,
    COUNT(a.acc_id) AS total_accounts
FROM customer c
LEFT JOIN account a
ON c.cust_id = a.cust_id
GROUP BY c.cust_id, c.cust_name;


-- 22. Find total loan amount for each customer

SELECT
    c.cust_name,
    COALESCE(SUM(l.loan_amt), 0) AS total_loan
FROM customer c
LEFT JOIN loan l
ON c.cust_id = l.cust_id
GROUP BY c.cust_id, c.cust_name;


-- 23. Find total payments for each loan

SELECT
    l.loan_no,
    l.loan_amt,
    COALESCE(SUM(lp.payment_amt), 0) AS total_payment
FROM loan l
LEFT JOIN loan_payment lp
ON l.loan_no = lp.loan_no
GROUP BY l.loan_no, l.loan_amt;


-- 24. Find total customers managed by each employee

SELECT
    e.emp_name,
    COUNT(c.cust_id) AS total_customers
FROM employee e
LEFT JOIN customer c
ON e.emp_id = c.banker_id
GROUP BY e.emp_id, e.emp_name;


-- 25. Find total account balance in each branch

SELECT
    b.branch_name,
    COALESCE(SUM(a.balance), 0) AS total_balance
FROM branch b
LEFT JOIN account a
ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name;


-- ============================================
-- END OF JOIN QUERIES
-- ============================================
