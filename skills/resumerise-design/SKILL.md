---
name: resumerise-design
description: Restyles the ResumeRise web app — or any single-file HTML app in this project — to look more modern, with a new color palette, type, spacing, and motion, while proving the app still works afterwards. Use this skill whenever the user wants to redesign, restyle, modernize, or change the look of the ResumeRise site, says the site looks dated, bland, ugly, or "like a template", asks to change the colors, fonts, spacing or dark/light mode of a page, wants a fresh visual direction or a different vibe for an app, or asks to make a web page look more professional or polished. Use it even if they only say "make it look better" or "change the colors", because an unverified restyle silently breaks the page's JavaScript, and this skill carries the check that catches that.
---

# ResumeRise design

Restyle a working app without breaking it.

The default target is `resumerise-site/index.html`, the ResumeRise web app, published as
an artifact. The same workflow fits any single-file HTML app in this project.

## Why this skill exists

A visual redesign feels like the safest kind of change — it is "just colors." It is
not. In a single-file app the styles, the markup and the logic share one document, and
the logic reaches into the markup by name. Rename a wrapper, drop an element that
looked decorative, or leave one unbalanced bracket while reflowing a block, and the
whole script fails to parse. Every button on every screen goes dead at once, including
the ones nowhere near what you touched.

That failure is quiet. The page still renders, still looks good, and does nothing. If
you only look at it, you will ship it.

So this skill is a design workflow with a proof at the end. The proof is cheap — it
runs in about a second — and it is the whole reason to use the skill rather than
editing the CSS by hand.

## The contract

Before touching anything, understand what the JavaScript depends on. Read
`references/safe-editing.md` for the detail; the short version:

| Free to change | Leave alone |
| --- | --- |
| Colors, gradients, shadows | Any `id` the script reads |
| Fonts, sizes, weights, spacing | Class names used in `querySelector`/`classList` |
| Radii, borders, layout, grid | `data-` attributes the script reads |
| Transitions and animation | The structure of elements built in JS |
| Copy, as long as meaning holds | `claude.use(...)` capability calls |
| Adding wrapper elements | Removing elements the script looks up |

When markup must move, move it with its `id` intact. An element can change tag, class,
position and appearance freely; it cannot change name or disappear.

## Workflow

### 1. Inventory

Read the page. Before proposing anything, know:

- every `id` the script looks up — `scripts/verify_page.sh --list` prints them
- which CSS custom properties exist, since a palette change is usually a change to the
  `:root` block and nothing else
- which fonts load, and from where
- what the page is for and who looks at it, because that constrains taste

A page whose colors all come from `:root` variables can be completely re-skinned by
editing ten lines. Check for that first — it is the difference between a careful edit
and a risky rewrite.

### 2. Choose a direction

Do not jump straight to new hex values. Read `references/design-directions.md`, which
holds four complete directions with real palettes, type pairings and motion settings.

Propose two or three that genuinely suit the product, in one short paragraph each: what
it looks like, who it reads as, and what it costs. Then let the user pick.

If the user has already said to pick for them — "you choose", "surprise me", "feel free
to change the colors" — choose the one that best fits the product and say in one line
why, rather than asking again. Offering a menu to someone who has already delegated the
choice is a way of not doing the work.

For ResumeRise specifically: the users are students and recent graduates, often
anxious, using it on a phone between classes. The design should read as *capable and
calm*, not playful and not corporate. It is a tool that tells people uncomfortable
truths about their résumé, so it needs enough warmth that the criticism lands as help.

### 3. Apply

Work in the stylesheet first. Most redesigns are:

- a new `:root` palette
- a type change — family, scale, tracking, weight
- a density change — padding, gaps, radii
- a depth change — borders versus shadows versus flat fills

Change markup only where the structure genuinely limits the design, and when you do,
keep every `id`.

Hold these while you work:

**Contrast is not optional.** Body text needs about 4.5:1 against its background, large
text about 3:1. This app is read on phones in bad light by people under stress. A
palette that fails contrast is not a style choice, it is a broken page. If a color you
like fails, change the color, not the standard.

**One accent, used sparingly.** An accent that appears on every element stops meaning
anything. Reserve it for the thing you want clicked.

**Semantic colors keep their meaning.** If the page uses amber for "needs evidence" and
red for "reject", those must stay distinguishable from each other and from the accent,
in both the new palette and for colorblind viewers. Never signal with color alone where
the meaning matters — keep the label.

**Motion serves orientation.** Transitions on state change, not decoration. Respect
`prefers-reduced-motion`.

**Only what the sandbox allows.** Fonts from `fonts.googleapis.com`, images as data URIs
or inline SVG. A remote image or stylesheet from anywhere else is silently blocked and
you will not see an error. See `references/safe-editing.md`.

### 4. Verify — do not skip this

```bash
.claude/skills/resumerise-design/scripts/verify_page.sh resumerise-site/index.html
```

It checks three things:

1. **The script still parses.** A single unbalanced bracket kills every control on the
   page, and this is the only check that catches it before a user does.
2. **Every `id` the script looks up still exists in the markup.** This is the check that
   catches a redesign specifically — the classic failure is tidying away an element
   that looked decorative but was being read by name.
3. **Every class used in a `querySelectorAll` still appears.**

A failure here names the line. Fix it and run again. Do not publish on a red check, and
do not report a restyle as done without a green one — "it looks right in the editor" is
exactly the belief that ships a dead page.

If the page has a smoke-test harness, run that too; it catches runtime errors that a
syntax check cannot.

### 5. Publish and report

Republish the artifact, then say what actually changed: the direction chosen, the
palette, the type, and anything structural. If you changed a semantic color, say so
plainly, because that changes what the page communicates.

Show the before and after palette as hex values. "More modern" is not a description;
`#0E1A2F → #0B0F17` is.

## Taste

Treat "modern" as a moving target with a known failure mode: the generic SaaS look —
a purple-blue gradient, a glassy card, an oversized hero, rounded everything. It reads
as modern for about a year and as dated forever after.

What ages well is restraint. A real type hierarchy. Generous spacing. One accent.
Borders that do not fight the content. Enough contrast that nobody squints.

What makes a design feel *considered* rather than merely new is usually small: optical
alignment, consistent spacing from a scale rather than from guesswork, a type ramp with
real jumps instead of six sizes within four pixels of each other, and states — hover,
focus, disabled, loading — that are all actually designed.

Focus states especially. They are the first thing dropped in a restyle and the fastest
way to make an app unusable for anyone on a keyboard.
