USE BankTransferDB;

WITH transaction_statement AS (
    SELECT
        transaction_id,
        account_id,
        transaction_type,
        amount,
        transaction_date,
        description,
        balance_after
    FROM bank_transactions
)

SELECT
    transaction_id,
    account_id,
    transaction_type,
    amount,
    transaction_date,
    description,
    balance_after,

    ROW_NUMBER() OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
    ) AS transaction_number,

    LAG(balance_after) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
    ) AS previous_balance

FROM transaction_statement
ORDER BY account_id, transaction_date, transaction_id;