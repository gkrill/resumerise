---
name: resumerise-hunt
description: Finds real, currently-open job postings that match a person's verified experience, ranks them honestly by fit, and produces one tailored résumé per job plus a tracker with the live application link for each. Use this skill whenever someone wants help finding jobs to apply to, asks what roles they are qualified for, wants a list of openings matched to their résumé, says they are "applying to everything" or does not know where to start, wants several résumés tailored to several postings at once, or wants an application tracker built. It searches the web, so it runs in Claude Code or any session with web access, never inside the published ResumeRise page, which cannot reach other sites.
---

# ResumeRise · hunt

Find openings that are real, say honestly which ones are worth the application,
and tailor a résumé to each one that is.

This is the step before `resumerise`. That skill tailors one résumé to one job
you already found; this one finds the jobs and then calls that process per job.

Everything lands in `resumes/<person-slug>/hunt/<yyyy-mm-dd>/`:

```
hunt/2026-12-01/
  matches.md             the shortlist: fit, why, the live link
  passed-over.md         what was found and ruled out, and the reason
  <company>-<role>/
    job.md               the posting, captured, with the date it was read
    resume.md            the tailored résumé
    change-log.md        what changed and on what evidence
```

Dated, because a job list is only true on the day it was made.

## Before anything: you need the facts sheet

Fit cannot be judged without knowing what the person has actually done. If
`resumes/<person-slug>/facts.md` does not exist, run `resumerise` first and build
it. Guessing at someone's experience and then matching jobs against the guess
produces a confident, useless list.

Also establish, in one short round of questions:

- **Target roles**, in the words postings actually use. "Marketing analyst" and
  "marketing associate" surface different jobs.
- **Location**, including whether remote counts, and whether they can relocate.
- **Level**: intern, new grad, 1–3 years. This is the single biggest filter.
- **Timing**: applying now, or for a summer internship next year.
- **Work authorization**, if relevant — many postings exclude candidates who need
  sponsorship, and finding that out after writing a résumé wastes everyone's time.
- **Anything disqualifying**: companies they won't work for, a commute limit.

## Step 1: Search for employers, then read their boards

Read `references/searching.md` for the detail. The method that matters: search
results point at **employers**, not at jobs. A job URL from a search result is
usually dead, because search indexes lag a posting's removal by months. Strip
back to the board root, fetch the board index, and take job IDs from there.

Run several differently-worded searches rather than one, and expect most results
to be noise.

Cast wider than feels necessary. A first pass that returns twelve candidates
usually yields four worth applying to.

## Step 2: Open every posting before you list it

**Fetch each posting and read it.** This is the step that separates a useful
list from a list that wastes someone's week.

A search result is not evidence a job exists. Postings are taken down, reposted
by aggregators months later, duplicated across five sites, and sometimes never
existed — staffing firms list roles to collect résumés. If a fetch 404s,
redirects to a generic careers index, or shows an "no longer accepting
applications" notice, the job is gone. Put it in `passed-over.md` with that
reason and move on.

**A page that loads is not the same as a job you can apply to.** Check two more
things before it counts:

- **The deadline.** Many programs state one, and a filled posting often stays up
  with the deadline quietly passed. Compare it to today's date.
- **Class-year eligibility.** Internship programs usually name an exact
  graduation window — "anticipated graduation between December 2027 and June
  2029". A student outside it is not a long shot, they are ineligible, and the
  posting should go to `passed-over.md` with that line quoted.

These two catch more dead ends than a 404 does, because the page looks perfectly
healthy either way.

While you have the page, capture into `job.md`:

- the real must-haves, separated from the wish list
- the exact vocabulary it uses for skills
- the level, the location, and whether it is actually remote
- the application URL that works, and the date you read it
- whether it is the employer's own posting or an aggregator's copy

Never put a link in `matches.md` that you have not opened.

## Step 3: Score fit, honestly

Read `references/scoring.md`. The method matters less than the discipline: the
value of this list is the jobs it tells someone **not** to apply to.

Sort every posting into three piles:

- **Apply.** They meet the real must-haves. Say what makes them competitive.
- **Stretch.** Missing something real but not disqualifying, and the rest is
  strong. Say exactly what is missing and what would close it.
- **Pass.** Missing a hard requirement — a credential, years of experience,
  work authorization, a license. Say which, in one line.

Put the Pass list in `passed-over.md` rather than hiding it. Someone applying
blind to forty jobs needs to see *why* thirty of them were never going to answer,
or they will keep doing it.

Resist inflating the Apply pile. A list of four real matches is worth more than
twenty maybes, and the person can feel the difference after a week of silence.

## Step 4: Tailor one résumé per Apply job

For each job in the Apply pile, run the `resumerise` process against that
posting. Everything in it still holds, especially the rule that outranks the
others: **no fact reaches a résumé unless it came from the original résumé, the
facts sheet, or the user.**

That rule matters more here, not less. Generating eight résumés in one sitting is
eight chances to invent a number, and nobody re-reads the eighth as carefully as
the first. The facts sheet is written once and reused for every job — new facts
only enter when the user supplies them, and when they do, they go back into
`facts.md` so the next job gets them too.

Each job's folder gets its own `resume.md` and `change-log.md`. The résumés will
share most bullets; what changes per job is emphasis, ordering, and which
experience leads.

Stretch jobs get a résumé only if the user asks. Say what the gap is first, so
they choose.

## Step 5: The tracker

Write `matches.md` as a table they can work from:

```markdown
# Matches for <name> — <date>

Searched: <roles>, <location>, <level>. <N> postings opened, <N> still live.

| # | Company | Role | Fit | Why | Posted | Apply |
| - | ------- | ---- | --- | --- | ------ | ----- |
| 1 | Acme    | Marketing Analyst | Apply | Excel + GA match the must-haves; your donor-email work maps to their reporting | 3 days ago | <url> |

## Stretch
| Company | Role | What's missing | Would it close? | Apply |

## Before you send
- [ ] <open evidence question still unanswered>
```

Then say plainly: these links were live on this date, postings come down without
notice, and the oldest ones should be applied to first.

## What this skill will not do

- **Apply on anyone's behalf.** No form filling, no auto-submission. Employers
  ask for a person, and a mass-applied résumé is the thing ResumeRise exists to
  fix.
- **Sign in anywhere, or use anyone's credentials.** Only public postings.
- **Scrape a site that refuses automated access.** If a job board blocks it, say
  so and give the search terms to run by hand.
- **Promise a job exists because a search result said so.** Every listed link was
  opened.

## Telling the user what they got

Report the real numbers: how many postings were found, how many were still live,
how many made the Apply pile. If that last number is small, say so and say why —
too narrow a location, a level mismatch, a missing skill that keeps appearing in
the must-haves. That diagnosis is often worth more than the list itself.
