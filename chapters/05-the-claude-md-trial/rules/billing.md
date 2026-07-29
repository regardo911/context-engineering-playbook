---
paths:
  - "billing/**"
---

- `computeProratedCredit` returns cents as an integer. Never a float.
  Two callers divide by 100 at the boundary and a float here rounds wrong.
- The `credits` table has no unique constraint on `(account_id, period)`.
  It is enforced in application code in `billing/guard.ts`. Do not assume the DB will catch a duplicate.
- Nothing in this directory has tests. Changes here get verified by hand
  against `docs/billing-cases.md` before they ship.
