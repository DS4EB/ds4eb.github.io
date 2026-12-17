ds4eb_projects <- function(
    materials_dir,
    year = current_year()) {
  year <- ds4eb_validate_year(year)
  lockfiles <- list.files(
    materials_dir,
    pattern = "^renv[.]lock$",
    recursive = TRUE,
    full.names = TRUE,
    include.dirs = FALSE
  )
  lockfiles <- lockfiles[!grepl("[/\\]renv[/\\]", lockfiles)]
  projects <- sort(unique(dirname(lockfiles)))
  if (!length(projects)) {
    return(projects)
  }
  projects <- normalizePath(
    projects,
    winslash = "/",
    mustWork = TRUE
  )
  registry_file <- ds4eb_active_release_file(materials_dir)
  if (!file.exists(registry_file)) {
    return(projects)
  }

  registry <- ds4eb_read_active_releases(materials_dir)
  registry <- registry[registry$year == year, , drop = FALSE]
  active_roots <- file.path(materials_dir, registry$folder)
  active_roots <- active_roots[dir.exists(active_roots)]
  active_roots <- normalizePath(
    active_roots,
    winslash = "/",
    mustWork = TRUE
  )
  marker_files <- list.files(
    materials_dir,
    pattern = "^[.]ds4eb-release$",
    recursive = TRUE,
    full.names = TRUE,
    all.files = TRUE,
    include.dirs = FALSE
  )
  automatic_roots <- normalizePath(
    dirname(marker_files),
    winslash = "/",
    mustWork = TRUE
  )
  is_automatic <- vapply(
    projects,
    function(project) {
      any(vapply(
        automatic_roots,
        function(root) ds4eb_path_is_within(project, root),
        logical(1)
      ))
    },
    logical(1)
  )
  is_active <- vapply(
    projects,
    function(project) {
      any(vapply(
        active_roots,
        function(root) ds4eb_path_is_within(project, root),
        logical(1)
      ))
    },
    logical(1)
  )
  projects[!is_automatic | is_active]
}
