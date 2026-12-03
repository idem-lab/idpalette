#' @title scale ID continuous
#' @description Convenience wrapper to `ggplot2::continuous_scale` to allow use of
#' `idpalette` or any arbitrary set of colours to be used as a `ggplot2` fill
#' or colour scale
#'
#' @param cols `character`. A vector of colours
#' @param aesthetics Scale aesthetic.
#' @param na.value Garn - whaddaya want in the `NA`s?
#' @param guide A function used to create a guide or its name. See [`ggplot2::guides()`] for more information
#' @param ... Arguments passed on to `ggplot2::continuous_scale`
#'
#' @return A `ggproto` object of class `Scale` and `ScaleContinuous`
#' @export
#'
#' @examples
#'
#' library(ggplot2)
#'
#' ggplot(mtcars) +
#'   geom_point(
#'     aes(
#'       x = disp,
#'       y = hp,
#'       colour = qsec
#'     ),
#'     size = 5
#'   ) +
#'   scale_id_continuous(
#'     cols = iddu(),
#'     aesthetics = "colour"
#'   )
#'
scale_id_continuous <- function(
  cols,
  aesthetics = c("fill", "colour"),
  na.value = "transparent",
  guide = "colourbar",
  ...
){

  if ("color" %in% aesthetics) {
    stop(
      "`aesthetics = \"color\"` is not an option. ",
      "Did you mean `aesthetics = \"colour\"`?",
      call. = FALSE
    )
  }

  aesthetics <- match.arg(aesthetics)

  ggplot2::continuous_scale(
    aesthetics = aesthetics,
    palette = scales::pal_gradient_n(
      colours = cols,
      values = NULL,
      space = "Lab"
    ),
    na.value = na.value,
    guide = guide,
    ...
  )

}
