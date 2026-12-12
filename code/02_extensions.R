###########################################################
# 02_extensions.R
# Extensions to Lyall, Zhou and Imai (2020, APSR)
# Run after 01_replicate_paper.R (needs investbase, investend,
# investend2 and the authors' estimates in memory).
# OUT is the folder for tables.
###########################################################

source("code/ext_functions.R")
if (!exists("OUT")) OUT <- "output"
dir.create(file.path(OUT, "tables"), recursive = TRUE, showWarnings = FALSE)
S <- 5000  # simulated random assignments for randomization inference

# ---- 0. Analysis data ------------------------------------------------
prep <- function(d) {
  d$tvet <- as.integer(d$TVETassign == "TREAT")
  d$uct  <- ifelse(is.na(d$UCTassign), NA, as.integer(d$UCTassign == "TREAT"))
  d$rrv  <- rr_versus_index(d)            # Pro-Taliban minus Pro-Gov RR index
  d$resp <- as.integer(!is.na(d$accuracy)) # completed the endline survey
  d
}
# Baseline covariates. The panel files are row-aligned across waves
# (reg_no is not unique in the anonymized data), so we bind by position.
stopifnot(identical(investbase$block, investend2$block), identical(investbase$age, investend$age))
b <- investbase
cov <- data.frame(b_educ = b$education.base, b_age = b$age, b_female = b$female,
  b_displaced = b$displacement, b_married = b$married.base, b_hhsize = b$householdsize.base,
  b_assets = b$personalassets, b_income = b$pastmonthincome_bi,
  b_pashtun = as.integer(b$ethnicity.base == "Pashtoon"),
  b_student = as.integer(b$employmentstatus == "Student"))
for (v in names(cov)) if (any(is.na(cov[[v]]))) {          # mean-impute + missing flag
  cov[[paste0(v, "_na")]] <- as.integer(is.na(cov[[v]]))
  cov[[v]][is.na(cov[[v]])] <- mean(cov[[v]], na.rm = TRUE)
}
covs <- names(cov)[sapply(cov, function(x) length(unique(x)) > 1)]
E1 <- cbind(prep(investend), cov);  E2 <- cbind(prep(investend2), cov)
U1 <- E1[!is.na(E1$uct), ];         U2 <- E2[!is.na(E2$uct), ]
U2$y_uo <- ifelse(U2$tvet == 0, U2$rrv, NA)  # UCT effect within TVET control
st_u1 <- paste(U1$block, U1$tvet); st_u2 <- paste(U2$block, U2$tvet)

# ---- 0b. Randomization check (FEDAI ch. 4) -------------------------
# Do baseline covariates jointly predict assignment? F-test of the
# covariates in a regression of assignment on block dummies, with an RI
# p-value from simulated random assignments that follow the design.
bal_f <- function(d, z) {
  d$z <- z
  r <- lm(z ~ factor(block), d)
  f <- lm(as.formula(paste("z ~ factor(block) +", paste(covs, collapse = "+"))), d)
  anova(r, f)$F[2]
}
bal_ri <- function(d, z, strata, sims = 1000, seed = 4724) {
  set.seed(seed); obs <- bal_f(d, z)
  dist <- replicate(sims, bal_f(d, permute_within(z, strata)))
  c(F = obs, RI_p = mean(dist >= obs))
}
bal_tab <- rbind(
  data.frame(Assignment = "TVET (all 2,597 subjects)", t(bal_ri(E1, E1$tvet, E1$block))),
  data.frame(Assignment = "UCT (1,168 subjects)", t(bal_ri(U1, U1$uct, paste(U1$block, U1$tvet)))))
bal_tab[-1] <- round(bal_tab[-1], 3)
write.csv(bal_tab, file.path(OUT, "tables/balance_check.csv"), row.names = FALSE)
print(bal_tab)

