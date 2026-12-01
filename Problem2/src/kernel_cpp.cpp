#include <Rcpp.h>
#include <cmath>
using namespace Rcpp;


// [[Rcpp::export]]
NumericMatrix kernel_cpp(NumericMatrix X, double rho = 1){

  int n = X.nrow();
  int d = X.ncol();

  NumericMatrix K(n, n);

  for (int i = 0; i < n; i++){
    for(int j = 0; j < n; j++){

      double sum_sq = 0.0;

      for (int k = 0; k < d; k++){
        sum_sq += pow(X(i, k) - X(j, k), 2);
      }

      K(i, j) = std::exp(-rho * sum_sq);
    }
  }
  return K;
}
