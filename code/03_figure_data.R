###########################################################
# 03_figure_data.R
# Saves the randomization distributions behind Table 2 (same seed,
# so the p-values match) for Figure 1 of the essay.
# Run after 02_extensions.R.
###########################################################

ri_dist <- function(y, z, blk, strata, sims = S, seed = 4724) {
  set.seed(seed)
  replicate(sims, blocked_dim(y, permute_within(z, strata), blk))
}
ri_int_dist <- function(y, uct, tvet, blk, strata, sims = S, seed = 4724) {
  set.seed(seed)
  tau <- blocked_dim(y, uct, blk); y0 <- y - tau * uct
  replicate(sims, { u <- permute_within(uct, strata); blocked_int(y0 + tau * u, u, tvet, blk) })
}
st_u1 <- paste(U1$block, U1$tvet); st_u2 <- paste(U2$block, U2$tvet)
dists <- list(
  "TVET -> cash earned (E2)" = ri_dist(E2$pastmonthincome_bi, E2$tvet, E2$block, E2$block),
  "UCT -> RR Pro-Tal vs Pro-Gov (E1)" = ri_dist(U1$rrv, U1$uct, U1$block, st_u1),
  "UCT x TVET -> RR (E2)" = ri_int_dist(U2$rrv, U2$uct, U2$tvet, U2$block, st_u2),
  "UCT within TVET control -> RR (E2)" = ri_dist(U2$y_uo, U2$uct, U2$block, st_u2),
  "UCT -> violence justified, family (E2)" = ri_dist(U2$viojustfamilyharm, U2$uct, U2$block, st_u2),
  "UCT -> disputes with neighbor (E2)" = ri_dist(U2$viouseneighbor, U2$uct, U2$block, st_u2))
ri_long <- do.call(rbind, lapply(names(dists), function(k) data.frame(Estimand = k, draw = dists[[k]])))
write.csv(ri_long, file.path(OUT, "tables/ri_distributions.csv"), row.names = FALSE)
obs <- c(blocked_dim(E2$pastmonthincome_bi, E2$tvet, E2$block), blocked_dim(U1$rrv, U1$uct, U1$block),
         blocked_int(U2$rrv, U2$uct, U2$tvet, U2$block), blocked_dim(U2$y_uo, U2$uct, U2$block),
         blocked_dim(U2$viojustfamilyharm, U2$uct, U2$block), blocked_dim(U2$viouseneighbor, U2$uct, U2$block))
obs_tab <- data.frame(Estimand = names(dists), observed = obs,
                      RI_p = sapply(seq_along(obs), function(i) mean(abs(dists[[i]]) >= abs(obs[i]))))
write.csv(obs_tab, file.path(OUT, "tables/ri_observed.csv"), row.names = FALSE)
print(obs_tab)  # RI_p should equal Table 2
