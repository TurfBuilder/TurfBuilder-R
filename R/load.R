load <- function(endpoint, token, refresh = FALSE, max_age = 168) {
  if (missing(token) || is.null(token) || is.na(token) || !nzchar(token)) {
    stop("Please provide a token", call. = FALSE)
  }

  # Tokens are OpenSSL base64 strings: letters, digits, + and /, with up to
  # two = of padding at the end.
  if (!grepl("^[A-Za-z0-9+/]+={0,2}$", token)) {
    stop("Your token is invalid", call. = FALSE)
  }

  # Downloads are kept on disk so the same file is not requested again every
  # time. The file name comes from the endpoint only, never the token.
  cache_file <- cache_path(endpoint)

  age <- cache_age_seconds(cache_file)

  if (!refresh && !is.na(age) && age <= max_age * 3600) {
    message(
      "Using the copy downloaded ", format_age(age), " ago. ",
      "Use refresh = TRUE to download it again."
    )
    return(readr::read_csv(cache_file))
  }

  response <- tryCatch(
    httr2::request(endpoint) |>
      httr2::req_auth_bearer_token(token) |>
      httr2::req_error(is_error = function(resp) FALSE) |>
      httr2::req_perform(),
    error = function(e) {
      stop(
        "Failed to connect to the data provider. Either because your internet ",
        "is not working, the data provider is down, or your endpoint is incorrect.",
        call. = FALSE
      )
    }
  )

  status <- httr2::resp_status(response)

  if (status == 401 || status == 403) {
    body <- tryCatch(httr2::resp_body_string(response), error = function(e) "")
    if (grepl("expired", body, ignore.case = TRUE)) {
      stop("Your token is expired.", call. = FALSE)
    }
    stop("Your token is invalid", call. = FALSE)
  }

  if (status == 404) {
    stop("Data not found", call. = FALSE)
  }

  httr2::resp_check_status(response)

  # Only a successful response is saved. It is written to a temporary file
  # first so a half-finished download is never mistaken for a good one.
  dir.create(dirname(cache_file), recursive = TRUE, showWarnings = FALSE)
  partial <- tempfile(tmpdir = dirname(cache_file))
  writeBin(httr2::resp_body_raw(response), partial)
  file.rename(partial, cache_file)

  return(readr::read_csv(cache_file))
}

cache_path <- function(endpoint) {
  key_file <- tempfile()
  on.exit(unlink(key_file))
  writeLines(endpoint, key_file)
  key <- unname(tools::md5sum(key_file))

  file.path(cache_dir(), paste0(key, ".csv"))
}

cache_dir <- function() {
  tools::R_user_dir("TurfBuilder", which = "cache")
}

# How old the saved file is in seconds, or NA when there is no saved file.
cache_age_seconds <- function(path) {
  if (!file.exists(path)) {
    return(NA_real_)
  }

  as.numeric(difftime(Sys.time(), file.mtime(path), units = "secs"))
}

format_age <- function(seconds) {
  seconds <- floor(max(seconds, 0))

  days <- seconds %/% 86400
  hours <- (seconds %% 86400) %/% 3600
  minutes <- (seconds %% 3600) %/% 60
  secs <- seconds %% 60

  sprintf(
    "%d %s, %d %s, %d %s, %d %s",
    days, if (days == 1) "day" else "days",
    hours, if (hours == 1) "hour" else "hours",
    minutes, if (minutes == 1) "minute" else "minutes",
    secs, if (secs == 1) "second" else "seconds"
  )
}
