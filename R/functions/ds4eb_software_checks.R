ds4eb_software_checks <- function() {
  results <- list()
  r_version <- getRversion()
  r_ok <- r_version >= "4.5.0" && r_version < "4.6.0"
  results[[1]] <- ds4eb_result(
    "R 4.5.x",
    if (r_ok) "PASS" else "WARN",
    paste("Detected", r_version)
  )

  rstudio <- Sys.getenv("RSTUDIO") == "1"
  results[[2]] <- ds4eb_result(
    "RStudio",
    if (rstudio) "PASS" else "WARN",
    if (rstudio) "Detected" else "Not detected in this R session"
  )

  for (tool in c("quarto", "git")) {
    checked <- ds4eb_command(tool, "--version")
    results[[length(results) + 1L]] <- ds4eb_result(
      tool,
      if (checked$ok) "PASS" else "FAIL",
      checked$output
    )
  }

  if (.Platform$OS.type == "windows") {
    make_path <- unname(Sys.which("make"))
    r_minor <- strsplit(R.version$minor, "[.]", fixed = FALSE)[[1]][1]
    expected_rtools <- paste0("rtools", R.version$major, r_minor)
    has_tools <- nzchar(make_path)
    matching_tools <- has_tools && grepl(
      tolower(expected_rtools),
      tolower(make_path),
      fixed = TRUE
    )
    results[[length(results) + 1L]] <- ds4eb_result(
      paste("Rtools for R", paste0(R.version$major, ".", r_minor)),
      if (matching_tools) "PASS" else "FAIL",
      if (matching_tools) {
        paste("Matching build tools detected at", make_path)
      } else if (has_tools) {
        paste("Build tools do not appear to match:", make_path)
      } else {
        "Matching Windows build tools were not detected"
      }
    )
  }

  for (key in c("user.name", "user.email")) {
    checked <- ds4eb_command("git", c("config", "--global", key))
    present <- checked$ok && nzchar(trimws(checked$output))
    results[[length(results) + 1L]] <- ds4eb_result(
      paste("Git", key),
      if (present) "PASS" else "FAIL",
      if (present) checked$output else "Global value is missing"
    )
  }

  python <- ds4eb_find_python()
  results[[length(results) + 1L]] <- ds4eb_result(
    "Python",
    if (python$ok) "PASS" else "FAIL",
    python$detail
  )
  torch <- ds4eb_check_torch(python)
  results[[length(results) + 1L]] <- ds4eb_result(
    "Python PyTorch",
    if (torch$ok) "PASS" else "FAIL",
    torch$detail
  )

  do.call(rbind, results)
}
