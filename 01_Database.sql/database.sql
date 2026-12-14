
-- Employees
INSERT INTO Employee (Emp_name, Address, Ph_no) VALUES
('Amit Sharma', 'Delhi', '9876543210'),
('Rekha Singh', 'Mumbai', '8765432109'),
('Raj Malhotra', 'Chennai', '9988776655'),
('Sneha Das', 'Kolkata', '9123456780');

-- Branches
INSERT INTO Branch (Branch_name, Branch_city, Assets) VALUES
('Connaught Place', 'Delhi', 50000000.00),
('Andheri West', 'Mumbai', 42000000.00),
('T Nagar', 'Chennai', 37000000.00);

-- Customers
INSERT INTO Customer (Cust_name, Cust_city, Banker_id) VALUES
('Ravi Kumar', 'Delhi', 1),
('Pooja Verma', 'Mumbai', 2),
('Karan Kapoor', 'Delhi', 1),
('Neha Jain', 'Chennai', 3),
('Arjun Reddy', 'Chennai', 3),
('Isha Patel', 'Mumbai', 2),
('Manoj Yadav', 'Delhi', 1),
('Sneha Rao', 'Mumbai', 2),
('Rahul Bose', 'Kolkata', 4),
('Anjali Mehta', 'Mumbai', 2);

-- Accounts
INSERT INTO Account (Cust_id, Branch_id, Balance, Acc_type, Interest_rate, Overdraft_amt) VALUES
(1, 1, 30000.00, 'Savings', 3.5, 0.00),
(2, 2, 25000.00, 'Checking', 0.00, 10000.00),
(3, 1, 18000.00, 'Savings', 3.5, 0.00),
(4, 3, 35000.00, 'Checking', 0.00, 12000.00),
(5, 3, 42000.00, 'Savings', 4.0, 0.00),
(6, 2, 16000.00, 'Checking', 0.00, 15000.00),
(7, 1, 28000.00, 'Savings', 3.8, 0.00),
(8, 2, 27000.00, 'Savings', 3.5, 0.00),
(9, 1, 31000.00, 'Checking', 0.00, 20000.00),
(10, 2, 20000.00, 'Savings', 3.6, 0.00);

-- Loans
INSERT INTO Loan (Cust_id, Branch_id, Loan_amt) VALUES
(1, 1, 50000.00),
(2, 2, 75000.00),
(3, 1, 40000.00),
(4, 3, 60000.00),
(5, 3, 85000.00),
(6, 2, 30000.00),
(7, 1, 45000.00),
(8, 2, 50000.00),
(9, 1, 32000.00),
(10, 2, 70000.00);

-- Loan Payments
INSERT INTO Loan_Payment (Loan_no, Payment_amt, Payment_date) VALUES
(1, 10000.00, '2025-01-10'),
(2, 25000.00, '2025-02-15'),
(3, 10000.00, '2025-01-20'),
(4, 30000.00, '2025-03-01'),
(5, 15000.00, '2025-04-05'),
(6, 20000.00, '2025-03-10'),
(7, 15000.00, '2025-02-28'),
(8, 10000.00, '2025-01-25'),
(9, 12000.00, '2025-03-20'),
(10, 30000.00, '2025-02-12');