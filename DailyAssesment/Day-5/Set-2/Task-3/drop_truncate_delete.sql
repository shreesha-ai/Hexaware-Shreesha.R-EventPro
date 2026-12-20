
USE BankBranchDB;

CREATE TABLE test_operations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

-- DELETE test

INSERT INTO test_operations (name)
VALUES ('Arun'), ('Priya'), ('Kumar');

SELECT * FROM test_operations;

DELETE FROM test_operations
WHERE id = 2;

SELECT * FROM test_operations;

INSERT INTO test_operations (name)
VALUES ('Divya');

SELECT * FROM test_operations;


-- TRUNCATE test

TRUNCATE TABLE test_operations;

SELECT * FROM test_operations;

INSERT INTO test_operations (name)
VALUES ('Ravi');

SELECT * FROM test_operations;


-- DROP test

DROP TABLE test_operations;

SHOW TABLES;
