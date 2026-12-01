# (c)
library(Rcpp)
library(microbenchmark)

source("R/kernel_R.R")
sourceCpp("src/kernel_cpp.cpp")

## 데이터 생성
set.seed(1)
n = 1000
X = matrix(runif(n, 0, 1), ncol = 1)
rho = 1


## 두 함수의 계산 결과 비교
K_R = kernel_R(X, rho)
K_cpp = kernel_cpp(X, rho)

print(all.equal(K_R, K_cpp))


## 50회 반복실행 계산시간 비교
result = microbenchmark(
  R = kernel_R(X, rho),
  Rcpp = kernel_cpp(X, rho),
  times = 50,
  unit = "ms"
)

print(result)

## => R보다 Rcpp 계산시간이 훨씬 짧음


# (d)
## 실행시간 비교표 생성
result_table = summary(result, unit = "ms")

result_table = result_table[, c("expr", "min", "mean",
                                "median", "max", "neval")]

colnames(result_table) = c("Method", "Min", "Mean",
                           "Median", "Max", "Repetitions")

# 평균 실행시간 비교
speedup = result_table$Mean[result_table$Method == "R"] /
  result_table$Mean[result_table$Method == "Rcpp"]


result_table[, 2:5] = round(result_table[, 2:5], 3)

print(result_table)
print(speedup)

# csv 파일로 저장
write.csv(result_table,
          "benchmark_result.csv",
          row.names = FALSE)
