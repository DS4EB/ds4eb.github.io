ds4eb_select_release <- function(releases, year = current_year()) {
  token <- ds4eb_release_token(year)
  if (!nrow(releases)) {
    return(NULL)
  }
  required <- c(
    "id", "tag_name", "draft", "prerelease", "published_at",
    "zipball_url"
  )
  if (!all(required %in% names(releases))) {
    stop("Release metadata is incomplete", call. = FALSE)
  }
  matches <- !is.na(releases$tag_name) &
    grepl(token, releases$tag_name, fixed = TRUE) &
    !is.na(releases$draft) &
    !releases$draft &
    !is.na(releases$prerelease) &
    !releases$prerelease
  candidates <- releases[matches, , drop = FALSE]
  if (!nrow(candidates)) {
    return(NULL)
  }
  published <- as.POSIXct(
    candidates$published_at,
    format = "%Y-%m-%dT%H:%M:%SZ",
    tz = "UTC"
  )
  complete <- !is.na(published) &
    !is.na(candidates$id) &
    !is.na(candidates$zipball_url) &
    nzchar(candidates$zipball_url)
  if (!all(complete)) {
    stop("Matching release metadata is incomplete", call. = FALSE)
  }
  selected <- order(
    published,
    candidates$id,
    decreasing = TRUE
  )[1L]
  list(
    tag = candidates$tag_name[[selected]],
    zipball_url = candidates$zipball_url[[selected]],
    published_at = candidates$published_at[[selected]]
  )
}
