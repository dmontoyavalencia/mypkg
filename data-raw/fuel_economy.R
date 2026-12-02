# Recreate the packaged data from the prepared CSV used by the dashboard.
# Run from the package project root. This script is excluded from the build.
fuel_economy <- read.csv(
  "https://raw.githubusercontent.com/dmontoyavalencia/math421assigments/main/dashboard_q10/fuel_economy.csv",
  stringsAsFactors = FALSE
)
stopifnot(nrow(fuel_economy) == 12381L, ncol(fuel_economy) == 16L)
usethis::use_data(fuel_economy, overwrite = TRUE, compress = "xz")
