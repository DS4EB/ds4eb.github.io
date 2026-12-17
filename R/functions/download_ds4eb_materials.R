#' Download the latest matching DS4EB lesson releases
#'
#' @param materials_dir Destination folder for all lesson releases.
#' @param dry_run List planned downloads without network or file changes.
#' @param year Four-digit DS4EB programme year used to match release tags.
#' @return Invisibly, a data frame with one row per lesson.
download_ds4eb_materials <- function(
    materials_dir,
    dry_run = FALSE,
    year = current_year()) {
  stopifnot(
    is.character(materials_dir),
    length(materials_dir) == 1L,
    is.logical(dry_run),
    length(dry_run) == 1L
  )
  year <- ds4eb_validate_year(year)
  manifest <- ds4eb_lesson_manifest(year)
  if (dry_run) {
    report <- lapply(manifest$repository, function(repository) {
      ds4eb_result(
        paste("download:", repository),
        "DRY-RUN",
        paste(
          "Would download the most recently published full release",
          "with a tag containing",
          ds4eb_release_token(year)
        )
      )
    })
    report <- do.call(rbind, report)
    rownames(report) <- NULL
    print(report, row.names = FALSE)
    return(invisible(report))
  }

  dir.create(materials_dir, recursive = TRUE, showWarnings = FALSE)
  materials_dir <- normalizePath(
    materials_dir,
    winslash = "/",
    mustWork = TRUE
  )
  if (!requireNamespace("gh", quietly = TRUE)) {
    try(utils::install.packages("gh"), silent = TRUE)
  }
  if (!requireNamespace("gh", quietly = TRUE)) {
    report <- ds4eb_result(
      "release metadata",
      "FAIL",
      "Package gh could not be installed from CRAN"
    )
    print(report, row.names = FALSE)
    return(invisible(report))
  }

  report <- lapply(
    manifest$repository,
    ds4eb_download_release,
    materials_dir = materials_dir,
    year = year
  )
  report <- do.call(rbind, report)
  rownames(report) <- NULL
  print(report, row.names = FALSE)
  invisible(report)
}
