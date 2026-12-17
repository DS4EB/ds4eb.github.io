ds4eb_path_is_within <- function(path, parent) {
  identical(path, parent) || startsWith(path, paste0(parent, "/"))
}
