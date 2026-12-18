# Trial-level logistic models with participant-specific random intercepts.
library(readr)
library(lme4)

date <- 'analysis'
age_group <- 'seni'
dat <- read_csv(sprintf("../data/(%s)mixed_lr_final_data_%s.csv", age_group, date))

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
      p = summary_fit$coefficients[x_var, "Pr(>|z|)"],
      stringsAsFactors = FALSE
    )

    results <- rbind(results, result_row)
  }

  return(results)
}

x_var_list <- c('loc_density_mean', 'loc_density_med', 'adj_density_CB_mean',
                'adj_density_EU_mean', 'adj_density_CB_med', 'adj_density_EU_med',
                'frequency', 'duration', 'duration_mean', 'recency',
                'time_from_first_visit', 'sp_from_first_visit', 'time_from_sp',
                'ATT_PC1', 'Factor1')
att_list <- c('ATT_PC1', 'Factor1')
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
  formula <- as.formula(paste(y_var, "~", x_var, "+ (1|subject_id)"))
  glmer_fit <- glmer(formula, data = dat, family = "binomial")
  summary_fit <- summary(glmer_fit)

  results <- update_df(summary_fit, results)
}

write.csv(results, file = sprintf("(%s)mixed_SLR_results_%s(scaled).csv", age_group, date), row.names = FALSE)

results <- data.frame(
  iv = character(),
  coef = numeric(),
  std = numeric(),
  p = numeric(),
  stringsAsFactors = FALSE
)

formula <- as.formula(paste(y_var, "~ frequency * loc_density_mean + (1|subject_id)"))
glmer_fit <- glmer(formula, data = dat, family = "binomial")
summary_fit <- summary(glmer_fit)
results <- update_df(summary_fit, results)

formula <- as.formula(paste(y_var, "~ frequency * adj_density_CB_mean + (1|subject_id)"))
glmer_fit <- glmer(formula, data = dat, family = "binomial")
summary_fit <- summary(glmer_fit)
results <- update_df(summary_fit, results)

formula <- as.formula(paste(y_var, "~ frequency * duration + (1|subject_id)"))
glmer_fit <- glmer(formula, data = dat, family = "binomial")
summary_fit <- summary(glmer_fit)
results <- update_df(summary_fit, results)

formula <- as.formula(paste(y_var, "~ frequency * recency + (1|subject_id)"))
glmer_fit <- glmer(formula, data = dat, family = "binomial")
summary_fit <- summary(glmer_fit)
results <- update_df(summary_fit, results)

formula <- as.formula(paste(y_var, "~ loc_density_mean * adj_density_CB_mean + (1|subject_id)"))
glmer_fit <- glmer(formula, data = dat, family = "binomial")
summary_fit <- summary(glmer_fit)
results <- update_df(summary_fit, results)

for (att in att_list) {
  formula <- as.formula(paste(y_var, "~", att, "+ loc_density_mean + (1|subject_id)"))
  glmer_fit <- glmer(formula, data = dat, family = "binomial")
  summary_fit <- summary(glmer_fit)

  results <- update_df(summary_fit, results)
}

for (att in att_list) {
  formula <- as.formula(paste(y_var, "~", att, "+ adj_density_CB_mean + (1|subject_id)"))
  glmer_fit <- glmer(formula, data = dat, family = "binomial")
  summary_fit <- summary(glmer_fit)

  results <- update_df(summary_fit, results)
}

for (att in att_list) {
  formula <- as.formula(paste(y_var, "~", att, "+ loc_density_mean + adj_density_CB_mean + (1|subject_id)"))
  glmer_fit <- glmer(formula, data = dat, family = "binomial")
  summary_fit <- summary(glmer_fit)

  results <- update_df(summary_fit, results)
}

write.csv(results, file = sprintf("(%s)mixed_MLR_results_%s(scaled).csv", age_group, date), row.names = FALSE)
