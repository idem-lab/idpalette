test_that(
  "length is correct",
  {
    expect_equal(
      length(idem(20)),
      20
    )
  }
)

test_that(
  "reversing works",
  {
    expect_equal(
      as.character(idem(20, rev = TRUE)),
      rev(idem(20))
    )
  }
)

test_that(
  "aliases work",
  {
    expect_equal(
      idpalette("acefa"),
      acefa()
    )

    expect_equal(
      idpalette("iddu"),
      iddu()
    )

    expect_equal(
      idpalette("idem"),
      idem()
    )

    expect_equal(
      idpalette("thekids"),
      thekids()
    )
  }
)

test_that(
  "iris aliases work",
  {
    expect_equal(
      idpalette("iris_violet"),
      iris_violet()
    )

    expect_equal(
      idpalette("iris_periwinkle"),
      iris_periwinkle()
    )

    expect_equal(
      idpalette("iris_mulberry"),
      iris_mulberry()
    )
  }
)

test_that(
  "iris palettes are the paper and the ink",
  {
    iris_all <- list(
      iris_violet(),
      iris_periwinkle(),
      iris_mulberry()
    )

    for (pal in iris_all) {
      expect_length(
        pal,
        25
      )

      expect_equal(
        toupper(pal[c(1, 25)]),
        c("#F5E2C4", "#120E2D")
      )
    }
  }
)

test_that(
  "iris palettes resample the whole ramp",
  {
    expect_equal(
      toupper(as.character(iris_violet(5))),
      c("#F5E2C4", "#D88DC9", "#8B59AE", "#462D7C", "#120E2D")
    )

    expect_equal(
      toupper(as.character(iris_violet(25))),
      idpal("iris_violet")
    )

    expect_equal(
      as.character(
        iris_mulberry(
          7,
          rev = TRUE
        )
      ),
      rev(iris_mulberry(7))
    )
  }
)

test_that(
  "other palettes still take their first n colours",
  {
    expect_equal(
      as.character(idem(3)),
      idpal("idem")[1:3]
    )
  }
)

test_that(
  "palettes work as ggplot2 palettes",
  {
    skip_if(
      utils::packageVersion("ggplot2") < "4.0.0",
      "ggplot2 palette argument needs ggplot2 >= 4.0.0"
    )

    p_continuous <- ggplot2::ggplot(
      mtcars,
      ggplot2::aes(disp, hp, colour = qsec)
    ) +
      ggplot2::geom_point() +
      ggplot2::scale_colour_continuous(
        palette = iddu()
      )

    expect_no_error(
      ggplot2::ggplot_build(p_continuous)
    )

    p_discrete <- ggplot2::ggplot(
      mtcars,
      ggplot2::aes(disp, hp, colour = factor(cyl))
    ) +
      ggplot2::geom_point() +
      ggplot2::scale_colour_discrete(
        palette = idem()
      )

    expect_no_error(
      ggplot2::ggplot_build(p_discrete)
    )
  }
)

test_that(
  "partial palette names are expanded",
  {
    expect_equal(
      idpalette("iris_v", 5),
      iris_violet(5)
    )

    expect_equal(
      attr(idpalette("thekids_div"), "name"),
      "thekids_diverging"
    )
  }
)

test_that(
  "print shows the hex codes and returns the palette",
  {
    pdf(NULL)
    on.exit(dev.off())

    expect_output(
      print(idem(2)),
      "<idpalette: idem>.*#262261.*#1d4d79"
    )

    capture.output(
      expect_invisible(
        print(idem())
      )
    )

    capture.output(
      x <- print(idem())
    )

    expect_equal(
      x,
      idem()
    )
  }
)

test_that(
  "n = 0 gives an empty palette",
  {
    expect_length(
      idem(0),
      0
    )

    expect_length(
      iris_violet(0),
      0
    )

    pdf(NULL)
    on.exit(dev.off())

    expect_output(
      print(idem(0)),
      "character\\(0\\)"
    )
  }
)

test_that(
  "\"color\" errors suggesting \"colour\"",
  {
    expect_error(
      scale_id_continuous(
        cols = iddu(),
        aesthetics = "color"
      ),
      "Did you mean `aesthetics = \"colour\"`"
    )

    expect_no_warning(
      scale_id_continuous(
        cols = iddu(),
        aesthetics = "colour"
      )
    )
  }
)

test_that(
  "subset ramps through the chosen colours",
  {
    x <- idpalette("iddu", n = 20, subset = c(3, 5))

    expect_length(
      x,
      20
    )

    expect_equal(
      tolower(as.character(x[c(1, 20)])),
      idpal("iddu")[c(3, 5)]
    )

    expect_equal(
      as.character(x),
      grDevices::colorRampPalette(idpal("iddu")[c(3, 5)])(20)
    )

    # a few colours still span the whole subset rather than taking the first
    expect_equal(
      tolower(as.character(idpalette("idem", n = 2, subset = c(1, 4, 7)))),
      idpal("idem")[c(1, 7)]
    )
  }
)

test_that(
  "subset defaults n to the number of colours chosen",
  {
    expect_equal(
      tolower(as.character(idpalette("iddu", subset = c(3, 5)))),
      idpal("iddu")[c(3, 5)]
    )
  }
)

test_that(
  "subset follows the order given, and rev reverses it",
  {
    # ends only: interpolating backwards can round the middle colours
    # differently in the last hex digit
    expect_equal(
      tolower(as.character(idpalette("iddu", n = 7, subset = c(5, 3))[c(1, 7)])),
      idpal("iddu")[c(5, 3)]
    )

    expect_equal(
      as.character(idpalette("iddu", n = 7, subset = c(3, 5), rev = TRUE)),
      rev(idpalette("iddu", n = 7, subset = c(3, 5)))
    )
  }
)

test_that(
  "subset works through the aliases",
  {
    expect_equal(
      iddu(20, subset = c(3, 5)),
      idpalette("iddu", 20, subset = c(3, 5))
    )

    expect_equal(
      iris_violet(5, subset = c(1, 13)),
      idpalette("iris_violet", 5, subset = c(1, 13))
    )
  }
)

test_that(
  "subset is recorded in the name",
  {
    expect_equal(
      attr(idpalette("iddu", 20, subset = c(3, 5)), "name"),
      "iddu[3, 5]"
    )

    expect_equal(
      attr(idpalette("iddu", 20), "name"),
      "iddu"
    )
  }
)

test_that(
  "bad subsets error",
  {
    msg <- "`subset` must be whole numbers from 1 to 5"

    expect_error(idpalette("iddu", subset = c(3, 6)), msg)
    expect_error(idpalette("iddu", subset = c(0, 3)), msg)
    expect_error(idpalette("iddu", subset = c(1.5, 3)), msg)
    expect_error(idpalette("iddu", subset = c(NA, 3)), msg)
    expect_error(idpalette("iddu", subset = "3"), msg)
    expect_error(idpalette("iddu", subset = numeric(0)), msg)
  }
)
