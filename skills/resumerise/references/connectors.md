# Connectors

ResumeRise is designed around three connectors and works without any of them. Nothing
in the workflow is blocked by a missing connector; the manual substitute is always
listed, and is usually just "the user pastes it."

**Check before you claim.** At the start of a session, see which connectors are
actually available rather than assuming. If one the user expects is not there, say so
in one line, name the substitute, and carry on. Never describe a file as fetched, a
posting as live, or a log as written when it was not.

---

## Google Drive

**What it buys you.** The résumé where it already lives. Most users keep a résumé in
Drive and will otherwise paste a mangled copy of it.

**Use it to:**

- find the résumé: search for `resume`, `résumé`, or `CV` in their Drive and show what
  you found rather than guessing which file is current
- read the file directly, including .docx and Google Docs
- check revision history when there are three files called "Resume FINAL v2"
- store the ResumeRise working files beside the résumé, if the user wants them there

**Watch for:** several near-identical résumés. Ask which is current before editing;
do not merge them on your own. Never trash or overwrite the original — write new files
alongside it, so the user always has the version they started with.

**Without it:** the user uploads the file or pastes the text. Costs one message.

---

## Google Sheets

**What it buys you.** Structure for the two things that are naturally tabular: the
verified facts sheet and the application tracker.

**Use it to:**

- hold `facts.md` as a sheet instead, when the user prefers it — one row per role or
  project, with columns for employer, title, dates, responsibility, metric, metric
  source, and verified yes/no. A sheet makes it obvious which cells are still empty,
  which is exactly the pressure the facts sheet needs to apply.
- track applications: one row per target job, with company, role, link, date applied,
  résumé version used, status, and next step.
- log rewrites across applications, so a user can see which framings they keep choosing.

**Why this matters for the no-invention rule:** a facts sheet with a `source` column
per metric makes an unsourced number visually obvious. The empty cell is the flag.

**Without it:** `facts.md` is a markdown file, as described in the templates. The
tracker becomes a markdown table in `resumes/<person-slug>/applications.md`. No loss of
function, slightly more friction.

---

## LinkedIn

**Read this before promising anything.** LinkedIn connectors are narrower than people
expect. The commonly available one, LinkedIn Hiring Pro, is built for *posting* a job
as an employer — previewing and submitting a listing. It does **not** let you pull an
arbitrary public job posting, read someone's feed, or scrape profiles.

So do not tell the user ResumeRise will "fetch the posting from LinkedIn" until you
have confirmed a connector that actually does that is present. Check what is connected,
then say what it can do.

**What LinkedIn is genuinely useful for here:**

- **The employer side.** If the user is also hiring, or is a student writing a posting
  for a class project, the hiring connector drafts and previews a listing. That is a
  different task from résumé optimization, but it is adjacent and it is real.
- **Reading the market by hand.** The user opens postings and pastes them. This is the
  normal path and it works fine.
- **The profile as a second surface.** Once the résumé is approved, the same approved
  bullets should go into the LinkedIn profile, loosened slightly: first person is fine
  there, the About section can carry voice the résumé cannot, and the headline should
  say what the person does rather than their current title. Do this from the approved
  bullets, through the user, not through an API.

**Without it:** pasted postings. This is the default assumption of the whole workflow,
which is why nothing breaks.

**Terms.** Do not build or suggest scraping around a connector's limits. If a posting
cannot be fetched, the user pastes it; that takes them ten seconds and is allowed.

---

## Export surfaces

| Need | Use | Note |
| --- | --- | --- |
| Editable version the user keeps | Google Docs | Best default when connected |
| File to upload or attach | .docx, via the docx skill | What most ATS want |
| Printing, or the posting asks for PDF | | Never when the posting names .docx |
| Paste-into-a-box application | Plain text | Strip every glyph; see ats-rules.md |

---

## Degrading well

When a connector is missing, the pattern is always the same:

1. Say it in one line, without apology or a paragraph about it.
2. Name the substitute.
3. Keep working.

> LinkedIn isn't connected here, so paste the posting and I'll work from that.

Not:

> Unfortunately, I don't currently have access to the LinkedIn connector, which means
> I'm unable to retrieve the job posting automatically. If you'd like, you could
> consider connecting it, or alternatively...
