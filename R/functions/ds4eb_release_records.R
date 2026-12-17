ds4eb_release_records <- function(metadata) {
  if (!length(metadata)) {
    return(data.frame())
  }
  records <- lapply(
    metadata,
    function(release) {
      data.frame(
        id = if (is.null(release$id)) NA_real_ else release$id,
        tag_name = if (is.null(release$tag_name)) {
          NA_character_
        } else {
          release$tag_name
        },
        draft = if (is.null(release$draft)) NA else release$draft,
        prerelease = if (is.null(release$prerelease)) {
          NA
        } else {
          release$prerelease
        },
        published_at = if (is.null(release$published_at)) {
          NA_character_
        } else {
          release$published_at
        },
        zipball_url = if (is.null(release$zipball_url)) {
          NA_character_
        } else {
          release$zipball_url
        },
        stringsAsFactors = FALSE
      )
    }
  )
  do.call(rbind, records)
}
