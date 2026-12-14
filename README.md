# 🏦 Banking System DBMS Project

A comprehensive **Banking System Database Management Project** built using **PostgreSQL** and **pgAdmin 4**. This project demonstrates the practical implementation of relational database concepts through a structured banking database, covering database design, SQL queries, transactions, functions, stored procedures, and triggers.

The project simulates core banking operations such as customer management, account management, employee-banker relationships, loans, and loan payments.

---

## 🚀 Project Overview

The Banking System is designed to manage banking-related information efficiently while maintaining data consistency and referential integrity.

It uses a relational database structure with properly defined primary keys, foreign keys, constraints, and relationships between different entities.

**Key Highlights:**
- Complete relational database design.
- Six interconnected database tables.
- Primary key and foreign key constraints.
- Sample data for testing and validation.
- 60+ basic SQL query examples.
- Multiple types of SQL joins and subqueries.
- Views and indexes.
- Transaction management.
- User-defined functions and stored procedures.
- Triggers for automatic database operations and auditing.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| PostgreSQL | Relational Database Management System |
| pgAdmin 4 | Database administration and SQL execution |
| SQL | Database creation, manipulation, and querying |
| PL/pgSQL | Functions, procedures, and triggers |

---

## 📁 Project Structure

```text
Banking-System/
│
├── README.md
│
├── SQL/
│   ├── 01_Tables.sql
│   ├── 02_Data.sql
│   ├── 03_Basic_Queries.sql
│   ├── 04_Joins.sql
│   ├── 05_Subqueries.sql
│   ├── 07_Views_Indexes.sql
│   ├── 08_Transactions.sql
│   └── 09_Functions_Triggers.sql
│
└── ER_Diagram/
    └── banking_er_diagram.png
```

---

## 🧱 Database Schema

The database consists of six main tables:

| Table | Description |
|---|---|
| Branch | Stores branch name, city, and assets. |
| Employee | Stores employee and banker information. |
| Customer | Stores customer details and assigned banker. |
| Account | Stores savings and checking account information. |
| Loan | Stores loan details associated with customers and branches. |
| Loan_Payment | Maintains loan payment records and dates. |

### Database Relationships

- Branch → Employee: One-to-Many
- Employee → Customer: One-to-Many
- Customer → Account: One-to-Many
- Branch → Account: One-to-Many
- Customer → Loan: One-to-Many
- Branch → Loan: One-to-Many
- Loan → Loan_Payment: One-to-Many

---

## 📚 Concepts Implemented

### 1. Database Design
- Entity Relationship (ER) Diagram
- Relational Schema
- Primary Keys and Foreign Keys
- NOT NULL, UNIQUE and CHECK Constraints
- Database Normalization

### 2. Basic SQL Operations
- CREATE, INSERT, UPDATE and DELETE
- SELECT and DISTINCT
- WHERE, ORDER BY and LIMIT
- GROUP BY and HAVING
- Aggregate Functions
- String and Date Functions
- CASE Expressions

### 3. SQL Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- CROSS JOIN
- SELF JOIN
- Multiple Table Joins

### 4. Subqueries
- Single-row and Multiple-row Subqueries
- Nested Subqueries
- Correlated Subqueries
- EXISTS and NOT EXISTS
- IN and NOT IN
- ANY and ALL

### 5. Views and Indexes
- Creating and modifying Views
- Joining multiple tables through Views
- Creating Single-column Indexes
- Composite Indexes
- Unique Indexes
- Query Execution Analysis using EXPLAIN and EXPLAIN ANALYZE

### 6. Transaction Management
- BEGIN
- COMMIT
- ROLLBACK
- SAVEPOINT
- Transaction Isolation Levels
- Read-only Transactions

### 7. Functions and Stored Procedures
- User-defined Functions
- PL/pgSQL
- Customer Balance Calculation
- Account Balance Retrieval
- Deposit Operations
- Withdrawal Operations
- Fund Transfer Operations

### 8. Triggers and Auditing
- BEFORE and AFTER Triggers
- Automatic Account Update Auditing
- Preventing Negative Account Balances
- Maintaining Account Balance Change History

---

## 💡 Practical Banking Operations

The project demonstrates several real-world banking scenarios:

1. Retrieve customer and account information.
2. Find customers who have taken loans.
3. Calculate total customer account balances.
4. Calculate total loan amounts.
5. Identify employees managing the highest number of customers.
6. Retrieve branch-wise account balances.
7. Find customers without accounts or loans.
8. Deposit and withdraw money.
9. Transfer money between accounts.
10. Automatically record account balance changes using triggers.

---

## ⚙️ How to Run the Project

**Prerequisites:**
- PostgreSQL installed.
- pgAdmin 4 installed.

**Steps:**

1. Clone or download this repository.
2. Open pgAdmin 4.
3. Create a database named `banking_system`.
4. Open Query Tool for the newly created database.
5. Execute the SQL files in the following order:

```text
01_Tables.sql
02_Data.sql
03_Basic_Queries.sql
04_Joins.sql
05_Subqueries.sql
07_Views_Indexes.sql
08_Transactions.sql
09_Functions_Triggers.sql
```

6. Verify the tables, records, functions, procedures, and triggers.

**Note:** Transaction and procedure examples that modify account balances should be executed carefully. Some examples permanently update the sample data.

---

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

- Designing and implementing relational databases.
- Understanding relationships between database entities.
- Writing complex SQL queries.
- Working with joins and nested subqueries.
- Improving query organization using views and indexes.
- Managing database transactions.
- Developing reusable functions and stored procedures.
- Automating database operations using triggers.
- Maintaining data integrity and consistency.

---

## 🔮 Future Enhancements

- Add a Python or Django backend.
- Develop a user-friendly banking interface.
- Implement customer authentication and authorization.
- Add transaction history and account statements.
- Integrate the database with a REST API.

---

## 👨‍💻 Author

**Banking System DBMS Project**

Built as a hands-on project to strengthen practical knowledge of Database Management Systems and PostgreSQL.

---

⭐ If you find this project useful, consider giving it a star!
