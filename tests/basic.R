library(Friedman)

x <- example_data()
result <- friedman_report(x)

stopifnot(is.matrix(x))
stopifnot(nrow(x) == 6)
stopifnot(ncol(x) == 3)

stopifnot(inherits(result, "friedman_result"))

stopifnot(abs(result$statistic - 12) < 0.000001)
stopifnot(result$df == 2)
stopifnot(result$p.value < 0.05)

stopifnot(abs(friedman_effect(x) - 1) < 0.000001)

group_summary <- friedman_summary(x)

stopifnot(is.data.frame(group_summary))
stopifnot(nrow(group_summary) == 3)

comparisons <- friedman_compare(x)

stopifnot(is.data.frame(comparisons))
stopifnot(nrow(comparisons) == 3)
stopifnot(all(comparisons$Adjusted_P >= 0))
stopifnot(all(comparisons$Adjusted_P <= 1))

stopifnot(is.list(summary(result)))

invalid <- try(
  friedman_report(c(1, 2, 3)),
  silent = TRUE
)

stopifnot(inherits(invalid, "try-error"))

plot_file <- tempfile(fileext = ".pdf")

grDevices::pdf(plot_file)
friedman_plot(x)
grDevices::dev.off()

stopifnot(file.exists(plot_file))
unlink(plot_file)