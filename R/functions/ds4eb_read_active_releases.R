ds4eb_read_active_releases <- function(materials_dir) {
  registry_file <- ds4eb_active_release_file(materials_dir)
  if (!file.exists(registry_file)) {
    return(ds4eb_empty_active_releases())
  }
  registry <- utils::read.csv(
    registry_file,
    stringsAsFactors = FALSE,
    check.names = FALSE
  )
  required <- names(ds4eb_empty_active_releases())
  if (!all(required %in% names(registry))) {
    stop("Active-release registry is incomplete", call. = FALSE)
  }
  registry[, required, drop = FALSE]
}
