times <- seq(0, 12, by = 0.1)
m <- numeric(length(times))
m[1] <- 5

beta <- 0.35

for (i in 2:length(times)) {
  dt <- times[i] - times[i - 1]
  alpha <- ifelse(times[i - 1] >= 2 & times[i - 1] <= 6, 18, 2)
  dm <- alpha - beta * m[i - 1]
  m[i] <- max(m[i - 1] + dm * dt, 0)
}

plot(times, m, type = "l", lwd = 2,
     xlab = "Time",
     ylab = "Transcript abundance",
     main = "Production-decay expression dynamics")
