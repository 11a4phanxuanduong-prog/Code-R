# BÀI THỰC HÀNH: PHÂN TÍCH CHẤT LƯỢNG NƯỚC BẰNG HỒI QUY LOGISTIC
# ==========================================================

# TÓM TẮT BÀI TOÁN:
# Bài thực hành này sử dụng bộ dữ liệu water_potability để dự đoán liệu một mẫu nước có uống được hay không
# dựa trên các chỉ số hóa học và vật lý khác nhau. Chúng ta sẽ sử dụng mô hình hồi quy logistic để
# xây dựng bộ phân loại nhị phân, đánh giá hiệu suất của mô hình và trực quan hóa kết quả.
# Biến mục tiêu: Potability (0 = không uống được, 1 = uống được)

library(readr)
water_potability <- read_csv("C:/Users/asus/Downloads/water_potability.csv")
View(water_potability)

# Xem cấu trúc
str(water_potability)
summary(water_potability)

# Xem vài dòng đầu
head(water_potability)

# Kiểm tra NA
#install.packages("dplyr")
library(dplyr)

water_potability <- water_potability %>%
  mutate(across(everything(),
                ~ ifelse(is.na(.), median(., na.rm = TRUE), .)))

View(water_potability)
# Chuẩn hóa dữ liệu 
water_potability[, -ncol(water_potability)] <- scale(water_potability[, -ncol(water_potability)])

#
table(water_potability$Potability)

# chia train/test
set.seed(123)

index <- sample(1:nrow(water_potability), 0.7*nrow(water_potability))

train <- water_potability[index, ]
test  <- water_potability[-index, ]


prob <- predict(model, test, type = "response")

# thử nhiều ngưỡng
thresholds <- seq(0.1, 0.9, by=0.05)

acc <- sapply(thresholds, function(t){
  pred <- ifelse(prob > t, 1, 0)
  mean(pred == test$Potability)
})

data.frame(thresholds, acc)


# xây dựng mô hình  logistic reesion
model <- glm(Potability ~ ., data = train, family = "binomial")

summary(model)


# Dự đoán
# Dự đoán xác suất
prob <- predict(model, test, type = "response")

# Convert sang 0/1 (ngưỡng 0.5)
pred <- ifelse(prob > 0.5, 1, 0)


#Đánh giá mô hình
conf_mat <- table(Predicted = pred, Actual = test$Potability)

accuracy  <- sum(diag(conf_mat)) / sum(conf_mat)
precision <- conf_mat[2,2] / sum(conf_mat[2,])
recall    <- conf_mat[2,2] / sum(conf_mat[,2])
f1        <- 2 * precision * recall / (precision + recall)

accuracy
precision
recall
f1

# Vẽ ROC Curve
#install.packages("pROC")
library(pROC)

roc_obj <- roc(test$Potability, prob)

plot(roc_obj, main = "ROC Curve")

auc(roc_obj)


library(ggplot2)

# Chuyển confusion matrix sang dataframe
cm <- as.data.frame(conf_mat)

# Đổi tên cột
colnames(cm) <- c("Predicted", "Actual", "Freq")

# Vẽ heatmap
ggplot(cm, aes(x = Actual, y = Predicted, fill = Freq)) +
  geom_tile(color = "black") +
  geom_text(aes(label = Freq), size = 6, fontface = "bold") +
  scale_fill_gradient(low = "white", high = "steelblue") +
  labs(
    title = "Confusion Matrix Heatmap",
    x = "Actual Class",
    y = "Predicted Class"
  ) +
  theme_minimal()
