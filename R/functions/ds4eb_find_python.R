ds4eb_find_python <- function() {
  candidates <- list(
    list(command = "python", prefix = character()),
    list(command = "python3", prefix = character()),
    list(command = "py", prefix = "-3")
  )
  unsupported <- NULL
  for (candidate in candidates) {
    checked <- ds4eb_command(
      candidate$command,
      c(candidate$prefix, "--version")
    )
    if (checked$ok) {
      version_text <- regmatches(
        checked$output,
        regexpr("[0-9]+[.][0-9]+([.][0-9]+)?", checked$output)
      )
      version <- tryCatch(
        numeric_version(version_text),
        error = function(error) numeric_version("0")
      )
      supported <- version >= "3.10" && version < "3.15"
      result <- list(
        ok = supported,
        found = TRUE,
        command = candidate$command,
        prefix = candidate$prefix,
        detail = paste(
          checked$output,
          if (supported) "(supported)" else "(requires Python 3.10-3.14)"
        )
      )
      if (supported) {
        return(result)
      }
      unsupported <- result
    }
  }
  if (!is.null(unsupported)) {
    return(unsupported)
  }
  list(ok = FALSE, found = FALSE, detail = "Python was not found")
}