# ---- 1. Randomization inference -----------------------------------
# TVET permuted within block; UCT permuted within block x TVET status
# (UCT was re-randomized blocking on TVET status and gender).
pn <- function(m, se) 2 * (1 - pnorm(abs(m / se)))
g  <- function(tab, grp, est) unlist(tab[tab$Group == grp & tab$Estimate2 == est, c("Mean", "SE")])
gq <- function(p, grp, q) unlist(p$data[p$data$Group == grp & p$data$Question == q, c("Mean", "SE")])
f5_1 <- combineplot.ITTend1allplot; f5_2 <- combineplot.ITTend2allplot
ri_int <- ri_interaction(U2$rrv, U2$uct, U2$tvet, U2$block, st_u2, S)
rows <- list(
  list("TVET -> cash earned (E2)", gq(ITTend2all_econ1aplot, "TVET", "pastmonthincome_bi"),
       ri_sharp(E2$pastmonthincome_bi, E2$tvet, E2$block, E2$block, S)),
  list("UCT -> RR Pro-Tal vs Pro-Gov (E1)", g(f5_1, "UCT", "RRaoggovdiff"),
       ri_sharp(U1$rrv, U1$uct, U1$block, st_u1, S)),
  list("UCT x TVET -> RR (E2)", g(f5_2, "INT", "RRaoggovdiff"), ri_int[c("estimate", "p_two")]),
  list("UCT within TVET control -> RR (E2)", g(f5_2, "UCTONLY", "RRaoggovdiff"),
       ri_sharp(U2$y_uo, U2$uct, U2$block, st_u2, S)),
  list("UCT -> violence justified, family (E2)", gq(VioAtt2Allplot, "UCT", "viojustfamilyharm"),
       ri_sharp(U2$viojustfamilyharm, U2$uct, U2$block, st_u2, S)),
  list("UCT -> disputes with neighbor (E2)", gq(VioBeh2Allplot, "UCT", "viouseneighbor"),
       ri_sharp(U2$viouseneighbor, U2$uct, U2$block, st_u2, S)))
ri_tab <- do.call(rbind, lapply(rows, function(r) data.frame(Estimand = r[[1]],
  Authors_est = r[[2]][1], Authors_SE = r[[2]][2], Normal_p = pn(r[[2]][1], r[[2]][2]),
  Own_est = r[[3]][1], RI_p = r[[3]][2])))
ri_tab[-1] <- round(ri_tab[-1], 3); rownames(ri_tab) <- NULL
write.csv(ri_tab, file.path(OUT, "tables/ext1_randomization_inference.csv"), row.names = FALSE)
cat("Constant UCT effect imposed under H0 (interaction test):", round(ri_int["tau_null"], 3), "\n")

# ---- 2a. Differential attrition --------------------------------------
# Does assignment interact with baseline covariates in predicting response?
f_stat <- function(d, z) {
  d$z <- z
  r <- as.formula(paste("resp ~ factor(block) + z +", paste(covs, collapse = "+")))
  f <- as.formula(paste("resp ~ factor(block) + z*(", paste(covs, collapse = "+"), ")"))
  anova(lm(r, d), lm(f, d))$F[2]
}
ri_f <- function(d, z, strata, sims = 1000, seed = 4724) {
  set.seed(seed); obs <- f_stat(d, z)
  dist <- replicate(sims, f_stat(d, permute_within(z, strata)))
  c(F = obs, RI_p = mean(dist >= obs))
}
att <- function(lab, d, z, strata) data.frame(Test = lab, RespT = mean(d$resp[z == 1]),
  RespC = mean(d$resp[z == 0]), RespDiff_blocked = blocked_dim(d$resp, z, d$block), t(ri_f(d, z, strata)))
att_tab <- rbind(att("TVET (E1)", E1, E1$tvet, E1$block), att("TVET (E2)", E2, E2$tvet, E2$block),
                 att("UCT (E1)", U1, U1$uct, st_u1),      att("UCT (E2)", U2, U2$uct, st_u2))
att_tab[-1] <- round(att_tab[-1], 3)
write.csv(att_tab, file.path(OUT, "tables/ext2a_differential_attrition.csv"), row.names = FALSE)

# Which baseline traits predict response? (pooled, for the text)
resp_fit <- lm(as.formula(paste("resp ~ factor(block) +", paste(covs, collapse = "+"))), data = E2)
cf <- summary(resp_fit)$coefficients
resp_coef <- round(cf[intersect(covs, rownames(cf)), c(1, 4)], 3)
write.csv(resp_coef, file.path(OUT, "tables/ext2a_response_predictors_E2.csv"))

