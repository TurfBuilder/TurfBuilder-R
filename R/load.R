load <- function(endpoint, token) {
  response <- httr2::request(endpoint) |>
    httr2::req_auth_bearer_token(token) |>
    httr2::req_perform()

  return(readr::read_csv(httr2::resp_body_string(response)))
}
