# Replication and Extension of Lyall, Zhou and Imai (2020)

Lyall, Jason, Yang-Yang Zhou, and Kosuke Imai. 2020. "Can Economic Assistance Shape Combatant Support in Wartime? Experimental Evidence from Afghanistan." *American Political Science Review* 114 (1): 126–43. https://doi.org/10.1017/S0003055419000698

Replication assignment for POLS GU4724 (Quantitative Political Research III: Experimental Research), Columbia University.

## What is in this repository

| Folder / file | Contents |
|---|---|
| `paper/` | The published article and its Supplementary Information |
| `data/` | The authors' replication data (anonymized cross-sectional and panel files, original assignment file, the pre-fit endorsement-experiment models) |
| `INVEST_paperR2.R`, `INVEST_appendix.R`, `scripts/` | The authors' original code, unchanged |
| `code/01_replicate_paper.R` | Runs the authors' main-paper script and collects the estimates behind Figures 3–6 |
| `code/ext_functions.R` | Helper functions for the extensions (blocked difference-in-means estimator, randomization inference, bounds) |
| `code/02_extensions.R` | The three extensions: randomization inference; attrition (does assignment predict reporting, inverse probability weighting under MIPO|X, trimming bounds and extreme value bounds); and the CACE under one-sided noncompliance with a sensitivity analysis for excludability |
| `code/03_figure_data.R`, `code/04_figures.py` | Save the randomization distributions and draw the three essay figures (Python with numpy, pandas, matplotlib) |
| `code/run_all.R` | Runs everything and knits the essay |
| `output/tables/` | Every table reported in the essay, as CSV |
| `output/figures/` | The three essay figures (PNG) |
| `essay/` | The essay (R Markdown source and PDF) |

## How to reproduce

1. Use R 4.x. Install `plyr`, `ggplot2`, `gridExtra`, `xtable`, `pander`, `mi`, `AER`, `sandwich`, `lmtest`, `knitr`, `rmarkdown`, and the archived CRAN packages `endorse`, `list` and `rr` (for example `remotes::install_version("endorse", "1.6.2")`).
2. Open R in the repository root and run `source("code/run_all.R")`.

Randomization inference uses 5,000 simulated random assignments with seed 4724, and takes about two minutes on a laptop.

## Notes on the data

- The public archive contains the endorsement-experiment fits for the full sample only. The gender, displacement and multiple-imputation fits are not included, so `01_replicate_paper.R` skips the lines that load them. This does not affect Figures 3–6.
- `reg_no` is not unique in the anonymized panel. The baseline, Endline 1 and Endline 2 rows of `INVEST_Panel_anon.csv` are in the same order, so the extensions bind waves by position, and the script checks this.
- In the authors' balance table, "Formal Landowner" is coded as `landowner == 2`, but the variable is 0/1, so that row shows zeros. This has no bearing on the main results.
