#' @title ID Palette
#' @description
#' Create colour palettes based on IDEM, IDDU, ACEFA, and The Kids Research
#' Institute Australia colours
#'
#' @param p `character`. Which palette? See `?idpal` for details.
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
#' @param subset `numeric`. Optional positions of colours in the full palette
#'   to ramp through, in the order given, e.g. `subset = c(3, 5)` ramps from
#'   the third colour to the fifth. Defaults to `NULL`, the whole palette.
#'
#' @return `idpalette` class object of hex colours length `n`.
#' The `idpalette` class has a print method that will print the hex codes and
#' plot the colours in the object, but it is underneath that a `character` string of length `n` and can
#' be otherwise treated as such.
#'
#' With `subset`, the `n` colours are always resampled evenly from the first
#' chosen colour to the last, and `n` defaults to the number of colours
#' chosen.
#'
#' For most palettes, `n` up to the palette's length takes its first `n`
#' colours, and more are interpolated. The sequential Iris palettes are always
#' resampled evenly from first to last stop, so any `n` spans the whole ramp.
#'
#' @export
#'
#' @examples
#'
#' idpalette(
#'   "idem",
#'   n = 20,
#'   rev = TRUE
#' )
#'
#' # 20 colours from the purple to the grey of the IDDU palette
#' idpalette(
#'   "iddu",
#'   n = 20,
#'   subset = c(3, 5)
#' )
#'
#' kids_div <- idpalette(
#'    "thekids_diverging"
#' )
#'
#' kids_div
#'
#' str(kids_div)
#'
#' is.character(kids_div)
#'
idpalette <- function(
    p,
    n = NULL,
    rev = FALSE,
    subset = NULL
){

  # expand a partial name (e.g. "iris_v") to the full palette name, so the
  # checks below and the name attribute use it
  p <- match.arg(p, eval(formals(idpal)$p))

  pal <- idpal(p)
  name <- p

  if (!is.null(subset)) {
    if (
      !is.numeric(subset) ||
      length(subset) == 0 ||
      anyNA(subset) ||
      any(subset != round(subset)) ||
      any(subset < 1 | subset > length(pal))
    ) {
      stop(
        "`subset` must be whole numbers from 1 to ", length(pal),
        ", the number of colours in \"", p, "\".",
        call. = FALSE
      )
    }

    pal <- pal[subset]
    name <- paste0(p, "[", paste(subset, collapse = ", "), "]")
  }

  if (is.null(n)) {
    n <- length(pal)
  }

  if (p %in% id_sequential || !is.null(subset)) {
    # a sequential ramp, or a chosen subset, is resampled from end to end, so
    # a few colours still span the whole way rather than taking the first few
    idp <- grDevices::colorRampPalette(pal)(n)
  } else if (n <= length(pal)) {
    idp <- pal[seq_len(n)]
  } else {
    idp <- grDevices::colorRampPalette(pal)(n)
  }

  if (rev) {
    idp <- rev(idp)
  }

  structure(
    idp,
    class = c("idpalette", "character"),
    name = name
  )

}

# palettes that are ramps from light to dark: see ?idpal
id_sequential <- c(
  "iris_violet",
  "iris_periwinkle",
  "iris_mulberry"
)


#' @title IDEM palette
#' @description
#' An alias for `idpalette(p = "idem", n, rev, subset)`
#'
#' @param n `numeric`. How many colours?
#'
#' @return `character` of length `n`
#' @param rev `logical` Reverse the colour order?
#' @param subset `numeric`. Optional positions of colours in the full palette
#'   to ramp through, in the order given. See [idpalette()].
#'
#' @return `idpalette` class object of hex colours length `n`.
#' The `idpalette` class has a print method that will print the hex codes and
#' plot the colours in the object, but it is underneath that a `character` string of length `n` and can
#' be otherwise treated as such.
#'
#' @export
#'
#' @examples
#' idem(7)
idem <- function(
    n = NULL,
    rev = FALSE,
    subset = NULL
){
  idpalette(
    p = "idem",
    n = n,
    rev = rev,
    subset = subset
  )
}

#' @title IDDU palette
#' @description
#' An alias for `idpalette(p = "iddu", n, rev, subset)`
#'
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
#' @param subset `numeric`. Optional positions of colours in the full palette
#'   to ramp through, in the order given. See [idpalette()].
#'
#' @return `idpalette` class object of hex colours length `n`.
#' The `idpalette` class has a print method that will print the hex codes and
#' plot the colours in the object, but it is underneath that a `character` string of length `n` and can
#' be otherwise treated as such.
#' @export
#'
#' @examples
#' iddu(5)
iddu <- function(
    n = NULL,
    rev = FALSE,
    subset = NULL
  ){
  idpalette(
    p = "iddu",
    n = n,
    rev = rev,
    subset = subset
  )
}

#' @title ACEFA palette
#' @description
#' An alias for `idpalette(p = "acefa", n, rev, subset)`
#'
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
#' @param subset `numeric`. Optional positions of colours in the full palette
#'   to ramp through, in the order given. See [idpalette()].
#'
#' @return `idpalette` class object of hex colours length `n`.
#' The `idpalette` class has a print method that will print the hex codes and
#' plot the colours in the object, but it is underneath that a `character` string of length `n` and can
#' be otherwise treated as such.
#' @export
#'
#' @examples
#' acefa(5)
acefa <- function(
    n = NULL,
    rev = FALSE,
    subset = NULL
){
  idpalette(
    p = "acefa",
    n = n,
    rev = rev,
    subset = subset
  )
}

#' @title The Kids palette
#' @description
#' An alias for `idpalette(p = "thekids", n, rev, subset)`
#'
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
#' @param subset `numeric`. Optional positions of colours in the full palette
#'   to ramp through, in the order given. See [idpalette()].
#'
#' @return `idpalette` class object of hex colours length `n`.
#' The `idpalette` class has a print method that will print the hex codes and
#' plot the colours in the object, but it is underneath that a `character` string of length `n` and can
#' be otherwise treated as such.
#' @export
#'
#' @examples
#' thekids(8)
thekids <- function(
    n = NULL,
    rev = FALSE,
    subset = NULL
){
  idpalette(
    p = "thekids",
    n = n,
    rev = rev,
    subset = subset
  )
}


#' @export
#' @importFrom graphics rect par image text
#' @importFrom grDevices rgb
print.idpalette <- function(x, ...) {
  cat("<idpalette: ", attr(x, "name"), ">\n", sep = "")
  print(as.character(x), ...)

  n <- length(x)
  if (n == 0) {
    return(invisible(x))
  }

  old <- par(mar = c(0.5, 0.5, 0.5, 0.5))
  on.exit(par(old))

  image(1:n, 1, as.matrix(1:n), col = x,
        ylab = "", xaxt = "n", yaxt = "n", bty = "n")

  invisible(x)
}
