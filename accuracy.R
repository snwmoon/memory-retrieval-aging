# Selected interaction from the original trial-level analysis.
# Call once per age group. Each trial carries the two measures for its location.
fit_accuracy <- function(trials) {
  predictors <- c("loc_density_mean", "adj_density_CB_mean")
  fields <- c("acc", "subject_id", predictors)
  dat <- stats::na.omit(trials[fields])
  if (!all(dat$acc %in% c(0, 1)) || length(unique(dat$acc)) != 2L) {
    stop("Accuracy must contain both 0 and 1.")
  }
  if (any(vapply(dat[predictors], stats::sd, numeric(1)) == 0)) {
    stop("Each distance measure must vary within this group.")
  }
  dat[predictors] <- scale(dat[predictors])
  lme4::glmer(
    acc ~ loc_density_mean * adj_density_CB_mean + (1 | subject_id),
    data = dat, family = stats::binomial()
  )
}
