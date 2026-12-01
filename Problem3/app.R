# (b)
library(shiny)

# KRR 함수 불러오기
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


# UI 정의
ui = fluidPage(
  titlePanel("Kernel Ridge Regression"),
  sidebarLayout(
    sidebarPanel(
      sliderInput("rho", "Kernel parameter (rho):",
                  min = 1,
                  max = 200,
                  value = 10,
                  step = 1),
      sliderInput("lambda", "Penalty parameter (lambda):",
                  min = 0.0001,
                  max = 1,
                  value = 0.0001,
                  step = 0.0001)
    ),

    mainPanel(plotOutput("krrPlot"))
  )
)

# server 정의
server = function(input, output){
  output$krrPlot = renderPlot({

    fit = krr_fit(X, y, rho = input$rho, lambda = input$lambda)

    y_pred = predict(fit, X_new)

    plot(X[, 1], y, pch = 16, color = "gray", xlab = "x", ylab = "y",
         main = "Kernel Ridge Regression")

    # 실제 함수
    lines(X_new[, 1], ftrue(X_new[, 1]),
          col = "red", lwd = 2)

    # KRR 추정 함수
    lines(X_new[, 1], y_pred,
          col = 'blue', lwd = 2)

    # 범례
    legend("topright",
           legend = c("Observed Data",
                      "True Function",
                      "KRR Fit"),
           col = c("black", "red", "blue"),
           pch = c(16, NA, NA),
           lty = c(NA, 1, 1))
  })
}
shinyApp(ui = ui, server = server)
