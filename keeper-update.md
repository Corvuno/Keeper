# The weekly Keeper update

Runs every Friday morning as a scheduled task in the Keeper project. It turns what the user
called really good or really wrong into a better Keeper, and empties the logs it used.

1. Fetch the latest main of this repository and read `core/skills/keeper/` (SKILL.md, user.md,
   design.md, workshop.md) and `core/agents/`.
2. Read the learnings log of every product listed below, at
   `https://raw.githubusercontent.com/Corvuno/<repo>/main/.claude/keeper/learnings.md`. A missing
   or empty log is fine.
3. Look at the broader picture: what keeps going wrong or right in how the user and the Keeper
   work together, and what in the Keeper let it happen or made it work. A few misses usually
   share one cause; find that cause instead of answering each miss. What is specific to one
   product is left to that product.
4. Post in the thread, short and plain: what the logs showed, in a few lines, and the change you
   propose to the core: changing a core behaviour first, adding to the core if that isn't enough,
   and a guardrail only where really necessary. With nothing worth changing,
   say that in a line.
5. Wait for the user. On their yes: change the files here and push to main; then clean each
   product's log like a backlog: every entry this update looked at goes, used or left to the
   product, so the log holds only what is new since. The history keeps the rest. Push that to the
   product's main and report in a line what changed.

Products: Corvuno/BetweenUs, Corvuno/BlurNoMore, Corvuno/DupeNoMore.
Also read this repository's own log (Corvuno/Keeper, same path): it holds what was learned in work
that has no repository of its own.
