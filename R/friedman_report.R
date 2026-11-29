#' Perform a Friedman Rank Sum Test
#'
#' Compares three or more related groups.
#'
#' @param x A numeric matrix with subjects as rows
#'   and conditions as columns.
#' @return An S3 object of class friedman_result.
#' @examples
#' friedman_report(example_data())
#' @export
friedman_report <- function(x) {
  validate_data(x)

  result <- stats::friedman.test(x)

  structure(
    list(
      statistic = unname(result$statistic),
      df = unname(result$parameter),
      p.value = result$p.value,
      effect = friedman_effect(x),
      data = x
    ),
    class = "friedman_result"
  )
}