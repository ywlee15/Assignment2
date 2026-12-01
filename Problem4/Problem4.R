# (a)

# 데이터 불러오기
data("iris")
head(iris)

# 데이터 분할
set.seed(1)
n = nrow(iris)

train_idx = sample(1:n, size = 0.7 * n)

train_data = iris[train_idx, ]
test_data = iris[-train_idx, ]

# 데이터 크기 확인
dim(train_data)
dim(test_data)

# csv 파일로 저장
write.csv(train_data, "train.csv", row.names = FALSE)
write.csv(test_data, "test.csv", row.names = FALSE)




# (b)
library(reticulate)
use_virtualenv("r-reticulate", required = TRUE)
py_config()

py_install(c("pandas", "scikit-learn"), envname = "r-reticulate")


# python 코드 작성
python_code = "
import pandas as pd
from sklearn.ensemble import RandomForestClassifier

# 데이터 불러오기
train = pd.read_csv('train.csv')
test = pd.read_csv('test.csv')

# 설명변수와 반응변수 설정
X_train = train.drop(columns = ['Species'])
y_train = train['Species']

X_test = test.drop(columns = ['Species'])
y_test = test['Species']

# Random Forest 모형 생성
rf = RandomForestClassifier(n_estimators = 100, random_state = 123)

# 모형 적합
rf.fit(X_train, y_train)

# 예측
y_pred = rf.predict(X_test)
print(y_pred)
"
# python 코드 실행
py_run_string(python_code)


# Python 예측 결과를 R로 가져오기
y_pred = py$y_pred

print(y_pred)



# (c)
library(ggplot2)

# 실제값과 예측값
y_true = test_data$Species
y_pred = factor(y_pred, levels = levels(iris$Species))

# Confusion Matrix
cm = table(Actual = y_true, Predicted = y_pred)
print(cm)

# Accuracy 계산
accuracy = sum(diag(cm)) / sum(cm)
print(accuracy)

# Confusion matrix를 df로 변환
cm_df = as.data.frame(cm)
cm_df

# Confusion matrix 시각화
ggplot(cm_df,
       aes(x = Predicted,
           y = Actual)) +
  geom_point(aes(size = Freq),
             color = "steelblue") +
  geom_text(aes(label = Freq)) +
  scale_size_area(max_size = 20) +
  labs(title = "Confusion Matrix",
       x = "Predicted Class",
       y = "Actual Class",
       size = "Frequency") +
  theme_bw()
