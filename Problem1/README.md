
# KRR

## Description

KRR is an R package for fitting kernel ridge regression models using the
Gaussian kernel and predicting response values for new data.

## Installation

``` r
devtools::install_github("ywlee15/Problem1")
```

## Example

### 1. Simulation of regression data

Generate 150 observations from a nonlinear regression function with
normally distributed errors.

``` r
library(Problem1)

set.seed(1)

n = 150
X = matrix(runif(n, -1, 1), ncol = 1)

ftrue = function(x) sin(2*pi*x) + 0.5*cos(4*pi*x)

y = ftrue(X[,1]) + rnorm(n, sd = 0.1)

plot(X, y)
```

![](README_files/figure-gfm/unnamed-chunk-2-1.png)<!-- -->

### 2. Fit a KRR model

Fit a kernel ridge regression model using rho = 10 and lambda = 0.0001.

``` r
fit = krr_fit(X, y, rho = 10, lambda = 0.0001)

head(fit$coefficients)
```

    ## [1]  372.9442 -141.3360 -317.3136  560.7504 -697.7793 -190.7457

``` r
head(fit$fitted_values)
```

    ##            [,1]
    ## [1,]  0.2606912
    ## [2,] -1.5282368
    ## [3,]  0.6960697
    ## [4,] -1.2985629
    ## [5,]  0.7558477
    ## [6,] -1.4109752

### 3. Prediction

Generate 300 new observations and calculate the predicted response
values.

``` r
n_new = 300
X_new = matrix(seq(-1, 1, len = n_new), ncol = 1)

y_pred = predict(fit, X_new)

head(y_pred)
```

    ##           [,1]
    ## [1,] 0.5042346
    ## [2,] 0.5530159
    ## [3,] 0.5968205
    ## [4,] 0.6357101
    ## [5,] 0.6697731
    ## [6,] 0.6991238

### 4. Visualization

Compare the observed data, true regression function, and KRR
predictions.

``` r
plot(X[,1], y,
     main = "Kernel Ridge Regression",
     xlab = "x",
     ylab = "y",
     pch = 16,
     col = "gray")

lines(X_new[,1], ftrue(X_new[,1]),
      col = "red", lwd = 2, lty = 2)

lines(X_new[,1], y_pred,
      col = "blue", lwd = 2)

legend("topright",
       legend = c("True function", "KRR prediction"),
       col = c("red", "blue"),
       lty = c(2, 1),
       lwd = 2)
```

![](README_files/figure-gfm/unnamed-chunk-5-1.png)<!-- -->

## Interpretation

The KRR model estimates a nonlinear regression function using the
Gaussian kernel. The parameter rho controls the kernel similarity, while
lambda controls the degree of regularization.
