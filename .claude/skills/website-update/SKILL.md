---
name: website-update
description: >-
  Update Ronast Subedi's personal academic website (subedironast.com.np, this repo) with a new award, paper,
  milestone, service/reviewer role, talk, blog post, or CV change, then verify and publish it. Use whenever the user
  says things like "add this award", "my paper got accepted", "new paper", "add a milestone", "I'm reviewing for X",
  "add news", "update my CV", "write a blog post", or pastes a paper PDF / link / CV for the website.
---

# Website update

This repo is a plain Jekyll site (no theme, no plugins) deployed by `.github/workflows/deploy.yml` to the
`gh-pages` branch on every push to `main`, served at **https://subedironast.com.np**.

## Where things live

| Content | File |
| --- | --- |
| News feed (Home shows newest 6, /news shows all) | `_data/news.yml` |
| Publications, one file per paper (detail page + card) | `_publications/<slug>.md` |
| Paper thumbnails | `assets/img/publication_preview/` |
| CV page data | `_data/cv.yml` |
| CV PDF (all "Download CV" links) | `assets/pdf/CV_Ronast.pdf` (keep this exact name) |
| Home bio, interest chips | `index.html` |
| Blog posts | `_posts/YYYY-MM-DD-slug.md` |
| Name, email, social links | `_config.yml` → `author:` |

The site sorts news and papers by `date` automatically, so new entries can go anywhere in a file. Put them at the
top to keep files readable.

## Rules that always apply

1. **News wording.** Never write "our" in news. Paper items start with **"First-author paper …"** when Ronast is
   first or co-first author (marked `*`), otherwise **"Paper …"**. Use present-tense headline style without "is":
   "First-author paper [Title](link) accepted to **VENUE YEAR**."
2. **No invented facts.** Take numbers, results, dates, author lists and abstracts only from the paper, the
   publisher's page, the user's CV, or the user's own words. If something isn't known, leave it out and tell the
   user. Never guess a month: use `precision: year` in news (shows only the year), and say so in the summary.
3. **Look things up.** For a paper, find the official page (ACL Anthology, CVF Open Access, OpenReview, arXiv,
   publisher, JMIR, Springer, ScienceDirect) with the browser or web tools to get the real title, full author list,
   venue, publication date, DOI, PDF link, abstract and BibTeX. Google Scholar profile:
   https://scholar.google.com/citations?user=ky1Tq6QAAAAJ
4. **Author name.** Write it exactly as `Ronast Subedi` in `authors:` lists. The site bolds and underlines that
   exact string. Mark equal contribution with `*` and corresponding author with `†` on the name, and add
   `author_note:`.
5. **Keep CV and site in sync.** A new award, service role, paper or position usually belongs in `_data/cv.yml`
   too. The CV page's publication list is generated automatically from `_publications/`.
6. **Links in news.** Link a paper's news item to its site page (`/publications/<slug>/`) unless the user gives a
   specific link to use instead.

## Workflows

### Award, honor, fellowship or grant
1. Add to `_data/news.yml`:
   ```yaml
   - date: 2026-04-15            # real date; if only the year is known, keep any date in that year and add:
     precision: year             # (omit when month is known)
     type: award
     text: Received the **Name of Award** from FSU.
   ```
2. Add a line to `honors:` in `_data/cv.yml`, newest first, in the form
   `"**Award**, Outstanding Teaching Assistant Award 2026, FSU"` (use **Scholarship**, **Fellowship**, **Award**,
   **Travel grant** or **First place** as the lead word).

### Milestone (degree, new position, internship, defense, graduation)
1. News item with `type: milestone`.
2. Update `education:` or `experience:` in `_data/cv.yml` (title, org, location, date range, bullets).
3. If it changes who Ronast is right now (for example a new job or graduating), update the role line in
   `_config.yml` (`author.role`, `author.affiliation`) and the first bio paragraph in `index.html`. Confirm this
   wording with the user before changing it.

### Service (reviewer, PC member, organizer, TA)
1. News item with `type: service`, for example
   `Serving as a reviewer for **ICML 2027**.` Group several venues in one item when they arrive together.
2. Update the single reviewer line under `service:` in `_data/cv.yml` by adding the venue(s) in chronological
   order, for example `"**Reviewer**: NeurIPS 2025, AAAI 2026, …, ICML 2027"`.

