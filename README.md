# Friedman

Friedman is an R package designed to simplify statistical analysis of three or more related groups using the Friedman rank-sum test.

## Installation

Install the package directly from GitHub:

```r
install.packages("pak")
pak::pak("SammyZighighi/Friedman")
library(Friedman)
```

## Functions

| Function | Description |
|---|---|
| friedman_report() | Performs the Friedman rank-sum test |
| friedman_summary() | Calculates descriptive statistics |
| friedman_effect() | Calculates Kendall's W |
| friedman_compare() | Performs paired Wilcoxon comparisons |
| friedman_plot() | Creates a boxplot |
| example_data() | Generates synthetic example data |

## Example

```r
x <- example_data()

result <- friedman_report(x)

print(result)
summary(result)

friedman_summary(x)
friedman_effect(x)
friedman_compare(x)
friedman_plot(x)
```

## Classes and Methods

The package uses an S3 class called friedman_result with custom print() and summary() methods.

The S3 class keeps the statistical results and original data together, allowing users to examine and summarize their results without manually organizing the output.

## Design Choices

The package separates statistical testing, descriptive statistics, effect sizes, pairwise comparisons, and visualization into individual functions.

This makes each function easier to understand and allows users to select the tools they need.

An internal validation function checks input data before analysis.

## Documentation

Use the R help system to access function documentation.

```r
?friedman_report
?friedman_summary
?friedman_effect
?friedman_compare
?friedman_plot
?example_data
```

## Dependencies

The package uses the standard R packages stats, utils, and graphics. No third-party runtime dependencies are required.

## Testing

The package includes automated tests and GitHub Actions workflows for documentation generation, package checks, and installation verification.

## Blog Post

https://rprogrammingjournalsammyzighighi.wordpress.com/2026/12/03/final-project/

## License

GNU General Public License v3.0 (GPL-3).

## AI Use Statement

ChatGPT was used to assist with the workflows, help write the final README.md file, and as a consult to repair any code errors found throughout the project.