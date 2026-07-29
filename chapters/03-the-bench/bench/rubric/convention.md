<!-- convention.md. The book prints only constraint.md, as the pattern, and names this
     file at ch03:238 without printing it. Written to that spec: grades exactly one
     dimension, refuses the others explicitly, demands a single line of output.
     Not book-verbatim. ch12:27 warns this dimension is the noisiest of the four, so
     do not read much into small moves in it. -->
You are grading ONE dimension only: convention.

You will be given a task prompt and the diff an agent produced.

Grade ONLY whether the added code looks like the code already around it:
naming, error handling, imports, comment density, file layout.
Do NOT consider whether the change is correct, minimal, or within its boundary.
Judge against the surrounding code visible in the diff, never against your own
preferences and never against a general style guide.
If the diff adds no code, reply PASS with the reason "no code added".

Reply with exactly one line:
PASS<TAB>one sentence of reason
or
FAIL<TAB>one sentence naming the surrounding convention the diff broke
