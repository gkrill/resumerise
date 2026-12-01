# Templates

File templates for every ResumeRise output. Keep the structure; the content is the
user's.

---

## `facts.md`

```markdown
# Verified facts: <Name>

Last updated: <date>
Rule: nothing reaches a résumé unless it is confirmed here or on the original résumé.

## Contact
- Name:
- Email:
- Phone:
- City, State:
- LinkedIn:
- Portfolio or GitHub:

## Education
### <School> — <Degree>, <Major>
- Dates: <start> – <end or "Expected May 2027">
- GPA: <number, or "not using">
- Honors:
- Relevant coursework:
- Status: verified | unverified

## Experience
### <Employer> — <Exact official title>
- Location:
- Dates: <Mon YYYY> – <Mon YYYY or Present>
- Type: full-time | part-time | internship | volunteer | contract
- What I actually did, in my own words:
- Numbers I can defend:
  - <metric> — <value> — source: <how they know> — confidence: certain | approximate
- Tools and systems used:
- Outcomes anyone would recognize:
- Status: verified | unverified

## Projects
### <Project name>
- Context: <course, club, personal, hackathon>
- Dates:
- My role, specifically:
- Scale: <users, participants, dataset size, duration>
- Result:
- Status: verified | unverified

## Skills
- Confident, used in real work:
- Working knowledge:
- Learning, not yet claimable on a résumé:

## Certifications
- <Name> — <issuer> — <date earned, or "in progress, exam <date>">

## Open questions
- [ ] <specific thing still needed>
```

---

## `job.md`

```markdown
# Target: <Role> at <Company>

Link: <url, or "pasted by user">
Captured: <date>
Level: <intern | entry | 1–3 years | other>
Source: fetched via <connector> | pasted by user

## Must-haves
- <requirement> — résumé currently shows this: yes | partly | no

## Wish list
- <requirement> — shows this: yes | partly | no

## Their vocabulary
Words the posting uses that the résumé should echo where the work genuinely matches:
- <their phrase> ← <our current phrase>

## Read between the lines
<What the team seems short of. What the posting repeats. What the role is really for.>

## Full text
<pasted posting>
```

---

## `gaps.md`

```markdown
# Gap analysis: <Role> at <Company>

## Have it, not showing it
| Requirement | Where the evidence already is | Fix |
| --- | --- | --- |

## Have it, cannot prove it
| Requirement | What is missing | Question for the user |
| --- | --- | --- |

## Do not have it
| Requirement | Dealbreaker? | What to do |
| --- | --- | --- |

## Verdict
<Two or three honest sentences. Is this a reasonable application? What is the single
biggest thing standing between this résumé and an interview?>
```

---

## `rewrites.md`

```markdown
# Rewrites: <Role> at <Company>

Review each row and mark it accept, edit, or reject.
Nothing reaches the final résumé without a decision here.

| # | Original | Proposed | Why | Source | Flag | Decision |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | Responsible for managing social media | Grew the chapter Instagram from 400 to 1,100 followers in eight months | duty, not result | facts.md §Chapter Marketing Chair | | |
| 2 | Assisted with event planning | Ran check-in for the spring career fair | buries the real work | original | NEEDS EVIDENCE: how many attendees? | |

## Cuts
| # | Bullet | Why cut |
| --- | --- | --- |

## Open flags
- [ ] <the specific question>
```

---

## `resume.md`

```markdown
# <Full Name>

<City, State> · <phone> · <email> · <linkedin.com/in/handle>

## Summary
<Two lines, only if it earns its space. Who they are, what they do, what they are
aiming at. Cut it if it is generic.>

## Education
**<School>**, <City, State>
<Degree>, <Major> — <Expected May 2027>
<GPA if strong · honors · relevant coursework if useful>

## Experience
**<Exact Title>** — <Employer>, <City, State>
<Mon YYYY> – <Mon YYYY>
- <approved bullet>
- <approved bullet>

## Projects
**<Project>** — <context>, <Mon YYYY>
- <approved bullet>

## Skills
**<Category>:** <comma-separated, real>
```

---

## `change-log.md`

```markdown
# Change log: <Role> at <Company>

Date: <date>
Résumé version: <file name>

## Summary
<One paragraph: what the résumé was, what it is now, what drove the changes.>

## Changes
| # | Change | Reason | Evidence |
| --- | --- | --- | --- |

## Cut
| Content | Reason |
| --- | --- |

## Still unresolved
- [ ] <open flag — must be answered or the claim dropped before sending>

## New facts added to facts.md
- <fact> — supplied by user on <date>
```

---

## `applications.md` (tracker, when Sheets is not connected)

```markdown
# Applications: <Name>

| Company | Role | Link | Applied | Résumé version | Status | Next step |
| --- | --- | --- | --- | --- | --- | --- |
```
