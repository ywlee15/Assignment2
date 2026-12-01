# (a)
kernel_R = function(X, rho = 1){
  n = nrow(X)
  K = matrix(0, ncol = n, nrow = n)

  for (i in 1:n)
    for (j in 1:n)
      K[i, j] = exp(-rho * sum((X[i, ] - X[j, ])^2))

  return(K)
}
