ds4eb_activate_release <- function(
    materials_dir,
    repository,
    year,
    release,
    target) {
  registry <- ds4eb_read_active_releases(materials_dir)
  year <- ds4eb_validate_year(year)
  keep <- registry$year != year | registry$repository != repository
  registry <- registry[keep, , drop = FALSE]
  registry <- rbind(
    registry,
    data.frame(
      year = year,
      repository = repository,
      release_tag = release$tag,
      published_at = release$published_at,
      folder = basename(target),
      stringsAsFactors = FALSE
    )
  )
  registry <- registry[order(registry$year, registry$repository), ]
  rownames(registry) <- NULL
  utils::write.csv(
    registry,
    ds4eb_active_release_file(materials_dir),
    row.names = FALSE
  )
}
