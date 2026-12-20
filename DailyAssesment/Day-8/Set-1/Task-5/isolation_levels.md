# Transaction Isolation Levels

## 1. READ COMMITTED

- Reads only committed data.
- Does not read uncommitted changes.
- A later query in the same transaction can see changes committed by another transaction.

### Session 1

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
START TRANSACTION;

SELECT balance
FROM accounts
WHERE account_id = 101;
```

### Session 2

```sql
UPDATE accounts
SET balance = balance - 100
WHERE account_id = 101;

COMMIT;
```

### Session 1

```sql
SELECT balance
FROM accounts
WHERE account_id = 101;

COMMIT;
```

The second SELECT can see the updated committed balance.

## 2. SNAPSHOT ISOLATION

- Reads data from a consistent snapshot.
- Does not see changes committed by other transactions after the snapshot was established.
- MySQL InnoDB provides snapshot-based consistent reads under REPEATABLE READ.

### Session 1

```sql
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
START TRANSACTION;

SELECT balance
FROM accounts
WHERE account_id = 101;
```

### Session 2

```sql
UPDATE accounts
SET balance = balance - 100
WHERE account_id = 101;

COMMIT;
```

### Session 1

```sql
SELECT balance
FROM accounts
WHERE account_id = 101;

COMMIT;
```

Session 1 continues to see the original balance in its consistent reads.

## 3. MongoDB Multi-document Transactions

MongoDB transactions allow multiple document operations to succeed or fail together.

For a bank transfer:

1. Start a session.
2. Start a transaction.
3. Debit the sender account.
4. Credit the receiver account.
5. Insert transaction records.
6. Commit if all operations succeed.
7. Abort if an error occurs.

## 4. Cost of MongoDB Transactions

- Higher memory and processing usage.
- Increased transaction latency.
- Possible write conflicts when multiple transactions update the same documents.
- Requires a replica set or sharded cluster.
- More complex than single-document atomic updates.

For simple operations, single-document atomic updates are generally preferable.