#' @title Load the text of the participant preparation script
#' @description
#' Read every function file in a folder and combine it with a header into
#' the lines of one self-contained R script, which participants download
#' and source. Nothing is written to disk.
#' @param dir_functions
#' Character scalar. Existing folder holding one `.R` file per function.
#' Only files directly in this folder are used, not subfolders.
#' @param vec_header
#' Character vector of header lines placed at the top of the script.
#' @return
#' Character vector of script lines: the header, a blank line, then the
#' lines of each function file, files in C-locale order of their names and
#' separated by one blank line. Each file's own trailing blank lines are
#' dropped so the spacing stays uniform.
load_participant_script_text <- function(
  dir_functions,
  vec_header
) {
  assertthat::assert_that(
    is.character(dir_functions),
    length(dir_functions) == 1L,
    dir.exists(dir_functions),
    msg = "'dir_functions' must be the path of an existing folder."
  )

  assertthat::assert_that(
    is.character(vec_header),
    msg = "'vec_header' must be a character vector."
  )

  vec_files <-
    list.files(
      path = dir_functions,
      pattern = "[.]R$",
      full.names = TRUE,
      recursive = FALSE
    )

  assertthat::assert_that(
    length(vec_files) > 0L,
    msg = "'dir_functions' must contain at least one .R file."
  )

  vec_files_sorted <-
    vec_files[order(basename(vec_files), method = "radix")]

  # Drop trailing blank lines of each file, then put one blank line
  #    between files
  list_file_lines <-
    vec_files_sorted |>
    purrr::map(
      .f = ~ {
        vec_lines <-
          readLines(
            con = .x,
            warn = FALSE
          )

        vec_non_blank <-
          which(nzchar(stringr::str_trim(string = vec_lines)))

        vec_lines[seq_len(max(c(0L, vec_non_blank)))]
      }
    )

  vec_body <-
    list_file_lines |>
    purrr::imap(
      .f = ~ if (
        .y < length(list_file_lines)
      ) {
        c(.x, "")
      } else {
        .x
      }
    ) |>
    purrr::list_c()

  res <-
    c(vec_header, "", vec_body)

  return(res)
}
