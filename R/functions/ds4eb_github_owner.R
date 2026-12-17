#' @title GitHub organisation of the lesson repositories
#' @description
#' Return the GitHub organisation that holds the lesson repositories, used
#' to build the release endpoints the downloader queries.
#' @return
#' Character scalar, `"DS4EB"`.
ds4eb_github_owner <- function() {
  res <- "DS4EB"

  return(res)
}
