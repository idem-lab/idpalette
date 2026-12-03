
<!-- README.md is generated from README.Rmd. Please edit that file -->

# idpalette

Palettes based on the colour schemes for
[IDEM](https://www.thekids.org.au/our-research/infectious-diseases/infectious-disease-ecology-and-modelling/),
[IDDU](https://mspgh.unimelb.edu.au/research-groups/centre-for-epidemiology-and-biostatistics-research/infectious-disease-dynamics),
[ACEFA](https://acefa-hubs.github.io), and [The Kids Research Institute
Australia](https://www.thekids.org.au/)

<!-- badges: start -->

[![R-CMD-check](https://github.com/idem-lab/idpalette/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/idem-lab/idpalette/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/idem-lab/idpalette/graph/badge.svg)](https://app.codecov.io/gh/idem-lab/idpalette)
<!-- badges: end -->

## `idpalette` does two things

- provides functions for colour palettes based on IDEM, IDDU, ACEFA, and
  The Kids, and
- provides a `scale` function that allows the use of these or any colour
  palette with `ggplot2` continuous scales.

### Palettes

For a palette of `n` colours, call: `idem(n)`, `iddu(n)`, `acefa(n)`,
`thekids(n)`, or one of the sequential Iris ramps: `iris_violet(n)`,
`iris_periwinkle(n)`, or `iris_mulberry(n)`.

A wider range of slightly differing palettes is available via
`idpalette`, see `?idpal` for details.

### `ggplot2` scale

Historically, `ggplot2` did not like it when you specified an arbitrary
vector of colours to a continuous scale, so we made
`scale_id_continuous`. It allows you to pass any vector of colours,
either as an `idpalette` palette, another palette, or a character vector
of whatever god-awful unicorn vomitus suits your whimsy of the moment.

With `ggplot2` \>= 4.0.0 you can now pass a palette straight to the
`palette` argument, e.g. `scale_colour_continuous(palette = iddu())`.
But `scale_id_continuous` is still handy: it works with older versions
of `ggplot2`, and it makes `NA` values transparent by default (rather
than `ggplot2`’s grey), which is usually what you want for maps (see
[Transparent `NA`s](#transparent-nas) below).

## Installation

You can install the development version of `idpalette` from
[GitHub](https://github.com/) with:

``` r
# install.packages("devtools")
devtools::install_github("idem-lab/idpalette")
```

#### Python friend

Python version of `idpalette` by Rob Moss:
<https://github.com/robmoss/idpalette>

## Palettes

### IDEM

``` r
library(idpalette)
idem()  # alias for idpalette("idem")
#> <idpalette: idem>
#> [1] "#262261" "#1d4d79" "#178793" "#00a79e" "#58b4ac" "#acd3d0" "#e6e7e8"
```

<img src="man/figures/README-unnamed-chunk-2-1.png" alt="" width="100%" />

``` r
idpalette("idem_official")
#> <idpalette: idem_official>
#> [1] "#262261" "#1d4d79" "#178793" "#00a79e"
```

<img src="man/figures/README-unnamed-chunk-3-1.png" alt="" width="100%" />

### IDDU

``` r
iddu()  # alias for idpalette("iddu")
#> <idpalette: iddu>
#> [1] "#262261" "#27aae1" "#662d91" "#ee3a89" "#d0d2d3"
```

<img src="man/figures/README-unnamed-chunk-4-1.png" alt="" width="100%" />

``` r
idpalette("iddu_official")
#> <idpalette: iddu_official>
#> [1] "#262261" "#27aae1" "#662d91" "#ee3a89"
```

<img src="man/figures/README-unnamed-chunk-5-1.png" alt="" width="100%" />

### ACEFA

``` r
acefa() # alias for idpalette("acefa")
#> <idpalette: acefa>
#> [1] "#262261" "#247aa7" "#84b5cc" "#ddebf0" "#eb008b"
```

<img src="man/figures/README-unnamed-chunk-6-1.png" alt="" width="100%" />

``` r
idpalette("acefa_official")
#> <idpalette: acefa_official>
#> [1] "#262261" "#247aa7" "#84b5cc" "#ddebf0"
```

<img src="man/figures/README-unnamed-chunk-7-1.png" alt="" width="100%" />

### The Kids

``` r
thekids() # alias for idpalette("thekids")
#> <idpalette: thekids>
#> [1] "#F1B434" "#F56B00" "#00A39C" "#00807A" "#4A99DE" "#1F3B73" "#565F5F"
```

<img src="man/figures/README-unnamed-chunk-8-1.png" alt="" width="100%" />

``` r
idpalette("thekids_official")
#> <idpalette: thekids_official>
#> [1] "#FFFFFF" "#F1B434" "#F56B00" "#00A39C" "#00807A" "#4A99DE" "#1F3B73"
#> [8] "#565F5F" "#111921"
```

<img src="man/figures/README-unnamed-chunk-9-1.png" alt="" width="100%" />

``` r
idpalette("thekids_diverging")
#> <idpalette: thekids_diverging>
#> [1] "#FFFFFF" "#F1B434" "#F56B00" "#00A39C" "#4A99DE" "#565F5F"
```

<img src="man/figures/README-unnamed-chunk-10-1.png" alt="" width="100%" />

### Iris

Three sequential ramps for maps of one quantity each, from a shared
light “paper” to a shared near-black “ink”. They follow the same route
of lightness and differ in hue through the middle, so they read as one
series. Draw zero in the paper (the first stop), not a separate grey.
See `?idpal` for details.

``` r
iris_violet()  # alias for idpalette("iris_violet")
#> <idpalette: iris_violet>
#>  [1] "#F5E2C4" "#FCD0BA" "#FDBFBE" "#F6B0C2" "#EDA4C5" "#E398C6" "#D88DC9"
#>  [8] "#CD81CA" "#C276C9" "#B56DC7" "#A766C0" "#9860B7" "#8B59AE" "#7E52A7"
#> [15] "#724A9F" "#674397" "#5B3B90" "#513487" "#462D7C" "#3C2770" "#322263"
#> [22] "#291C56" "#211848" "#19133A" "#120E2D"
```

<img src="man/figures/README-unnamed-chunk-11-1.png" alt="" width="100%" />

``` r
iris_periwinkle()  # alias for idpalette("iris_periwinkle")
#> <idpalette: iris_periwinkle>
#>  [1] "#F5E2C4" "#FFCDC6" "#F3BFDD" "#E1B5E8" "#D2ACEA" "#C4A2EA" "#B399EC"
#>  [8] "#A390EC" "#9387EA" "#837FE5" "#7478DB" "#6671CE" "#5A6BC2" "#4C63B7"
#> [15] "#3E5CAE" "#2F54A3" "#234C9A" "#1C438F" "#1B3A83" "#1B3275" "#1B2968"
#> [22] "#1A2259" "#191A4A" "#16143B" "#120E2D"
```

<img src="man/figures/README-unnamed-chunk-12-1.png" alt="" width="100%" />

``` r
iris_mulberry()  # alias for idpalette("iris_mulberry")
#> <idpalette: iris_mulberry>
#>  [1] "#F5E2C4" "#F6D4B2" "#F7C5A5" "#F7B59E" "#F5A59C" "#F0979C" "#EA899C"
#>  [8] "#E37B9A" "#DB6E98" "#D16396" "#C45B92" "#B5558D" "#A74E88" "#9B4682"
#> [15] "#903E7C" "#853676" "#792E71" "#6C276D" "#5E2268" "#4F1F61" "#411B5A"
#> [22] "#341850" "#281545" "#1C1239" "#120E2D"
```

<img src="man/figures/README-unnamed-chunk-13-1.png" alt="" width="100%" />

Any number of colours spans the whole ramp:

``` r
iris_violet(5)
#> <idpalette: iris_violet>
#> [1] "#F5E2C4" "#D88DC9" "#8B59AE" "#462D7C" "#120E2D"
```

<img src="man/figures/README-unnamed-chunk-14-1.png" alt="" width="100%" />

## Your colours your way

As many or as few colours as you want, forwards or backwards.

``` r
idpalette("iddu", 20)
#> <idpalette: iddu>
#>  [1] "#262261" "#263E7B" "#265B96" "#2677B1" "#2694CC" "#2AA3DC" "#3789CB"
#>  [8] "#446EBB" "#5254AA" "#5F3A99" "#742E90" "#90318E" "#AD338C" "#CA368B"
#> [15] "#E63989" "#E95294" "#E271A4" "#DC91B3" "#D6B1C3" "#D0D2D3"
```

<img src="man/figures/README-unnamed-chunk-15-1.png" alt="" width="100%" />

``` r
idpalette("acefa", 2)
#> <idpalette: acefa>
#> [1] "#262261" "#247aa7"
```

<img src="man/figures/README-unnamed-chunk-16-1.png" alt="" width="100%" />

``` r
idem(10, rev = TRUE)
#> <idpalette: idem>
#>  [1] "#E6E7E8" "#BFD9D8" "#90C8C3" "#58B4AC" "#1DABA2" "#079C9A" "#178793"
#>  [8] "#1B6081" "#203E71" "#262261"
```

<img src="man/figures/README-unnamed-chunk-17-1.png" alt="" width="100%" />

Or ramp through just the colours you pick, e.g. from the IDDU purple to
the grey:

``` r
iddu(20, subset = c(3, 5))
#> <idpalette: iddu[3, 5]>
#>  [1] "#662D91" "#6B3594" "#713E97" "#76479B" "#7C4F9E" "#8158A2" "#8761A5"
#>  [8] "#8D69A9" "#9272AC" "#987BB0" "#9D83B3" "#A38CB7" "#A895BA" "#AE9DBE"
#> [15] "#B4A6C1" "#B9AFC5" "#BFB7C8" "#C4C0CC" "#CAC9CF" "#D0D2D3"
```

<img src="man/figures/README-unnamed-chunk-18-1.png" alt="" width="100%" />

## Deal with `ggplot2`’s objections.

Before version 4.0.0, `ggplot2` wouldn’t play nicely being fed a vector
of colours to be used in continuous scales. Since 4.0.0 it will take one
via the `palette` argument, but older versions still object.

`scale_id_continuous` allows `idpalette` or any arbitrary vector of
colours to be converted into a continuous palette, whatever your version
of `ggplot2`, and makes `NA`s transparent by default:

``` r
library(ggplot2)

ggplot(mtcars) +
 geom_point(
   aes(
     x = disp,
     y = hp,
     colour = qsec
   ),
   size = 5
 ) +
 # with ggplot2 >= 4.0.0 you can also use:
 # scale_colour_continuous(
 #   palette = iddu()
 # )
 # but `scale_id_continuous` works with any version:
 scale_id_continuous(
   cols = iddu(),
   aesthetics = "colour"
 )
```

<img src="man/figures/README-unnamed-chunk-19-1.png" alt="" width="100%" />

With your own wonderful colour scheme:

``` r
my_wonderful_colour_scheme <- c("brown4", "magenta", "grey80", "salmon", "gold")

ggplot(mtcars) +
 geom_point(
   aes(
     x = disp,
     y = hp,
     colour = qsec
   ),
   size = 5
 ) +
 scale_id_continuous(
   cols = my_wonderful_colour_scheme,
   aesthetics = "colour"
 )
```

<img src="man/figures/README-unnamed-chunk-20-1.png" alt="" width="100%" />

## Have a go ya mug

``` r
library(ggplot2)

ggplot(
  faithfuld,
   aes(waiting, eruptions)
) +
 geom_raster(
   aes(fill = density)
 ) +
  scale_fill_gradientn(
    colours = idpalette("iddu", 100)
  )
```

<img src="man/figures/README-unnamed-chunk-21-1.png" alt="" width="100%" />

``` r
ggplot(mpg) +
  geom_bar(
    aes(
      x = trans,
      fill = class
    )
  ) +
  scale_fill_manual(values = idem()) +
  theme_bw()
```

<img src="man/figures/README-unnamed-chunk-22-1.png" alt="" width="100%" />

With `terra`:

``` r
library(terra)
#> terra 1.9.46

# make a smooth random surface
set.seed(20240802)
r <- rast(nrows = 100, ncols = 100, xmin = 0, xmax = 1, ymin = 0, ymax = 1)
values(r) <- rnorm(ncell(r))
r <- focal(r, w = focalMat(r, 0.05, "Gauss"), fun = "sum", na.rm = TRUE)

# add a west-east gradient so one side is weighted differently from the other
r <- scale(r) + 3 * (init(r, "x") - 0.5)

# push values into the tails, away from the middle of the range
r <- app(scale(r), function(z) {
  qbeta(pnorm(z), 0.4, 0.4)
})

par(mfcol = c(1, 2))

plot(
  r,
  col = thekids(100)
)

plot(
  r,
  col = thekids(100, rev = TRUE)
)
```

<img src="man/figures/README-unnamed-chunk-23-1.png" alt="" width="100%" />

## Transparent `NA`s

`ggplot2` paints `NA`s grey by default, which on a map turns the sea, or
anywhere else you have no data, into a big grey slab.
`scale_id_continuous` makes them transparent, so the background (or
whatever layer is underneath) shows through instead.

Make the surface from the `terra` example above into an island, with
`NA`s everywhere off the coast:

``` r
r_df <- as.data.frame(r, xy = TRUE)
names(r_df)[3] <- "value"

# a wobbly coastline: everything outside it is NA
coast <- 0.38 + 0.05 * sin(5 * atan2(r_df$y - 0.5, r_df$x - 0.5))
offshore <- sqrt((r_df$x - 0.5)^2 + (r_df$y - 0.5)^2) > coast
r_df$value[offshore] <- NA

island <- ggplot(r_df) +
  geom_raster(
    aes(x, y, fill = value)
  ) +
  coord_equal() +
  theme_void()
```

With `ggplot2`’s default `NA` colour:

``` r
island +
  scale_fill_continuous(
    palette = iris_violet()
  )
```

<img src="man/figures/README-unnamed-chunk-25-1.png" alt="" width="100%" />

With `scale_id_continuous`:

``` r
island +
  scale_id_continuous(
    cols = iris_violet()
  )
```

<img src="man/figures/README-unnamed-chunk-26-1.png" alt="" width="100%" />
