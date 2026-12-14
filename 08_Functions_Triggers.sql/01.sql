
-- ==========================================
-- BANKING SYSTEM PROJECT
-- FUNCTIONS, PROCEDURES AND TRIGGERS
-- PostgreSQL
-- ==========================================


-- ==========================================
-- PART A: FUNCTIONS
-- ==========================================

-- Q1. Function to get customer name

CREATE OR REPLACE FUNCTION get_customer_name(p_cust_id INT)
RETURNS VARCHAR
LANGUAGE plpgsql
AS $$
DECLARE
    v_name VARCHAR;
BEGIN
    SELECT cust_name
    INTO v_name
    FROM customer
    WHERE cust_id = p_cust_id;

    RETURN v_name;
END;
$$;

-- Execute Function
SELECT get_customer_name(101);


-- Q2. Function to get account balance

CREATE OR REPLACE FUNCTION get_account_balance(p_acc_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_balance NUMERIC;
BEGIN
    SELECT balance
    INTO v_balance
    FROM account
    WHERE acc_id = p_acc_id;

    RETURN v_balance;
END;
$$;

SELECT get_account_balance(501);


-- Q3. Function to calculate total customer balance

CREATE OR REPLACE FUNCTION get_total_balance(p_cust_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_total NUMERIC;
BEGIN
    SELECT COALESCE(SUM(balance), 0)
    INTO v_total
    FROM account
    WHERE cust_id = p_cust_id;

    RETURN v_total;
END;
$$;

SELECT get_total_balance(101);


-- Q4. Function to count customer accounts

CREATE OR REPLACE FUNCTION count_customer_accounts(p_cust_id INT)
RETURNS INT
LANGUAGE plpgsql
AS $$
DECLARE
    v_count INT;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM account
    WHERE cust_id = p_cust_id;

    RETURN v_count;
END;
$$;

SELECT count_customer_accounts(101);


-- Q5. Function to calculate total loan amount

CREATE OR REPLACE FUNCTION get_total_loan(p_cust_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE
    v_total NUMERIC;
BEGIN
    SELECT COALESCE(SUM(loan_amt), 0)
    INTO v_total
    FROM loan
    WHERE cust_id = p_cust_id;

    RETURN v_total;
END;
$$;

SELECT get_total_loan(101);


-- ==========================================
-- PART B: STORED PROCEDURES
-- ==========================================

-- Q6. Procedure to deposit money

CREATE OR REPLACE PROCEDURE deposit_money(
    p_acc_id INT,
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_amount <= 0 THEN
        RAISE EXCEPTION 'Amount must be greater than zero';
    END IF;

    UPDATE account
    SET balance = balance + p_amount
    WHERE acc_id = p_acc_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Account not found';
    END IF;
END;
$$;

-- Execute Procedure
CALL deposit_money(501, 1000);


-- Q7. Procedure to withdraw money

CREATE OR REPLACE PROCEDURE withdraw_money(
    p_acc_id INT,
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_amount <= 0 THEN
        RAISE EXCEPTION 'Amount must be greater than zero';
    END IF;

    UPDATE account
    SET balance = balance - p_amount
    WHERE acc_id = p_acc_id
    AND balance >= p_amount;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Account not found or insufficient balance';
    END IF;
END;
$$;

CALL withdraw_money(501, 500);


-- Q8. Procedure to transfer money

CREATE OR REPLACE PROCEDURE transfer_money(
    p_sender INT,
    p_receiver INT,
    p_amount NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_sender = p_receiver THEN
        RAISE EXCEPTION 'Sender and receiver must be different';
    END IF;

    IF p_amount <= 0 THEN
        RAISE EXCEPTION 'Amount must be greater than zero';
    END IF;

    UPDATE account
    SET balance = balance - p_amount
    WHERE acc_id = p_sender
    AND balance >= p_amount;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Sender account not found or insufficient balance';
    END IF;

    UPDATE account
    SET balance = balance + p_amount
    WHERE acc_id = p_receiver;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Receiver account not found';
    END IF;
END;
$$;

CALL transfer_money(501, 502, 1000);


-- ==========================================
-- PART C: TRIGGERS
-- ==========================================

-- Q9. Create audit table

CREATE TABLE IF NOT EXISTS account_audit (
    audit_id SERIAL PRIMARY KEY,
    acc_id INT,
    old_balance NUMERIC,
    new_balance NUMERIC,
    operation VARCHAR(20),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Q10. Create Trigger Function

CREATE OR REPLACE FUNCTION account_update_audit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO account_audit(
        acc_id,
        old_balance,
        new_balance,
        operation
    )
    VALUES (
        OLD.acc_id,
        OLD.balance,
        NEW.balance,
        'UPDATE'
    );

    RETURN NEW;
END;
$$;


-- Q11. Create Trigger

CREATE TRIGGER trg_account_update
AFTER UPDATE OF balance
ON account
FOR EACH ROW
WHEN (OLD.balance IS DISTINCT FROM NEW.balance)
EXECUTE FUNCTION account_update_audit();


-- Q12. Test Trigger

UPDATE account
SET balance = balance + 500
WHERE acc_id = 501;

-- Check audit records
SELECT * FROM account_audit;


-- Q13. Trigger for preventing negative balance

CREATE OR REPLACE FUNCTION prevent_negative_balance()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.balance < 0 THEN
        RAISE EXCEPTION 'Account balance cannot be negative';
    END IF;

    RETURN NEW;
END;
$$;


CREATE TRIGGER trg_prevent_negative_balance
BEFORE INSERT OR UPDATE OF balance
ON account
FOR EACH ROW
EXECUTE FUNCTION prevent_negative_balance();


-- Q14. Test negative balance trigger
-- This query should generate an error.

-- UPDATE account
-- SET balance = -500
-- WHERE acc_id = 501;


-- ==========================================
-- PART D: TRIGGER INFORMATION
-- ==========================================

-- Q15. Display triggers on account table

SELECT
    trigger_name,
    event_manipulation,
    action_timing,
    action_statement
FROM information_schema.triggers
WHERE event_object_table = 'account';


-- Q16. Display audit records

SELECT *
FROM account_audit
ORDER BY audit_id DESC;


-- ==========================================
-- PART E: CLEANUP (OPTIONAL)
-- Run only if you want to remove objects
-- ==========================================

-- DROP TRIGGER trg_account_update ON account;
-- DROP TRIGGER trg_prevent_negative_balance ON account;

-- DROP FUNCTION account_update_audit();
-- DROP FUNCTION prevent_negative_balance();

-- DROP PROCEDURE deposit_money(INT, NUMERIC);
-- DROP PROCEDURE withdraw_money(INT, NUMERIC);
-- DROP PROCEDURE transfer_money(INT, INT, NUMERIC);

-- DROP FUNCTION get_customer_name(INT);
-- DROP FUNCTION get_account_balance(INT);
-- DROP FUNCTION get_total_balance(INT);
-- DROP FUNCTION count_customer_accounts(INT);
-- DROP FUNCTION get_total_loan(INT);

-- DROP TABLE account_audit;


-- ==========================================
-- END OF FILE
-- ==========================================
