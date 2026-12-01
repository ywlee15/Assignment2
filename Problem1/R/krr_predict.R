#' Kernel Ridge Regression Prediction
#'
#' @description
#' Predicts response values for new data using a fitted
#' kernel ridge regression model.
#'
#' @param object A fitted object of class "krr".
#' @param X_new A matrix of new predictors.
#' @param ... Additional arguments.
#'
#' @return A matrix of predicted response values.
#'
#' @name predict
#' @importFrom stats predict
#' @export
predict.krr = function(object, X_new, ...){
  X = object$X
  n = nrow(X)

  n_new = nrow(X_new)
  K_new = matrix(0, ncol = n, nrow = n_new)

  for(i in 1:n_new)
    for(j in 1:n)
      K_new[i, j] = exp(- object$rho *
                          sum((X_new[i, ] - X[j, ])^2))

  pred_values = K_new %*% object$coefficients

  return(pred_values)
}
