# IDDU palette

An alias for `idpalette(p = "iddu", n, rev, subset)`

## Usage

``` r
iddu(n = NULL, rev = FALSE, subset = NULL)
```

## Arguments

- n:

  `numeric`. How many colours?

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
iddu(5)
#> <idpalette: iddu>
#> [1] "#262261" "#27aae1" "#662d91" "#ee3a89" "#d0d2d3"
```
