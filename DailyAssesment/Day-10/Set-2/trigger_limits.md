# Trigger Limits – Bank Account Balance Guard

## 1. Nested Triggers

- A trigger can execute another trigger by modifying a different table.
- This is called nested trigger execution.
- SQL Server supports nested triggers up to 32 levels.
- Excessive nesting can affect performance and make debugging difficult.

**Example:**

An UPDATE trigger on accounts modifies an audit table, which activates another trigger on that table.

## 2. Recursive Triggers

- Recursive triggers occur when a trigger indirectly or directly activates itself again.
- This can create an infinite execution loop if not controlled.

**Prevention:**

- Disable recursive triggers when they are not required.
- Avoid updating the same table unnecessarily inside its trigger.
- Use conditions to prevent repeated execution.

```sql
-- Disable recursive triggers at database level
ALTER DATABASE BankBalanceGuardDB
SET RECURSIVE_TRIGGERS OFF;
```

## 3. Trigger Limitations

1. Triggers can increase database processing time.
2. Hidden execution makes debugging difficult.
3. Complex triggers are difficult to maintain.
4. Trigger execution can affect other database operations.

## 4. Conclusion

Triggers are useful for auditing financial transactions and enforcing database-level rules. However, they should be kept simple and carefully tested to avoid unexpected execution and performance issues.