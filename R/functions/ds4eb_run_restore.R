ds4eb_run_restore <- function(project) {
  restore_script <- tempfile(fileext = ".R")
  on.exit(unlink(restore_script), add = TRUE)
  code <- c(
    sprintf("project <- %s", deparse(project)),
    "if (!requireNamespace('renv', quietly = TRUE)) {",
    "  install.packages('renv')",
    "}",
    "renv::restore(project = project, prompt = FALSE)",
    "status <- renv::status(project = project, quiet = TRUE)",
    "if (!isTRUE(status$synchronized)) quit(status = 2L)"
  )
  writeLines(code, restore_script, useBytes = TRUE)
  executable <- file.path(R.home("bin"), "Rscript")
  output <- tryCatch(
    system2(
      executable,
      c("--vanilla", shQuote(restore_script)),
      stdout = TRUE,
      stderr = TRUE
    ),
    error = conditionMessage
  )
  status <- attr(output, "status")
  ok <- !is.function(output) && (is.null(status) || identical(status, 0L))
  list(ok = ok, output = output)
}