# ---- 2b. Inverse probability weighting under MIPO|X (FEDAI ch. 7) ----
# Response propensity from baseline covariates + block, fit within each
# assignment cell; respondents weighted by 1 / p (p floored at 0.05).
ipw <- function(d, cell) {
  p <- rep(NA, nrow(d))
  for (k in unique(cell)) {
    i <- cell == k
    m <- suppressWarnings(glm(as.formula(paste("resp ~ factor(block) +", paste(covs, collapse = "+"))),
                              data = d[i, ], family = binomial))
    p[i] <- predict(m, type = "response")
  }
  1 / pmax(p, 0.05)
}
E2$w <- ipw(E2, E2$tvet); U1$w <- ipw(U1, paste(U1$uct, U1$tvet)); U2$w <- ipw(U2, paste(U2$uct, U2$tvet))
ipw_tab <- data.frame(Estimand = ri_tab$Estimand,
  Unweighted = c(blocked_dim(E2$pastmonthincome_bi, E2$tvet, E2$block), blocked_dim(U1$rrv, U1$uct, U1$block),
    blocked_int(U2$rrv, U2$uct, U2$tvet, U2$block), blocked_dim(U2$y_uo, U2$uct, U2$block),
    blocked_dim(U2$viojustfamilyharm, U2$uct, U2$block), blocked_dim(U2$viouseneighbor, U2$uct, U2$block)),
  IPW = c(blocked_dim(E2$pastmonthincome_bi, E2$tvet, E2$block, E2$w), blocked_dim(U1$rrv, U1$uct, U1$block, U1$w),
    blocked_int(U2$rrv, U2$uct, U2$tvet, U2$block, U2$w), blocked_dim(U2$y_uo, U2$uct, U2$block, U2$w),
    blocked_dim(U2$viojustfamilyharm, U2$uct, U2$block, U2$w), blocked_dim(U2$viouseneighbor, U2$uct, U2$block, U2$w)))
ipw_tab[-1] <- round(ipw_tab[-1], 3)
write.csv(ipw_tab, file.path(OUT, "tables/ext2b_ipw.csv"), row.names = FALSE)
cat("IPW weights among E2 respondents (TVET model):", round(range(E2$w[E2$resp == 1]), 2), "\n")

# ---- 2c. Trimming bounds and extreme value bounds (FEDAI 7.4) --------
obs_r <- function(d, y) as.integer(d$resp == 1 & !is.na(d[[y]]))
bd <- rbind(
  data.frame(Estimand = "TVET -> cash earned (E2)",
             t(bounds_binary(E2$pastmonthincome_bi, E2$tvet, obs_r(E2, "pastmonthincome_bi")))),
  data.frame(Estimand = "UCT -> violence justified, family (E2)",
             t(bounds_binary(U2$viojustfamilyharm, U2$uct, obs_r(U2, "viojustfamilyharm")))))
bd[-1] <- round(bd[-1], 3)
write.csv(bd, file.path(OUT, "tables/ext2c_bounds.csv"), row.names = FALSE)

# ---- 3. CACE and sensitivity to excludability violations (FEDAI ch. 5)
# D = any M-Paisa account activity (UCTactivity), the authors' compliance
# measure in SI S16. One-sided noncompliance: controls cannot receive cash.
# If assignment alone shifts Never-Takers by delta, then
# CACE(delta) = (ITT - (1 - ITT_D) * delta) / ITT_D.
cace_row <- function(d, y, lab) {
  d$D <- ifelse(d$uct == 0, 0, d$UCTactivity)
  yy <- ifelse(is.na(d$D), NA, d[[y]])
  itt <- blocked_dim(yy, d$uct, d$block)
  itt_d <- blocked_dim(ifelse(is.na(yy), NA, d$D), d$uct, d$block)
  data.frame(Estimand = lab, ITT = itt, ITT_D = itt_d, CACE = itt / itt_d,
             delta_that_zeroes_CACE = itt / (1 - itt_d))
}
cace_tab <- rbind(cace_row(U1, "rrv", "UCT -> RR Pro-Tal vs Pro-Gov (E1)"),
                  cace_row(U2[U2$tvet == 0, ], "rrv", "UCT within TVET control -> RR (E2)"),
                  cace_row(U2, "viojustfamilyharm", "UCT -> violence justified, family (E2)"))
cace_tab[-1] <- round(cace_tab[-1], 3)
write.csv(cace_tab, file.path(OUT, "tables/ext3_cace.csv"), row.names = FALSE)
deltas <- seq(-0.10, 0.10, by = 0.025)
sens <- do.call(rbind, lapply(seq_len(nrow(cace_tab)), function(k) data.frame(
  Estimand = cace_tab$Estimand[k], delta = deltas,
  CACE = round((cace_tab$ITT[k] - (1 - cace_tab$ITT_D[k]) * deltas) / cace_tab$ITT_D[k], 3))))
write.csv(sens, file.path(OUT, "tables/ext3_cace_sensitivity.csv"), row.names = FALSE)

print(ri_tab); print(att_tab); print(resp_coef); print(ipw_tab); print(bd); print(cace_tab)
