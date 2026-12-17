ds4eb_github_auth_check <- function() {
  if (!requireNamespace("gh", quietly = TRUE)) {
    return(ds4eb_result(
      "GitHub authentication for R",
      "WARN",
      "Package gh is not installed yet; rerun after package preparation"
    ))
  }
  tryCatch(
    {
      identity <- gh::gh_whoami()
      login <- if (is.list(identity) && !is.null(identity$login)) {
        identity$login
      } else {
        NA_character_
      }
      if (!length(login) || is.na(login) || !nzchar(login)) {
        return(ds4eb_result(
          "GitHub authentication for R",
          "FAIL",
          paste(
            "No GitHub credential is available to R.",
            "Use browser-managed credentials or the usethis PAT workflow."
          )
        ))
      }
      ds4eb_result(
        "GitHub authentication for R",
        "PASS",
        paste("Authenticated as", login)
      )
    },
    error = function(error) {
      ds4eb_result(
        "GitHub authentication for R",
        "FAIL",
        paste(
          conditionMessage(error),
          "Use browser-managed credentials or the usethis PAT workflow."
        )
      )
    }
  )
}
