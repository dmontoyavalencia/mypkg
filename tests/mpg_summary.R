library(mypkg)

# Known small data make the expected answers easy to check by hand.
toy <- data.frame(
  vehicle_group = c("SUVs", "Cars", "Cars", "SUVs"),
  city_mpg = c(10, 20, 30, NA_real_),
  highway_mpg = c(20, 30, 40, 30),
  combined_mpg = c(15, 25, 35, NA_real_)
)
original <- toy
answer <- mpg_summary(toy)
stopifnot(
  identical(toy, original),
  identical(answer$vehicle_group, c("Cars", "SUVs")),
  identical(answer$n_configurations, c(2L, 2L)),
  isTRUE(all.equal(answer$mean_city_mpg, c(25, 10))),
  isTRUE(all.equal(answer$mean_highway_mpg, c(35, 25))),
  isTRUE(all.equal(answer$mean_combined_mpg, c(30, 15))),
  isTRUE(all.equal(answer$mean_highway_city_gap, c(10, 10)))
)

# Factor groups, unused levels, row order, and column order must not change it.
factor_toy <- toy
factor_toy$vehicle_group <- factor(toy$vehicle_group,
                                  levels = c("Vans", "SUVs", "Cars"))
stopifnot(identical(mpg_summary(factor_toy), answer))
stopifnot(identical(mpg_summary(toy[4:1, 4:1]), answer))

# All missing MPG stays NA, not NaN; rows are still counted.
missing_toy <- toy
missing_toy$city_mpg[] <- NA_real_
missing_answer <- mpg_summary(missing_toy)
stopifnot(all(is.na(missing_answer$mean_city_mpg)),
          !any(is.nan(missing_answer$mean_city_mpg)),
          all(is.na(missing_answer$mean_highway_city_gap)),
          identical(missing_answer$n_configurations, c(2L, 2L)))
single <- mpg_summary(toy[1, , drop = FALSE])
stopifnot(nrow(single) == 1L, single$n_configurations == 1L,
          single$mean_highway_city_gap == 10)

expect_error <- function(expr, text) {
  message <- tryCatch({ force(expr); NULL }, error = conditionMessage)
  stopifnot(!is.null(message), grepl(text, message, fixed = TRUE))
}
expect_error(mpg_summary(1:4), "must be a data frame")
expect_error(mpg_summary(toy[, -1]), "Missing required columns")
expect_error(mpg_summary(toy[FALSE, ]), "at least one row")
bad <- toy
bad$city_mpg <- as.character(bad$city_mpg)
expect_error(mpg_summary(bad), "must be a numeric column")
bad <- toy
bad$city_mpg[1] <- Inf
expect_error(mpg_summary(bad), "positive finite MPG")
bad$city_mpg[1] <- 0
expect_error(mpg_summary(bad), "positive finite MPG")
bad$city_mpg[1] <- -10
expect_error(mpg_summary(bad), "positive finite MPG")
bad <- toy
bad$vehicle_group[1] <- NA_character_
expect_error(mpg_summary(bad), "missing or blank")
bad$vehicle_group[1] <- " "
expect_error(mpg_summary(bad), "missing or blank")
bad <- toy
bad$vehicle_group <- 1:4
expect_error(mpg_summary(bad), "character or factor")
bad <- toy
names(bad)[4] <- "city_mpg"
expect_error(mpg_summary(bad), "Missing required columns")

# Verify that the included dataset and its known summary are consistent.
full <- mpg_summary(fuel_economy)
stopifnot(nrow(fuel_economy) == 12381L, ncol(fuel_economy) == 16L,
          nrow(full) == 5L, sum(full$n_configurations) == 12381L,
          round(mean(fuel_economy$combined_mpg), 1) == 23.3,
          round(mean(fuel_economy$highway_mpg - fuel_economy$city_mpg), 1) == 6.7)
