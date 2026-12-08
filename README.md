# 1RM Score for R

`rmscore` turns completed lifting sets into one-rep max estimates. Pass columns
from a training log and join results back to the rows without dropping invalid
or incomplete sets.

```r
install.packages("rmscore", repos = "https://jiankn.r-universe.dev")
```

```r
library(rmscore)

sets <- data.frame(
  exercise = c("squat", "bench", "squat"),
  weight = c(100, 225, 110),
  reps = c(5, 1, NA),
  unit = c("kg", "lb", "kg")
)
estimates <- estimate_1rm(sets$weight, sets$reps, sets$unit)
cbind(sets, estimates[c("value", "low", "high")])
```

The first set gives a median of about 116.58 kg. The second keeps the actual
225 lb single. The third has no repetition count, so its estimate and range
stay missing. Convert loads to a common unit before comparing sets across
sessions.

Use the [1RM Score calculator](https://1rmscore.com/) for an individual set or
read the [formula methodology](https://1rmscore.com/methodology/) to interpret
the range. The range shows the spread of the formulas. It does not represent a
statistical confidence interval.

MIT licensed.
