ds4eb_restore_project <- function(project, dry_run) {
  label <- paste("renv:", basename(project))
  lockfile <- file.path(project, "renv.lock")
  hash_before <- unname(tools::md5sum(lockfile))

  if (ds4eb_project_synchronized(project)) {
    return(ds4eb_result(label, "SKIP", "Project is already synchronized"))
  }
  if (dry_run) {
    return(ds4eb_result(
      label,
      "DRY-RUN",
      "Would restore the project library in an isolated R process"
    ))
  }

  restored <- ds4eb_run_restore(project)
  hash_after <- unname(tools::md5sum(lockfile))

  if (!identical(hash_before, hash_after)) {
    return(ds4eb_result(
      label,
      "FAIL",
      "The restoration changed renv.lock; inspect the project immediately"
    ))
  }
  if (!restored$ok) {
    detail <- paste(tail(restored$output, 4L), collapse = " ")
    return(ds4eb_result(label, "FAIL", detail))
  }
  ds4eb_result(label, "PASS", "Project library restored; lockfile unchanged")
}
