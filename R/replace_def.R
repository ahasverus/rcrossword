replace_def <- function(x) {
  words <- readxl::read_xlsx("old/data.xlsx") |>
    as.data.frame() |>
    dplyr::mutate(
      dplyr::across(
        c(Word, Clue, Clue_2),
        stringr::str_squish
      ),
      dplyr::across(
        c(Clue, Clue_2),
        ~ paste0(
          stringr::str_to_upper(stringr::str_sub(.x, 1, 1)),
          stringr::str_sub(.x, 2)
        )
      ),
      dplyr::across(
        c(Clue, Clue_2),
        ~ dplyr::if_else(
          is.na(.x) | stringr::str_detect(.x, "[[:punct:]]$"),
          .x,
          paste0(.x, ".")
        )
      )
    )

  words$Clue_2 <- gsub("NANA\\.", NA, words$Clue_2)
  words$Word <- worrrd:::prepare_words(words$Word)
  
  words |>
    dplyr::filter(!is.na(Clue_2)) |>
    dplyr::transmute(
      Word = Word,
      clue = Clue_2
    )
}
