#' Generate Example Friedman Data
#'
#' Creates a synthetic dataset containing scores
#' from six subjects under three conditions.
#'
#' @return A numeric matrix with six rows and three columns.
#' @examples
#' example_data()
#' @export
example_data <- function() {
  cbind(
    Before = c(4, 5, 6, 5, 6, 5),
    During = c(5, 6, 7, 6, 8, 7),
    After = c(7, 8, 9, 8, 10, 9)
  )
}