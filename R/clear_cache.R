clear_cache <- function() {
  folder <- cache_dir()
  files <- list.files(folder, pattern = "\\.csv$", full.names = TRUE)

  if (length(files) == 0) {
    message("The cache is already empty.")
    return(invisible(0L))
  }

  removed <- sum(file.remove(files))

  message("Deleted ", removed, if (removed == 1) " saved file." else " saved files.")
  return(invisible(removed))
}
