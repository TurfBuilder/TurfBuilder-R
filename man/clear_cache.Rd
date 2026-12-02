\name{clear_cache}
\alias{clear_cache}
\title{Clear Saved Downloads}
\usage{
clear_cache()
}
\value{
The number of files deleted, returned invisibly.
}
\description{
Deletes every file that \code{\link{load}} has saved in the TurfBuilder cache
folder, which is \code{tools::R_user_dir("TurfBuilder", which = "cache")}. The
next call to \code{load()} downloads its data again.

Only the files \code{load()} saved are deleted. Nothing else is touched.
}
\examples{
\dontrun{
TurfBuilder::clear_cache()
}
}
