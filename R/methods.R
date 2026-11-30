#' Print Friedman Results
#'
#' @param x A friedman_result object.
#' @param ... Additional arguments.
#' @return The original object, invisibly.
#' @examples
#' print(friedman_report(example_data()))
#' @export
print.friedman_result <- function(x, ...) {
  cat("Friedman Rank Sum Test\n")
  cat("Chi-squared:", x$statistic, "\n")
  cat("Degrees of freedom:", x$df, "\n")
  cat("P-value:", format(x$p.value, digits = 5), "\n")
  cat("Kendall's W:", round(x$effect, 4), "\n")

  invisible(x)
}