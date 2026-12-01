# (a)
## 데이터 시뮬레이션
set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
ftrue = function(x) sin(2*pi*x) + 0.5 * cos(8*pi*x)
y = ftrue(X[, 1]) + rnorm(n, sd = 0.1)

# 함수 시각화
n_new = 300
X_new = matrix(seq(-1, 1, length.out = n_new), ncol = 1)


# 데이터 시각화
plot(X[,1], y,
     pch = 16,
     col = "gray",
     xlab = "x",
     ylab = "y",
     main = "Simulated Data and True Function")

# 실제 함수 시각화
lines(X_new[,1], ftrue(X_new[,1]),
      col = "red", lwd = 2)
