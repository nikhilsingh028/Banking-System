
-- ==========================================
-- BANKING SYSTEM PROJECT
-- TRANSACTIONS
-- PostgreSQL
-- ==========================================


-- Q1. Start a Transaction
BEGIN;

-- Check current balance
SELECT * FROM account WHERE acc_id = 501;

-- End without saving
ROLLBACK;


-- ==========================================
-- Q2. COMMIT Transaction
-- ==========================================

BEGIN;

UPDATE account
SET balance = balance + 1000
WHERE acc_id = 501;

-- Check updated balance
SELECT * FROM account WHERE acc_id = 501;

-- Permanently save changes
COMMIT;


-- ==========================================
-- Q3. ROLLBACK Transaction
-- ==========================================

BEGIN;

UPDATE account
SET balance = balance - 500
WHERE acc_id = 501;

-- Check temporary balance
SELECT * FROM account WHERE acc_id = 501;

-- Undo the update
ROLLBACK;


-- ==========================================
-- Q4. SAVEPOINT Example
-- ==========================================

BEGIN;

UPDATE account
SET balance = balance - 1000
WHERE acc_id = 501;

-- Create checkpoint
SAVEPOINT first_savepoint;

UPDATE account
SET balance = balance + 2000
WHERE acc_id = 502;

-- Undo changes after savepoint
ROLLBACK TO SAVEPOINT first_savepoint;

-- Check balances
SELECT *
FROM account
WHERE acc_id IN (501, 502);

-- Undo complete transaction
ROLLBACK;


-- ==========================================
-- Q5. Multiple SAVEPOINTS
-- ==========================================

BEGIN;

UPDATE account
SET balance = balance + 500
WHERE acc_id = 501;

SAVEPOINT sp1;

UPDATE account
SET balance = balance + 1000
WHERE acc_id = 502;

SAVEPOINT sp2;

UPDATE account
SET balance = balance + 1500
WHERE acc_id = 503;

-- Undo changes after sp2
ROLLBACK TO SAVEPOINT sp2;

-- Savepoint sp1 is still available
ROLLBACK TO SAVEPOINT sp1;

-- Undo complete transaction
ROLLBACK;


-- ==========================================
-- Q6. BANK ACCOUNT TRANSFER
-- ==========================================

BEGIN;

-- Deduct money from sender
UPDATE account
SET balance = balance - 1000
WHERE acc_id = 501
AND balance >= 1000;

-- Add money to receiver
UPDATE account
SET balance = balance + 1000
WHERE acc_id = 502;

-- Verify balances
SELECT *
FROM account
WHERE acc_id IN (501, 502);

-- Practice only: undo the transfer
ROLLBACK;


-- ==========================================
-- Q7. Transaction with SAVEPOINT
-- ==========================================

BEGIN;

UPDATE account
SET balance = balance + 2000
WHERE acc_id = 501;

SAVEPOINT account_update;

UPDATE account
SET balance = balance - 500
WHERE acc_id = 502;

-- Undo second update only
ROLLBACK TO SAVEPOINT account_update;

-- Save first update
COMMIT;


-- ==========================================
-- Q8. Check Transaction Isolation Level
-- ==========================================

SHOW transaction_isolation;


-- ==========================================
-- Q9. Set Transaction Isolation Level
-- ==========================================

BEGIN;

SET TRANSACTION ISOLATION LEVEL
READ COMMITTED;

SELECT * FROM account;

ROLLBACK;


-- ==========================================
-- Q10. Read Only Transaction
-- ==========================================

BEGIN TRANSACTION READ ONLY;

SELECT * FROM customer;

SELECT * FROM account;

COMMIT;


-- ==========================================
-- END OF TRANSACTIONS
-- ==========================================
