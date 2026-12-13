save_grid <- function(x, grid_id) {
  saveRDS(
    x,
    file.path(
      "outputs",
      paste0("grid_", grid_id),
      paste0("crosswords_", grid_id, ".rds")
    )
  )
}
