escape_latex <- function(x) {
  replacements <- c(
    "\\" = "\\textbackslash{}",
    "&" = "\\&",
    "%" = "\\%",
    "$" = "\\$",
    "#" = "\\#",
    "_" = "\\_",
    "{" = "\\{",
    "}" = "\\}",
    "~" = "\\textasciitilde{}",
    "^" = "\\textasciicircum{}"
  )

  for (i in seq_along(replacements)) {
    x <- gsub(
      names(replacements)[i],
      replacements[i],
      x,
      fixed = TRUE
    )
  }

  x
}
