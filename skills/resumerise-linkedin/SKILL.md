---
name: resumerise-linkedin
description: Step after ResumeRise. Converts an optimized résumé into LinkedIn profile content and tunes the fields LinkedIn's job matching and recruiter search actually read — headline, skills, titles, About, location, Open to Work — then simulates the recruiter searches that should surface the person and drafts the posting they would be the strongest candidate for. Use this skill when the user wants their résumé to get in front of employers, wants to be found by recruiters, wants better job recommendations, asks to put their résumé on LinkedIn or sync it there, or wants to improve a LinkedIn profile. Also covers drafting and previewing a genuine job posting through the LinkedIn Hiring Pro connector for a user who is actually hiring.
---

# ResumeRise · LinkedIn

A résumé is a document you send. A profile is an index you are found in. This skill
moves approved résumé content into the second one.

Files live beside the résumé, in `resumes/<person-slug>/linkedin/`:

```
linkedin/
  profile.md        headline, About, experience, skills — ready to paste
  matching.md       the fields that drive recommendations, and what to set them to
  search-test.md    recruiter searches, and whether this profile survives them
  mirror-job.md     the posting this person is the strongest candidate for
```

## References

- `references/how-recommendations-work.md` — which profile fields feed matching and
  recruiter search, what is known versus guessed, and what to ignore.
- `references/profile-conversion.md` — résumé bullet to profile content, field by
  field, with the register change spelled out.
- `references/hiring-pro.md` — the connector: what it does, the posting workflow, and
  the hard limits.

## Before you start

You need the **approved** résumé — the one the user accepted in `resumerise`, not the
original. If there is none, run `resumerise` first; optimizing a profile from an
unoptimized résumé just moves weak bullets to a more public place.

Also get their current profile. Ask them to paste the headline, About, and the
experience section as it stands. Most of the work is the delta between what the profile
says and what the improved résumé says, and you cannot see the delta without both.

## Step 1: Convert

Write `profile.md`. See `references/profile-conversion.md` for the detail.

**Headline.** The single highest-value field: it follows the person's name everywhere
on LinkedIn and is weighted in search. The default LinkedIn fills in — current job
title at current employer — wastes it. Write what they do and what they are aiming at,
in the words a recruiter would search. For a student: the field, not "Student at
Fordham University." 220 characters, and the front half is what people see.

**About.** First person. Three short paragraphs: what they do and the evidence, what
they are looking for, how to reach them. Voice is allowed here and nowhere else on the
profile — use it. Only the first two lines show before "see more," so load them.

**Experience.** The approved bullets, loosened. LinkedIn is not one page, so bullets
cut from the résumé for space can come back if they are relevant. First person is fine.
Each role gets a one-line scope sentence before the bullets, because a profile reader
has no cover letter.

**Skills.** Up to 50, and this is the field that most directly meets recruiter filters.
Only skills genuinely held. Order matters: the top three show on the profile, so put
the three the target roles ask for first.

## Step 2: Tune the matching fields

Write `matching.md`. These are the fields recommendations and recruiter filters read,
and they are mostly set-once settings people never revisit.

- **Open to Work.** The most direct input the person controls: job titles, locations,
  start date, workplace type, full or part time. Recruiter-only visibility is the
  default and is usually the right call for someone employed. Set the titles to real
  target titles, several variants, in the vocabulary postings actually use.
- **Job titles in Experience.** Must match the official title for verification, but the
  profile allows a clarifier the résumé does not: the official title, then what the
  role actually was.
- **Location.** A metro area, matching where they will work. The wrong metro removes
  them from local searches silently.
- **Skills, again.** Endorsements help; the skill being listed at all matters more.
- **Education.** School, degree, field, and dates filled in completely. Early-career
  recruiter searches filter on school and graduation year more than people expect.

For each field, write what it is now, what to change it to, and one line on why.

## Step 3: Simulate recruiter search

Write `search-test.md`. This is the step that finds what the other steps missed.

Recruiters search with filters and keywords, not by reading. Write five to eight
searches a recruiter hiring for the target role would plausibly run — title plus skill
plus location plus graduation year — and check the profile against each honestly:

| Search | Surfaces this profile? | Why not | Fix |
| --- | --- | --- | --- |

Be strict. If the search is `"marketing analyst" AND SQL` and the person has never used
SQL, the answer is no and the fix is not to add SQL. The fix is either a different
target search or a real skill to go acquire. Say which.

End with the two or three changes that unlock the most searches, ranked.

## Step 4: Draft the mirror posting

Write `mirror-job.md`: the job posting this person would be the single strongest
applicant for, written as a real posting with responsibilities and qualifications.

This is a gap-analysis device, and it works in two directions. Compared with the
postings they are actually applying to, it shows how far the target is from the
evidence. It also gives them the exact vocabulary their profile should be using.

**Write this to a local file. Do not send it to the LinkedIn connector.** It describes
a job that does not exist, and the connector publishes to LinkedIn's live job board.
See `references/hiring-pro.md`.

## The employer side

If the user is genuinely hiring — their employer, their student organization, their
family business — `preview_job_posting` is the right tool and the workflow is in
`references/hiring-pro.md`. Follow the connector's own instructions exactly: gather
every field from the user, invent nothing, call preview once, then stop and let them
act in LinkedIn's App. You never submit.

## What to tell the user at the end

Be clear about what has and has not happened. Nothing here changed their LinkedIn
profile; they paste the content in themselves. Say that plainly, give them the order to
do it in — headline first, it is the highest-value single change — and tell them that
recommendations shift over days, not instantly.
