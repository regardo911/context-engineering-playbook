# Contributing

Fixes are welcome. Features are not.

This is a reference implementation of the eleven instruments one book describes, and its
job is to be recognisable to somebody who read that book. A twelfth instrument, however
good, breaks the only property that makes this repo worth cloning.

**Send a fix when** a script is broken on your platform, a path in a README is wrong, a
fixture does not sit where its comment says it does, `check.sh` passes something it should
catch, or a claim here is not true of the exact artifact it describes.

**Do not send** a new tool, a package manifest, a dependency, a plotting library, a
rewrite of a book-verbatim script into better shell, or a filled-in template. The five
scripts, the constraint rubric, the verification prompt, the agent definition and the rule
file are transcribed character for character on purpose, and the blanks in the templates
are the single most important thing about them.

If a book-verbatim script is genuinely wrong, say so in `GOTCHAS.md` with the reproduction
rather than editing the body. That is how the three entries already in there work.

Before opening a pull request:

```bash
./check.sh
```

It should report the same number of checks passed as failed zero. If your change adds an
offline artifact, add its check too. If your change cannot be checked offline, say why in
the pull request rather than adding a check that fakes it.
