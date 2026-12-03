#' Colour palettes for IDEM, IDDU, ACEFA, and The Kids
#'
#' @param p `character`. Which palette do you want?
#'
#' @return `character` of hex values
#'
#' @details
#' `"idem"`, `"iddu"`, and `"acefa"` return palettes for all colours in logos.
#' `"..._official"` palettes return only the four-colour palettes per the style-
#' guide from the designer.
#'
#' `"thekids"` returns colours from the brand template, excluding black and
#'  white. `"_official"` includes black and white, while `"_diverging"` includes
#'  white, but excludes dark teal, midnight blue, and black, for use in
#'  diverging colour schemes (duh)
#'
#' `"iris_violet"`, `"iris_periwinkle"`, and `"iris_mulberry"` are the Iris
#' series: three sequential ramps of 25 stops for maps of one quantity, from a
#' shared light "paper" (Papyrus, `"#F5E2C4"`) to a shared near-black "ink"
#' (Midnight, `"#120E2D"`). All three flow the same route of lightness and
#' colourfulness (in OKLCH) and differ only in hue through the middle of the
#' ramp, so they read as one series and are subtly different side by side.
#' Lightness falls steadily along each, so values read in order in greyscale
#' too, where the three look nearly the same. Made for the Vector Atlas maps:
#' violet for probability of occurrence, periwinkle for relative abundance,
#' mulberry for uncertainty. Use the paper (the first stop) for zero, rather
#' than a separate grey.
#'
#' NB: The additional IDEM, IDDU 'non-official' colours are estimated by a colour dropper thing
#' Gerry found on the internet and may or may not be exactly correct.
#'
#'
#' @export
#'
#' @examples
#'
#' idpal("idem")
idpal <- function(
    p = c(
      "idem",
      "idem_official",
      "iddu",
      "iddu_official",
      "acefa",
      "acefa_official",
      "thekids",
      "thekids_official",
      "thekids_diverging",
      "iris_violet",
      "iris_periwinkle",
      "iris_mulberry"
    )
){

  p <- match.arg(p)

  switch(
    p,
    idem =              c("#262261", "#1d4d79", "#178793", "#00a79e", "#58b4ac", "#acd3d0", "#e6e7e8"),
    idem_official =     c("#262261", "#1d4d79", "#178793", "#00a79e"),
    iddu =              c("#262261", "#27aae1", "#662d91", "#ee3a89", "#d0d2d3"),
    iddu_official =     c("#262261", "#27aae1", "#662d91", "#ee3a89"),
    acefa =             c("#262261", "#247aa7", "#84b5cc", "#ddebf0", "#eb008b"),
    acefa_official =    c("#262261", "#247aa7", "#84b5cc", "#ddebf0"),
    thekids =           c("#F1B434", "#F56B00", "#00A39C", "#00807A", "#4A99DE", "#1F3B73", "#565F5F"),
    thekids_official =  c("#FFFFFF", "#F1B434", "#F56B00", "#00A39C", "#00807A", "#4A99DE", "#1F3B73", "#565F5F", "#111921"),
    thekids_diverging = c("#FFFFFF", "#F1B434", "#F56B00", "#00A39C", "#4A99DE", "#565F5F"),
    iris_violet = c(
      "#F5E2C4", "#FCD0BA", "#FDBFBE", "#F6B0C2", "#EDA4C5",
      "#E398C6", "#D88DC9", "#CD81CA", "#C276C9", "#B56DC7",
      "#A766C0", "#9860B7", "#8B59AE", "#7E52A7", "#724A9F",
      "#674397", "#5B3B90", "#513487", "#462D7C", "#3C2770",
      "#322263", "#291C56", "#211848", "#19133A", "#120E2D"
    ),
    iris_periwinkle = c(
      "#F5E2C4", "#FFCDC6", "#F3BFDD", "#E1B5E8", "#D2ACEA",
      "#C4A2EA", "#B399EC", "#A390EC", "#9387EA", "#837FE5",
      "#7478DB", "#6671CE", "#5A6BC2", "#4C63B7", "#3E5CAE",
      "#2F54A3", "#234C9A", "#1C438F", "#1B3A83", "#1B3275",
      "#1B2968", "#1A2259", "#191A4A", "#16143B", "#120E2D"
    ),
    iris_mulberry = c(
      "#F5E2C4", "#F6D4B2", "#F7C5A5", "#F7B59E", "#F5A59C",
      "#F0979C", "#EA899C", "#E37B9A", "#DB6E98", "#D16396",
      "#C45B92", "#B5558D", "#A74E88", "#9B4682", "#903E7C",
      "#853676", "#792E71", "#6C276D", "#5E2268", "#4F1F61",
      "#411B5A", "#341850", "#281545", "#1C1239", "#120E2D"
    )
  )

}
