#' Summarize fuel economy by vehicle group
#'
#' Calculate average city, highway, and combined miles per gallon (MPG),
#' and the average highway-minus-city MPG difference, for each vehicle group.
#'
#' @param data A nonempty data frame containing `vehicle_group`, `city_mpg`,
#'   `highway_mpg`, and `combined_mpg`. Vehicle groups must be character or
#'   factor labels without missing or blank values. MPG columns must be
#'   numeric, with positive finite values or `NA`.
#' @return A data frame with one row per vehicle group, in alphabetical order.
#'   Columns are `vehicle_group`, `n_configurations`, `mean_city_mpg`,
#'   `mean_highway_mpg`, `mean_combined_mpg`, and `mean_highway_city_gap`.
#' @details Each row of the input receives equal weight. Counts include rows
#'   with missing MPG. Each MPG mean omits missing values in that column.
#'   The gap mean uses only rows with both highway and city MPG recorded.
#'   A mean with no available values is `NA`. The results are not weighted
#'   by vehicle sales and do not measure a causal effect of vehicle group.
#' @export
#' @examples
#' mpg_summary(fuel_economy)
#' toyota <- fuel_economy[fuel_economy$make == "Toyota", ]
#' mpg_summary(toyota)
mpg_summary <- function(data) {
  # Check that the input is a data frame with the columns we need.
  if (!is.data.frame(data)) {
    stop("`data` must be a data frame.", call. = FALSE)
  }

  required <- c("vehicle_group", "city_mpg", "highway_mpg", "combined_mpg")
  if (!all(required %in% names(data))) {
    stop("Missing required columns: ",
         paste(setdiff(required, names(data)), collapse = ", "),
         call. = FALSE)
  }
  if (anyDuplicated(names(data))) {
    stop("Column names must be unique.", call. = FALSE)
  }
  if (nrow(data) == 0) {
    stop("`data` must contain at least one row.", call. = FALSE)
  }

  # Vehicle group is a category, so character and factor labels are allowed.
  if (!is.character(data$vehicle_group) && !is.factor(data$vehicle_group)) {
    stop("`vehicle_group` must be character or factor labels.", call. = FALSE)
  }
  group_labels <- as.character(data$vehicle_group)
  if (anyNA(group_labels) || any(trimws(group_labels) == "")) {
    stop("`vehicle_group` cannot contain missing or blank labels.",
         call. = FALSE)
  }

  # MPG must contain numbers. Missing values are allowed; invalid MPG is not.
  mpg_columns <- c("city_mpg", "highway_mpg", "combined_mpg")
  for (column in mpg_columns) {
    values <- data[[column]]
    if (!is.numeric(values) || !is.null(dim(values))) {
      stop("`", column, "` must be a numeric column.", call. = FALSE)
    }
    if (any(!is.na(values) & (!is.finite(values) | values <= 0))) {
      stop("`", column, "` must contain positive finite MPG values or NA.",
           call. = FALSE)
    }
  }

  # Make one output row for each group, then fill it using a for loop.
  groups <- sort(unique(group_labels))
  result <- data.frame(
    vehicle_group = groups,
    n_configurations = integer(length(groups)),
    mean_city_mpg = rep(NA_real_, length(groups)),
    mean_highway_mpg = rep(NA_real_, length(groups)),
    mean_combined_mpg = rep(NA_real_, length(groups)),
    mean_highway_city_gap = rep(NA_real_, length(groups)),
    stringsAsFactors = FALSE
  )

  for (i in seq_along(groups)) {
    current <- data[group_labels == groups[i], , drop = FALSE]
    result$n_configurations[i] <- nrow(current)

    # Calculate each MPG mean, keeping NA if every value is missing.
    for (column in mpg_columns) {
      values <- current[[column]]
      if (!all(is.na(values))) {
        result[i, paste0("mean_", column)] <- mean(values, na.rm = TRUE)
      }
    }

    # Subtract within each configuration before averaging the difference.
    gap <- current$highway_mpg - current$city_mpg
    if (!all(is.na(gap))) {
      result$mean_highway_city_gap[i] <- mean(gap, na.rm = TRUE)
    }
  }

  return(result)
}
