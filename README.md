# subedironast.com.np

Personal academic website of Ronast Subedi, built with plain [Jekyll](https://jekyllrb.com/) (no theme, no plugins)
and deployed to GitHub Pages by `.github/workflows/deploy.yml` on every push to `main`.

## Updating content

**With Claude Code:** run `/website-update` (or just say "add this award", "my paper got accepted", and so on).
The skill is installed globally on my machine (`~/.claude/skills/website-update/`, not part of this repo). It knows
where everything lives, follows the site's wording rules, checks the result, and commits and pushes to publish.

**By hand:**

| What | Where |
| --- | --- |
| Name, email, links, photo, CV PDF path | `_config.yml` → `author:` |
| Home page bio & interests | `index.html` |
| **News** (shown newest-first on Home and /news) | `_data/news.yml`: add an item anywhere |
| **Publications** (one file per paper, with its detailed write-up) | `_publications/*.md` |
| **Blog posts** | `_posts/YYYY-MM-DD-title.md` |
| CV page | `_data/cv.yml` (publications are pulled in automatically) |
| CV PDF | `assets/pdf/CV_Ronast.pdf` |
| Styles / colors | `assets/css/style.css` (variables at the top) |

### Adding a publication
Copy an existing file in `_publications/`, rename it (the file name becomes the URL), and edit the front matter:
`title`, `authors` (your name is highlighted automatically; add `*` for equal contribution), `venue`,
`venue_short` (badge), `year`, `date` (used for ordering), `thumbnail`, `links`, `tags`, `tldr`,
`highlights`, `abstract`, `bibtex`, and `selected: true` to show it on the home page.
The Markdown body below the front matter is the detailed project write-up.

Filter tags used on the Publications page: `first-author`, `vlm`, `data-efficient`, `medical`, `vision`.

### Writing a blog post
Create `_posts/YYYY-MM-DD-short-title.md` (the date in the file name is the publish date) with:

```yaml
---
title: "Your post title"
description: One or two sentences shown on the Blog list.
tags: [llm, vision]
---
```
Then write the post in Markdown below it. Tags become filters on the Blog page.

## Local preview

```bash
bundle install
bundle exec jekyll serve --livereload
```
Then open http://localhost:4000.
