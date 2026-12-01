# Searching for real openings

Web search was not built to be a job board, so most of the craft here is
recognising noise and discarding it fast.

## Run several searches, not one

One query returns one slice. Vary three axes and send the searches together:

- **Title wording.** `marketing analyst`, `marketing associate`, `growth
  analyst`, `marketing coordinator` surface different lists. Entry-level titles
  are especially inconsistent between companies.
- **Level wording.** `entry level`, `new grad`, `university graduate`, `2027
  grad`, `associate`, `I` (as in "Analyst I"), `intern`.
- **Source.** The employer's own site versus the aggregators.

Useful shapes:

```
"marketing analyst" entry level New York 2026 careers
site:boards.greenhouse.io "marketing analyst" "New York"
site:jobs.lever.co marketing analyst entry level
site:myworkdayjobs.com "marketing analyst" "New York"
"new grad" marketing analyst "apply" -senior -director -manager
<company name> careers marketing analyst
```

Greenhouse, Lever, Workday, Ashby and SmartRecruiters host the real posting for
a very large share of employers. Searching those domains directly skips most of
the aggregator layer and lands on the page the employer actually maintains.

Negative terms earn their place: `-senior -lead -principal -director -manager`
removes a lot of mismatched seniority in one stroke.

## Handshake, for a student

If the person is a current student, their university's Handshake is usually the
best single source: employers post there specifically wanting students from that
school, and the listings are fresher than a general search.

It needs a login, so it cannot be browsed here. But Handshake's **share links are
public** and readable:

```
https://app.joinhandshake.com/jobs/<id>/share_preview
```

Those pages return the full description, requirements, pay, deadline and
graduation-year eligibility without any login — it is Handshake's own sharing
feature, working as intended.

So the division of labour is: the person browses Handshake signed in, copies the
share link for anything that looks promising, and hands the links over. From
there every posting can be read, verified and scored like any other.

Never ask for their Handshake password, and never try to reach the logged-in site
on their behalf. Their school account is not worth the risk.

## Sites that refuse automated access

**Glassdoor returns 403 to a plain request.** That is a permanent refusal, not a
transient error — do not retry it, and do not look for another route to the same
pages. Its genuine strength is salary ranges and employer reviews, which the
person can read themselves in a browser; it is a weak jobs source anyway, since
most of its listings are aggregated from elsewhere.

When any site refuses, name it in the report, give the user the exact search to
run by hand, and carry on.

## Search for boards, not for jobs

This is the single most useful thing in this file, and it was learned the hard
way: **a job URL from a search result is usually dead.**

Search engines index a job page when it is posted and are slow to notice when it
comes down. So the results look healthy — real titles, real employers, real
descriptions in the snippet — and the postings are gone. Tested across nine
postings from search results, none was still open: some said "this position has
been filled", several had been removed with the board quietly serving its index
instead, and two readable ones had deadlines months past.

The fix is to treat a search result as a pointer to an **employer**, not to a
job:

1. Search, and read the results for which companies are hiring for this kind of
   role.
2. Strip the URL back to the board root — `job-boards.greenhouse.io/<company>`,
   `jobs.lever.co/<company>`, the company's `/careers`.
3. **Fetch the board index.** It is generated from what is open right now, and
   several say so outright: Databento's reads "the full updated list of open
   positions at Databento today."
4. Take job IDs from that index, and fetch those.

A job ID taken from a current index renders a full posting with a working
application form. The same company's job IDs taken from search results returned
the index instead, because those roles were gone.

Board indexes are also faster: one fetch lists every open role with title and
location, so a handful of fetches can cover a dozen employers.

## Prefer the source

When the same job appears on the employer's careers page and on an aggregator,
take the employer's. It is more likely to be current, it has the real
application form, and the aggregator's copy often strips requirements.

Aggregator copies are also where stale listings live longest — a job filled in
September can still look open on a scraper site in December.

## What to be suspicious of

- **No company named.** "Confidential client" usually means a staffing agency
  collecting résumés against a role that may not exist.
- **The same posting in forty cities.** Often a résumé-harvesting net rather
  than forty openings.
- **Very old postings.** A role open for six months is either very picky, a
  ghost listing kept up for pipeline, or filled and never taken down.
- **Wildly broad requirements.** A posting wanting six unrelated skill sets at
  entry level is often a startup that has not decided what the job is, which is
  worth knowing before the interview.
- **Pay-to-apply or "register to see the job."** Never worth it; skip.

None of these are automatic disqualifications. They are reasons to look harder,
and reasons to tell the user what they are walking into.

## Date discipline

Capture when the posting says it was posted, and the date you read it. Both go
in `job.md` and the tracker.

Freshness matters more than almost anything else in the list: an application
sent in the first few days of a posting lands on a much shorter pile than one
sent three weeks in. Sort the Apply list so the freshest is first, and say why.

## When a site blocks you

Some job boards refuse automated requests. Do not try to get around it, and do
not use another route to the same content.

Say which site refused, give the user the exact search terms to run themselves,
and carry on with the rest. One blocked source is not a reason to stop; it is a
line in the report.

## Knowing when to stop

Stop when new searches keep returning postings already seen. That saturation
usually arrives faster than expected — often after six or eight well-varied
queries.

If the Apply pile is still thin at that point, the problem is upstream, not in
the searching: the location may be too narrow, the level may be wrong, or a
skill may be missing that keeps appearing in the must-haves. Say which, because
widening the search without naming the cause just produces more Pass rows.
