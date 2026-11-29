#' Calculate Kendall's W
#'
#' Calculates Kendall's coefficient of concordance
#' as an effect size for the Friedman test.
#'
#' @param x A numeric matrix of related groups.
#' @return A numeric effect size between zero and one.
#' @examples
#' friedman_effect(example_data())
#' @export
friedman_effect <- function(x) {
  validate_data(x)

  result <- stats::friedman.test(x)

  statistic <- unname(result$statistic)
  n <- nrow(x)
  k <- ncol(x)

  statistic / (n * (k - 1))
}