library(rmscore)

sets <- estimate_1rm(c(100, 225, 901, 20, NA_real_, 20),
                    c(5, 1, 2, NA_real_, 4, 2),
                    c("kg", "lb", "kg", "kg", "kg", NA_character_))
stopifnot(
  isTRUE(all.equal(sets$value[[1]], 116.58250529118924)),
  isTRUE(all.equal(sets$low[[1]], 112.5)),
  isTRUE(all.equal(sets$high[[1]], 119.01068045151959)),
  identical(as.numeric(sets[2, c("value", "low", "high")]), rep(225, 3)),
  all(is.na(sets$value[3:6])),
  identical(sets$unit[1:2], c("kg", "lb")),
  isTRUE(all.equal(estimate_1rm(100, 5, formula = "Epley")$value, 116.66666666666667)),
  identical(estimate_1rm(c(20, 45), c(1, 1))$value, c(20, 45)),
  nrow(estimate_1rm(numeric(), integer())) == 0L
)
