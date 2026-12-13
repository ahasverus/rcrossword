load_grid <- function(grid_id) {
  readRDS(
    file.path(
      "outputs",
      paste0("grid_", grid_id),
      paste0("crosswords_", grid_id, ".rds")
    )
  )
}
