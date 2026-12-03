# ACEFA palette

An alias for `idpalette(p = "acefa", n, rev)`

## Usage

``` r
acefa(n = NULL, rev = FALSE)
```

## Arguments

- n:

  `numeric`. How many colours?

- rev:

  `logical` Reverse the colour order?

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
