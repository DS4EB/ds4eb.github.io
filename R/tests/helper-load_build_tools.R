# testthat runs files named helper-*.R before the tests in this folder.
#    The website has no setup script, so this loads the maintainer build
#    functions that the testthat files test.

vec_build_tool_files <-
  list.files(
    path = here::here("R", "Build_tools"),
    pattern = "[.]R$",
    full.names = TRUE
  )

purrr::walk(
  .x = vec_build_tool_files,
  .f = ~ source(file = .x)
)
