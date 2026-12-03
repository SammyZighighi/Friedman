#' Compare Related Groups
#'
#' Performs paired Wilcoxon tests between groups
#' with multiple comparison adjustment.
#'
#' @param x A numeric matrix of related groups.
#' @param adjustment P-value adjustment method.
#' @return A data frame containing pairwise p-values.
#' @examples
#' friedman_compare(example_data())
#' @export
friedman_compare <- function(x, adjustment = "holm") {
  validate_data(x)

  adjustment <- match.arg(
    adjustment,
    stats::p.adjust.methods
  )

  groups <- colnames(x)

  if (is.null(groups)) {
    groups <- paste("Group", seq_len(ncol(x)))
  }

  pairs <- utils::combn(seq_len(ncol(x)), 2)

  pvalues <- apply(pairs, 2, function(pair) {
    first <- x[, pair[1]]
    second <- x[, pair[2]]

    if (all(first == second)) {
      return(1)
    }

    stats::wilcox.test(
      first,
      second,
      paired = TRUE,
      exact = FALSE
    )$p.value
  })

  data.frame(
    Group1 = groups[pairs[1, ]],
    Group2 = groups[pairs[2, ]],
    P_Value = pvalues,
    Adjusted_P = stats::p.adjust(
      pvalues,
      method = adjustment
    )
  )
}