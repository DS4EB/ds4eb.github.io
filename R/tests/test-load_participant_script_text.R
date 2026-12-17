testthat::test_that("load_participant_script_text() validates inputs", {
  testthat::expect_error(
    load_participant_script_text(
      dir_functions = base::tempfile(),
      vec_header = "# Header"
    ),
    regexp = "dir_functions"
  )

  dir_empty <-
    base::tempfile()

  base::dir.create(path = dir_empty)

  testthat::expect_error(
    load_participant_script_text(
      dir_functions = dir_empty,
      vec_header = "# Header"
    ),
    regexp = "\\.R"
  )

  testthat::expect_error(
    load_participant_script_text(
      dir_functions = dir_empty,
      vec_header = 1
    ),
    regexp = "vec_header"
  )
})

testthat::test_that("load_participant_script_text() orders and joins", {
  dir_fixture <-
    base::tempfile()

  base::dir.create(
    path = base::file.path(dir_fixture, "sub"),
    recursive = TRUE
  )

  base::writeLines(
    text = base::c("b_fun <- function() {", "  2", "}", "", ""),
    con = base::file.path(dir_fixture, "b_fun.R")
  )
  base::writeLines(
    text = base::c("# Note", "a_fun <- function() {", "  1", "}"),
    con = base::file.path(dir_fixture, "a_fun.R")
  )
  base::writeLines(
    text = "ignored <- function() NULL",
    con = base::file.path(dir_fixture, "sub", "ignored.R")
  )
  base::writeLines(
    text = "not R code",
    con = base::file.path(dir_fixture, "notes.txt")
  )

  res <-
    load_participant_script_text(
      dir_functions = dir_fixture,
      vec_header = base::c("# Header", "# Line 2")
    )

  testthat::expect_identical(
    res,
    base::c(
      "# Header", "# Line 2", "",
      "# Note", "a_fun <- function() {", "  1", "}", "",
      "b_fun <- function() {", "  2", "}"
    )
  )
})

testthat::test_that("load_participant_script_text() output can be parsed", {
  dir_fixture <-
    base::tempfile()

  base::dir.create(path = dir_fixture)

  base::writeLines(
    text = base::c("a_fun <- function() {", "  1", "}"),
    con = base::file.path(dir_fixture, "a_fun.R")
  )

  res <-
    load_participant_script_text(
      dir_functions = dir_fixture,
      vec_header = "# Header"
    )

  testthat::expect_length(base::parse(text = res), 1L)
})
