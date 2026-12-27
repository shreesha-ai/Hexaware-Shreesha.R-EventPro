# Hospital Bed Capacity Control – Justification

## 1. When Is a Constraint Better Than a Trigger?

- Constraints are suitable for simple database validation rules.
- They are easier to understand and maintain.
- They automatically reject invalid data.

**Example:**

A CHECK constraint can prevent negative ward capacity.

```sql
ALTER TABLE wards
ADD CONSTRAINT CK_Ward_Capacity
CHECK (capacity >= 0);
```

## 2. When Is a Stored Procedure Better Than a Trigger?

- Stored procedures are useful when business operations require explicit execution.
- They allow developers to control the admission process.
- They can perform multiple validations before inserting records.

**Example:**

A stored procedure can check available beds, validate patient details and then register an admission.

## 3. Why Use Triggers?

Triggers are useful when database changes must automatically generate audit records or enforce rules regardless of which application performs the operation.

## 4. Conclusion

Constraints are better for simple validation rules, stored procedures are better for controlled business workflows, and triggers are useful for automatic auditing and database-level event handling.