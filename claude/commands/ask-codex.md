---
description: Consult Codex as a read-only oracle; --edit lets it edit with Claude reviewing the diff
argument-hint: <question> [--edit]
---

Consult Codex about `$ARGUMENTS` following the workflow in ~/.claude/docs/oracle-agents.md.

## Invocation

- Oracle (default): `codex exec -s read-only -p oracle --color never "<composed prompt>"`
- Worker (`--edit` present in arguments): `codex exec -s workspace-write -p oracle --color never "<composed prompt>"`

`-p oracle` layers `~/.codex/oracle.config.toml` (the dotfiles' `codex/oracle.config.toml`) on the user config: these runs use `gpt-6.3-astra` at `high` reasoning effort, and other Codex use keeps the global defaults. Codex ignores a missing profile file without an error, so read the header the run prints, which holds a `model:` line and a `reasoning effort:` line. When they do not read `gpt-6.3-astra` and `high`, still use the answer, name the model that answered wherever the answer is relayed or recorded, and tell the user to run `dotfiles update`. Under `/fable-plan --auto`, where no user reads the session, record the miss once under the plan's **Decisions (auto)** instead of telling the user, when the plan is first written or, for a later call, at the next edit to it: `codex: oracle profile missed, answered on <model> at <effort>; run dotfiles update`, with the values the header printed (`unknown` for a missing line, each pair when the calls differ). Never add `-m` or `-c` to make up for it.

Codex prints its event stream to stdout; the final agent message is the answer. For long runs add `-o <scratchpad file>` and read the clean final message from there.
