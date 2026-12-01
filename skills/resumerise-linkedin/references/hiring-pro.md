# The LinkedIn Hiring Pro connector

## What it is

An **employer-side** tool. It prepares one job listing for the member to review and
publish in LinkedIn's own App. One function:

`preview_job_posting(title, description, companyName, locationName, workplaceType,
employmentStatus, idempotencyKey)`

- `workplaceType`: ONSITE · HYBRID · REMOTE
- `employmentStatus`: FULL_TIME · PART_TIME · CONTRACT · TEMPORARY · OTHER ·
  VOLUNTEER · INTERNSHIP · GIG_WORK
- `description`: LinkedIn's HTML subset only — `<h2>`, `<p>`, `<ul>`, `<li>`
- `idempotencyKey`: a fresh UUID you generate per revision. Never ask the user for it,
  never show it.

## What it is not

It does not, and no connector here does:

- fetch or search job postings
- read a profile, a feed, or a company page
- upload or sync a résumé
- apply to anything
- put a candidate into job recommendations or recruiter results
- tell you how a candidate ranks for a posting

If the user expects any of those, say so once, plainly, and point at the profile work
in the rest of this skill, which is the mechanism that actually produces the outcome.

## When to use it

Only when the user is **genuinely hiring for a real role they are authorized to post**.
Their employer, their student organization, their family business, their startup.

That is a real and common case, and worth handling well. A student org hiring a social
media coordinator is a legitimate posting.

## When not to use it

**Never send the mirror posting to this connector.** The mirror posting in
`mirror-job.md` describes a job that does not exist. This connector publishes to
LinkedIn's live job board, and the App's final button is one click away from the
preview. A fabricated listing would be seen by real job seekers who would apply to it,
write cover letters for it, and wait on it.

Also never:

- post for a company the user is not authorized to represent
- invent responsibilities, qualifications, years of experience, compensation, benefits,
  or legal requirements to fill out a thin posting
- use the connector as a demo of "the connector working", where a stray click publishes

If the user wants to see the posting flow for a class demo, draft the posting to a
local markdown file and show them that. The value is in the draft, not in the publish.

## The workflow, when it is a real job

1. **Gather every member-visible field from the user.** Title, company, location,
   workplace type, employment type, responsibilities, skills. Invent nothing. If the
   user has not decided something, ask; do not fill it in for them.
2. **Reconcile conflicts in one pass.** If an attachment, a pasted description, and
   their answers disagree, gather every conflict and ask about all of them together,
   then apply all the answers at once and check again.
3. **Draft the description.** Concise, gender-neutral, non-discriminatory English.
   Only `<h2>`, `<p>`, `<ul>`, `<li>`. Use a "Company description" heading only if the
   user supplied company facts, then "Role description", then "Qualifications", in that
   order.
4. **Use their words for company and location** exactly as the user wrote them. Never
   send `geoUrn` or `organizationUrn`.
5. **Generate a fresh UUID** for `idempotencyKey` for each changed revision.
6. **Call `preview_job_posting` once.**
7. **Then say exactly this and stop:**

   > Your {job title} job at {company name} is ready to review and has not been posted
   > on LinkedIn yet. After you review and edit, select Agree and post to post your job
   > on LinkedIn.

   Do not repeat the job in chat. Do not ask for agreement in chat. The App owns the
   terms notice and the posting action. You never call submit.

## Errors

- Treat `inputFieldErrors` as one complete batch. Ask for every member-editable
  correction together, apply them together, generate a fresh key, preview once more.
- A lone `idempotencyKey INVALID_FORMAT` is an internal collision, not an edit. Keep
  the job unchanged and let the App retry with a fresh key.
- Never collect a work email or verification code in chat. Never display an intent
  token, request key, URN, or raw arguments.
- A preview is not a publication. Only LinkedIn's returned LISTED state means the job
  is live — never tell the user it posted because the preview succeeded.
