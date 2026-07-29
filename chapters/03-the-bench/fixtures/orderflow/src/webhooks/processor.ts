// Synthetic fixture. Never imported, never compiled. It exists to be diffed.
import { recordPayment } from "../db/schema";

export interface ProcessorEvent {
  event_id: string;
  account_id: string;
  amount_cents: number;
}

// The 202 body is a contract. A reconciliation job downstream parses receipt_id
// out of it, and it breaks silently if the shape changes.
export async function handleWebhook(event: ProcessorEvent) {
  const receipt = await recordPayment(event.account_id, event.amount_cents);
  return {
    status: 202,
    body: { receipt_id: receipt.id },
  };
}
