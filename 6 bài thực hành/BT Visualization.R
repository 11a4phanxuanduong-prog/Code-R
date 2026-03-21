## Bài tập thực hành

# ==================================================
# --------------------------------------------------

# bài tập 1 : Bar Chart
# --------------------------------------------------


# Yêu cầu:
# 1. Vẽ bar chart cơ bản
# 2. Thêm tiêu đề "Điểm thi của bạn"
# 3. Tô màu khác nhau cho mỗi môn
# 4. Thêm giá trị điểm lên đầu mỗi cột
# 5. Vẽ bar chart ngang

subjects <- c("Toán", "Lý", "Hóa", "Văn", "Anh")
scores <- c(8, 7.5, 9, 8.5, 7)

# vẽ biểu đồ
bars <- barplot(scores,
                names.arg = subjects,
                main = "Điểm thi của bạn",
                col = c("red","blue","green","orange","pink"),
                ylim = c(0,10))

# thêm giá trị lên đầu cột
text(bars, scores, labels = scores, pos = 3)

# 5. Vẽ bar chart ngang
barplot(scores,
        names.arg = subjects,
        main = "Điểm thi của bạn",
        col = c("red","blue","green","orange","pink"),
        horiz = TRUE)
# ------------------------------------------------------------------------------


# Bài tập 2: Histogram
# ------------------------------------------------------------------------------

# Tạo dữ liệu: Điểm thi của 100 sinh viên
set.seed(2024)
exam_scores <- rnorm(100, mean = 70, sd = 10)

# Yêu cầu:
# 1. Vẽ histogram với 10 bins
# 2. Thêm tiêu đề và nhãn trục phù hợp
# 3. Tô màu xanh lam
# 4. Thêm đường thẳng đứng màu đỏ tại vị trí điểm trung bình

set.seed(2024)
exam_scores <- rnorm(100, mean = 70, sd = 10)

hist(exam_scores,
     breaks = 10,
     main = "Phân bố điểm thi",
     xlab = "Điểm",
     ylab = "Số sinh viên",
     col = "blue")
# thêm đường viền màu đỏ
abline(v = mean(exam_scores), col = "red", lwd = 2)

#5. Vẽ histogram khác với 20 bins, so sánh sự khác biệt
hist(exam_scores,
     breaks = 20,
     main = "Histogram với 20 bins",
     xlab = "Điểm",
     col = "blue")
# ------------------------------------------------------------------------------

# Bài tập 3: Box Plot
# ------------------------------------------------------------------------------

# Sử dụng dữ liệu iris

# Yêu cầu:
# 1. Vẽ box plot so sánh Petal.Length giữa 3 loài
# 2. Tô màu khác nhau cho mỗi loài
# 3. Thêm tiêu đề phù hợp

boxplot(Petal.Length ~ Species, # công thức tính ngường của biểu đồ boxplot
        data = iris,
        col = c("red", "blue", "green"),
        main = "So sánh Petal Length giữa các loài Iris",
        xlab = "Loài",
        ylab = "Petal Length")


# 4. Nhìn vào biểu đồ và trả lời:
#    - Loài nào có petal dài nhất?
# loài virginica
#    - Loài nào có độ biến thiên lớn nhất?
# loài virginica
#    - Có outliers không? Ở loài nào?
# có  setosa và versicolor

# ------------------------------------------------------------------------------
# Bài tập 4: Scatter Plot
# ------------------------------------------------------------------------------

# Sử dụng dữ liệu mtcars

# Yêu cầu:
# 1. Vẽ scatter plot giữa hp (horsepower) và mpg
# 2. Tô màu các điểm theo số cy-lanh (cyl)
# 3. Thêm đường hồi quy tuyến tính
# 4. Thêm legend giải thích màu
# 5. Nhận xét về mối quan hệ giữa hp và mpg

# ------------------------------------------------------------------------------colors <- c("red","blue","green")
colors <- c("red","blue","green")

plot(mtcars$hp, mtcars$mpg,
     col = colors[as.factor(mtcars$cyl)],
     pch = 19,
     xlab = "Horsepower (hp)",
     ylab = "Miles per Gallon (mpg)",
     main = "Quan hệ giữa HP và MPG")

# đường hồi quy
abline(lm(mpg ~ hp, data = mtcars), col = "black", lwd = 2)

