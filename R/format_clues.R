format_clues <- function(data) {
  paste0(
    "\\textbf{",
    data$n,
    ".} ",
    "\\textnormal{",
    escape_latex(data$clue),
    "}",
    collapse = "\\hspace{0.8em}"
  )
}
