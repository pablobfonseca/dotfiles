# UI craft checklist

What the `design-reviewer` agent holds a rendered app screen against in its `craft` pass. It is a floor, not a style: a screen can pass every line and still be dull. Adapted from the craft floor of Impeccable (pbakaus/impeccable, Apache 2.0, commit 9138cec), cut down to app screens and to what a browser can measure.

A repo's design file outranks this list. Something the governing design file names in `## Direction` is allowed even when **Refuse** lists it, and the `design` pass, not this one, judges the design file.

## Verify

Measure each of these on the rendered page. A line that fails is a finding.

- **Contrast:** body text and placeholder text reach 4.5:1 against their ground. Text of 24px and up, or bold text of 19px and up, reaches 3:1. Secondary text on a coloured surface is tinted from that surface, never plain gray.
- **Fit at 390:** the page does not scroll sideways (`document.documentElement.scrollWidth` is not above `innerWidth`). No text is cut off or overlaps another element.
- **Tap targets at 390:** every link, button and input is at least 44 by 44 CSS pixels, or has that much clear space around it.
- **Spacing:** related items sit closer together than unrelated ones. A heading has more space above it than below it. Read the computed values, do not judge by eye alone.
- **Type:** a paragraph line is at most 75 characters long at 1440. The sizes in use form clear steps: no two text sizes within 1px of each other.
- **States:** every interactive control changes visibly on hover and shows a visible focus ring on keyboard focus. Where the screen has them, the disabled, loading, error and empty states are styled and not browser defaults.
- **Focus order:** the Tab key walks the controls in reading order and never gets trapped.
- **Copy:** a control names its action. An error names the problem and the way out. No placeholder text (lorem ipsum, "Title here", "TODO") is on the page.
- **Accessibility:** every failed audit of the Lighthouse accessibility category is a finding, with the selector Lighthouse gives.
- **Console:** the page loads with no console error.

## Refuse

Each of these on the page is a finding, unless the design file's `## Direction` names it.

- A card inside a card.
- A grid of same-size cards, each an icon, a heading and a line of text, used as the page's structure.
- Gradient text.
- Glass or blur used as decoration.
- A coloured bar down one side of a rounded box.
- An emoji or a Unicode glyph standing in for an icon.
- A small label (a kicker or eyebrow) above every heading.
- The hero metric block: a big number, a small label and supporting stats.
- A monospace font on text that is not code, data or a measurement.
- A modal for a task that needs neither an interruption nor protected focus.
- A sparkline, a progress ring or a soft-shadowed rounded rectangle that stands in for content.

## Severity

- **P0:** the screen cannot be used. An action cannot be completed, text cannot be read, content is hidden by overflow.
- **P1:** an accessibility failure, a broken or missing state, a keyboard trap.
- **P2:** a craft defect a user would notice: spacing, type steps, a **Refuse** line.
- **P3:** polish.
