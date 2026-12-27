
# Day 9 – Set 2
## Insurance Premium Processing

### 1. Cursor-Based Approach

- Processes policies one at a time.
- Uses DECLARE, OPEN, FETCH and CLOSE.
- Updates each policy individually.
- Inserts a separate audit log for each policy.
- Generally slower for large datasets.

### 2. Set-Based Approach

- Processes multiple policies together.
- Uses UPDATE and INSERT statements.
- Updates all matching policies in one operation.
- Reduces repetitive code.
- Generally provides better performance.

### 3. Comparison

| Feature | Cursor | Set-Based |
|---|---|---|
| Processing | Row by row | Multiple rows |
| Performance | Generally slower | Generally faster |
| Code | More complex | Simpler |
| Maintenance | Difficult | Easier |
| Execution | Multiple operations | Bulk operation |

### 4. Conclusion

Set-based operations are generally preferred
for updating multiple insurance policies because
they are simpler and more efficient.

Cursors are useful when individual policy
processing is required.
