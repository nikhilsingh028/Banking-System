-- Q1. Display all customers
SELECT * FROM customer;

-- Q2. Display all employees
SELECT * FROM employee;

-- Q3. Display all branches
SELECT * FROM branch;

-- Q4. Display all accounts
SELECT * FROM account;

-- Q5. Display all loans
SELECT * FROM loan;

-- Q6. Display all loan payments
SELECT * FROM loan_payment;

-- Q7. Display customer names and cities
SELECT cust_name, cust_city
FROM customer;

-- Q8. Display account IDs and balances
SELECT acc_id, balance
FROM account;

-- Q9. Find customers from Bhopal
SELECT *
FROM customer
WHERE cust_city = 'Bhopal';

-- Q10. Accounts with balance greater than 50000
SELECT *
FROM account
WHERE balance > 50000;

-- Q11. Loans greater than 400000
SELECT *
FROM loan
WHERE loan_amt > 400000;

-- Q12. Customers not from Bhopal
SELECT *
FROM customer
WHERE cust_city <> 'Bhopal';

-- Q13. Find Savings accounts
SELECT *
FROM account
WHERE acc_type = 'Savings';

-- Q14. Find Checking accounts
SELECT *
FROM account
WHERE acc_type = 'Checking';

-- Q15. Bhopal customers managed by employee 201
SELECT *
FROM customer
WHERE cust_city = 'Bhopal'
AND banker_id = 201;

-- Q16. Customers from Bhopal or Indore
SELECT *
FROM customer
WHERE cust_city = 'Bhopal'
OR cust_city = 'Indore';

-- Q17. Savings accounts with balance above 50000
SELECT *
FROM account
WHERE balance > 50000
AND acc_type = 'Savings';

-- Q18. Accounts that are not Savings
SELECT *
FROM account
WHERE NOT acc_type = 'Savings';


-- Q19. Sort customers alphabetically
SELECT *
FROM customer
ORDER BY cust_name ASC;

-- Q20. Highest balance first
SELECT *
FROM account
ORDER BY balance DESC;

-- Q21. Top 5 highest balance accounts
SELECT *
FROM account
ORDER BY balance DESC
LIMIT 5;

-- Q22. Three lowest loan amounts
SELECT *
FROM loan
ORDER BY loan_amt ASC
LIMIT 3;


-- Q23. Display unique customer cities
SELECT DISTINCT cust_city
FROM customer;

-- Q24. Display unique account types
SELECT DISTINCT acc_type
FROM account;

-- Q25. Display unique branch cities
SELECT DISTINCT branch_city
FROM branch;


-- Q26. Customer names starting with R
SELECT *
FROM customer
WHERE cust_name LIKE 'R%';

-- Q27. Customer names ending with a
SELECT *
FROM customer
WHERE cust_name LIKE '%a';

-- Q28. Customer names containing ha
SELECT *
FROM customer
WHERE cust_name LIKE '%ha%';

-- Q29. Customer names starting with A
SELECT *
FROM customer
WHERE cust_name LIKE 'A%';

-- Q30. Case-insensitive search for Rahul
SELECT *
FROM customer
WHERE cust_name ILIKE '%rahul%';



-- Q31. Accounts with balance between 30000 and 70000
SELECT *
FROM account
WHERE balance BETWEEN 30000 AND 70000;

-- Q32. Loans between 300000 and 600000
SELECT *
FROM loan
WHERE loan_amt BETWEEN 300000 AND 600000;

-- Q33. Customers from selected cities
SELECT *
FROM customer
WHERE cust_city IN ('Bhopal', 'Indore', 'Delhi');

-- Q34. Customers excluding Bhopal and Indore
SELECT *
FROM customer
WHERE cust_city NOT IN ('Bhopal', 'Indore');


-- Q35. Total number of customers
SELECT COUNT(*) AS total_customers
FROM customer;

-- Q36. Total employees
SELECT COUNT(*) AS total_employees
FROM employee;

-- Q37. Total accounts
SELECT COUNT(*) AS total_accounts
FROM account;

-- Q38. Total bank balance
SELECT SUM(balance) AS total_balance
FROM account;

-- Q39. Average account balance
SELECT AVG(balance) AS average_balance
FROM account;

-- Q40. Highest account balance
SELECT MAX(balance) AS highest_balance
FROM account;

-- Q41. Lowest account balance
SELECT MIN(balance) AS lowest_balance
FROM account;

-- Q42. Total loan amount
SELECT SUM(loan_amt) AS total_loan
FROM loan;

-- Q43. Average loan amount
SELECT AVG(loan_amt) AS average_loan
FROM loan;

-- Q44. Total loan payments
SELECT SUM(payment_amt) AS total_payments
FROM loan_payment;



-- Q45. Update customer city
UPDATE customer
SET cust_city = 'Mumbai'
WHERE cust_id = 101;

-- Q46. Update account balance
UPDATE account
SET balance = 60000
WHERE acc_id = 501;

-- Q47. Update employee phone number
UPDATE employee
SET ph_no = '9999999999'
WHERE emp_id = 201;


-- Q50. Display current date
SELECT CURRENT_DATE;

-- Q51. Display current date and time
SELECT NOW();

-- Q52. Extract year from payment date
SELECT payment_id,
       EXTRACT(YEAR FROM payment_date) AS payment_year
FROM loan_payment;

-- Q53. Extract month from payment date
SELECT payment_id,
       EXTRACT(MONTH FROM payment_date) AS payment_month
FROM loan_payment;

-- Q54. Format date as DD-MM-YYYY
SELECT payment_id,
       TO_CHAR(payment_date, 'DD-MM-YYYY') AS formatted_date
FROM loan_payment;

-- Q55. Payments after 1 February 2026
SELECT *
FROM loan_payment
WHERE payment_date > DATE '2026-02-01';



-- Q56. Categorize account balances
SELECT acc_id, balance,
CASE
    WHEN balance >= 70000 THEN 'High Balance'
    WHEN balance >= 40000 THEN 'Medium Balance'
    ELSE 'Low Balance'
END AS balance_category
FROM account;

-- Q57. Categorize loan amounts
SELECT loan_no, loan_amt,
CASE
    WHEN loan_amt >= 600000 THEN 'High Loan'
    WHEN loan_amt >= 400000 THEN 'Medium Loan'
    ELSE 'Low Loan'
END AS loan_category
FROM loan;



-- Q58. Replace NULL values with 0
SELECT acc_id,
       COALESCE(interest_rate, 0) AS interest_rate,
       COALESCE(overdraft_amt, 0) AS overdraft_amt
FROM account;

-- Q59. Find accounts with interest rate
SELECT *
FROM account
WHERE interest_rate IS NOT NULL;

-- Q60. Find accounts with overdraft facility
SELECT *
FROM account
WHERE overdraft_amt IS NOT NULL;