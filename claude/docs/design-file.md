# Design file

A repo's design file is its design system, committed at the repo root as `design/README.md` and `design/tokens.json`. `/fable-plan` and `/implement-plan` read it so that UI work follows the project's own decisions and not a default look. A repo with no `design/README.md` has no design file, and nothing in this doc applies to it. `/design-direction <Project>` writes one.

## The files

The two files are the `project/README.md` and the `project/tokens.json` of a Claude Design System artifact, so they can be published to one unchanged.

`design/README.md` is the brand book. Every UI session reads it whole, so it stays under 150 lines. It has these sections, in this order:

- `## Direction`: what the product should feel like, in a few sentences, and what it must not feel like.
- `## Fonts`: each family, its role (display, body, data) and where it loads from.
- `## Colour`: how the colour tokens are used, by token name.
- `## Layout`: spacing, radius, density and breakpoints, by token name.
- `## Bans`: an explicit list of what is never used in this project (a font, a colour, a pattern, a component style).

`design/tokens.json` holds the values. Every family except `type` is a list of `{"name", "value", "usage"}` entries:

```json
{
  "name": "Acme",
  "version": 1,
  "color": {
    "themes": [{ "id": "light", "name": "Light" }, { "id": "dark", "name": "Dark" }],
    "tokens": [
      { "name": "surface-100", "value": { "light": "#fbf7f1", "dark": "#1d1a17" }, "usage": "Page background." },
      { "name": "ink", "value": { "light": "#2b2118", "dark": "#f3ece3" }, "usage": "Text on surface-100." }
    ]
  },
  "type": {
    "families": { "sans": "\"Acme Sans\", system-ui, sans-serif" },
    "groups": [
      { "name": "Text", "family": "sans", "styles": [{ "name": "body", "fontSize": "15px", "lineHeight": "22px", "fontWeight": 400 }] }
    ]
  },
  "spacing": { "tokens": [{ "name": "space-4", "value": "16px", "usage": "Card padding." }] },
  "radius": { "tokens": [{ "name": "radius-md", "value": "8px", "usage": "Buttons, cards." }] }
}
```

- A token name is made of letters, digits, `_`, `.` and `-`, starts with a letter or a digit, and is used once across all families.
- A colour value is a hex value, an `rgb()`, `hsl()` or `oklch()` value, or an alias `"{other-token}"`. Never a named colour, `var()` or `color-mix()`.
- A length is in `px`, `rem`, `em` or `%`.
- Every token has a `usage` sentence.
- The name-to-value map of the W3C token format (`{"color": {"brand": {"$value": "#f00"}}}`) is not this shape and is never written here.

## Planning

This section binds `/fable-plan` when the plan's repo root has `design/README.md` and the plan adds or changes something a user sees in a browser or an app view: a page, a component, a style, or text inside the interface.

1. Read `design/README.md` and `design/tokens.json` whole in step 2, with the vault notes.
2. Write one line in the plan, `**Design:** design/README.md`, under the header for the full shape or under **Goal** for the short shape, after `**Objection:**` when that line exists.
3. In every task that writes interface code, name the tokens it uses by their names in `design/tokens.json`. Never write a literal colour, font, spacing or radius value that a token covers.
4. When the work needs a colour, a font, a spacing step or a radius that no token covers, settle it with the user in step 5. The plan then either uses an existing token or adds the new one in a task of its own, which edits `design/tokens.json` and the README section that describes it. Under `--auto`, use the nearest existing token and record that under **Decisions (auto)**.
5. When the queue line asks for something `## Bans` forbids, raise it with the user in step 5. Under `--auto` that is the `Not planned:` stop.

A plan that changes no interface carries no `**Design:**` line.

## Building

This section binds `/implement-plan` when the plan has a line that starts with `**Design:**`.

1. Before the first task, read `design/README.md` and `design/tokens.json` whole.
2. Before the first task, load the skill `ui-ux-pro-max:ui-ux-pro-max` with the Skill tool. When it is not in the session's skill list, skip it and say so in the PR body's per-phase checklist. Use its searches and stack guidelines only. Never run its design-system step (`--design-system`, `--persist`) and never write a `design-system/` folder: the design file is the design system.
3. Do not load `taste-skill:design-taste-frontend` in a build. It deals its own palette and fonts and arms a browser gate that an implement session cannot run.
4. The order of authority is the plan, then the design file, then the skill. Where the skill's advice and the design file disagree, the design file wins.
5. Put this line in every agent brief, with the absolute path of the worktree root: `Design file: <root>/design/README.md and <root>/design/tokens.json. Read both before writing interface code. They outrank any design skill.`
6. Never invent a token and never write a literal value that a token covers. Edit `design/README.md` or `design/tokens.json` only in a task that names the file.
7. Stop and ask (step 3 of `/implement-plan`) when a task asks for something `## Bans` forbids, names a token that is not in `design/tokens.json`, or needs a colour, a font, a spacing step or a radius that no token covers. A one-off size the token families do not describe (a column width, an icon size) is not a stop.
