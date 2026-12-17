ds4eb_command <- function(command, args = character()) {
  executable <- Sys.which(command)
  if (!nzchar(executable)) {
    return(list(ok = FALSE, output = paste(command, "was not found")))
  }

  output <- tryCatch(
    system2(executable, args, stdout = TRUE, stderr = TRUE),
    error = function(error) {
      structure(
        conditionMessage(error),
        class = c("ds4eb_command_error", "character")
      )
    }
  )
  status <- attr(output, "status")
  ok <- !inherits(output, "ds4eb_command_error") &&
    (is.null(status) || identical(status, 0L))
  list(ok = ok, output = paste(output, collapse = " "))
}
