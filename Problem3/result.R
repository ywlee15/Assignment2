# 1. rho의 역할
## Gaussian kernel의 폭를 결정하는 파라미터
## rho가 작을수록 관측치 범위가 넓어지고,
## rho가 커질수록 관측치 범위가 좁아져 실제 함수의 변화를 세밀하게 반영 가능
## => 따라서, rho가 지나치게 작으면 과소적합, 지나치게 크면 과적합이 발생할 수 있다.


# 2. labmda의 역할
## lambda는 정규화 강도를 조절하는 파라미터
## lambda가 작을수록 penalty 감소하여 관측 데이터에 유연하게 적합
## lambda가 커질수록 penalty 증가하여 모형 복잡도 감소
## => 따라서, lambda가 지나치게 작으면 과적합, 지나치게 크면 과소적합이 발생할 수 있다.


## 적절한 파라미터: rho = 100, lambda  = 0.01

# 시각화

source("krr_fit.R")
source("krr_predict.R")

# 데이터 시뮬레이션
set.seed(1)
n = 150
X = matrix(runif(n, -1, 1), ncol = 1)
ftrue = function(x) sin(2*pi*x) + 0.5*cos(8*pi*x)
y = ftrue(X[,1]) + rnorm(n, sd = 0.1)

# 새로운 데이터 생성
n_new = 300
X_new = matrix(seq(-1, 1, length.out = n_new),
               ncol = 1)

# 적절한 파라미터 선정
rho = 100
lambda = 0.01

# KRR 적합
fit = krr_fit(X, y, rho = rho, lambda = lambda)

# 예측
y_pred = predict(fit, X_new)

# 관측 데이터 시각화
plot(X[,1], y,
     pch = 16,
     col = "black",
     xlab = "x",
     ylab = "y",
     xlim = c(-1, 1),
     ylim = range(y, ftrue(X_new[,1]), y_pred),
     main = paste("KRR Fit: rho =", rho,
                  ", lambda =", lambda))

# 실제 함수
lines(X_new[,1], ftrue(X_new[,1]),
      col = "red", lwd = 2)

# KRR 추정 함수
lines(X_new[,1], y_pred,
      col = "blue", lwd = 2)

# 범례
legend("topright",
       legend = c("Observed Data",
                  "True Function",
                  "KRR Fit"),
       col = c("black", "red", "blue"),
       pch = c(16, NA, NA),
       lty = c(NA, 1, 1),
       cex = 0.7,
       seg.len = 1,
       x.intersp = 1,
       y.intersp = 1.2)
