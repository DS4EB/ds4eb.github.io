ds4eb_empty_active_releases <- function() {
  data.frame(
    year = integer(),
    repository = character(),
    release_tag = character(),
    published_at = character(),
    folder = character(),
    stringsAsFactors = FALSE
  )
}
