
# Day 9 – Set 3
## Telecom Low-Balance Follow-up

### 1. Cursor-Based Approach

- Processes subscribers one by one.
- Uses DECLARE, OPEN, FETCH and CLOSE.
- Inserts a notification for each subscriber.
- Requires more execution steps.
- Generally slower for large datasets.

### 2. Set-Based Approach

- Processes multiple subscribers together.
- Uses INSERT INTO SELECT.
- Inserts notifications in one statement.
- Requires less code.
- Generally faster for large datasets.

### 3. Comparison

| Feature | Cursor | Set-Based |
|---|---|---|
| Processing | Row by row | Multiple rows |
| Performance | Generally slower | Generally faster |
| Code | More complex | Simpler |
| Execution | Individual inserts | Bulk insert |
| Maintenance | Difficult | Easier |

### 4. Execution Time Comparison

Execution time is measured using
SYSDATETIME() and DATEDIFF().

Actual execution times depend on the
number of subscribers and database system.

### 5. Conclusion

Set-based operations are generally preferred
because they reduce repetitive processing
and improve performance.

Cursors are useful when individual
subscriber processing is required.
