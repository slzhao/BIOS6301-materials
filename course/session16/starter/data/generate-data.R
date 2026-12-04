# Synthetic teaching data; no patient records.
# Run from this data directory to regenerate both CSV inputs.
set.seed(6301)
n <- 80
trial <- data.frame(id = sprintf("P%03d", seq_len(n)),
  arm = factor(rep(c("Control", "Treatment"), each = n / 2)),
  age = round(rnorm(n, 60, 9)), sbp_0 = rnorm(n, 145, 12))
trial$sbp_12 <- 25 + .8 * trial$sbp_0 + .1 * (trial$age - 60) -
  7 * (trial$arm == "Treatment") + rnorm(n, 0, 7)
write.csv(trial[, c("id", "arm", "age", "sbp_0")], "participants.csv", row.names = FALSE)
write.csv(trial[rev(seq_len(n)), c("id", "sbp_12")], "followup.csv", row.names = FALSE)
