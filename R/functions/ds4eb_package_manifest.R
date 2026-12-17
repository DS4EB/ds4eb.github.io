ds4eb_package_manifest <- function() {
  workflow <- c(
    "countdown", "fs", "here", "janitor", "jsonlite", "knitr",
    "gh", "gitcreds", "languageserver", "palmerpenguins", "pander",
    "png", "qrcode", "quarto", "RcppTOML", "remotes", "renv",
    "reticulate", "rjson", "rlang", "showtext", "sysfonts", "targets",
    "tinytable", "tidyverse", "usethis", "visNetwork"
  )
  ecology <- c(
    "analogue", "ape", "Bchron", "caret", "cito", "geiger", "geodata",
    "geojsonsf", "GGally", "gganimate", "ggpubr", "ggspatial", "iNEXT",
    "lme4", "maps", "neotoma2", "phytools", "picante", "predicts",
    "rgbif", "scales", "sdm", "terra", "torch", "vegan"
  )

  data.frame(
    package = c(workflow, ecology),
    source = "CRAN",
    group = c(
      rep("workflow and teaching", length(workflow)),
      rep("ecology and modelling", length(ecology))
    ),
    stringsAsFactors = FALSE
  ) |>
    (\(x) x[order(tolower(x$package)), ])()
}
