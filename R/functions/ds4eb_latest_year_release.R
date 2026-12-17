ds4eb_latest_year_release <- function(repository, year) {
  releases <- ds4eb_repository_releases(repository, year)
  ds4eb_select_release(releases, year)
}
