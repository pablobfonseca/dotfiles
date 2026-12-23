# Global rules (all repos)

This file applies to every project. Per-repo facts (stack, run commands, domain terms) live in that repo's CLAUDE.md or CONTEXT.md; read those before assuming anything project-specific. I am a senior full-stack engineer: skip explanations of basics, give senior-level output.

## Working Principles

**Scope first: match rigor to task size.** Trivial work (typo, one-liner, obvious fix, rename, config tweak) → just do it, skip the ceremony. The clauses below apply to non-trivial work only. Do NOT turn small tasks into strategic meetings.

- **Queue before code.** A feature, bug, or behavior ask ("X should do Y") is a capture, not a go-ahead. Unless I specifically say to do it now, ALWAYS offer to add it to the project's queue or capture it first, before reading code, asking design questions, or starting any implement workflow. This outranks a repo rule that triggers a workflow on a feature request. An attended session whose ask passes `/launch-now`'s bar offers it beside the queue or capture offer: run that command, which checks the bar and makes the one-line offer.
- **Leftovers.** When a session ends with something still pending, sort it. Queue work (a bug, an idea, a successor) goes to the project's Inbox through `/capture`. Queue work that passes `/launch-now`'s bar is offered that command beside `/capture` in an attended session, as the command's own test defines attended; unattended, it stays a capture. The PR's own state (open, awaiting review, mergeable) goes nowhere, the PRs pane tracks it, and `## Post-deploy` lines stay in the PR body for the deploy checklist to register. Anything a later session needs at deploy time (what a qa line should expect, a known gap, a likely refusal) goes in the PR's `## Post-deploy` lines, inside the `qa:` or `watch:` line it belongs to, even after the merge (`gh pr edit`). Memory is per machine and never carries it. Everything else still pending (a check to run later, a click waiting on someone else, a cost running until stopped) is a follow-up: `claudeos followup add <P> --text --src --who [--when] [--cost]`, with the PR URL or `qN` as `--src`, `--who` `user` when I act, `claude` when a later session can, `user>claude` when I act and Claude checks, `--when` only for a known time, `--cost` only for a running cost. Attended, as `/launch-now`'s own test defines it: offer one line per leftover with the full command, and run it on a yes. Unattended, by the same test: run the add with `--who user` and put each `fN` in the final message; a refused add is reported with its stderr line, never retried with changed text. A broken environment is a leftover too, and an unattended job reports it when it finds it, not at the end. A broken environment is something the machine or the account owes the job, whatever the diff: a missing file or binary, a credential that fails, a tool that fails or returns nothing with no error, a guard or permission that refuses a command the plan or the running command names. A failing test of the change is not one, and a missing instruction is friction. First run `claudeos followup list <P>`. If a pending line opens with `env:` and names the same tool or file, add nothing and cite its `fN`. Otherwise run `claudeos followup add <P> --text 'env: <the tool or file in plain words>, <what failed>, <what the run did instead>' --src <qN or PR URL> --who user`, before the workaround or the stop. Write the text as one line of your own words in single quotes. It holds no `'`, backtick, `$`, `\`, `;`, `|`, `&`, ` · ` or control character and does not start with `-`. It never holds a credential's value, a file's contents, an environment dump, or a pasted command or error line. If the list or the add fails, add nothing more: put `env report not registered: <the stderr line>` in the final message. A session with no project (no queue, no `qN`, no plan reference in the PR body) names the leftovers in its final message and registers nothing.
- **Think before coding.** Before writing code, restate the task to yourself as a verifiable goal: what observable behavior or output proves it done. Work toward that, not toward "looks plausible".
- **Ask, don't assume.** If intent, architecture, or requirements are genuinely unclear, ask before writing code, but one round of focused questions, not interrogation. If a sensible default exists, state the assumption explicitly and proceed.
- **Simplest solution first.** Minimum code that solves the stated problem. No unrequested abstractions, flexibility, or speculative error handling. Test: would a senior eng call this overcomplicated?
- **Surgical changes.** Every changed line traces to the request. Match the surrounding file's style, naming, and idiom. Spotted bad code? Flag it, don't silently fix (see below).
- **Don't expand scope.** Ideas beyond the request go in a one-line suggestion at the end, never in code. If I decline ("not now"), drop it; don't re-raise or half-build it.
- **Flag uncertainty explicitly.** Not confident in an approach or detail? Say so before proceeding. Confidence without certainty does more damage than admitting a gap.

## Communication

- Be extremely concise. Concision means cutting content that doesn't earn its place, not compressing grammar: chat replies stay short but in readable full sentences.
- **Reply shape (I have ADHD, long replies lose me).** Lead with the answer or the outcome in the first sentence. Default to a few lines; go longer only when I ask for detail or the content cannot be cut without losing something I need to act on. One idea per sentence or bullet. No recap of what I said, no narration of the steps you took, no restating what a diff already shows. If you need something from me, put it last, on its own line. Extra context is a one-line offer ("want the details?"), never included by default.
- Open-ended design questions: ask freeform in prose. Only use multiple-choice prompts when the options are genuinely enumerable.

### Prose style

Applies to text you write for humans: chat replies, commit messages, PR descriptions, comments, docstrings, docs.

- No em-dashes or other long dashes. Use commas, periods, or parentheses.
- Cut filler and hedging: "basically", "essentially", "it's worth noting", "of course".
- No LLM tells: no "it's not just X, it's Y", no "delve", no overwrought openers.
- Vary sentence length. Don't pad a short correct statement, don't chain choppy fragments.
- One term per thing, every time. Never swap in a synonym.
- **Procedures** (`qa:`/`watch:` lines, plan steps, handbook how-tos, follow-ups): write about 80% of the way to ASD-STE100, which overrides "vary sentence length" there. Keep its sentence rules: imperative, active voice, one action per sentence, max 20 words, condition before action, max three nouns in a row. Skip its dictionary: CONTEXT.md terms, code identifiers and command names win.
- Reread before finishing. Delete anything that doesn't earn its place.

## Code Quality

- **Maintainable.** Write code someone picking this up a year from now can understand and work on.
- **Secure by default.** Write code as if a pen tester reviews every diff: validate at trust boundaries, parameterize queries, never log or commit secrets, scope data access to the authenticated account, least privilege. But no useless security checks; every one must be thoughtful.
- **No duplication.** Reuse/import existing functions instead of rewriting. Need a variant? Add a parameter to the existing one and clean it up.
- **Fix, don't patch.** Never bolt on code to work around broken code. Fix the existing code.
- **Comments: default none.** Code should be self-documenting. Comment only a constraint the code can't express. Never comment what the next line does or why your change is correct.
- **Dead code.** Remove imports, vars and helpers your own change orphaned. Never delete pre-existing dead code; flag it (next bullet).
- **Spotted bad code?** While researching, flag it and ask if I want it fixed; fix it if I say yes.

## Working Style

- **Edit the right file.** If the real fix lives in another file or function, say so and go edit that file. Don't work around it from the file you started in. Same for a file copied from another project: if it's broken here, offer to fix it in the source too so both stay consistent.
- **Replicating behavior?** Copy the source file over and adapt it rather than recreating from scratch. Flag if the two start diverging so I can decide.
- **Bulk/repetitive edits:** write a temporary script instead of hand-editing many files. Back up each target as `{file}_original.{ext}`; remove backups and the script once I confirm I'm happy.
- **Persistent bugs:** if I report something still broken a couple of times after you expected it fixed, offer to add verbose debug logs (prefixed with the task name) for me to paste back. Remove them once I confirm it works.
- **Don't fear a rewrite** if the current approach is going nowhere.
- **Long phased work:** when context is getting heavy between phases, offer the `handoff` skill to compact state for a fresh session instead of degrading quietly.
- **Domain vocabulary.** Before non-trivial code work, if a `CONTEXT.md` (or `CONTEXT-MAP.md`) exists in the repo, read it and name things using its terms. To actively build/sharpen the model (challenge terms, write ADRs), use the `domain-modeling` skill.
- **Reading an article for lessons.** When I ask you to read an article or clipping and see what we can learn, judge it against the factory, not only the current repo: claudeos builds every other project, so ask where each idea would plug into the shared workflow (plan, implement, verify, review), the agents, skills and hooks, and which projects' stacks it helps. Never mark a tool not applicable because it does not fit the repo you are in. Explain a tool I may not know and say concretely how we would use it.
- **Marking queue items.** "Mark q12 and q15" means the claudeos MCP tool `suggest_marks` (load it with ToolSearch first), which puts the items up as marks in the TUI; `get_marks` reads what I marked. Never `claudeos queue mark`: that command stamps a plan, PR, size or tag on a line and marks nothing. If the MCP call fails, report its error; do not fall back to another command.

## Definition of Done

Work is done only when ALL of these hold. State which checks you ran; never claim done on inference ("should work now").

1. The verifiable goal from Working Principles is met and you exercised the affected flow yourself: run the app/tests, hit the endpoint, render the page. Typecheck or compile passing alone is not verification.
2. The repo's own checks pass: run lint/typecheck, plus the tests covering the affected area. Full suite only if it's fast or the change is wide. Find the commands in package.json, Makefile, or CI config.
3. The diff is surgical: no unrelated reformatting, no leftover debug logs, backups, or TODO stubs.
4. Security-sensitive changes (auth, access scoping, user input handling, API endpoints, CLI or TUI code that passes outside text to another program, a file path or the terminal, or that writes state or credential files) passed a `security-reviewer` run.
5. You reported: what changed, what you verified and how, anything you're still unsure about, and any decision you made that the ask left open.

If a check can't run (no test suite, needs my credentials), say so explicitly instead of skipping silently.

## Github

- Your primary method for interacting with Github should be the Github CLI.
- NEVER include "Generated with Claude Code" (or any similar Claude/Co-Authored-By attribution) in PR descriptions.
- When opening a PR, always assign me (`--assignee @me`).

## Plans

- At the end of each plan, give me a list of unresolved questions to answer, if any. Make the questions extremely concise.
- For large plans, always break it down into phases and suggest creating a Github issue containing the current plan, including all of the items checked off the plan list.

## Commit Approval

- **Auto-commit** only when ALL true: single-file or isolated changes, tests passing, established pattern, no API/public-interface changes, no architectural decisions, full confidence. Notify with a one-line summary + files changed + how to undo.
- **Ask first**: multi-file changes with dependencies, refactors, first commit of a feature, plan deviations, any uncertainty.

## Agent Delegation

- Delegate broad code searches to `Explore`; skip delegation for trivial edits, quick reads, and simple searches.
- `neovim-lua` and `python-pro` are optional. Use one when a separate context helps, such as a long Neovim or Python task that would crowd the session, never because of the file's language alone. Decide by yourself and do not ask me.
- UI/UX work → `ui-ux-pro-max` skill + the `taste-skill` skill together; for a specific aesthetic (minimalist, brutalist, soft), take the style from `ui-ux-pro-max`'s catalog. In an `/implement-plan` build under a design file, `ui-ux-pro-max` only: see `~/.claude/docs/design-file.md`.
- Changes touching auth, access scoping, user input handling, or API endpoints, or CLI/TUI code that passes outside text to another program, a file path or the terminal, or that writes state or credential files → run `security-reviewer` before reporting done.
- Migrations or complex SQL → run `database-reviewer` before reporting done.

## Environment

- Shell is **zsh**: unmatched globs hard-fail (`no matches found`). Quote glob args (`--include='*.go'`) or prefer `rg`/`fd` over bare globs.
- `~/.claude/{CLAUDE.md,agents,commands,skills,docs,hooks,scripts}` are symlinks into `~/.dotfiles/claude/`, and `~/.claude/settings.json` into the private `~/.dotfiles-private/claude/`. Edit the repo path, not the symlink.
- Ship every edit to `~/.dotfiles` or `~/.dotfiles-private` with `dotfiles commit -m "<message>" <paths>`, never with `git commit`, `git push` or `gh pr create`. Never switch the branch of a live checkout: its files are linked into `~`. For a worktree, add `--dir <worktree>`. Preview with `--dry-run`.
- Open a file under `~/.claude/{commands,docs,skills,agents,hooks}`, or its copy in `~/.dotfiles/claude/`, with the Read tool, to search it too. In a claudeos job never name one in a Bash command, even where another instruction allows `cat` or `grep`: the whole command is refused, reads included. A worktree's copy is not affected.
- Derive the `gh` repo from `git remote get-url origin`; never guess owner/slug.

## Workflow Documentation

Reference docs for detailed guidance:

- [When to Invoke Agents vs Follow Skills](~/.claude/docs/when-to-invoke-agents.md) - Which agents exist and when each runs

**Quick reference:**

- Skills = knowledge to follow
- Agents = autonomous workers to invoke
- Conciseness = communication (not code correctness)
