testthat::test_that("build_participant_script_text() validates inputs", {
  testthat::expect_error(
    build_participant_script_text(
      dir_functions = base::tempfile(),
      vec_header = "# Header"
    ),
    regexp = "dir_functions"
  )

  dir_empty <- base::tempfile()
  base::dir.create(dir_empty)

  testthat::expect_error(
    build_participant_script_text(
      dir_functions = dir_empty,
      vec_header = "# Header"
    ),
    regexp = "\\.R"
  )

  testthat::expect_error(
    build_participant_script_text(
      dir_functions = dir_empty,
      vec_header = 1
    ),
    regexp = "vec_header"
  )
})

testthat::test_that("build_participant_script_text() orders and joins", {
  dir_fixture <- base::tempfile()
  base::dir.create(base::file.path(dir_fixture, "sub"), recursive = TRUE)

  base::writeLines(
    c("b_fun <- function() {", "  2", "}", "", ""),
    base::file.path(dir_fixture, "b_fun.R")
  )
  base::writeLines(
    c("# Note", "a_fun <- function() {", "  1", "}"),
    base::file.path(dir_fixture, "a_fun.R")
  )
  base::writeLines(
    "ignored <- function() NULL",
    base::file.path(dir_fixture, "sub", "ignored.R")
  )
  base::writeLines(
    "not R code",
    base::file.path(dir_fixture, "notes.txt")
  )

  res <-
    build_participant_script_text(
      dir_functions = dir_fixture,
      vec_header = c("# Header", "# Line 2")
    )

  testthat::expect_identical(
    res,
    c(
      "# Header", "# Line 2", "",
      "# Note", "a_fun <- function() {", "  1", "}", "",
      "b_fun <- function() {", "  2", "}"
    )
  )
})

testthat::test_that("build_participant_script_text() output can be parsed", {
  dir_fixture <- base::tempfile()
  base::dir.create(dir_fixture)

  base::writeLines(
    c("a_fun <- function() {", "  1", "}"),
    base::file.path(dir_fixture, "a_fun.R")
  )

  res <-
    build_participant_script_text(
      dir_functions = dir_fixture,
      vec_header = "# Header"
    )

  testthat::expect_length(base::parse(text = res), 1L)
})
