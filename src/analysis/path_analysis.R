# Exploratory mediation models. Requires the separate PROCESS for R function.
library(readr)

date <- 'analysis'
dat <- read_csv(sprintf("../data/(seni)lr_final_data_%s.csv", date))

x_var_list <- c('num_sp', 'num_cl', 'convex_dist', 'convex_area', 'concave_dist')
m_var_list <- c('score1', 'score2',  'd_SLdiff', 'Bmap', 'Lmap', 'Imap',
                'CS_RT_MEAN', 'A_TOTAL', 'S_B_ACC', 'PS_MEAN', 'PC_MEAN')
y_var = 'acc'

for (x_var in x_var_list) {
  for (m_var in m_var_list) {

    results <- process(data=dat,y=y_var,x=x_var,m=m_var,total=1,stand=1,model=4,save=2,seed=100770)

    df <- data.frame(
      effect = c('a', 'c_', 'b', 'c'),
      outcome = c(m_var, y_var, y_var, y_var),
      coeff = c(results[3,1], results[7,1], results[8,1], results[13,1]),
      standardized_coeff = c(results[4,1], results[9,1], results[10,1], results[14,1]),
      p = c(results[3,4], results[7,4], results[8,4], results[13,4])
    )

    write.csv(df, sprintf("path_analysis_results/seni/%s_%s_%s.csv", x_var, m_var, y_var), row.names = FALSE)
  }
}
