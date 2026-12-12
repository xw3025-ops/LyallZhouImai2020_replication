###########################################################
# 01_replicate_paper.R
# Runs the authors' main-paper script (INVEST_paperR2.R) chunk by
# chunk from the repository root, then collects the estimates behind
# Figures 3-6 into one table.
#
# Notes
# - The gender, displacement and multiple-imputation endorsement fits
#   are not in the public archive, so lines that load them are skipped.
#   This only affects the men-only discussion chunk and the MI section,
#   which are not part of the main figures.
# - Packages: endorse, list, rr (CRAN archive), plyr, ggplot2, mi, AER,
#   sandwich, lmtest, gridExtra, xtable, pander.
###########################################################

if (!exists("OUT")) OUT <- "output"
dir.create(file.path(OUT, "tables"), recursive = TRUE, showWarnings = FALSE)

src <- readLines("INVEST_paperR2.R")
ld  <- grepl('^\\s*load\\("data/', src)
fn  <- sub('^\\s*load\\("([^"]+)".*', "\\1", src[ld])
src[ld][!file.exists(fn)] <- paste("#SKIPPED", src[ld][!file.exists(fn)])

starts <- grep("^## ----", src)
chunks <- split(src, cumsum(seq_along(src) %in% starts))
root <- getwd(); log <- c()
pdf(NULL)  # authors' plots are built but not drawn here
for (k in seq_along(chunks)) {
  lab <- sub("^## ----([^,]*).*", "\\1", chunks[[k]][1])
  r <- tryCatch({
    suppressMessages(suppressWarnings(eval(parse(text = chunks[[k]]), envir = globalenv())))
    "OK"
  }, error = function(e) paste("ERROR:", conditionMessage(e)))
  setwd(root); log <- c(log, sprintf("%02d %s: %s", k, lab, r))
}
dev.off()
cat(log, sep = "\n")

# ---- Collect reproduced estimates -----------------------------------
pick <- function(d, grp, q, qcol = "Question") d[d$Group == grp & d[[qcol]] == q, c("Mean", "CIL", "CIU")]
f5_1 <- combineplot.ITTend1allplot; f5_2 <- combineplot.ITTend2allplot
rep_rows <- list(
  list("Fig 3", "TVET -> cash earned, past month (E2)", pick(ITTend2all_econ1aplot$data, "TVET", "pastmonthincome_bi"), "5.3 pp [0.7, 9.8]"),
  list("Fig 3", "TVET -> days worked, past month (E2)", pick(ITTend2all_econ1bplot$data, "TVET", "pastmonthdaysworked"), "1.13 [-0.01, 2.27]"),
  list("Fig 4", "TVET -> landowner (E2)", pick(Assetsplot2ALL, "TVET", "landowner"), "5.7 pp [0.8, 10.6]"),
  list("Fig 4", "UCT -> household assets, 0-12 (E2)", pick(Assetsplot2ALL, "UCT", "householdassets"), "-0.4 [-0.71, -0.09]"),
  list("Fig 4", "UCT x TVET -> livestock, 0-6 (E2)", pick(Assetsplot2ALL, "INT", "livestock"), "-0.35 [-0.58, -0.12]"),
  list("Fig 5", "UCT -> endorsement support for Taliban (E1)", pick(f5_1, "UCT", "Endorse", "Estimate2"), "-12.8 pp [-24.3, -1.2]"),
  list("Fig 5", "UCT -> RR Pro-Tal vs Pro-Gov (E1)", pick(f5_1, "UCT", "RRaoggovdiff", "Estimate2"), "-9.6 pp [-17.6, -1.6]"),
  list("Fig 5", "UCT -> endorsement support for Taliban (E2)", pick(f5_2, "UCT", "Endorse", "Estimate2"), "4.5 pp [-0.4, 9.4]"),
  list("Fig 5", "UCT x TVET -> RR Pro-Tal vs Pro-Gov (E2)", pick(f5_2, "INT", "RRaoggovdiff", "Estimate2"), "-16.7 pp [-29.8, -3.5]"),
  list("Fig 5", "UCT within TVET control -> RR (E2)", pick(f5_2, "UCTONLY", "RRaoggovdiff", "Estimate2"), "10.8 pp [1.4, 20.2]"),
  list("Fig 6", "UCT -> violence justified, defend family (E2)", pick(VioAtt2Allplot$data, "UCT", "viojustfamilyharm"), "7.7 pp [1, 14.3]"),
  list("Fig 6", "UCT -> violence justified, defend assets (E2)", pick(VioAtt2Allplot$data, "UCT", "viojuststeal"), "7.6 pp [0.9, 14.3]"),
  list("Fig 6", "UCT -> disputes with neighbor (E2)", pick(VioBeh2Allplot$data, "UCT", "viouseneighbor"), "0.07 [0.02, 0.13]"),
  list("Fig 6", "UCT -> disputes with leader (E2)", pick(VioBeh2Allplot$data, "UCT", "viouseleader"), "0.05 [0.01, 0.09]"))
rep_tab <- do.call(rbind, lapply(rep_rows, function(r) data.frame(Figure = r[[1]], Estimand = r[[2]],
  Reproduced = sprintf("%.3f [%.3f, %.3f]", r[[3]]$Mean, r[[3]]$CIL, r[[3]]$CIU), Published_in_text = r[[4]])))
write.csv(rep_tab, file.path(OUT, "tables/replication_main.csv"), row.names = FALSE)
print(rep_tab)
