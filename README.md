<div align="center">

<img src="photos/SSOQE_logo3.png" width="200" alt="School logo">

# DS4EB website

**Public website for Data Science for Ecology and Biodiversity (DS4EB), formerly the Science School on Quantitative Ecology (SSoQE)**

[Visit the website](https://ds4eb.github.io/) · [View the programme](https://ds4eb.github.io/About/program.html)


| **🏫 Repository information** | **🧰 Technical** | **📌 Status** |
|:---:|:---:|:---:|
| ![DS4EB](https://img.shields.io/badge/DS4EB-2027-155560) | ![Type](https://img.shields.io/badge/Type-Quarto_Website-155560) | ![Status](https://img.shields.io/badge/Status-Active-509A8E) |
| ![Scope](https://img.shields.io/badge/Scope-Public_Information-C2A337) | ![Topic](https://img.shields.io/badge/Topic-School_Website-155560) | ![Tools](https://img.shields.io/badge/Tools-Quarto_%7C_SCSS-276DC3) |

</div>

This repository contains the Quarto sources for the DS4EB website, published at <https://ds4eb.github.io/>. The website provides the authoritative public information about the school, including the current programme, application information, participant preparation, travel and accommodation, the teaching team, and reports from previous years. Pages under `Previous/` describe past editions and keep the name the school had at the time.

## 📅 DS4EB 2027

DS4EB 2027 takes place from 13 to 18 September 2027 in Mariánské Lázně, Czech Republic. The programme in `About/program.qmd` is the source for the published timetable.

## ✍️ Authoring

- Edit `.qmd`, `_quarto.yml`, `styles.scss`, and source assets.
- Keep each Markdown paragraph on one physical source line; the 80-character convention applies only to R code.
- Keep links to internal pages relative and provide alternative text for meaningful images.
- Edit shared visual tokens in the source SCSS and preserve the original school logo (`photos/SSOQE_logo3.png`).
- Do not hand-edit files under `docs/`; they are rendered publication output.
- `ds4eb-light.theme` (the code colours) is generated in the lecture template from its `colors.json`. Do not edit it here; copy it from the template's `Presentation/` folder when it changes. The `.github` brand check fails if the two copies differ.
- The participant script `R/prepare_ds4eb.R` is generated. Edit its functions in `R/functions/` (one function per file); `R/build_participant_script.R` combines them into one self-contained script before every render (`pre-render` in `_quarto.yml`). The participant functions use base R only, because participants source the script in a fresh R session.

## 🛠️ Preview and render

From the repository root, preview the website with:

```powershell
quarto preview
```

Render the publication output with:

```powershell
quarto render
```

The Quarto project writes the rendered website to `docs/`. Review the render log and inspect navigation, links, images, accessibility, and responsive layout before publishing any change.

Rendering runs `R/build_participant_script.R` first, so it needs R with the packages `{here}`, `{assertthat}`, `{purrr}` and `{stringr}`. Pages that run R code also use `{knitr}` and `{rmarkdown}`.

## 🧪 Tests

From the repository root:

```powershell
Rscript R/tests/test_prepare_ds4eb.R
Rscript -e "testthat::test_dir('R/tests', filter = 'load_participant_script_text')"
```

The first script tests the generated participant script, the file participants actually download, so the participant functions in `R/functions/` have no test file each. The second runs the `{testthat}` tests of the maintainer build functions in `R/Build_tools/`; `R/tests/helper-load_build_tools.R` loads those functions first.

## 📦 Annual lesson release contract

The participant downloader derives the current year from the computer's system date and selects the most recently published full release whose case-sensitive tag contains that annual token. For 2027, the token is `ds4eb-2027`; valid examples include `ds4eb-2027-v1` and `course-ds4eb-2027-final`. The downloader, `R/prepare_ds4eb.R`, queries the lesson repositories in the `DS4EB` GitHub organisation; the repositories keep their `SSoQE-<Topic>` names. The release title and suffix do not control selection. An explicit `year` argument can select a different year when needed.

Release metadata and archives are retrieved through `{gh}`. It uses the participant's R-accessible GitHub credential for private repositories and works anonymously for public repositories. A private lesson therefore requires both repository access and a successful `gh::gh_whoami()` check.

Teachers should:

1. Prepare and check the lesson on the commit intended for participants.
2. Create a draft GitHub Release with a lowercase tag containing the annual token.
3. Publish it as a full release, not a prerelease, when it is ready for participants.

A later matching release becomes active because it has a newer publication date. Previously downloaded folders remain intact, while `ds4eb-active-releases.csv` tells the preparation script which copy to use. If no matching release exists, the downloader reports `LESSON_NOT_AVAILABLE` with the participant-facing message "There is no lesson data to download yet." Technical errors retain the `FAIL` status. The `current_year()` helper automatically changes the selection token with the calendar year; only the year-specific website text and programme configuration need their normal annual update.

## 🤝 Contributing

Check the repository status and read the local agent instructions before editing. Local edits, staging, commits, pushes, and pull-request actions are separate authorization steps.
