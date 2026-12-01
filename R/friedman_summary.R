#' Summarize Related Groups
#'
#' Calculates descriptive statistics for each group.
#'
#' @param x A numeric matrix of related groups.
#' @return A data frame containing descriptive statistics.
#' @examples
#' friedman_summary(example_data())
#' @export
friedman_summary <- function(x) {
  validate_data(x)

  groups <- colnames(x)

  if (is.null(groups)) {
    groups <- paste("Group", seq_len(ncol(x)))
  }

  data.frame(
    Group = groups,
    Mean = colMeans(x),
    Median = apply(x, 2, stats::median),
    SD = apply(x, 2, stats::sd),
    Minimum = apply(x, 2, min),
    Maximum = apply(x, 2, max),
    row.names = NULL
  )
}