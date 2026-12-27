# Trigger Pitfalls – Retail Price Change Audit

## 1. Risks of Using Triggers

**Risk 1: Hidden Logic**

- Triggers execute automatically when database operations occur.
- Developers may not know that additional logic is running.
- This makes debugging and maintenance difficult.

**Risk 2: Cascading Triggers**

- One trigger may modify another table.
- That modification may activate another trigger.
- This can cause unexpected execution chains and performance issues.

## 2. When Application Code Is Better

Application code is better when price validation requires complex business rules, external API calls, or user-specific decisions.

For example, a retailer may calculate discounts based on customer membership, promotional offers and purchase history. This logic is easier to maintain in application code.

## 3. Conclusion

Triggers are useful for automatic auditing and enforcing database-level rules. However, complex business logic is often better handled by application code.