# The Kids palette

An alias for `idpalette(p = "thekids", n, rev, subset)`

## Usage

``` r
thekids(n = NULL, rev = FALSE, subset = NULL)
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
thekids(8)
#> <idpalette: thekids>
#> [1] "#F1B434" "#F47507" "#46936F" "#008F88" "#1F8AA4" "#3D7EBF" "#264070"
#> [8] "#565F5F"
```
