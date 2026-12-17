ds4eb_validate_year <- function(year) {
  valid <- is.numeric(year) &&
    length(year) == 1L &&
    !is.na(year) &&
    is.finite(year) &&
    year >= 1000 &&
    year <= 9999 &&
    year == floor(year)
  if (!valid) {
    stop("year must be one four-digit number", call. = FALSE)
  }
  as.integer(year)
}
