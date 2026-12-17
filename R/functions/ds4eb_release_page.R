ds4eb_release_page <- function(repository, page, year) {
  endpoint <- paste0(
    "/repos/", ds4eb_github_owner(), "/", repository, "/releases"
  )
  metadata <- gh::gh(
    endpoint,
    per_page = 100,
    page = page,
    .progress = FALSE,
    .send_headers = c(
      `X-GitHub-Api-Version` = "2022-11-28",
      `User-Agent` = paste0("DS4EB-", year, "-preflight")
    )
  )
  ds4eb_release_records(metadata)
}
