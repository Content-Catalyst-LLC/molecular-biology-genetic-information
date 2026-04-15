time_h <- c(0, 1, 2, 3, 4)
expr <- c(100, 70, 50, 35, 25)

fit <- lm(log(expr) ~ time_h)

k_est <- -coef(fit)[["time_h"]]
m0_est <- exp(coef(fit)[["(Intercept)"]])
half_life <- log(2) / k_est

cat("Estimated decay constant k:", round(k_est, 4), "\n")
cat("Estimated initial expression m0:", round(m0_est, 2), "\n")
cat("Estimated half-life:", round(half_life, 2), "hours\n")

pred <- exp(predict(fit))

plot(time_h, expr,
     pch = 19,
     xlab = "Time (hours)",
     ylab = "Transcript abundance",
     main = "Observed and fitted transcript decay")
lines(time_h, pred, lwd = 2)
