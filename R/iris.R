#' @title Iris palettes
#' @description
#' The Iris series: three sequential ramps that share a light "paper" and a
#' near-black "ink" and differ in hue through the middle. Aliases for
#' `idpalette(p = "iris_violet", n, rev, subset)`,
#' `idpalette(p = "iris_periwinkle", n, rev, subset)` and
#' `idpalette(p = "iris_mulberry", n, rev, subset)`. See `?idpal` for details.
#'
#' @param n `numeric`. How many colours? Any `n` is resampled evenly from the
#'   paper to the ink; the default gives all 25 stops.
#' @param rev `logical` Reverse the colour order?
#' @param subset `numeric`. Optional positions of colours in the full palette
#'   to ramp through, in the order given. See [idpalette()].
#'
#' @return `idpalette` class object of hex colours length `n`.
#' The `idpalette` class has a print method that will print the hex codes and
#' plot the colours in the object, but it is underneath that a `character` string of length `n` and can
#' be otherwise treated as such.
#'
#' @name iris_palettes
#'
#' @examples
#' iris_violet(5)
#' iris_periwinkle(5)
#' iris_mulberry(5)
#'
#' library(ggplot2)
#'
#' ggplot(
#'   faithfuld,
#'   aes(waiting, eruptions)
#' ) +
#'   geom_raster(
#'     aes(fill = density)
#'   ) +
#'   scale_id_continuous(
#'     cols = iris_violet()
#'   )
NULL

#' @rdname iris_palettes
#' @export
iris_violet <- function(
    n = NULL,
    rev = FALSE,
    subset = NULL
){
  idpalette(
    p = "iris_violet",
    n = n,
    rev = rev,
    subset = subset
  )
}

#' @rdname iris_palettes
#' @export
iris_periwinkle <- function(
    n = NULL,
    rev = FALSE,
    subset = NULL
){
  idpalette(
    p = "iris_periwinkle",
    n = n,
    rev = rev,
    subset = subset
  )
}

#' @rdname iris_palettes
#' @export
iris_mulberry <- function(
    n = NULL,
    rev = FALSE,
    subset = NULL
){
  idpalette(
    p = "iris_mulberry",
    n = n,
    rev = rev,
    subset = subset
  )
}
