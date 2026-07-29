# configs/

A configuration is just the set of context files in play. `run.sh` copies
`configs/<name>/CLAUDE.md` over `./CLAUDE.md` on every trial, so a config
directory is a `CLAUDE.md` and nothing else.

Capture the two you are comparing (ch03:240):

```bash
mkdir -p bench/configs/A-current bench/configs/B-variant
cp CLAUDE.md bench/configs/A-current/CLAUDE.md
cp CLAUDE.md bench/configs/B-variant/CLAUDE.md   # then edit B
```

`A-current` is your file as it stands today. `B-variant` is that file with **one**
deliberate change. Delete one rule. Not five. Delete six at once and a null result
tells you nothing, because two might have helped and two might have hurt and they
cancelled, and finding out costs you the whole run again.

This directory ships empty of configs on purpose. Yours are your own `CLAUDE.md`,
and a starter `CLAUDE.md` from somebody else's repo is the exact thing Appendix A
opens by telling you not to paste.
