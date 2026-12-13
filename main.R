##
## GENERATE A CROSSWORD GRID
##

# Install required packages ----
pak::local_install_deps()

# Load project ----
devtools::load_all()

# Grid number ----
grid_id <- "202701"

# Create directory ----
dir.create(
  here::here("outputs", paste0("grid_", grid_id)),
  recursive = TRUE,
  showWarnings = FALSE
)

# Import words and clues -----
words <- read_wordlist(
  here::here(
    "data",
    paste0("wordlist_", grid_id, ".csv")
  )
)

# Generate grid ----
cross_grid <- worrrd::crossword(
  words = words[["Word"]],
  clues = words[["Clue"]],
  r = 40,
  c = 40
)

# Save grid matrix ----
save_grid(x = cross_grid, grid_id = grid_id)

# Generate grid as PNGs ----
plot_crossword(x = cross_grid, solution = FALSE, grid = grid_id)
plot_crossword(x = cross_grid, solution = TRUE, grid = grid_id)

# Generate PDF ----
quarto::quarto_render(
  input = "crossword.qmd",
  output_file = paste0("crossword_", grid_id, ".pdf"),
  execute_params = list(
    grid_id = grid_id,
    title = paste("Crossword Puzzle", grid_id)
  )
)
