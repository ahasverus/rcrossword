plot_crossword <- function(
  x,
  solution = FALSE,
  grid_id
) {
  g1 <- ggplot2::ggplot(attr(x, "positions")) +

    ggplot2::geom_tile(
      ggplot2::aes(x = .data$j, y = .data$i, group = .data$word),
      color = "black",
      fill = "white",
      alpha = 1
    ) +

    ggplot2::geom_text(
      ggplot2::aes(x = .data$j, y = .data$i, label = .data$n),
      size = 2.75,
      fontface = "bold",
      nudge_y = .36,
      nudge_x = -.46,
      hjust = 0,
      color = "black",
      data = attr(x, "clues")
    ) +

    ggplot2::theme_void() +
    ggplot2::theme(
      aspect.ratio = ncol(x) / nrow(x),
      panel.background = ggplot2::element_rect(fill = "#666666")
    ) +
    ggplot2::scale_x_continuous(
      expand = ggplot2::expansion(mult = 0.02)
    ) +
    ggplot2::scale_y_reverse(
      expand = ggplot2::expansion(mult = 0.02)
    )

  if (!solution) {
    g1 <- g1 +
      ggplot2::geom_text(
        ggplot2::aes(x = .data$j, y = .data$i, label = .data$letters),
        size = 8,
        color = "black",
        data = dplyr::filter(attr(x, "positions"), .data$letters == "-")
      )
  }

  if (solution) {
    g1 <- g1 +
      ggplot2::geom_text(
        ggplot2::aes(x = .data$j, y = .data$i, label = .data$letters),
        size = 8,
        color = "black"
      )
  }

  suffix <- ifelse(solution, "full", "empty")

  ggplot2::ggsave(
    file.path(
      "outputs",
      paste0("grid_", grid_id),
      paste0("grid_", grid_id, "-", suffix, ".png")
    ),
    plot = g1,
    units = "cm",
    height = 12,
    width = 12,
    dpi = 600,
    scale = 5
  )

  invisible(g1)
}
