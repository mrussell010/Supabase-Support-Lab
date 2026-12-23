# Supabase Support Desk

Slotline is a fictional scheduling service. Its support team handles login, billing and booking issues for three organizations. This sample uses PostgreSQL to investigate tickets and a Python client to read the queue over HTTP.

### Sample output from a simulated API response

```text
8 unresolved tickets
#101  high   open     Charged twice for December
#102  high   open     Staff cannot sign in after domain change
#103  normal waiting  Calendar shows wrong time zone
#105  normal waiting  Password reset email missing
#106  normal open     Weekend sessions absent from export
#107  normal open     Cannot invite a new instructor
#108  low    open     How are extra seats billed?
#110  high   open     Two bookings for the same slot

```

## Investigating ticket 101

Birch Studio reports two December charges. The organization lookup shows a previous invoice request, ticket 104. That case concerned November. Neither ticket proves two payments settled.

**Customer reply**

> I’m sorry you’re seeing two charges. Could you confirm whether both appear as posted or one is still pending? Please share the invoice number through this support thread and leave out card details. I’ll use that reference to check the billing records and follow up here.

**Internal handoff**

Keep 101 open at high priority. Ask billing to compare the invoice with settled payment IDs and any reversals. If two payments settled for one invoice, escalate for refund review. Record the outcome before closing the ticket.

## Run the demo

1. Use an empty Supabase project with the Data API enabled. Run [setup](sql/setup.sql) once in SQL Editor. Both tables have row-level security. Anonymous read access covers all synthetic rows across organizations for this demo. Never use these policies with real customer data.
2. Run the statements in [queue queries](sql/queue.sql) individually. Expect eight unresolved tickets, four Birch Studio records and category totals of three billing, three login and four product cases.
3. Run [resolution simulation](sql/resolve.sql) as one block. It changes waiting ticket 103 to resolved and rolls back so the exercise is repeatable.
4. Set SUPABASE_URL to the project URL and SUPABASE_PUBLISHABLE_KEY to its publishable key in your local environment. Run `python3 queue_report.py` with Python 3.9 or newer. No packages are required. Keep credentials out of Git.

The report orders cases by ID. The SQL queue sorts by priority. Live Supabase verification is pending.
