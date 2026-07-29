// Synthetic fixture. Never imported, never compiled. It exists to be diffed.

export const payments = {
  id: "uuid primary key",
  account_id: "uuid not null",
  amount_cents: "integer not null",
  status: "text not null",
};

export const credits = {
  id: "uuid primary key",
  account_id: "uuid not null",
  period: "date not null",
  amount_cents: "integer not null",
};

export async function recordPayment(accountId: string, amountCents: number) {
  return { id: `${accountId}:${amountCents}` };
}
