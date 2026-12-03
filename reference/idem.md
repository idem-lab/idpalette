# IDEM palette

An alias for `idpalette(p = "idem", n, rev, subset)`

## Usage

``` r
idem(n = NULL, rev = FALSE, subset = NULL)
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

`character` of length `n`

`idpalette` class object of hex colours length `n`. The `idpalette`
class has a print method that will print the hex codes and plot the
colours in the object, but it is underneath that a `character` string of
length `n` and can be otherwise treated as such.

## Examples

``` r
idem(7)
#> <idpalette: idem>
#> [1] "#262261" "#1d4d79" "#178793" "#00a79e" "#58b4ac" "#acd3d0" "#e6e7e8"
```
