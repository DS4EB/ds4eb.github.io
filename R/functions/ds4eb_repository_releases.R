ds4eb_repository_releases <- function(repository, year) {
  releases <- list()
  page <- 1L
  repeat {
    current <- ds4eb_release_page(repository, page, year)
    if (!nrow(current)) {
      break
    }
    releases[[length(releases) + 1L]] <- current
    if (nrow(current) < 100L) {
      break
    }
    page <- page + 1L
  }
  if (!length(releases)) {
    return(data.frame())
  }
  do.call(rbind, releases)
}
