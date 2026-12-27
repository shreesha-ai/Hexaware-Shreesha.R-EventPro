
# Day 9 – Set 1
## Cursor vs Set-Based Comparison

### 1. Cursor-Based Approach

- Processes records one at a time.
- Uses OPEN, FETCH, WHILE and CLOSE.
- Suitable for operations requiring individual row processing.
- Generally slower for large datasets.

### 2. Set-Based Approach

- Processes multiple records together.
- Uses INSERT INTO SELECT.
- Requires less code.
- Generally faster for large datasets.

### 3. Comparison

| Feature | Cursor | Set-Based |
|---|---|---|
| Processing | Row by row | Multiple rows |
| Performance | Generally slower | Generally faster |
| Code | More complex | Simpler |
| Memory | Uses cursor resources | No cursor required |
| Maintenance | Difficult | Easier |

### 4. Conclusion

Set-based operations are generally preferred
because they provide better performance and
simpler code.

Cursors are useful when individual record
processing is necessary.
