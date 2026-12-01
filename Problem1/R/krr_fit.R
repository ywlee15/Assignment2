#' Kernel Ridge Regression Fit
#'
#' @description
#' Fits a kernel ridge regression model using the Gaussian kernel.
#'
#' @param X A matrix of training predictors.
#' @param y A vector of response values.
#' @param rho A Gaussian kernel parameter.
#' @param lambda A regularization parameter.
#'
#' @return An object of class "krr" containing coefficients,
#' fitted values, rho, lambda, X, and y.
#'
#' @name fit
#' @export
krr_fit = function(X, y, rho = 1, lambda = 0.0001){
  n = nrow(X)
  K = matrix(0, ncol = n, nrow = n)

  for(i in 1:n)
    for(j in 1:n)
      K[i, j] = exp(- rho * sum((X[i, ] - X[j, ])^2))

  coef_hat = solve(K + diag(lambda, n), y)

  rslt = list("coefficients" = coef_hat,
              "fitted_values" = K %*% coef_hat,
              "rho" = rho,
              "X" = X,
              "y" = y)

  class(rslt) = "krr"

  return(rslt)
}