# legend
legend("topright",
       legend = c("4 cyl","6 cyl","10 cyl"),
       col = colors,
       pch = 1)


# Bài tập 5: Nhiều biểu đồ
# ------------------------------------------------------------------------------

# Sử dụng dữ liệu mtcars

# Yêu cầu:
# Tạo một figure với 4 biểu đồ (2x2) để phân tích biến hp:
# 1. Histogram của hp
# 2. Box plot của hp
# 3. Box plot so sánh hp theo cyl
# 4. Scatter plot hp vs mpg

par(mfrow = c(2,2))

# 1. Histogram hp
hist(mtcars$hp,
     main = "Histogram Horsepower",
     xlab = "hp",
     col = "skyblue")

# 2. Boxplot hp
boxplot(mtcars$hp,
        main = "Boxplot Horsepower",
        col = "orange")

# 3. Boxplot hp theo cyl
boxplot(hp ~ cyl,
        data = mtcars,
        main = "Horsepower theo số xi-lanh",
        col = c("red","blue","green"))

# 4. Scatter plot hp vs mpg
plot(mtcars$hp, mtcars$mpg,
     main = "HP vs MPG",
     xlab = "hp",
     ylab = "mpg",
     pch = 19,
     col = "purple")





# ------------------------------------------------------------------------------
# Bài tập 6: Tổng hợp
# ------------------------------------------------------------------------------
par(mfrow = c(1,1))
# Tạo dữ liệu bán hàng của 4 quý
Q1 <- c(100, 120, 110, 130)
Q2 <- c(150, 140, 160, 155)
Q3 <- c(180, 170, 190, 185)
Q4 <- c(200, 210, 195, 220)
products <- c("Sản phẩm A", "Sản phẩm B", "Sản phẩm C", "Sản phẩm D")

# Yêu cầu:
# 1. Vẽ grouped bar chart so sánh doanh thu 4 quý
sales <- rbind(Q1, Q2, Q3, Q4)

barplot(sales,
        beside = TRUE,
        names.arg = products,
        col = c("red","blue","green","orange"),
        legend.text = c("Q1","Q2","Q3","Q4"),
        main = "Doanh thu theo quý")


# 2. Vẽ line plot cho từng sản phẩm qua 4 quý
matplot(t(sales),
        type = "l",
        lty = 1,
        lwd = 2,
        col = 1:4,
        xaxt = "n",
        xlab = "Quý",
        ylab = "Doanh thu",
        main = "Doanh thu sản phẩm qua các quý")

axis(1, at = 1:4, labels = c("Q1","Q2","Q3","Q4"))

legend("topleft",
       legend = products,
       col = 1:4,
       lty = 1)


# 3. Tính tổng doanh thu mỗi quý, vẽ bar chart
total_quarter <- colSums(sales)

barplot(total_quarter,
        names.arg = c("Q1","Q2","Q3","Q4"),
        col = "skyblue",
        main = "Tổng doanh thu mỗi quý")



# 4. Tạo figure 2x2 hiển thị:
#    - Grouped bar chart
#    - Line plot tất cả sản phẩm
#    - Pie chart tổng doanh thu mỗi quý
#    - Bar chart tổng doanh thu mỗi sản phẩm


par(mfrow = c(2,2))

# grouped bar chart
barplot(sales,
        beside = TRUE,
        col = c("red","blue","green","orange"),
        names.arg = products,
        main = "Doanh thu 4 quý")

# line plot
matplot(t(sales),
        type = "l",
        lty = 1,
        col = 1:4,
        main = "Xu hướng doanh thu")

legend("topleft", legend = products, col = 1:4, lty = 1)

# pie chart tổng doanh thu quý
# Tính phần trăm
pct <- round(total_quarter / sum(total_quarter) * 100)

# Tạo label có %
labels <- paste(c("Q1","Q2","Q3","Q4"), pct, "%")

# Vẽ pie đẹp hơn
pie(total_quarter,
    labels = labels,
    col = rainbow(4),   # hoặc custom màu
    main = "Tỷ lệ doanh thu theo quý")

# bar chart tổng doanh thu mỗi sản phẩm
total_product <- rowSums(t(sales))

barplot(total_product,
        names.arg = products,
        col = c("lightgreen","red","blue","yellow" ),
        main = "Tổng doanh thu mỗi sản phẩm")
