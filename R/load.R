library(httr2)
library(readr)

load <- function(endpoint, token) {
  response <- request(endpoint) |>
    req_auth_bearer_token(token) |>
    req_perform()

  return(read_csv(resp_body_string(response)))
}
