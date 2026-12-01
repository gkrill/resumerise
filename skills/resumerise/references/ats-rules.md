# ATS rules

An applicant tracking system is a database with a parser in front of it. The parser
reads the file, guesses which chunk of text is a job and which is a school, and writes
the result into fields. A recruiter then searches those fields.

Two things follow. A résumé must parse cleanly, and it must contain the words a
recruiter will search for. Everything below comes from one of those two facts.

Do not overclaim about ATS behavior to the user. Systems differ, they change, and
nobody outside the vendor knows the ranking. What is stable is this: formatting that
confuses a parser hurts, and words that are not on the page cannot be searched.

## Formatting

**One column.** Multi-column layouts are the single most common parsing failure.
A two-column template can interleave the sidebar into the job history. If the user
loves their two-column template, keep it for the human-facing PDF and send a
single-column file to the ATS.

**Standard headings, spelled normally.** `Experience`, `Education`, `Skills`,
`Projects`, `Certifications`, `Summary`. Not `Where I've Made an Impact`, not
`My Journey`. The parser matches headings against a list; a clever heading becomes
an unlabeled blob.

**No tables, text boxes, or columns created with tabs.** Content inside them may be
read out of order or dropped.

**No text in images.** A logo-rendered name is a résumé with no name on it. Same for
skill charts, rating dots, and infographic timelines — they carry no text at all.

**Nothing in headers or footers.** Some parsers never read them. Contact details in a
footer is the classic version of this mistake.

**Dates in one format, right-aligned or inline, consistently.** `Jan 2024 – Aug 2025`
throughout. Not `1/24` in one row and `January 2024` in the next. Include months;
year-only ranges read as hiding something.

**Reverse chronological.** Most recent first, within each section. Functional résumés
that hide dates parse badly and read as evasive.

**Standard fonts, 10–12 pt body.** Below 10 pt to fit one page means there is too much
on the page; cut instead.

**A real file name.** `Firstname-Lastname-Resume.docx`, optionally with the role:
`Ayari-Orellana-Marketing-Analyst.docx`. Not `resume final FINAL (2).docx`.

**File type.** .docx unless the posting says otherwise. Modern parsers handle PDF, but
.docx fails least often, and when a posting names a format, that format is the answer.

## Content the parser needs

- **Name, phone, email, city and state, LinkedIn URL** in plain body text at the top.
  No street address; city and state is enough and is what filters use.
- **A professional email.** A personal joke address costs more than the user thinks.
- **Exact job titles as the employer gave them.** The parser matches titles. If the
  official title was obscure, write the official title and clarify in the bullet, not
  the other way round.
- **Spelled out and abbreviated, once each,** for anything a recruiter might search
  either way: `Search Engine Optimization (SEO)`, `Customer Relationship Management
  (CRM)`. One occurrence of each form is enough.
- **A skills section of real skills.** Tools, languages, methods, certifications.
  Not `hard worker`, `team player`, `detail-oriented` — no one searches those, and they
  take space from the ones people do search.

## Keyword matching, done honestly

Echo the posting's vocabulary **for work the person actually did**. If the résumé says
"wrote social posts" and the posting says "content creation," and it was content
creation, use the posting's phrase. That is translation, not invention.

Never:

- list a tool the person has not used
- stretch a bullet's claim so a keyword fits
- repeat a keyword past the point of normal prose
- hide text — white font, zero-size text, off-page layers, invisible layers. It is
  detected and it disqualifies. Refuse if asked.

## The paste-into-a-box version

Many applications have a plain-text field. Keep a text version with:

- no bullet glyphs — use `-` or `*`
- no smart quotes, em dashes, or accented characters that may mangle, including the
  accents in `résumé` itself
- no tabs; single blank line between sections
- hard-wrapped at about 72 characters

## Last

A résumé passes the parser so a person will read it. Everything above is the floor, not
the goal. Once it parses, the only question left is whether the writing is any good.
