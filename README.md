# ResumeRise

An AI résumé optimizer that rewrites how your experience reads, and refuses to
change what it says you did.

Gavin Krill · Fiona Elste · Ayari Orellana — AI & Marketing Technologies, Fordham University

- **Live app:** https://claude.ai/artifact/Fom4U9xXcr9Z4tRqKMxQVd
- **Project write-up:** https://claude.ai/artifact/VEygN3X1rUCmWfB7aWcbVb

## The rule everything is built on

> No fact reaches a résumé unless it came from the original résumé, the verified
> facts sheet, or the user.

Rewriting is encouraged — stronger verbs, cutting filler, leading with the
result, using the posting's vocabulary. That is translation. Adding substance
that was not there is not.

When a bullet would be stronger with a number the system does not have, it does
**not** write `increased sales by X%`. It writes the bullet without the number
and asks a specific question. Placeholders are banned outright, because people
ship them.

## What is here

```
docs/            the site GitHub Pages serves
  index.html     project write-up
  app/           the ResumeRise app
  matches.json   open roles, refreshed weekly by Actions
skills/          the four Claude skills, as plain Markdown
agents/          agent definitions
scripts/         sweep.py and its config
resumes/         a real worked example of a job hunt
```

### The skills

| Skill | What it does |
| ----- | ------------ |
| `resumerise` | Seven-step workflow: intake, facts sheet, gap diagnosis, bullet-by-bullet rewrite, review, assembly, change log |
| `resumerise-linkedin` | Turns an approved résumé into profile content and tests it against realistic recruiter searches |
| `resumerise-hunt` | Finds openings, verifies each is still live, sorts into apply / stretch / pass |
| `resumerise-design` | Restyles the app and proves it still works afterwards |

They are Markdown, not code. Copy a folder into `.claude/skills/` to use it.

## The weekly job sweep

`scripts/sweep.py` asks each employer's job board for the roles it has open
right now, keeps the ones that match, and writes `docs/matches.json`. GitHub
Actions runs it every Monday.

```bash
python scripts/sweep.py          # no dependencies; standard library only
```

Add employers in `scripts/config.json`. The token is the last part of a board
URL — `job-boards.greenhouse.io/databento` → `databento`. Greenhouse and Lever
both publish their open roles as JSON, which is what their own careers pages
render from. No scraping, no credentials, no accounts.

**Why it asks boards instead of searching.** A search engine indexes a job page
when it is posted and is slow to notice when it comes down. We opened thirteen
postings from search results and not one was both open and applicable: five had
vanished from the employer's own board, four were closed, four could not be read
at all. A board index is generated from what is open today, so it does not have
that problem.

## What we got wrong

**LinkedIn.** Our first plan was to pull job descriptions from LinkedIn. The
available connector turned out to be an *employer* tool for publishing job ads —
it cannot read a profile, fetch a posting, or push a résumé anywhere, and no
Premium subscription changes that. So we redesigned around the mechanism that
actually drives recommendations: the profile. LinkedIn has never seen your
résumé.

**Where code runs matters as much as what it does.** The app cannot search the
web — a published page is blocked from reaching other hosts. The same code works
fine in Actions. That boundary, not the feature list, decided the architecture.

**One character took the whole app down.** An unbalanced parenthesis stopped the
script parsing, so every button on every screen died at once while the page
still looked fine. `skills/resumerise-design/scripts/verify_page.sh` exists
because of it, and later caught a duplicate `id` that would have silently broken
another control.

## Honest limitations

- A scanned PDF has no text layer and will not import.
- Nothing writes to LinkedIn; every generated field has a Copy button because
  pasting is the only path that exists.
- The app cannot find jobs. That runs here, not in the page.
- It cannot verify your claims, only refuse to invent new ones. Give it a number
  that is not true and it will use it.

## Licence

MIT for the code. The skills are prose and may be adapted with attribution.
