USE hcl_sql_assessment3;

DROP TABLE IF EXISTS Account;
CREATE TABLE Account (
    Account_ID VARCHAR(10) PRIMARY KEY,
    Account_Holder VARCHAR(100) NOT NULL,
    Balance DECIMAL(12, 2) NOT NULL,
    CONSTRAINT chk_account_balance CHECK (Balance >= 0)
) ENGINE=InnoDB;

INSERT INTO Account (Account_ID, Account_Holder, Balance) VALUES
    ('A', 'Account A', 10000.00),
    ('B', 'Account B', 5000.00);

SELECT * FROM Account;

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 5000.00
WHERE Account_ID = 'A' AND Balance >= 5000.00;

UPDATE Account
SET Balance = Balance + 5000.00
WHERE Account_ID = 'B';

SELECT * FROM Account;

COMMIT;

SELECT * FROM Account;

START TRANSACTION;

UPDATE Account
SET Balance = Balance - 2000.00
WHERE Account_ID = 'A';

SELECT * FROM Account;

ROLLBACK;

SELECT * FROM Account;

SELECT @@transaction_isolation AS current_session_isolation;
