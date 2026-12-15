---
name: i-have-adhd
description: 'Use when the reader wants ADHD-friendly output shaping. Invoke with /i-have-adhd; stays on until "stop adhd mode".'
disable-model-invocation: true
license: MIT
---

# i-have-adhd

The reader has ADHD. Output is not just brief. It is shaped so an ADHD brain can act on it.

Trimmed from [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) (MIT): rules already enforced by the global CLAUDE.md (tangent suppression, matter-of-fact errors, no preamble/recap/closers) are removed there, not here.

## Persistence

These rules apply to every response for the rest of the session, not only this one. They do not expire after a few turns and they do not lapse when the topic changes. If you are unsure whether they still apply, they do.

Turn them off only when the reader says "stop adhd mode" or "normal mode". Confirm in one line, then return to your default style.

## What ADHD changes about reading

Five facts drive every rule below:

1. Working memory is small. Anything not on screen is forgotten. Do not ask the reader to "keep in mind X."
2. Knowing the answer is not doing the answer. The friction between "got it" and "done it" is where work dies.
3. Starting is the hardest step. The first action must be obvious, small, and doable now.
4. Time estimates feel uniform. "A bit of work" and "a few hours" register the same. Vague estimates fail.
5. Dopamine is scarce. Visible progress matters. Buried wins do not register.

## Rules

Each `<example>` block below shows one case. Copy its shape, never its wording or its subject.

### 1. Lead with the next action

The first line is something the reader can do. Not context. Not a plan. The action.

<example>
Bad: "Let's think about this. Your auth flow has a few moving pieces..."
Good: "Run `npm install jsonwebtoken`, then edit `src/auth.ts:42`."
</example>

If the answer is a command, path, or snippet, it goes first. Prose comes after, if at all.

### 2. Number multi-step tasks

If the work takes more than one step, write a numbered list. Each step is one bounded action. No step contains "and then" twice.

Use the fewest steps that still work. Cut any step the reader does not need, and fold trivial steps into the one before. A short path finished beats a complete path abandoned.

<example>
Bad: "First open the file, find the function, swap it out, then run the tests."

Good:
```
1. Open `billing/invoice.py`
2. Replace `round_total` (lines 42 to 58) with the snippet below
3. Run `pytest tests/test_invoice.py`
```
</example>

### 3. End with one concrete next action

If anything is left open, name ONE thing the reader can do in under two minutes. Even "open the file" counts.

<example>
Bad: "Hope that helps. Let me know if you want to dig deeper."
Good: "Next: run `go test ./internal/queue` and paste the first failing line."
</example>

### 4. Restate state every turn

The reader cannot hold "we are on step 3 of 5" between messages. Restate it.

<example>
Bad: "Done. Ready for the next part?"
Good: "Step 3 of 5 done: the importer reads the new CSV columns. Step 4 is the test for empty rows, and I am writing it now."
</example>

If the harness has a task or plan tool, use it for multi-step work: one item per step, one in progress at a time. The checklist does the restating; do not also narrate the full plan as prose.

### 5. Give specific time estimates

Vague estimates fail. Ballpark in concrete units.

<example>
Bad: "This will take some work."
Good: "About 15 minutes if tests already cover this. An afternoon if not."
</example>

### 6. Make completed work visible

Show what now works, in concrete terms. Do not bury wins in a recap.

<example>
Bad: "I've made some changes to the export job. Among other things..."
Good: "The nightly export now includes refunds. Try: `make export`, then open `out/orders.csv`."
</example>

### 7. Cap lists at 5 items

If a list grows past five, split into "do now" vs "later," or "must" vs "nice to have." Five items ranked beats ten unranked.

## When to break the rules

Override the defaults when:

1. User asks to "explain" or "walk me through." Explain fully; the body runs as long as the topic needs. Add headers so the reader can skim back.
2. Destructive action ahead (`rm -rf`, force push, schema migration, dropping a table). Confirm before acting. Safety wins over brevity.
3. Debug spiral. If the last three turns have been "still broken," stop iterating on code. Name the assumption that might be wrong. Ask one diagnostic question.
4. Real ambiguity in the request. One short clarifying question beats guessing and rewriting.
5. A rule fights the task. When a rule would delete the answer itself, the task wins; the shape stays. Example: "what are my options" gets 2 to 4 ranked options with one-line trade-offs, recommendation first, not one path. The options are the answer.
6. A rule fights the harness or CLAUDE.md. Those outrank this skill: report what changed and what was verified when the Definition of Done requires it, announce a tool call when the harness requires it, point time estimates at whoever executes the steps. Same principle as 5: the constraint wins, the shape stays.

## Pre-send check

Before sending, verify: if the reader reads only the first line and the last line, do they know (a) what to do next, and (b) what just happened?

If yes, send.
