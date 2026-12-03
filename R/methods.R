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

#' Summarize Friedman Results
#'
#' @param object A friedman_result object.
#' @param ... Additional arguments.
#' @return A list of test results and group statistics.
#' @examples
#' summary(friedman_report(example_data()))
#' @export
summary.friedman_result <- function(object, ...) {
  list(
    Statistic = object$statistic,
    DF = object$df,
    P_Value = object$p.value,
    Kendall_W = object$effect,
    Groups = friedman_summary(object$data)
  )
}