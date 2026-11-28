validate_data <- function(x) {
  if (!is.matrix(x) || !is.numeric(x)) {
    stop("Input must be a numeric matrix.")
  }

  if (ncol(x) < 3 || nrow(x) < 2) {
    stop("At least three groups and two subjects are required.")
  }

  if (any(!is.finite(x))) {
    stop("Data must contain only finite numeric values.")
  }

  if (all(apply(x, 1, function(row) {
    length(unique(row)) == 1
  }))) {
    stop("At least one subject must have different scores.")
  }

  invisible(TRUE)
}