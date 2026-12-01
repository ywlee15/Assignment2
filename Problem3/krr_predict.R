predict.krr = function(object, X_new, ...){

  X = object$X

  n = nrow(X)
  n_new = nrow(X_new)

  K_new = matrix(0, ncol = n, nrow = n_new)

  for(i in 1:n_new){
    for(j in 1:n){
      K_new[i,j] = exp(-object$rho *
                         sum((X_new[i,] - X[j,])^2))
    }
  }

  pred_values = K_new %*% object$coefficients

  return(pred_values)
}
