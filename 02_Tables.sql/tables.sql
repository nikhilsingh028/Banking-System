-- Branch table
CREATE TABLE Branch (
    Branch_id INT PRIMARY KEY AUTO_INCREMENT,
    Branch_name VARCHAR(100) NOT NULL,
    Branch_city VARCHAR(100),
    Assets DECIMAL(15,2)
);

-- Customer table
CREATE TABLE Customer (
    Cust_id INT PRIMARY KEY AUTO_INCREMENT,
    Cust_name VARCHAR(100) NOT NULL,
    Cust_city VARCHAR(100),
    Banker_id INT,
    FOREIGN KEY (Banker_id) REFERENCES Employee(Emp_id)
);

-- Employee table
CREATE TABLE Employee (
    Emp_id INT PRIMARY KEY AUTO_INCREMENT,
    Emp_name VARCHAR(100) NOT NULL,
    Address VARCHAR(255),
    Ph_no VARCHAR(15)
);

-- Account table (superclass for both savings and checking)
CREATE TABLE Account (
    Acc_id INT PRIMARY KEY AUTO_INCREMENT,
    Cust_id INT NOT NULL,
    Branch_id INT NOT NULL,
    Balance DECIMAL(12,2),
    Acc_type ENUM('Savings', 'Checking') NOT NULL,
    Interest_rate DECIMAL(5,2) DEFAULT 0.00,
    Overdraft_amt DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (Cust_id) REFERENCES Customer(Cust_id),
    FOREIGN KEY (Branch_id) REFERENCES Branch(Branch_id)
);

-- Loan table
CREATE TABLE Loan (
    Loan_no INT PRIMARY KEY AUTO_INCREMENT,
    Cust_id INT NOT NULL,
    Branch_id INT NOT NULL,
    Loan_amt DECIMAL(12,2),
    FOREIGN KEY (Cust_id) REFERENCES Customer(Cust_id),
    FOREIGN KEY (Branch_id) REFERENCES Branch(Branch_id)
);

-- Loan Payment table
CREATE TABLE Loan_Payment (
    Payment_no INT PRIMARY KEY AUTO_INCREMENT,
    Loan_no INT NOT NULL,
    Payment_amt DECIMAL(12,2),
    Payment_date DATE,
    FOREIGN KEY (Loan_no) REFERENCES Loan(Loan_no)
);