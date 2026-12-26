# Live verification — December 26, 2026

[Back to the project](../README.md)

The schema was deployed into a separate, empty Supabase project. All data is synthetic. The checks below were actually run against PostgreSQL and the project's REST Data API; they are not simulated responses.

## Database checks

| Check | Actual result |
| --- | --- |
| Seeded organizations | 3 |
| Seeded tickets | 10 |
| Unresolved queue | 8; high priority first |
| Birch Studio ticket history | 4 records (101, 104, 107, 110) |
| Count by category | Billing: 3, login: 3, product: 4 |
| Resolution simulation | Ticket 103 temporarily returned status `resolved`; rollback restored `waiting` (verified with a separate query) |
| RLS | Enabled for both tables |
| Anonymous table privileges | SELECT permitted; INSERT, UPDATE and DELETE denied on both tables |

An index on the tickets' foreign-key column supports organization lookups as the dataset grows. The security advisor returned no findings at the time of the check; the performance advisor reported an informational unused-index notice on the newly created index. With ten demo rows, a sequential scan can be cheaper; the index is retained for the foreign-key lookup use case. This was not a production security audit.

## HTTP/API verification

The Python script reads the URL and publishable key from local environment variables. Neither is committed. The following command output was captured after connecting to the live project:

```text
$ python3 queue_report.py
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

Additional direct HTTP checks:

```text
GET with publishable key: HTTP 200, 8 rows
GET without key: HTTP 401
PATCH with read-only key, nonexistent ticket: HTTP 401
```

The attempted PATCH was deliberately scoped to a nonexistent synthetic ticket ID to prevent altering even a demo record. The anonymous role does not have database UPDATE privileges or an update policy.

![Rendered transcript of live report and HTTP checks](live-api-report.png)

## Support investigation: a request returns HTTP 401

**Scenario:** A developer reports that their ticket queue cannot be loaded.

**Reproduction:** An unauthenticated request without the required API key was rejected with HTTP 401. The same endpoint and filter returned HTTP 200 with eight rows when a valid publishable key was supplied. A write attempt with that read-only key also returned HTTP 401.

**Diagnostic approach:**

1. Confirm the project URL, HTTP method, request path and whether the publishable key is included in the `apikey` header. Never request a secret or service-role key.
2. Reproduce with a minimal GET that requests only ticket IDs.
3. Compare the returned status and data with the expected SQL result.
4. If a correctly authenticated request fails, check Postgres object grants and RLS policies separately. A missing key and an access-denied write can both fail, so the status code alone does not identify the cause.
5. Don't grant write permissions merely to make a read-only report work.

**Customer-facing response:** The read endpoint works with a valid publishable key. Check that your client sends the key in the request header and uses GET for the queue. This demo intentionally denies writes using the anonymous client. If the issue persists, share the sanitized HTTP status and error message rather than your key.

This is a deliberately public-read demo of fictional records, not a production multi-tenant support desk. Real ticket data must use authenticated organization-scoped access policies.

Reference: [Supabase — Securing your API](https://supabase.com/docs/guides/api/securing-your-api).
