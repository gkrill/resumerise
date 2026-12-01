# Safe editing

What a restyle may touch, what it may not, and what the artifact sandbox silently
blocks. Read this before the first edit, not after the page stops working.

## The name contract

The script finds elements by name. Those names are an interface between the markup and
the logic, even though they sit in one file and look like styling hooks.

**Never change or remove:**

- any `id` the script reads — `scripts/verify_page.sh --list <page>` prints the list
- class names used in `querySelector`, `querySelectorAll`, `classList.add/remove/
  toggle/contains`, or `closest`
- `data-` attributes the script reads (ResumeRise uses `data-p` for step panels and
  `data-back` for back buttons)
- the shape of elements the script builds at runtime — if JS does
  `el.className = "chip hit"`, those classes must still exist in the stylesheet

**Free to change:** everything else. An element may change tag, nesting, position,
class list and appearance as much as you like, provided its `id` rides along.

The classic redesign bug is deleting something that looks decorative. ResumeRise has a
7 px dot in the header, `#aiDot`, that looks like trim; the script writes the AI-ready
state into it. Remove it and the page throws on load, and every button dies — not just
the dot.

Run the verifier. It exists for exactly this.

## Presentational classes are usually safe

A class only used in CSS can be renamed freely. One used in both CSS and JS cannot.
The verifier lists which classes appear in selectors, which is the set to be careful
with — but `classList` usage is broader than that, so when in doubt, grep the script
for the name before renaming it.

## What the artifact sandbox blocks

The published page runs under a content security policy. Blocked things fail
**silently** — no console error, no broken-image icon, just nothing. That makes a CSP
mistake easy to ship.

**Allowed:**

- stylesheets: inline, or `fonts.googleapis.com`
- fonts: `fonts.gstatic.com` via a Google Fonts stylesheet, or data URIs
- images and media: `data:` and `blob:` URIs, inline SVG
- scripts: inline, or the listed CDNs (cdnjs, jsdelivr, unpkg, cdn.tailwindcss.com)

**Blocked:**

- a remote image from anywhere — no Unsplash, no CDN photos, no hotlinked logos
- a stylesheet from any host but `fonts.googleapis.com`
- `fetch` to another host
- iframes of other sites

So: backgrounds, textures, patterns and icons must be CSS gradients or inline SVG.
This is a real constraint on a redesign — "add a hero image" is not available unless
you inline it as a data URI, which costs page weight.

**Also refused by the frame:** `alert`, `confirm`, `prompt`, `window.print`,
`<a download>` without the downloads capability, clipboard *reads*. Build dialogs into
the page. `navigator.clipboard.writeText` works but only from a click handler, and can
still be refused — catch it.

## Capability calls

`await claude.use("sample")` and `await claude.use("downloads")` reach the host. Leave
them alone. They resolve `null` when unavailable, and the page is written to degrade
when they do — if a restyle hides the element that communicates which mode the page is
in, the user loses the only signal that the AI half is off.

Keep the degraded states visible and styled. They are not edge cases; they are what a
viewer without the capability sees every time.

## User data is never markup

Text from Claude, from a connector, or typed by the user goes in with `textContent`,
never by building an HTML string. A résumé that contains `<script>` or even a stray
`<` will otherwise break the page or worse.

If a restyle rewrites a render function to use template literals and `innerHTML` for
convenience, that is a security regression, not a style change. Keep building nodes.

## Motion and accessibility

- Honour `prefers-reduced-motion: reduce` — drop transforms and long transitions.
- Keep `:focus-visible` on every interactive element, with a visible ring that has
  3:1 contrast against its background. This is the single most commonly destroyed
  thing in a redesign.
- Hit targets stay at least 44 px on touch. Tightening density is the usual cause of
  breaking this.
- Never signal meaning with color alone. ResumeRise's needs-evidence flags and
  accept/reject states carry text labels; keep them.
- Check the smallest breakpoint. The page is used on phones.

## Before publishing

```bash
.claude/skills/resumerise-design/scripts/verify_page.sh resumerise-site/index.html
```

Green means the script parses and every name it depends on still exists. It does not
mean the design is good or that runtime behaviour is intact — for that, open the page
and click through every step, including the states that only appear when a capability
is missing.
