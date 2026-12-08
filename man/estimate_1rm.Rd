\name{estimate_1rm}
\alias{estimate_1rm}
\title{Estimate One-Rep Max for Completed Sets}
\description{Calculate one-repetition maximum estimates for a set or a vector of sets.}
\usage{
estimate_1rm(weight, reps, unit = "kg", formula = "Consensus Median")
}
\arguments{
  \item{weight}{A numeric vector of completed loads, in their original units.}
  \item{reps}{A numeric vector of whole repetition counts from 1 to 30. Must
  have the same length as \code{weight}.}
  \item{unit}{Either \code{"kg"} or \code{"lb"}. Supply one value for all
  sets or a character vector with one unit per set.}
  \item{formula}{One of \code{"Consensus Median"}, \code{"Epley"},
  \code{"Brzycki"}, \code{"Lombardi"}, \code{"Mayhew"}, \code{"O'Conner"},
  \code{"Wathan"}, or \code{"Lander"}.}
}
\value{A data frame with one row per input set and columns \code{value},
\code{low}, \code{high}, and \code{unit}.}
\details{The default uses the median of seven formulas. The range shows the
minimum and maximum among those formulas. A completed single retains its
original load. Missing or invalid sets return \code{NA} for the estimate and
limits. Loads must be above zero and at most 900 kg or 2000 lb.}
\seealso{\href{https://1rmscore.com/methodology/}{Formula methodology}}
\examples{
estimate_1rm(c(100, 225), c(5, 1), c("kg", "lb"))
estimate_1rm(100, 5, formula = "Epley")
}
