# Copilot instructions for this repository

## Project context
- This repository is the source for a Quarto website for Data Science for Ecology and Biodiversity (DS4EB), formerly the Science School on Quantitative Ecology (SSoQE).
- Pages under Previous/ describe past editions and keep the name the school had at the time.
- Main source files live at the repository root and in the About/ and Previous/ folders.
- The published site is generated into the docs/ folder; do not hand-edit generated HTML files there.
- R/prepare_ds4eb.R, the participant preparation script, is generated from R/functions/ (one function per file) by R/build_participant_script.R before every render; do not edit it by hand. Participant functions use base R only.
- Lesson releases for the downloader are tagged with `ds4eb-<year>` (for example `ds4eb-2027-v1`); the lesson repositories live in the DS4EB GitHub organisation and keep their `SSoQE-<Topic>` names.

## Editing expectations
- Prefer small, targeted changes that preserve the existing structure and tone of the site.
- Keep the writing welcoming, academic, and concise. Content is mostly English with some German-facing references.
- Preserve Quarto frontmatter, YAML configuration, and existing page formatting unless a change clearly requires an update.
- Use relative paths and image references that match the current site structure, such as photos/... and About/....

## Navigation and site structure
- If you add, rename, or remove a page, update the sidebar in _quarto.yml (the site's left rail, whose entries read as R calls such as `programme()`) so the page navigation remains correct.
- Keep the existing information architecture intact: home, team, the current year's pages (`# about 2027`) and previous runs (`# previous runs`).

## Content style
- Use clear Markdown and Quarto syntax.
- Preserve existing emoji usage and callout blocks in page bodies; the rail's menu entries are R calls without emoji.
- When editing pages, keep section headings, titles, dates, and metadata consistent with nearby pages.
- Avoid unnecessary dependencies, large refactors, or unrelated changes.

## Verification
- If you change Quarto source files, render the site with Quarto when possible and confirm that the build succeeds.
- If rendering is not possible in the current environment, state that clearly instead of implying a successful build.
