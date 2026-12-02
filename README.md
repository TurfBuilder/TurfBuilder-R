> [!TIP]
> If you're looking for the main TurfBuilder repository, please visit https://github.com/joeldesante/TurfBuilder

# TurfBuilder (R Package)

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

> [!NOTE]
> The endpoint `https://r.turfbuilder.org/` only works with the official TurfBuilder hosted service. If you use a self-hosted instance, or an isolated instance set up for your organization, use the URL your administrator gave you instead.

Ideally, you should keep the token in an environment variable, not in your script if you intend on sharing your code with anyone outside of the scope of who may access your accounts data. 

TurfBuilder tokens have short lifespans so you'll need to refresh that token as needed.

Full details are in the help page: `help("load", package = "TurfBuilder")`.

## License

GNU GPL-3.0. See [LICENSE](LICENSE).
