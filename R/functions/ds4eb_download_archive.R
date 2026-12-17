ds4eb_download_archive <- function(url, destination, year) {
  invisible(gh::gh(
    url,
    .destfile = destination,
    .overwrite = TRUE,
    .progress = FALSE,
    .send_headers = c(
      `X-GitHub-Api-Version` = "2022-11-28",
      `User-Agent` = paste0("DS4EB-", year, "-preflight")
    )
  ))
}
