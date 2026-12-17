ds4eb_install_packages <- function(dry_run) {
  manifest <- ds4eb_package_manifest()
  installed <- rownames(utils::installed.packages())
  missing <- manifest$package[!manifest$package %in% installed]

  if (!length(missing)) {
    return(ds4eb_result(
      "Global R packages",
      "SKIP",
      "All audited packages are already installed"
    ))
  }
  if (dry_run) {
    return(ds4eb_result(
      "Global R packages",
      "DRY-RUN",
      paste("Would install from CRAN:", paste(missing, collapse = ", "))
    ))
  }

  tryCatch(
    {
      utils::install.packages(missing)
      still_missing <- missing[
        !missing %in% rownames(utils::installed.packages())
      ]
      if (length(still_missing)) {
        ds4eb_result(
          "Global R packages",
          "FAIL",
          paste("Not installed:", paste(still_missing, collapse = ", "))
        )
      } else {
        ds4eb_result(
          "Global R packages",
          "PASS",
          paste("Installed", length(missing), "packages from CRAN")
        )
      }
    },
    error = function(error) {
      ds4eb_result("Global R packages", "FAIL", conditionMessage(error))
    }
  )
}
