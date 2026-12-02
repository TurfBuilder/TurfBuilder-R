load <- function(endpoint, token) {
  if (missing(token) || is.null(token) || is.na(token) || !nzchar(token)) {
    stop("Please provide a token", call. = FALSE)
  }

  # Tokens are OpenSSL base64 strings: letters, digits, + and /, with up to
  # two = of padding at the end.
  if (!grepl("^[A-Za-z0-9+/]+={0,2}$", token)) {
    stop("Your token is invalid", call. = FALSE)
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

  return(readr::read_csv(httr2::resp_body_string(response)))
}
