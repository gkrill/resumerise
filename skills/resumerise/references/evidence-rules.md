# Evidence rules

The rule is short: **every fact on the résumé traces to a source.** This file says what
counts as a source, what counts as a fact, and what to do when there is no source.

## What counts as a source

1. **The original résumé.** Already asserted by the user.
2. **`facts.md`**, the verified facts sheet, where the user confirmed it.
3. **The user, in this conversation.** Record it in `facts.md` as you go.

That is the whole list. Not a plausible inference, not an industry benchmark, not a
typical figure for this kind of role, and not something you generated in a draft three
messages ago.

A number that first appeared in your own earlier draft is **not** a source. This is the
easiest way for a fabrication to launder itself into the final document: you propose
`increased engagement by 30%` as an illustrative example, the user does not object, and
four messages later it is on the résumé with no flag. Every number must be traceable to
one of the three sources above, including numbers you yourself wrote earlier.

## What counts as a fact

Anything checkable by a recruiter, a reference call, or a background check:

- numbers of every kind: counts, percentages, money, team sizes, durations, rankings
- employers, job titles, locations, start and end dates, employment type
- degrees, majors, minors, GPA, graduation dates, honors, certifications and their
  dates
- tools, languages, and systems claimed as used
- named clients, named projects, named awards
- scope words that imply a number: `large`, `nationwide`, `company-wide`,
  `cross-functional`, `enterprise`

That last one gets missed. `Led a large team` is a factual claim about size. If the
team was three, it is false.

## Not facts

Framing, emphasis, order, and word choice are yours to change:

- choosing a stronger verb for the same action
- cutting filler, splitting a stacked bullet, reordering by relevance
- using the posting's vocabulary for work the person did
- describing a real outcome without a number
- moving a bullet to a section where it lands better

This is where the real improvement comes from, and none of it needs new facts.

## Flagging

When a bullet would be stronger with evidence you do not have, write the bullet without
it and flag it:

```
NEEDS EVIDENCE: how many attendees came to the career fair?
```

Rules for flags:

- Ask a **specific, answerable question.** Not `add metrics here`.
- **Never write a placeholder that reads like a fact.** No `increased sales by X%`, no
  `(insert number)`, no `~25%`. Users ship placeholders. They ship them often. A
  placeholder in a résumé that goes out is a lie with your fingerprints on it.
- Keep flags visible in `rewrites.md` and carry unresolved ones into `change-log.md`.
- Before export, read the flags back. If any are unresolved, say which, and say the
  résumé is not finished until they are answered or the claims are dropped.

## Approximation

Honest approximation is allowed and often better than nothing, when labeled:

- `about 40 attendees` — the user remembers roughly 40
- `over 200 students` — the user is sure it was at least 200
- `a team of five to six` — it varied

Not allowed:

- a precise figure the user is only estimating: `43 attendees` when nobody counted
- a range that quietly starts at the best case
- `up to`, when the typical case is far lower. `Up to 500` for one unusual week is
  technically true and functionally dishonest.

If the user is unsure, ask: "Are you confident enough in that to defend it in an
interview?" If no, soften it or cut it.

## Forbidden rewrites

Refuse these, in one sentence, with the honest alternative offered:

| Asked for | Why not | Instead |
| --- | --- | --- |
| Invent a metric that sounds right | It is a fabrication the user will be asked about | Flag it and ask them for the real one |
| Upgrade a title to what they "basically did" | Verified in reference checks | Keep the title, show the scope in a bullet |
| Extend dates to cover a gap | Verified in background checks | Keep real dates; gaps are normal and explainable |
| List a tool they have not used | Fails at the technical screen | List what they have used; name it as a learning goal in the letter |
| Claim an in-progress degree is complete | Verified with the registrar | `Expected May 2027` |
| Add a certification they are studying for | Not held yet | `In progress, exam scheduled March 2027` |
| Hide keywords in white text | Detected, and disqualifying | Earn the keywords in real bullets |

## The interview test

Apply this to every line before it ships:

> If a recruiter asked the user to tell the story behind this bullet for two minutes,
> could they?

If not, the bullet is too strong for the evidence. Weaken it or get the evidence. The
résumé is not the end of the process; it is the thing the user has to live up to in the
room.
