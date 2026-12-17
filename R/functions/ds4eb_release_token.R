ds4eb_release_token <- function(year = current_year()) {
  year <- ds4eb_validate_year(year)
  paste0("ds4eb-", year)
}
