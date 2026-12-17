ds4eb_archive_is_safe <- function(entries) {
  entries <- gsub("\\\\", "/", entries)
  parts <- strsplit(entries, "/", fixed = TRUE)
  is_relative <- !grepl("^/|^[A-Za-z]:", entries)
  no_parent <- !vapply(parts, function(path) ".." %in% path, logical(1))
  all(is_relative & no_parent)
}
