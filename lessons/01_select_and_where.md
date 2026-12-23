# Lesson 1 — Retrieving customer records

**Status:** Ready to practice; exercises have not been completed.

## Setup

1. Create a separate Supabase practice project. Do not use the No More Later project.
2. Open the project’s SQL Editor.
3. Run [01_customers.sql](../sql/01_customers.sql) once. It creates a private practice schema, a customer table, and five fictional records.
4. Verify that the final query shows five rows. The table is intended for practice in the SQL Editor; it is not exposed to client API users.

## Example

```sql
select full_name, city
from support_lab.customers
where city = 'Miami';
```

- `SELECT`: choose the columns to retrieve.
- `FROM`: identify the table; `support_lab` is its schema.
- `WHERE`: keep only matching rows.
- Single quotes delimit a text value.

The example returns two rows (Example Customers A and C).

## Practice

1. Retrieve all five customers and all their columns.
2. Retrieve only customer names and statuses.
3. Retrieve only customers with a status of `active`.
4. Find the customer with ID 102 and determine their status.

For each query, predict the result before running it.

## Simulated support ticket

"A customer says their account is active, but it is not showing in the active-customer list. Their customer ID is 102."

Investigate the customer record, explain what you found, and suggest a next step. Do not alter the record to make the ticket go away.

## Completion check

- Explain the meaning of each part of your query.
- Identify which row matches the ticket and what the stored status means.
- Write a brief customer-facing explanation without claiming there is a software defect unless you have evidence.

Reference: [Supabase — Tables and data](https://supabase.com/docs/guides/database/tables).
