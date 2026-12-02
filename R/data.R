#' EPA vehicle fuel economy configurations, 2015-2025
#'
#' Prepared gasoline and diesel vehicle configurations used in the author's
#' MATH 421 car fuel economy dashboard. One row is a vehicle configuration,
#' not a sale or an individual vehicle on the road.
#'
#' @format A data frame with 12,381 rows and 16 columns:
#' \describe{
#'   \item{id}{FuelEconomy.gov vehicle configuration identifier.}
#'   \item{year}{Model year, from 2015 through 2025.}
#'   \item{make}{Vehicle manufacturer.}
#'   \item{model}{Vehicle model name.}
#'   \item{epa_class}{Original EPA vehicle size class.}
#'   \item{fuel}{Gasoline or Diesel.}
#'   \item{fuel_grade}{Original single-fuel label: Regular, Premium, Midgrade, or Diesel.}
#'   \item{technology}{Conventional or Hybrid; plug-in hybrids are excluded.}
#'   \item{engine_l}{Engine displacement in liters.}
#'   \item{cylinders}{Number of engine cylinders.}
#'   \item{transmission}{Transmission type.}
#'   \item{drive}{Drive system description.}
#'   \item{city_mpg}{EPA city fuel economy, in miles per US gallon.}
#'   \item{highway_mpg}{EPA highway fuel economy, in miles per US gallon.}
#'   \item{combined_mpg}{EPA combined fuel economy, in miles per US gallon.}
#'   \item{vehicle_group}{Cars, SUVs, Pickups, Vans, or Other, derived from EPA class.}
#' }
#' @details This is a snapshot downloaded on November 18, 2026. It retains
#'   model years 2015-2025, single-fuel Regular, Premium, Midgrade, or Diesel
#'   configurations with no second fuel and positive engine displacement
#'   and MPG values. Non-plug-in hybrids are included. Electric, plug-in,
#'   flexible-fuel, and dual-fuel configurations are excluded. No sales
#'   weights are included. The CSV is the same prepared file used in the
#'   author's dashboard project.
#' @source US Environmental Protection Agency and US Department of Energy,
#'   FuelEconomy.gov vehicle data, \url{https://www.fueleconomy.gov/feg/download.shtml}.
#'   Prepared CSV: \url{https://raw.githubusercontent.com/dmontoyavalencia/math421assigments/main/dashboard_q10/fuel_economy.csv}.
"fuel_economy"
