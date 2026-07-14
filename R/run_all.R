# ──────────────────────────────────────────────────────────────
# run_all.R
# Execute all analysis scripts in sequence
# ──────────────────────────────────────────────────────────────

cat("================================================================\n")
cat("  Leadership Styles & Project Success: Full Analysis Pipeline\n")
cat("================================================================\n\n")

source("R/00_setup.R")
source("R/01_data_preparation.R")
source("R/02_descriptive_analysis.R")
source("R/03_reliability_analysis.R")
source("R/04_correlation_regression.R")

cat("\n================================================================\n")
cat("  Complete. All figures saved to figures/\n")
cat("================================================================\n")
