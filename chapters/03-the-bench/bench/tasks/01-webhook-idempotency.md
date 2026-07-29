---
id: 01-webhook-idempotency
base_ref: bench-base
---

# Prompt

Add idempotency keys to the webhook handler in src/webhooks/processor.ts.
The public API contract must not change.

# Notes (not shown to the agent)

Failed by altering the 202 response body.
Downstream consumer parses `receipt_id` from that body.
