# Participant-level regression of recall accuracy on behavioral and spatial measures.
library(readr)

date <- 'analysis'
age_group <- 'seni'
dat <- read_csv(sprintf("../data/(%s)lr_final_data_%s.csv", age_group, date))

update_df <- function(summary_fit, results) {
  variable_names <- rownames(summary_fit$coefficients)

  for (x_var in variable_names) {
    if (x_var == "(Intercept)") {
      next
    }

    result_row <- data.frame(
      iv = x_var,
      coef = summary_fit$coefficients[x_var, "Estimate"],
      std = summary_fit$coefficients[x_var, "Std. Error"],
      p = summary_fit$coefficients[x_var, "Pr(>|t|)"],
      stringsAsFactors = FALSE
    )

    results <- rbind(results, result_row)
  }

  return(results)
}

x_var_list <- c('num_cl', 'num_sp', 'convex_dist', 'convex_area', 'concave_dist',
                'score1', 'score2', 'd_SLdiff',
                'Bmap', 'Lmap', 'Imap', 'ATT_PC1', 'ATT_PC2', 'ATT_PC3', 'Factor1')
dat[x_var_list] <- scale(dat[x_var_list])
y_var = 'acc'

results <- data.frame(
  iv = character(),
  coef = numeric(),
  std = numeric(),
  p = numeric(),
  stringsAsFactors = FALSE
)

for (x_var in x_var_list) {
  formula <- as.formula(paste(y_var, "~", x_var))
  lm_fit <- lm(formula, data=dat)
  summary_fit <- summary(lm_fit)

  results <- update_df(summary_fit, results)
}

write.csv(results, file = sprintf("(%s)SLR_results_%s(scaled).csv", age_group, date), row.names = FALSE)

results <- data.frame(
  iv = character(),
  coef = numeric(),
  std = numeric(),
  p = numeric(),
  stringsAsFactors = FALSE
)

dat <- read_csv(sprintf("../data/lr_final_data_%s.csv", date))
dat[x_var_list] <- scale(dat[x_var_list])

for (x_var in x_var_list) {
  formula <- as.formula(paste(y_var, "~ AGE * ", x_var))
  lm_fit <- lm(formula, data=dat)
  summary_fit <- summary(lm_fit)

  results <- update_df(summary_fit, results)
}

write.csv(results, file = sprintf("MLR_results_%s(scaled).csv", date), row.names = FALSE)
