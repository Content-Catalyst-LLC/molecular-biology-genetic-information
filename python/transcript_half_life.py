import numpy as np

time_h = np.array([0, 1, 2, 3, 4], dtype=float)
expr = np.array([100, 70, 50, 35, 25], dtype=float)

coef = np.polyfit(time_h, np.log(expr), 1)
slope, intercept = coef[0], coef[1]

k_est = -slope
m0_est = np.exp(intercept)
half_life = np.log(2) / k_est

print("Estimated decay constant k:", round(k_est, 4))
print("Estimated initial expression m0:", round(m0_est, 2))
print("Estimated half-life:", round(half_life, 2), "hours")
