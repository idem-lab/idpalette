# Iris palettes

The Iris series: three sequential ramps that share a light "paper" and a
near-black "ink" and differ in hue through the middle. Aliases for
`idpalette(p = "iris_violet", n, rev, subset)`,
`idpalette(p = "iris_periwinkle", n, rev, subset)` and
`idpalette(p = "iris_mulberry", n, rev, subset)`. See
[`?idpal`](https://idem-lab.github.io/idpalette/reference/idpal.md) for
details.

## Usage

``` r
iris_violet(n = NULL, rev = FALSE, subset = NULL)

iris_periwinkle(n = NULL, rev = FALSE, subset = NULL)

iris_mulberry(n = NULL, rev = FALSE, subset = NULL)
```

## Arguments

- n:

  `numeric`. How many colours? Any `n` is resampled evenly from the
  paper to the ink; the default gives all 25 stops.

- rev:

  `logical` Reverse the colour order?

- subset:

  `numeric`. Optional positions of colours in the full palette to ramp
  through, in the order given. See
  [`idpalette()`](https://idem-lab.github.io/idpalette/reference/idpalette.md).

## Value

`idpalette` class object of hex colours length `n`. The `idpalette`
class has a print method that will print the hex codes and plot the
colours in the object, but it is underneath that a `character` string of
length `n` and can be otherwise treated as such.

## Examples

``` r
iris_violet(5)
#> <idpalette: iris_violet>
#> [1] "#F5E2C4" "#D88DC9" "#8B59AE" "#462D7C" "#120E2D"

iris_periwinkle(5)
#> <idpalette: iris_periwinkle>
#> [1] "#F5E2C4" "#B399EC" "#5A6BC2" "#1B3A83" "#120E2D"

iris_mulberry(5)
#> <idpalette: iris_mulberry>
#> [1] "#F5E2C4" "#EA899C" "#A74E88" "#5E2268" "#120E2D"


library(ggplot2)

ggplot(
  faithfuld,
  aes(waiting, eruptions)
) +
  geom_raster(
    aes(fill = density)
  ) +
  scale_id_continuous(
    cols = iris_violet()
  )
```
