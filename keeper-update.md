# The weekly Keeper update

Runs every Friday morning as a scheduled task in the Keeper project. It turns what the owner
called really good or really wrong into a better Keeper, and empties the logs it used.

1. Fetch the latest main of this repository and read `core/skills/keeper/` (SKILL.md, owner.md,
   design.md, workshop.md) and `core/agents/`.
2. Read the learnings log of every product listed below, at
   `https://raw.githubusercontent.com/Corvuno/<repo>/main/.claude/keeper/learnings.md`. A missing
   or empty log is fine.
3. Look across the entries for what keeps going right and wrong. Ask what in the core behaviours
   let it happen, or made it work. One product's taste stays in that product; only what is about
   working with the owner, or about how the Keeper works, comes here.
4. Post in the thread, short and plain: what the logs showed, in a few lines, and the changes you
   propose to the core behaviours, each as the behaviour it becomes (changed in place, not a new
   rule; adding is the exception and you say so). With nothing worth changing, say that in a line.
5. Wait for the owner. On their yes: change the files here and push to main; then, in each
   product, remove the entries that were used and push that to the product's main. Entries not
   used stay. Report in a line what changed.

Products: Corvuno/BetweenUs, Corvuno/BlurNoMore, Corvuno/DupeNoMore.
