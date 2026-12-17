ds4eb_check_torch <- function(python) {
  if (!python$ok) {
    return(list(
      ok = FALSE,
      detail = "Skipped because supported Python 3.10-3.14 was not found"
    ))
  }
  checked <- ds4eb_command(
    python$command,
    c(
      python$prefix,
      "-c",
      shQuote("import torch; print(torch.__version__)")
    )
  )
  list(ok = checked$ok, detail = checked$output)
}
