# The Keeper — this product

The product is the Keeper itself: the text and scripts in `core/`, which every product copies.
`.claude/skills`, `.claude/agents` and `.claude/hooks` here are links to `core/`, so there is one
text: edit it in `core/`. What lands on main reaches every product at its next conversation.

`.claude/keeper/user.md` links to `examples/user.md` in the same way.

## The areas

- How the Keeper behaves: `core/skills/keeper/`, the reminder in
  `core/hooks/keeper-reminder.sh`, the check before making in `core/hooks/keeper-issue.sh`.
- Its helpers: `core/agents/`.
- Borrowed skills: the other folders in `core/skills/`, copied unchanged from their sources
  (`THIRD-PARTY.md`). Never edited here.
- How it reaches a product: `install.sh`, `product-template/`, the other hooks, the workflows.

## What else to read, and when

- `cases/` (this repository's cases live there) before changing a behaviour: was it tried before?
- `README.md` when the way a product takes the Keeper changes.
- `keeper-update.md` for the weekly update.

## The backlog

The issues of Corvuno/Keeper on GitHub, with the states as labels.
