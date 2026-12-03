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
