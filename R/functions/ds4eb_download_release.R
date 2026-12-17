ds4eb_download_release <- function(repository, materials_dir, year) {
  component <- paste("download:", repository)
  tryCatch(
    {
      release <- ds4eb_latest_year_release(repository, year)
      if (is.null(release)) {
        return(ds4eb_result(
          component,
          "LESSON_NOT_AVAILABLE",
          "There is no lesson data to download yet."
        ))
      }
      safe_tag <- gsub("[^A-Za-z0-9._-]+", "-", release$tag)
      target <- file.path(
        materials_dir,
        paste(repository, safe_tag, sep = "-")
      )
      marker <- file.path(target, ".ds4eb-release")
      if (file.exists(marker)) {
        recorded_tag <- trimws(readLines(marker, warn = FALSE, n = 1L))
        if (identical(recorded_tag, release$tag)) {
          ds4eb_activate_release(
            materials_dir,
            repository,
            year,
            release,
            target
          )
          return(ds4eb_result(
            component,
            "SKIP",
            paste("Release", release$tag, "is already downloaded")
          ))
        }
      }
      if (file.exists(target) || dir.exists(target)) {
        return(ds4eb_result(
          component,
          "FAIL",
          paste("Target already exists and was not overwritten:", target)
        ))
      }

      archive <- tempfile(fileext = ".zip")
      extract_dir <- tempfile(tmpdir = materials_dir)
      on.exit(unlink(archive), add = TRUE)
      on.exit(unlink(extract_dir, recursive = TRUE), add = TRUE)
      dir.create(extract_dir)
      ds4eb_download_archive(
        release$zipball_url,
        archive,
        year
      )

      contents <- utils::unzip(archive, list = TRUE)
      if (!nrow(contents) || !ds4eb_archive_is_safe(contents$Name)) {
        stop("Release archive has unsafe or empty paths", call. = FALSE)
      }
      utils::unzip(archive, exdir = extract_dir)
      extracted <- list.files(
        extract_dir,
        all.files = TRUE,
        full.names = TRUE,
        no.. = TRUE
      )
      source <- if (length(extracted) == 1L && dir.exists(extracted)) {
        extracted
      } else {
        extract_dir
      }
      if (!file.rename(source, target)) {
        stop("Could not move the extracted release into place", call. = FALSE)
      }
      writeLines(release$tag, marker, useBytes = TRUE)
      ds4eb_activate_release(
        materials_dir,
        repository,
        year,
        release,
        target
      )
      ds4eb_result(
        component,
        "PASS",
        paste("Downloaded release", release$tag, "to", target)
      )
    },
    error = function(error) {
      ds4eb_result(component, "FAIL", conditionMessage(error))
    }
  )
}
