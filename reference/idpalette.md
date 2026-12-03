# ID Palette

Create colour palettes based on IDEM, IDDU, ACEFA, and The Kids Research
Institute Australia colours

## Usage

``` r
idpalette(p, n = NULL, rev = FALSE, subset = NULL)
```

## Arguments

- p:

  `character`. Which palette? See
  [`?idpal`](https://idem-lab.github.io/idpalette/reference/idpal.md)
  for details.

- n:

  `numeric`. How many colours?

- rev:

  `logical` Reverse the colour order?

- subset:

  `numeric`. Optional positions of colours in the full palette to ramp
  through, in the order given, e.g. `subset = c(3, 5)` ramps from the
  third colour to the fifth. Defaults to `NULL`, the whole palette.

## Value

`idpalette` class object of hex colours length `n`. The `idpalette`
class has a print method that will print the hex codes and plot the
colours in the object, but it is underneath that a `character` string of
length `n` and can be otherwise treated as such.

With `subset`, the `n` colours are always resampled evenly from the
first chosen colour to the last, and `n` defaults to the number of
colours chosen.

For most palettes, `n` up to the palette's length takes its first `n`
colours, and more are interpolated. The sequential Iris palettes are
always resampled evenly from first to last stop, so any `n` spans the
whole ramp.

## Examples

``` r

idpalette(
  "idem",
  n = 20,
  rev = TRUE
)
#> <idpalette: idem>
#>  [1] "#E6E7E8" "#D3E0E0" "#C1DAD8" "#AFD4D1" "#95CAC6" "#7BC1BB" "#60B7AF"
#>  [8] "#45B1A9" "#29ADA4" "#0DA9A0" "#03A19C" "#0A9798" "#128D95" "#178090"
#> [15] "#196E88" "#1B5C7F" "#1D4A77" "#203D70" "#232F68" "#262261"


# 20 colours from the purple to the grey of the IDDU palette
idpalette(
  "iddu",
  n = 20,
  subset = c(3, 5)
)
#> <idpalette: iddu[3, 5]>
#>  [1] "#662D91" "#6B3594" "#713E97" "#76479B" "#7C4F9E" "#8158A2" "#8761A5"
#>  [8] "#8D69A9" "#9272AC" "#987BB0" "#9D83B3" "#A38CB7" "#A895BA" "#AE9DBE"
#> [15] "#B4A6C1" "#B9AFC5" "#BFB7C8" "#C4C0CC" "#CAC9CF" "#D0D2D3"


kids_div <- idpalette(
   "thekids_diverging"
)

kids_div
#> <idpalette: thekids_diverging>
#> [1] "#FFFFFF" "#F1B434" "#F56B00" "#00A39C" "#4A99DE" "#565F5F"


str(kids_div)
#>  'idpalette' chr [1:6] "#FFFFFF" "#F1B434" "#F56B00" "#00A39C" "#4A99DE" ...
#>  - attr(*, "name")= chr "thekids_diverging"

is.character(kids_div)
#> [1] TRUE
```
