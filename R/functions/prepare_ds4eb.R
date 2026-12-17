#' Prepare a computer for DS4EB
#'
#' @param materials_dir Folder containing downloaded lesson repositories.
#' @param dry_run Report planned actions without installing or restoring.
#' @param restore_projects Restore projects that contain an renv.lock file.
#' @param year Four-digit DS4EB programme year to prepare.
#' @return Invisibly, a data frame with one row per checked component.
prepare_ds4eb <- function(
    materials_dir,
    dry_run = FALSE,
    restore_projects = TRUE,
    year = current_year()) {
  stopifnot(
    is.character(materials_dir),
    length(materials_dir) == 1L,
    is.logical(dry_run),
    length(dry_run) == 1L,
    is.logical(restore_projects),
    length(restore_projects) == 1L
  )
  year <- ds4eb_validate_year(year)
  materials_dir <- normalizePath(
    materials_dir,
    winslash = "/",
    mustWork = TRUE
  )
  if (!dir.exists(materials_dir)) {
    stop("materials_dir must be an existing directory", call. = FALSE)
  }

  report <- list(ds4eb_software_checks())
  report[[length(report) + 1L]] <- ds4eb_install_packages(dry_run)
  report[[length(report) + 1L]] <- ds4eb_github_auth_check()
  projects <- ds4eb_projects(materials_dir, year)

  if (!restore_projects) {
    report[[length(report) + 1L]] <- ds4eb_result(
      "renv projects",
      "SKIP",
      "Project restoration disabled"
    )
  } else if (!length(projects)) {
    report[[length(report) + 1L]] <- ds4eb_result(
      "renv projects",
      "WARN",
      "No downloaded project containing renv.lock was found"
    )
  } else {
    for (project in projects) {
      report[[length(report) + 1L]] <- ds4eb_restore_project(
        project,
        dry_run
      )
    }
  }

  report <- do.call(rbind, report)
  rownames(report) <- NULL
  print(report, row.names = FALSE)
  invisible(report)
}
