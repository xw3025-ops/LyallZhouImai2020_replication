###########################################################
# run_all.R  (run from the repository root)
# 1. reproduces the main-paper estimates with the authors' code
# 2. runs the extensions
# 3. draws the figures
# 4. knits the essay
###########################################################
OUT <- "output"
source("code/01_replicate_paper.R")
source("code/02_extensions.R")
source("code/03_figure_data.R")
system("python3 code/04_figures.py")  # needs numpy, pandas, matplotlib
rmarkdown::render("essay/replication_essay.Rmd", output_dir = "essay")
