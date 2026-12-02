\name{load}
\alias{load}
\title{Load Data}
\usage{
load(endpoint, token, refresh = FALSE, max_age = 168)
}
\arguments{
  \item{endpoint}{A string. The full URL of the TurfBuilder endpoint to
  request, for example \code{"https://example.com/api/data.csv"}.}

  \item{token}{A string. The bearer token used to authorize the request.
  It is sent in the \code{Authorization} header.}

  \item{refresh}{\code{TRUE} or \code{FALSE}. By default a file that was
  downloaded earlier is reused. Set this to \code{TRUE} to download it again.}

  \item{max_age}{A number of hours. A saved file older than this is
  downloaded again. The default is 168, which is one week.}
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
Downloaded files are saved in the TurfBuilder cache folder, which is
\code{tools::R_user_dir("TurfBuilder", which = "cache")}. The saved file is
named from the endpoint only, so the token is never written to disk. Use
\code{\link{clear_cache}} to delete every saved file. Only a successful download is saved.
While a saved copy is in use, no request is sent, so the token is not
checked.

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
