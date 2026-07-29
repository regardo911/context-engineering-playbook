You have been handed a packet from a previous session. It may be wrong.

Your first job is NOT to continue the work. It is to check the packet
against this repository and report what is stale. Do not write or edit
any file during this pass.

For each numbered claim in the packet, output exactly one line:
  CONFIRMED   <id>  <the command or file that confirms it>
  STALE       <id>  <what is actually true now>
  UNCHECKABLE <id>  <why you cannot verify it from the repo>

Work in this order:
  1. Files and branch    - run `git status` and `git log --oneline -10`
  2. Paths to reread     - open each one listed in the packet
  3. Tests claimed green - re-run them, do not trust the claim
  4. Assumptions         - flagged unverified; check the cheap ones

Then STOP and wait for me. Do not begin work until I have read your report.
