estimate_1rm <- function(weight, reps, unit = "kg", formula = "Consensus Median") {
  methods <- c("Epley", "Brzycki", "Lombardi", "Mayhew", "O'Conner", "Wathan", "Lander")
  if (!is.numeric(weight) || !is.numeric(reps) || !is.character(unit)) {
    stop("weight and reps must be numeric vectors and unit must be character")
  }
  if (length(formula) != 1L || !formula %in% c("Consensus Median", methods)) {
    stop("unknown 1RM formula")
  }
  n <- length(weight)
  if (length(reps) != n || !length(unit) %in% c(1L, n)) {
    stop("reps must match weight in length and unit must be scalar or match weight")
  }
  unit <- rep_len(unit, n)
  limit <- ifelse(unit == "kg", 900, ifelse(unit == "lb", 2000, NA_real_))
  valid <- !is.na(limit) & is.finite(weight) & weight > 0 & weight <= limit &
    is.finite(reps) & reps == trunc(reps) & reps >= 1 & reps <= 30

  result <- data.frame(value = rep(NA_real_, n), low = rep(NA_real_, n),
                       high = rep(NA_real_, n), unit = unit)
  if (!any(valid)) {
    return(result)
  }

  w <- weight[valid]
  r <- reps[valid]
  estimates <- cbind(
    w * (1 + r / 30),
    w * 36 / (37 - r),
    w * r^0.10,
    100 * w / (52.2 + 41.9 * exp(-0.055 * r)),
    w * (1 + 0.025 * r),
    100 * w / (48.8 + 53.8 * exp(-0.075 * r)),
    100 * w / (101.3 - 2.67123 * r)
  )
  colnames(estimates) <- methods
  estimates[r == 1, ] <- w[r == 1]
  result$value[valid] <- if (formula == "Consensus Median") {
    apply(estimates, 1L, stats::median)
  } else {
    estimates[, formula]
  }
  result$low[valid] <- apply(estimates, 1L, min)
  result$high[valid] <- apply(estimates, 1L, max)
  result
}
