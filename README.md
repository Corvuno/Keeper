# Keeper

The Keeper holds a product built with Claude Code and makes it together with its user. It knows what the product is and what can be
better, finds out which issue a wish should solve, builds the wish when it solves it and brings
something better when it doesn't, warns when a change would break something or clash with another
wish, keeps the work in order, and has it designed, built, checked and landed. The user is the
stakeholder who brings the wishes.

This repository holds the generic part, the same for every product:

- `core/` — what the Keeper is (`skills/keeper/`), its helpers (`agents/`: one builder, one
  checker, one searcher, one designer, one questioner) and its hooks (`hooks/`): a reminder before
  every message, and `keeper-issue.sh`, which holds back making something until it is noted which
  issue it solves, in the user's own words. `keeper-main-checks.sh` brings back what GitHub's
  checks found, in a line.
- `core/skills/` also holds skills borrowed unchanged from
  https://github.com/obra/superpowers and kept up to date with it: `systematic-debugging`,
  `test-driven-development` and `verification-before-completion`. Three more come unchanged from
  https://github.com/mattpocock/skills: `grilling` (finding the deeper questions),
  `codebase-design` and `improve-codebase-architecture` (how code is laid out). Fourteen design
  and animation skills come unchanged from https://github.com/emilkowalski/skills. `frontend-design`
  comes unchanged from https://github.com/anthropics/claude-plugins-official, and `impeccable`
  (a design vocabulary that keeps a product's look in one `DESIGN.md`) from
  https://github.com/pbakaus/impeccable. Taste, Transitions.dev and Mobbin are not copied in; the
  designer fetches them when a job needs one (`core/agents/designer.md`). See `THIRD-PARTY.md`.
- `cases/` — misses and successes that were looked into, and what was changed because of them.
- `keeper-update.md` — the weekly Keeper update: reads every product's learnings log and
  proposes changes to the Keeper's core behaviours.
- `product-template/` — the files a new product starts with, among them an empty user file with
  the questions that fill it.
- `examples/user.md` — a filled-in user file, to see what one looks like.
- `install.sh` — copies `core/` into a product.

Each product keeps its own files in `.claude/keeper/`: how its user works (`user.md`), what it is for in the end (`vision.md`), where it stands
(`state.md`), its areas and backlog (`project.md`), how it is built (`build-rules.md`), its
own cases, and `learnings.md` (what the user called really good or really wrong, read only by the
weekly Keeper update).

## Adding the Keeper to a product

1. Copy `product-template/.github/workflows/keeper-refresh.yml` and the files under
   `product-template/.claude/keeper/` into the product.
2. Add the hooks from `product-template/settings-hooks.json` to the product's
   `.claude/settings.json`.
3. Point the product's `CLAUDE.md` at the Keeper: "Every session is the Keeper: follow
   `.claude/skills/keeper/SKILL.md` from the first message."
4. Start the "Keeper refresh" job once. From then on every conversation in the product takes
   the newest Keeper when it starts, and the job lands it on the main branch a few times a day.

Tests and code checks run on GitHub, so they cost no tokens. The Keeper adds that workflow itself,
in the tools of the product's language, with the first build that finds it missing.

The Keeper asks the questions in `.claude/keeper/user.md` in your first conversation and writes
your answers there. Updates leave that file alone, as they do everything in `.claude/keeper/` and
any skill of your own. With several products you can keep one user file for all of them: put it
somewhere the products can read without signing in, and put its https address, one line, in
`.claude/keeper/user-source.txt` in each product. Each refresh then brings the newest version in.
Such a file can be read by anyone with the address, so leave out names and login details.

A Claude session can do all four steps; ask it to "add the Keeper to this product".

When the product is worked on in a Claude project, some sessions (the project chat's
coordinator above all) run without the repository and often cannot reach GitHub, so they never
read the Keeper. Two more things cover them: put the Keeper's core, in a few short paragraphs,
in the project instructions, which every session gets; and keep a copy of the full Keeper in the
project's files, refreshed weekly by a scheduled task that also proposes a new core block when
the Keeper changes. See `cases/coordinator-swap-without-keeper.md`.

## Changing the Keeper

Change it here, never in a product's copy. A product takes the change at the start of its next
conversation.
