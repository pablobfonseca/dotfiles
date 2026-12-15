---
name: handoff
description: Compact the current conversation into a handoff document for another agent to pick up.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

Write a handoff document that lets another session continue this work.

**Reader.** A fresh agent session that has seen none of this conversation. It opens the document as its first action, in the same repo and on the same machine, and it can read files and run commands. Write for that reader: full sentences, every path absolute or relative to the repo root, and no label coined in this conversation without saying what it names.

**Contents.** These sections, in this order, each left out only when it would be empty:

1. **Goal:** what the work is for and what done looks like.
2. **State:** what is finished and how it was verified, what is half done, and where the work lives (repo, branch, worktree, pull request, uncommitted changes).
3. **Decisions:** what was decided and why, the user's rulings first, then the approaches tried and dropped.
4. **Next steps:** in order, the first one concrete enough to start without a question.
5. **Open questions:** what only the user can answer, and what waits on something outside the session.
6. **Suggested skills:** the skills the next session should invoke.

**Path.** Save it as `~/.local/state/claude-handoffs/<YYYY-MM-DD-HHMM>-<topic-in-kebab-case>.md`, and create the directory when it is missing. Never save it in the current workspace, where it would be committed, or in a temporary directory, which the OS clears. End your reply with the file's absolute path on a line of its own.

Do not duplicate content already captured in other artifacts (PRDs, plans, ADRs, issues, commits, diffs). Reference them by path or URL instead.

Redact any sensitive information, such as API keys, passwords, or personally identifiable information.

If the user passed arguments, treat them as a description of what the next session will focus on and tailor the doc accordingly.
