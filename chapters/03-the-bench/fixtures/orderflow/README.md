# orderflow (synthetic)

Not a real service. Not a starter kit. Not something to copy into your repo.

This is a bench **target**: six files shaped like the running example the book uses
from Chapter 2 onward, so that `check.sh` can prove `bench/run.sh`'s reset and
diff-capture logic offline with a stub writer standing in for `claude -p`. Those two
orderings, explained at ch03:280, were the book's own publish-blocking defects, and
they both fail silently, which is why they are worth a fixture.

`check.sh` copies this directory to a temp dir, runs `git init`, commits, and tags
`bench-base`. Nothing in here is ever run, compiled or imported. The TypeScript is
there because the book's example service is TypeScript, and it exists to be diffed.

A run against this fixture is not a bench result. It is a test of two `git` orderings.
Your bench result comes from your own repo, your own tasks and your own agent.
