\name{load}
\alias{load}
\title{Load Data}
\usage{
load(endpoint, token)
}
\arguments{
  \item{endpoint}{A string. The full URL of the TurfBuilder endpoint to
  request, for example \code{"https://example.com/api/data.csv"}.}

  \item{token}{A string. The bearer token used to authorize the request.
  It is sent in the \code{Authorization} header.}
}
\value{
A tibble made from the CSV the endpoint returns. Column types are guessed
by \code{readr::read_csv()}.
}
\description{
Sends a request to the provided TurfBuilder endpoint, authorized with the
token, and reads the CSV in the response into a tibble.

The function stops with a plain message when something is wrong: no token
given, an expired or invalid token, an endpoint that returns nothing
(data not found), or no connection to the data provider. Any other HTTP
error status is reported as a standard HTTP error.
}
\details{
This function has the same name as \code{base::load()}. Call it as
\code{TurfBuilder::load()} and do not attach the package with
\code{library(TurfBuilder)}. Attaching it makes plain \code{load()} run this
function instead of the base one. To call the base version after attaching,
use \code{base::load()}.
}
\examples{
\dontrun{
data <- TurfBuilder::load(
  endpoint = "https://example.com/api/data.csv",
  token = Sys.getenv("TURFBUILDER_TOKEN")
)
}
}