### Talk or invited presentation
News item with `type: talk`. Add to `cv.yml` only if the user asks.

### New or accepted paper
1. **Gather facts** (rule 3). If the user gives a PDF, read it. Get the abstract, method, datasets, headline
   results and limitations from the paper text.
2. **Create `_publications/<short-slug-venue-year>.md`.** Copy the structure of an existing file such as
   `_publications/model-ranking-generative-surrogates-wacv-2027.md`. Front matter fields:
   - `title`, `authors` (list), optional `author_note`
   - `venue` (full name, plus volume/pages when known) and `venue_short` (badge text, for example `CVPR 2027`)
   - `year` (the venue year) and `date` (YYYY-MM-DD, used for ordering: the publication or acceptance date)
   - `thumbnail`, optional `figure_caption` (one sentence describing the figure)
   - `selected: true` to show it on the home page (first-author and top-venue papers)
   - `tags`: any of `first-author`, `vlm`, `data-efficient` (active learning, domain adaptation,
     weak supervision), `medical`, `vision`. All but `first-author` drive the filter buttons on the
     Publications page (there is no "First author" button; keep the tag anyway for the record).
   - `links`: any of `paper`, `pdf`, `arxiv`, `code`, `scholar`. Omit unknown ones; never leave an empty key.
   - `tldr` (1–2 sentences), `highlights` (3 short items, each starting with a bolded key number or phrase),
     `abstract` (verbatim from the paper), `bibtex` (official if the venue provides one)
   - Body sections: `## Motivation`, `## Approach`, `## Results`, `## My role`. Write "My role" from the CV
     bullets or the user's words, and ask the user if it is unclear.
3. **Thumbnail.** Use a method or overview figure from the paper (open-access or the user's own paper). Run
   `scripts/pdf_pages.sh <paper.pdf> <outdir>` from this skill folder to render pages to PNG, look at them, then
   crop with `sips -c <height> <width> --cropOffset <y> <x> in.png --out out.png`. Save it as
   `assets/img/publication_preview/<slug>.jpg` (or `.png` for line diagrams). Crop off the caption text. For
   journal pages that host figures as images (for example JMIR), download the figure image directly instead.
4. **News item.** For example: `First-author paper [Title](/publications/<slug>/) accepted to **WACV 2027**.`
   (rule 1).
5. **CV data.** If the CV has a matching experience bullet, update it in `_data/cv.yml` with the venue in
   parentheses.
6. **Home bio.** For a notable first-author paper, add it to the "Recent work includes …" sentence in
   `index.html`, keeping the sentence to at most 4 papers (newest first).

### Blog post
Create `_posts/YYYY-MM-DD-slug.md`:
```yaml
---
title: "Post title"
description: One or two sentences for the Blog list.
tags: [lowercase-hyphenated, tags]
---
```
Then write Markdown. Images go in `assets/img/blog/`. Write in Ronast's voice only from material he provides, and
show him the draft before publishing.

### New CV PDF
1. Copy the file to `assets/pdf/CV_Ronast.pdf` (overwrite; keep the name).
2. Read it and update `_data/cv.yml` to match it (education dates, experience bullets, skills, service, honors).
   Set `updated:` to the current month and year.
3. Add any new papers, awards, service or milestones from it using the workflows above, and list what was added.

## Verify

Run from the repo root:

```bash
ruby .claude/skills/website-update/scripts/validate.rb
```

It checks YAML syntax, required fields, dates, tags, image paths, duplicate slugs, and the news wording rules.
Fix everything it reports. If Jekyll is installed (`bundle exec jekyll build`), build the site too. Then preview
the changed pages if a preview server is configured.

## Publish

1. Show the user a short summary of what changed (files, and the new text for news items).
2. Stage only the files this update touched, commit with a clear message such as
   `Add WACV 2027 paper and news`, and push to `main`. The GitHub Action deploys within a few minutes.
3. If the working tree has unrelated uncommitted changes, don't include them: ask the user first.
4. If the user said "draft", "don't publish" or "just preview", stop after verifying.
5. After pushing, tell the user it will be live at https://subedironast.com.np once the "Deploy site" workflow
   finishes, and mention anything you couldn't verify (for example an estimated date).
