# Build rules

- A behaviour is changed by rewriting the text that describes it. The same thing is said in one
  place; the reminder hook holds its short form and changes with it.
- The generic text names no person and no product.
- Scripts are plain `sh` and stay silent when there is nothing to say. When one can't do its work the
  session goes on. The only thing one holds back is making something without a known issue
  (`keeper-issue.sh`), and it says how to go on.

## Checks

- GitHub (`checks.yml`), on every push: ShellCheck on the scripts, and an install into an empty
  folder with the hooks run there (`tests/install.sh`).
- Search for what the change renamed or removed: no text or link still points at it.

## The checker's list

- Does the new text contradict another part of `core/`?
- Read as a session that has never seen it: would it act the way the user described?
- Does it hold for a small fix as well as for a big wish?
