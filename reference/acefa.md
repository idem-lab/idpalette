# ACEFA palette

An alias for `idpalette(p = "acefa", n, rev, subset)`

## Usage

``` r
acefa(n = NULL, rev = FALSE, subset = NULL)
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
acefa(5)
#> <idpalette: acefa>
#> [1] "#262261" "#247aa7" "#84b5cc" "#ddebf0" "#eb008b"
```
