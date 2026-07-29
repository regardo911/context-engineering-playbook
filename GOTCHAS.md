# gotchas

things that actually bit. no theory, just what broke and what it cost.

## the config artifacts are NOT at `.claude/` paths, on purpose

the one deliberate departure from the book's own paths, so here is the reasoning.

the book has you write `.claude/settings.json` with a `hooks.PreToolUse` block that
executes `~/.claude/guard.sh`. ship that file at its real path and anybody who clones this
repo and opens it in claude code silently gets a command hook attached, pointing at a
script that is probably not on their machine.

a skills repo gets away with shipping `.claude/skills/`, because a skill is inert until
invoked. a hooks block is not inert. it runs.

so: `settings.hooks.json`, `settings.statusline.json`, `rules/billing.md`,
`agents/schema-scout.md`, under plain directory names, with every chapter readme naming
the real destination. `check.sh` fails if a `.claude/` path ever appears in the tree.

cost: four files to copy by hand. right trade, and i would rather say so than have you
find out from a hook you did not install.

## `judge.sh` can truncate `scores.tsv`, and it is a race

`judge.sh` combines `set -euo pipefail` with `| head -1`. when the judge writes more than
fits in the pipe buffer, `head` exits first, the writer takes SIGPIPE, `pipefail`
propagates 141, `set -e` kills the run, and `scores.tsv` is left truncated part way
through a dimension.

reproducing it gave a more annoying answer than expected. thirty runs each:

```
100-line writer:      0/30 runs died
5,000-line writer:   26/30 runs died
200,000-line writer: 30/30 runs died   (exit 141)
```

bisecting put the boundary at 4,604 lines, about 21.9 KB, which is a pipe buffer and not a
line count. so a short judge is safe, a very verbose judge always dies, and in between it
is a coin flip that hands you a half-written `scores.tsv` and nothing you would notice at
the time.

it ships exactly as printed anyway. book-verbatim artifact, and a reader who followed along
has to recognise it. the one-line hardening is `awk 'NR==1'` or `sed -n 1p` instead of
`head -1`; both drain stdin, so nothing gets a SIGPIPE. i would change it in my own copy.
not going to change it in yours without saying so.

## the `:?` key guard does not stop the script it is in

my favourite, because the guard exists specifically to prevent the failure it then allows.

`count_for` starts with `: "${ANTHROPIC_API_KEY:?...}"`, which is the right idea. but it is
only ever called from inside a command substitution, and `:?` kills the subshell, not the
run:

```
$ f(){ : "${ANTHROPIC_API_KEY:?need a key}"; echo 5; }; echo "value: $(f)"; echo "kept going"
bash: ANTHROPIC_API_KEY: need a key
value: 
kept going
$ echo $?
0
```

loud on stderr, empty on stdout, exit 0. that is most of the failure the guard was written
to prevent, which was an auth error rendered as `null` with a zero exit.

`count_for` here is unchanged, guard line and all. the same precondition is repeated at top
level above it, where it actually exits 1.

## `ln -s AGENTS.md CLAUDE.md` fails for exactly the person it is for

```
$ ls
AGENTS.md  CLAUDE.md
$ ln -s AGENTS.md CLAUDE.md
ln: CLAUDE.md: File exists
$ echo $?
1
```

the section is addressed to somebody maintaining both files, so `CLAUDE.md` exists, so it
fails every time. delete or move it first, after salvaging anything worth keeping. the line
itself is unchanged.

## three of the four rubrics are mine, not the book's

the book names four rubric files and prints one, as the pattern. `correctness.md`,
`scope.md` and `convention.md` here are written to the stated spec and each says so in its
own header. same for bench tasks 02 and 03.

treat all four as drafts anyway. a rubric is not finished until twenty hand-graded diffs
have argued with it.

## `permissionDecision: defer` is in the book and not in the hook reference

the book lists `allow | deny | ask | defer`. the shipped CLI's hook reference lists the
first three, and the binary carries a note that `defer` is print-mode only.

not a contradiction, and `guard.sh` only ever emits `deny`, so nothing changes here.
recording it because if you write a hook that returns `defer` interactively you should know
the reference does not document it.

## the tilde in `settings.json` is unexpanded and i did not verify it

`"command": "~/.claude/statusline.sh"`, exactly as the book prints it and as the CLI's own
bundled setup instruction writes it.

whether the CLI expands `~` at runtime isn't something i confirmed by execution. the shape
matches the vendor's instruction, so it ships unchanged. if your status line is
mysteriously blank, try an absolute home path, and if that fixes it you have learned
something i did not.

## two from building this repo

`rot-sweep.sh` used to print its follow-up command with the home directory abbreviated to a
tilde, inside double quotes. bash does not expand a tilde inside quotes, so the suggested
command was a copy-pasteable path to nothing. it now prints the raw path for the command
and the abbreviated one only in the table.

`rot-check.sh`'s third section checks whether referenced paths exist, relative to wherever
you run it. real transcripts store absolute paths so it does not matter there, but the two
committed fixtures use repo-relative paths and only report correctly from the repo root.
`check.sh` runs from there. `cd` into the chapter folder and every path reads MISSING, and
that is your cwd, not rot.
