# Design directions

Four complete directions. Each is a full set of decisions — palette, type, density,
depth, motion — not a mood. Take one whole, or take one and adjust it deliberately;
mixing two at random is how pages end up looking like a template.

Every palette below has been chosen so body text clears about 4.5:1 against its
background and large text clears 3:1. If you change a value, re-check it rather than
assuming the neighbourhood is fine.

## Contents

1. Paper — warm light, document-like
2. Deep Focus — calm dark, spacious
3. Editorial — stark light, typographic
4. Instrument — near-black, dense, precise
5. Applying a direction
6. Picking for ResumeRise

---

## 1. Paper

Warm off-white, near-black ink, one deep green. Reads like a well-set document, which
suits a product whose whole subject is a document. The most forgiving direction for
contrast, and the easiest to read on a phone in daylight.

```
--bg        #FAF8F5   warm off-white
--surface   #FFFFFF   cards
--surface-2 #F3EFE9   recessed areas, code blocks
--border    #E6E0D8
--text      #1A1715   15.6:1 on bg
--muted     #6B635C    5.3:1 on bg
--accent    #15603F   deep green, 6.5:1
--accent-sv #0F4A30   hover
--amber     #8A5A00   needs-evidence flags
--red       #A02F28   reject / destructive
```

Type: `Fraunces` 600 for display, `Inter` 400/500/600 for everything else.
Density: generous — 20–24 px card padding, 8 px radius.
Depth: borders, not shadows. One hairline, no glow.
Motion: 120 ms ease on color and border only.

Risk: can read as plain if the type hierarchy is weak. Paper needs real size jumps
between heading and body to feel designed rather than unstyled.

---

## 2. Deep Focus

A colder, more neutral dark than the usual navy, with a calm blue accent instead of a
saturated teal. Keeps a night-study feel without the crypto-dashboard association that
teal-on-navy now carries.

```
--bg        #0B0F17
--surface   #121826
--surface-2 #1A2234
--border    #26304A
--text      #E8EDF5   16:1 on bg
--muted     #93A1B8    7.6:1 on bg
--accent    #8AB4FF    8.6:1 — calm, not neon
--accent-sv #A8C7FF
--amber     #F0B429
--red       #FF6B6B
```

Type: `Inter` throughout, display at -0.03 em tracking, 800.
Density: roomy — 20 px padding, 12–14 px radius.
Depth: 1 px border plus a very soft shadow, `0 1px 3px rgba(0,0,0,.4)`.
Motion: 140 ms ease-out; fade-and-rise 5 px on panel change.

Risk: the accent is quiet, so primary buttons need weight or size to stay obvious.

---

## 3. Editorial

White, near-black, a big serif, and almost no chrome. Whitespace carries the layout
instead of borders. Feels grown-up and considered, and suits a product that tells
people uncomfortable truths.

```
--bg        #FFFFFF
--surface   #FFFFFF   same — separation comes from space, not fills
--surface-2 #F7F7F5
--border    #E5E5E5   used sparingly, mostly as rules
--text      #0A0A0A   19:1
--muted     #595959    7:1
--accent    #C2410C   burnt rust, 5.2:1
--amber     #92540A
--red       #B3261E
```

Type: `Instrument Serif` 400 for display at large sizes, `Inter` for body. The contrast
between the two is the whole design — do not shrink the display type.
Density: wide — 32 px+ gutters, 4 px radius or none at all.
Depth: none. Rules and space only.
Motion: minimal. 100 ms, opacity only.

Risk: unforgiving. With cramped spacing or a timid display size it collapses into
"unstyled page." Commit to the scale or pick something else.

---

## 4. Instrument

Near-black, dense, with monospace numerals and one sharp accent. Reads as a precise
tool rather than a consumer app. Good when the screen is mostly data.

```
--bg        #0A0A0A
--surface   #141414
--surface-2 #1C1C1C
--border    #2A2A2A
--text      #FAFAFA   19:1
--muted     #A3A3A3    7.5:1
--accent    #00D492   sharp mint, 9.8:1
--amber     #FFB224
--red       #FF5A52
```

Type: `Inter` for prose, `JetBrains Mono` for every number, count and code. Mono
numerals are the signature — use them for character counts, scores and tallies.
Density: tight — 14–16 px padding, 6 px radius, smaller base size (14 px).
Depth: flat fills with 1 px borders. No shadows.
Motion: fast, 90 ms, no easing flourish.

Risk: density punishes phones. Check the smallest breakpoint before committing.

---

## 5. Applying a direction

If the page already drives its colors from `:root` custom properties, a full re-skin is
a rewrite of that one block. Check first — it turns an hour into five minutes.

Order of work:

1. Swap the `:root` palette. Load the page. Fix whatever now has too little contrast.
2. Change the type — family, then scale, then weight and tracking. Type does more for
   "modern" than color does, and is the thing most often left alone.
3. Adjust density — padding, gaps, radii — as one pass, from a scale (4 / 8 / 12 / 16 /
   24 / 32), not per element.
4. Redo depth last: decide borders *or* shadows and apply it consistently.
5. Then every state: hover, focus-visible, disabled, loading, empty, error. These are
   what separate a restyle from a finished design.

Do not skip `:focus-visible`. It is the first casualty of a redesign and it makes the
app unusable by keyboard.

## 6. Picking for ResumeRise

The users are students and recent graduates, often anxious about job hunting, often on
a phone. The app tells them their bullets are weak and their profile will not surface.
That criticism needs to land as help, not judgement.

That argues for **Paper** or **Deep Focus**. Paper is the braver choice: it reads as
calm and document-like, it is the easiest to read in bad light, and light mode is
unexpected for a tool that currently looks like every other dark dashboard. Deep Focus
is the safer one — it keeps the existing character and is a smaller change.

Editorial suits the product's voice but is demanding to execute well. Instrument is the
wrong register: it reads as a tool for engineers, and it would make an anxious
twenty-year-old feel audited.
