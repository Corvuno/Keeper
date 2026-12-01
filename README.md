# Keeper

The Keeper is a partner for building a product with Claude Code: it knows the product, thinks
along, pushes back, notices what is off, refines a wish until it is well defined, and then has
it built, checked and landed. The owner is the creative mind; the Keeper is the designer, the
engineer and the one who keeps things moving.

This repository holds the generic part, the same for every product:

- `core/` — what the Keeper is (`skills/keeper/`), its helpers (`agents/`: one builder, one
  checker, one searcher, one designer, one questioner) and its reminders (`hooks/`). `skills/keeper/owner.md` is personal to
  the owner and is the one file another owner would replace.
- `core/skills/` also holds skills borrowed unchanged from
  https://github.com/obra/superpowers and kept up to date with it: `brainstorming` (finding out
  what is wanted before anything is built), `systematic-debugging`, `test-driven-development`
  and `verification-before-completion`. Three more come unchanged from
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
- `product-template/` — the files a new product starts with.
- `install.sh` — copies `core/` into a product.

Each product keeps its own files in `.claude/keeper/`: what it is (`vision.md`), where it stands
(`state.md`), its areas and backlog (`project.md`), how it is built (`build-rules.md`), its
own cases, and `learnings.md` (what the owner called really good or really wrong, read only by the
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
