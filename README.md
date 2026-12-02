
<!-- README.md is generated from README.Rmd. Please edit README.Rmd. -->

# mypkg

By Daniel Montoya Valencia - MATH 421 R Package Project

`mypkg` summarizes vehicle fuel economy by vehicle group. It includes
one function, `mpg_summary()`, and one dataset, `fuel_economy`. The
function uses base R, including `if` statements, data-frame subsetting,
and `for` loops, so no extra packages are needed to use it.

## Installation

Run these commands in the RStudio Console:

``` r
install.packages("pak")
pak::pak("dmontoyavalencia/mypkg")
```

## Example

``` r
library(mypkg)
mpg_summary(fuel_economy)
#>   vehicle_group n_configurations mean_city_mpg mean_highway_mpg
#> 1          Cars             6903      21.79661         29.51717
#> 2         Other              221      18.20814         22.59276
#> 3       Pickups             1074      17.39758         22.29702
#> 4          SUVs             4066      20.15002         25.68765
#> 5          Vans              117      18.51282         24.95726
#>   mean_combined_mpg mean_highway_city_gap
#> 1          24.62610              7.720556
#> 2          19.85973              4.384615
#> 3          19.26443              4.899441
#> 4          22.26390              5.537629
#> 5          20.82051              6.444444
```

Each output row is a vehicle group. `n_configurations` counts the
selected configurations. The next three columns report mean city,
highway, and combined MPG. `mean_highway_city_gap` is the mean of
highway MPG minus city MPG for each configuration. The function returns
full precision; round only for display.

Use data-frame subsetting to summarize one manufacturer:

``` r
toyota <- fuel_economy[fuel_economy$make == "Toyota", ]
mpg_summary(toyota)
#>   vehicle_group n_configurations mean_city_mpg mean_highway_mpg
#> 1          Cars              301      33.60133         38.65116
#> 2       Pickups              138      17.66667         21.65942
#> 3          SUVs              235      24.01277         27.71064
#> 4          Vans               22      25.90909         29.95455
#>   mean_combined_mpg mean_highway_city_gap
#> 1          35.49169              5.049834
#> 2          19.25362              3.992754
#> 3          25.42553              3.697872
#> 4          27.36364              4.045455
```

## Input checks and missing values

The input must be a nonempty data frame with `vehicle_group`,
`city_mpg`, `highway_mpg`, and `combined_mpg`. Group labels must be
character or factors without missing or blank labels. MPG columns must
be numeric, with positive finite values or `NA`. Invalid inputs produce
a clear error.

Missing MPG is omitted separately for each mean. The highway-city gap
uses only rows with both values available. An entirely missing mean is
`NA`. Counts include all rows, including rows with missing MPG.

## Dataset and source

`fuel_economy` has 12,381 vehicle configurations and 16 columns,
covering model years 2015-2025. It is the same prepared CSV used in my
car fuel economy dashboard, downloaded on November 18, 2026.

Source:
[FuelEconomy.gov](https://www.fueleconomy.gov/feg/download.shtml), from
the US EPA and Department of Energy. The [prepared
CSV](https://raw.githubusercontent.com/dmontoyavalencia/math421assigments/main/dashboard_q10/fuel_economy.csv)
retains single-fuel gasoline and diesel configurations, including
non-plug-in hybrids. Electric, plug-in, flexible-fuel, and dual-fuel
configurations are excluded. Each configuration receives equal weight.
These are not sales-weighted results and do not establish causation.

## Help

``` r
?mpg_summary
?fuel_economy
```

## Development

Open `mypkg.Rproj`, then run:

``` r
devtools::document()
devtools::build_readme()
devtools::check()
```

The package code is licensed under MIT. The dataset is derived from the
US government source credited above.
