read_wordlist <- function(file) {
  readxl::read_xlsx(file) |>
    as.data.frame() |>
    dplyr::mutate(
      dplyr::across(
        c(Word, Clue),
        stringr::str_squish
      ),
      Clue = paste0(
        stringr::str_to_upper(stringr::str_sub(Clue, 1, 1)),
        stringr::str_sub(Clue, 2)
      ),
      Clue = dplyr::if_else(
        stringr::str_detect(Clue, "[[:punct:]]$"),
        Clue,
        paste0(Clue, ".")
      )
    )
}
