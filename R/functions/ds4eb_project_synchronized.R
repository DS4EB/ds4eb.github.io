ds4eb_project_synchronized <- function(project) {
  if (!requireNamespace("renv", quietly = TRUE)) {
    return(FALSE)
  }
  tryCatch(
    isTRUE(renv::status(project = project, quiet = TRUE)$synchronized),
    error = function(error) FALSE
  )
}
