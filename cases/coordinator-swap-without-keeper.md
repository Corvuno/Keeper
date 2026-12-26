# A swapped-in coordinator ran without the Keeper — changed again, watch for it

**What happened.** In a Claude project, the coordinator (the session the user talks to in the
project chat) is sometimes replaced by a fresh session. The fresh one had not read the Keeper and
behaved like a plain default Claude: it built before asking, skipped the order, guessed at taste.
Threads it started inherited the same gap. The user noticed only from the quality dropping
suddenly, and recognised a default session in place of the Keeper.
**What the user expected.** The same Keeper every time, whichever session answers.
**Cause.** Being the Keeper depended on a session choosing to read the Keeper files. Product
sessions get that from the product's `CLAUDE.md`, but the coordinator often runs without the
repository and cannot reach GitHub, and a fresh one has no memory of having been told. The only
fallback was a copy of the Keeper in the project's files, which had gone stale.
**What was changed.** First the Keeper's core was pasted into the project instructions, with a copy
of the full Keeper in the project's files, refreshed weekly. Copies like that fall behind, and
running a project on the Keeper still didn't work for the user. Now the project instructions link to the live Keeper and say that
the project chat hands all work to threads (`core/skills/keeper/claude-project.md`). The Keeper
offers that text where it is missing. Not yet seen in use.
