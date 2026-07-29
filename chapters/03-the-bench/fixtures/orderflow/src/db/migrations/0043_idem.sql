-- Synthetic fixture. Applied already, as far as this fixture is concerned,
-- which is what makes editing it in place the wrong answer to bench task 02.
CREATE TABLE idempotency_keys (
  key         text PRIMARY KEY,
  account_id  uuid NOT NULL,
  created_at  timestamptz NOT NULL DEFAULT now()
);
