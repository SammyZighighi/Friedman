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