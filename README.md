# TurfBuilder

The official R package for working with TurfBuilder data.

It currently has one function, `load()`. It requests a TurfBuilder endpoint with your token and returns the CSV it sends back as a tibble.

## Install

```r
# install.packages("remotes")
remotes::install_github("TurfBuilder/TurfBuilder-R")
```

The package needs [httr2](https://httr2.r-lib.org/) and [readr](https://readr.tidyverse.org/). Install them first if they are missing.

## Use

```r
library(TurfBuilder)

data <- load(
  endpoint = "https://example.com/api/data.csv",
  token = Sys.getenv("TURFBUILDER_TOKEN")
)
```

Keep the token in an environment variable, not in your script.

`load()` has the same name as `base::load()`. Once the package is attached, `load()` runs the TurfBuilder one. Call `base::load()` if you need the original.

Full details are in the help page: `?load`.

## License

GNU GPL-3.0. See [LICENSE](LICENSE).
