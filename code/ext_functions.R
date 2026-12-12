###########################################################
# Extension helpers for the replication of
# Lyall, Zhou and Imai (2020, APSR)
# Written for POLS GU4724 replication assignment
###########################################################

# Randomized response constants used by the authors
RR_P1 <- 1/6; RR_P0 <- 1/6
PROGOV <- c("RR1", "RR2", "RR3", "RR4", "RR5")
PROTAL <- c("RR7", "RR8", "RR9", "RR10")

# Per-item randomized-response transformation, then the
# Pro-Taliban minus Pro-Government index for each respondent.
# Item means are averaged within each side, as in the authors' index.
rr_versus_index <- function(d, p1 = RR_P1, p0 = RR_P0) {
  tr <- function(x) (x - p1) / (1 - p1 - p0)
  tal <- rowMeans(sapply(PROTAL, function(v) tr(d[[v]])), na.rm = TRUE)
  gov <- rowMeans(sapply(PROGOV, function(v) tr(d[[v]])), na.rm = TRUE)
  out <- tal - gov
  out[is.nan(out)] <- NA
  out
}

# Blocked difference in means (FEDAI eq. 3.10).
# y: outcome (NA for attriters), z: 0/1 assignment, blk: block,
# w: optional unit weights (IPW). Block weights are the number of
# assigned units in the block, which is what the authors use.
blocked_dim <- function(y, z, blk, w = NULL, min_n = 2) {
  if (is.null(w)) w <- rep(1, length(y))
  est <- c(); nb <- c()
  for (b in unique(blk)) {
    i <- blk == b
    ok <- i & !is.na(y)
    n1 <- sum(ok & z == 1); n0 <- sum(ok & z == 0)
    if (n1 < min_n || n0 < min_n) next
    m1 <- weighted.mean(y[ok & z == 1], w[ok & z == 1])
    m0 <- weighted.mean(y[ok & z == 0], w[ok & z == 0])
    est <- c(est, m1 - m0); nb <- c(nb, sum(i))
  }
  sum(est * nb / sum(nb))
}

# Blocked interaction: (TT - CT) - (TC - CC), i.e. the UCT effect
# among TVET-treated minus the UCT effect among TVET-control.
blocked_int <- function(y, uct, tvet, blk, w = NULL, min_n = 2) {
  if (is.null(w)) w <- rep(1, length(y))
  est <- c(); nb <- c()
  for (b in unique(blk)) {
    i <- blk == b; ok <- i & !is.na(y)
    cells <- list(TT = ok & uct == 1 & tvet == 1, CT = ok & uct == 0 & tvet == 1,
                  TC = ok & uct == 1 & tvet == 0, CC = ok & uct == 0 & tvet == 0)
    if (any(sapply(cells, sum) < min_n)) next
    m <- sapply(cells, function(k) weighted.mean(y[k], w[k]))
    est <- c(est, (m["TT"] - m["CT"]) - (m["TC"] - m["CC"])); nb <- c(nb, sum(i))
  }
  sum(est * nb / sum(nb))
}

# Permute a 0/1 assignment within strata (keeps the number treated
# in each stratum fixed, as in a blocked design).
permute_within <- function(z, strata) {
  out <- z
  for (s in unique(strata)) {
    i <- which(strata == s)
    out[i] <- if (length(i) > 1) sample(z[i]) else z[i]
  }
  out
}

# Randomization inference for the sharp null of no effect for any unit.
ri_sharp <- function(y, z, blk, strata, sims = 5000, seed = 4724) {
  set.seed(seed)
  obs <- blocked_dim(y, z, blk)
  dist <- replicate(sims, blocked_dim(y, permute_within(z, strata), blk))
  c(estimate = obs, p_two = mean(abs(dist) >= abs(obs)))
}

# RI for the UCT x TVET interaction (FEDAI ch. 9 logic):
# H0 is a constant UCT effect tau for everyone, set to the estimated
# marginal UCT effect. Impute both potential outcomes, then permute UCT.
ri_interaction <- function(y, uct, tvet, blk, strata, sims = 5000, seed = 4724) {
  set.seed(seed)
  obs <- blocked_int(y, uct, tvet, blk)
  tau <- blocked_dim(y, uct, blk)
  y0 <- y - tau * uct
  dist <- replicate(sims, {
    u <- permute_within(uct, strata)
    blocked_int(y0 + tau * u, u, tvet, blk)
  })
  c(estimate = obs, tau_null = tau, p_two = mean(abs(dist) >= abs(obs)))
}

# Trimming bounds (Lee 2009) and extreme value bounds for a binary
# outcome. Unblocked; assignment probability is close to 1/2 in every block.
bounds_binary <- function(y, z, r) {
  q1 <- mean(r[z == 1]); q0 <- mean(r[z == 0])
  y1 <- y[z == 1 & r == 1]; y0 <- y[z == 0 & r == 1]
  dim <- mean(y1) - mean(y0)
  # extreme value bounds: missing outcomes set to 0 or 1
  m_lo <- (mean(y1) * q1 + 0 * (1 - q1)) - (mean(y0) * q0 + 1 * (1 - q0))
  m_hi <- (mean(y1) * q1 + 1 * (1 - q1)) - (mean(y0) * q0 + 0 * (1 - q0))
  # trimming bounds: trim the arm with the higher reporting rate
  trim_mean <- function(v, share, upper) {
    k <- round(share * length(v)); v <- sort(v, decreasing = upper)
    mean(v[-seq_len(k)])
  }
  if (q1 >= q0) {
    s <- (q1 - q0) / q1
    l_lo <- trim_mean(y1, s, TRUE) - mean(y0); l_hi <- trim_mean(y1, s, FALSE) - mean(y0)
  } else {
    s <- (q0 - q1) / q0
    l_lo <- mean(y1) - trim_mean(y0, s, FALSE); l_hi <- mean(y1) - trim_mean(y0, s, TRUE)
  }
  c(dim = dim, resp_T = q1, resp_C = q0, trim = s,
    lee_lo = l_lo, lee_hi = l_hi, manski_lo = m_lo, manski_hi = m_hi)
}
