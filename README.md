# TurfBuilder

The official R package for working with TurfBuilder data.

## Install

```r
# install.packages("remotes")
remotes::install_github("TurfBuilder/TurfBuilder-R")
```

The package needs [httr2](https://httr2.r-lib.org/) and [readr](https://readr.tidyverse.org/). Please install them before using this library.

## Use

```r
data <- TurfBuilder::load(
  endpoint = "https://r.turfbuilder.org/381YIjrMyo6-MhB6MHx0c",
  token = Sys.getenv("TURFBUILDER_TOKEN")
)
```

Ideally, you should keep the token in an environment variable, not in your script if you intend on sharing your code with anyone outside of the scope of who may access your accounts data. 

TurfBuilder tokens have short lifespans so you'll need to refresh that token as needed.

`load()` has the same name as `base::load()`, so the package does not export it. Always call it with the `TurfBuilder::` prefix. Running `library(TurfBuilder)` does not change what plain `load()` does.

Full details are in the help page: `help("load", package = "TurfBuilder")`.

## License

GNU GPL-3.0. See [LICENSE](LICENSE).
