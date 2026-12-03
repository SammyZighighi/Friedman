#' Visualize Related Groups
#'
#' Creates a boxplot comparing related groups.
#'
#' @param x A numeric matrix of related groups.
#' @param main The title of the plot.
#' @return Boxplot statistics returned invisibly.
#' @examples
#' friedman_plot(example_data())
#' @export
friedman_plot <- function(
    x,
    main = "Related Group Comparison") {

  validate_data(x)

  graphics::boxplot(
    x,
    main = main,
    xlab = "Group",
    ylab = "Score",
    col = "lightblue"
  )
}