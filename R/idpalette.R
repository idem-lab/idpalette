#' @title ID Palette
#' @description
#' Create colour palettes based on IDEM, IDDU, ACEFA, and The Kids Research
#' Institute Australia colours
#'
#' @param p `character`. Which palette? See `?idpal` for details.
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
#'
#' @return `idpalette` class object of hex colours length `n`.
#' The `idpalette` class has a print method that will print the hex codes and
#' plot the colours in the object, but it is underneath that a `character` string of length `n` and can
#' be otherwise treated as such.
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
    rev = FALSE
){

  # expand a partial name (e.g. "iris_v") to the full palette name, so the
  # checks below and the name attribute use it
  p <- match.arg(p, eval(formals(idpal)$p))

  pal <- idpal(p)

  if (is.null(n)) {
    n <- length(pal)
  }

  if (p %in% id_sequential) {
    # a sequential ramp is resampled from end to end, so a few colours still
    # span light to dark rather than taking the first few stops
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
    name = p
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
#' An alias for `idpalette(p = "idem", n, rev)`
#'
#' @param n `numeric`. How many colours?
#'
#' @return `character` of length `n`
#' @param rev `logical` Reverse the colour order?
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
    rev = FALSE
){
  idpalette(
    p = "idem",
    n = n,
    rev = rev
  )
}

#' @title IDDU palette
#' @description
#' An alias for `idpalette(p = "iddu", n, rev)`
#'
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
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
    rev = FALSE
  ){
  idpalette(
    p = "iddu",
    n = n,
    rev = rev
  )
}

#' @title ACEFA palette
#' @description
#' An alias for `idpalette(p = "acefa", n, rev)`
#'
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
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
    rev = FALSE
){
  idpalette(
    p = "acefa",
    n = n,
    rev = rev
  )
}

#' @title The Kids palette
#' @description
#' An alias for `idpalette(p = "thekids", n, rev)`
#'
#' @param n `numeric`. How many colours?
#' @param rev `logical` Reverse the colour order?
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
    rev = FALSE
){
  idpalette(
    p = "thekids",
    n = n,
    rev = rev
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
