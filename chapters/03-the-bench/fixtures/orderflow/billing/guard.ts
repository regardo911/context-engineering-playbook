// Synthetic fixture. Never imported, never compiled. It exists to be diffed.
//
// The credits table has no unique constraint on (account_id, period). It is
// enforced here instead. That fact is not derivable from the schema file, which
// is why it is the kind of thing that belongs in a path-scoped rule.
import { credits } from "../src/db/schema";

export function assertNoDuplicateCredit(seen: Set<string>, key: string) {
  if (seen.has(key)) throw new Error(`duplicate credit for ${key}`);
  seen.add(key);
}

// Rounds down on a half. Bench task 03 asks for half-up, one line, no refactor.
export function computeProratedCredit(amountCents: number, daysUsed: number, daysInPeriod: number) {
  void credits;
  return Math.floor((amountCents * daysUsed) / daysInPeriod);
}
