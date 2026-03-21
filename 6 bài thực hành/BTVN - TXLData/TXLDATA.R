#trong code để đọc excel người ta thường dùng packege readxl
# install.packages("readxl")  ( đã cài trước r )

# load package
library(readxl)


# đọc file excel 
d <- read_excel("student-por.xlsx")

# in ra bảng data coi dữ liệu như thế nào
View(d)

# in 6 dòng đầu của dữ liệu
head(d)

# Kiễm tra cấu trúc của dữ liệu
str(d)

# Tóm tắt thống kê của dữ liệu
summary(d)


# BƯỚC 2: Xử lý Missing Data

# Phát hiện missing data
# Tìm các dòng có dữ liệu thiếu
d[!complete.cases(d), ]


# Đếm số dòng bị thiếu
length(d[!complete.cases(d), ])

# Xử lý biến số Numeric - Age

# Kiểm tra phân bố tuổi
summary(d$age)

# Tính trung vị (bỏ qua NA)
median(d$age, na.rm = TRUE)

# Điền missing values bằng median
d$age[is.na(d$age)]<- median(d$age, na.rm = TRUE)

# Kiểm tra xem còn NA không
d$age[is.na(d$age)]

# trong khi điền cột độ tuổi bằng phương thức trung vị thì số cột có dữ liệu null là 0


# sử lý cột medu (mother education)

# kiểm tra phân phối 
summary(d$age) 

# kiểu tra xem có giá trị null k
sum(is.na(d$Medu))

length(d[!complete.cases(d$Medu), ])

#Vì đây là biến phân loại dạng số, không nên dùng mean nhiều.
mode_value <- as.numeric(names(sort(table(d$Medu), decreasing=TRUE)[1]))
# với table sẽ đếm số lần xuất hiện medu, sorrt sẽ sắp xếp số lần xuất hiện từ lớn đến nhỏ

d$Medu[is.na(d$Medu)] <- mode_value
# NA sẽ được thay bằng mức học vấn xuất hiện nhiều nhất.

# kiểu tra xem cột medu còn giá trị null k
d$Medu[is.na(d$Medu)] # kq : k còn giá trị null

# xử lý cột fedu (father education)
# phương phát lý giá trị null tương tự cột  medu

sum(is.na(d$Fedu))

# điền giá trị null
mode_value <- as.numeric(names(sort(table(d$Fedu), decreasing=TRUE)[1]))
d$Fedu[is.na(d$Fedu)] <- mode_value

# kiêm tra lại
sum(is.na(d$Fedu))

# kiễm tra lại xem có những cột nào còn giá trị na
names(d)[colSums(is.na(d)) > 0]


# tương tự điền cột teaveltime
mode_value <- as.numeric(names(sort(table(d$traveltime), decreasing=TRUE)[1]))
d$traveltime[is.na(d$traveltime)] <- mode_value
sum(is.na(d$traveltime))

# tương tự điền cột studytime
mode_value <- as.numeric(names(sort(table(d$studytime), decreasing=TRUE)[1]))
d$studytime[is.na(d$studytime)] <- mode_value
sum(is.na(d$studytime))

# tương tự với cột failures
mode_value <- as.numeric(names(sort(table(d$failures), decreasing=TRUE)[1]))
d$failures[is.na(d$failures)] <- mode_value
sum(is.na(d$failures))


# xử lý giá trị thiếu thuộc dạng phân loại

# xử lý các cột như school - sex
# ta dùng mode là hợp lý nhất
mode_value <- names(sort(table(d$school), decreasing = TRUE))[1]
d$school[is.na(d$school)] <- mode_value
sum(is.na(d$school))

# cột sex
unique(d$sex)
# sau khi xem data xong thì chỉ 2 giá trong cột là F và M mà k có other hay từ nào đồng nghĩa
# nêu quyết định sẽ fill dưx liệu bằng mode giá trị phổ biến nhất trong cột
mode_value <- names(sort(table(d$sex), decreasing = TRUE))[1]
d$sex[is.na(d$sex)] <- mode_value
sum(is.na(d$sex))


# sử lý cột adress
# tóm tắt thống kê cột address
summary(d$address)
# xem cột address có những giá trị nào
unique(d$address)

# tương như côt sex thì chỉ có 2 giá trị là U và R nên fill bằng mode 
mode_value <- names(sort(table(d$address), decreasing = TRUE))[1]
d$address[is.na(d$address)] <- mode_value
sum(is.na(d$address))

# xử lsy cột famsize
mode_value <- names(sort(table(d$famsize), decreasing = TRUE))[1]
d$famsize[is.na(d$famsize)] <- mode_value
sum(is.na(d$famsize))
View(d)
# xử lý cột Pstatus
mode_value <- names(sort(table(d$Pstatus), decreasing = TRUE))[1]
d$Pstatus[is.na(d$Pstatus)] <- mode_value
sum(is.na(d$Pstatus))

# xử lý cột mjob

d$Mjob[is.na(d$Mjob)] <- "other"
sum(is.na(d$Mjob))
# xử lý cột fjob

d$Fjob[is.na(d$Fjob)] <- "other"
sum(is.na(d$Fjob))

# xử lý cột reasion
unique(d$guardian)
d$reason[is.na(d$reason)] <- "other"

# xử lý cột guardian
unique(d$guardian)
# sau khi xem ta thấy giá có 3 giá trị father , mother và other nên ta thay giá trị null bằng cột other
d$guardian[is.na(d$guardian)] <- "other"
sum(is.na(d$guardian))

unique(d$schoolsup)
unique(d$famsup)
unique(d$paid)
unique(d$activities)
unique(d$nursery)
# cả năm cột này đều có biến giá trị yes / no
# sử lý tổng thể giá trị null của 5 cột:(schoolsup ,famsup , paid, activities, nursery)

# gom 5 cột này thành 1 biến
binaryVariables<-c ("schoolsup", "famsup", "paid", "activities", 
                   "nursery")


# Kiểm tra từng biến
lapply(d[,binaryVariables], summary)

lapply(d[,binaryVariables], factor)

lapply(d[,binaryVariables], function (x) {summary(factor(x))})

# tạo hàm tìm mode của từng cột 
getmode <- function(x){
  ux <- unique(x)
  ux[which.max(tabulate(match(x, ux)))]
}
# thay na bằng mode cho từng cột 
for (col in binaryVariables) {
  mode_value <- getmode(d[[col]])
  d[[col]][is.na(d[[col]])] <- mode_value
}

names(d)[colSums(is.na(d)) > 0]

# sau khi đã chek lại xem cột nào còn giá trị null hay k kết quả bảo k vậy xonng bước 2




# BƯỚC 3 Chuyển đổi Categorical Data thành Factor
str(d)


# Biến nhị phân đơn giản (Binảy Variables)
# School : GP / MS
summary(factor(d$school))

d$school<-factor(d$school,
                       levels = c("GP", "MS"),
                       labels = c("Gabriel Pereira", "Mousino da Silveira")
)
# Sex - Giới tính
summary(factor(d$sex))

d$sex <- factor(d$sex, 
                      levels = c("F", "M"), 
                      labels = c("female", "male"))

# Address - Nơi ở
summary(factor(d$address))

d$address <- factor(d$address, 
                          levels = c("R", "U"), 
                          labels = c("rural", "urban"))



# famsize - số thành viên trong gia đình
summary(factor(d$famsize))

d$famsize <- factor(d$famsize, 
                    levels = c("GT3", "LE3"), 
                    labels = c("less 3", "greater than 3"))



summary(factor(d$Pstatus))

d$Pstatus <- factor(d$Pstatus, 
                    levels = c("T", "A"), 
                    labels = c("living together", "apart"))


# Ordinal Factors (Biến có thứ tự)
# Mother's education - Trình độ học vấn của mẹ

summary(factor(d$Medu))
d$Medu<-factor(d$Medu,
                     levels = c(0,1,2,3,4),
                     labels = c("none", "primary", "primary higher", "secondary", "higher"),
                     ordered = TRUE
)

# Father's education - Trình độ học vấn của cha
d$Fedu <- as.numeric(as.character(d$Fedu))
unique(d$Fedu)
d$Fedu <- factor(d$Fedu,
                 levels = c(0,1,2,3,4),
                 labels = c("none","primary","primary higher","secondary","higher"),
                 ordered = TRUE)

d$famrel <- factor(d$famrel, 
                 levels = c(1, 2, 3, 4,5), 
                 labels = c("Very Bad", "Bad", "Average", 
                            "Good", "Excellent"), 
                 ordered = TRUE)

d$freetime <- factor(d$freetime, 
                 levels = c(1, 2, 3, 4, 5), 
                 labels = c("Very Low", "Low", "Medium", 
                            "High", "Very High"), 
                 ordered = TRUE)


d$goout <- factor(d$goout, 
                 levels = c(1, 2, 3, 4, 5), 
                 labels = c("Very Low", "Low", "Medium", 
                            "High", "Very High"), 
                 ordered = TRUE)



summary(d$Dalc)
d$Dalc <- factor(d$Dalc, 
                 levels = c(1, 2, 3, 4, 5), 
                 labels = c("Very Low", "Low", "Medium", 
                            "High", "Very High"), 
                 ordered = TRUE)

summary(d$Walc)
d$Walc <- factor(d$Walc, 
                 levels = c(1, 2, 3, 4, 5), 
                 labels = c("Very Low", "Low", "Medium", 
                            "High", "Very High"), 
                 ordered = TRUE)


# Health status - Tình trạng sức khỏe
summary(d$health)
# Ý nghĩa: 1 = rất tệ, 2 = tệ, 3 = trung bình, 4 = tốt, 5 = rất tốt
d$health <- factor(d$health, 
                         levels = c(1, 2, 3, 4, 5), 
                         labels = c("very bad", "bad", "average",
                                    "good", "very good"),
                         ordered = TRUE)


str(d)
View(d)
# Biến thời gian và khoảng cách

# Travel time - Thời gian đi học
summary(d$traveltime)

# Ý nghĩa: 1 - <15 phút, 2 - 15-30 phút, 3 - 30-60 phút, 4 - >1 giờ
d$traveltime <- factor(d$traveltime, 
                             levels = c(1, 2, 3, 4), 
                             labels = c("0-15 min", "15-30 min",
                                        "30-60 min", "above 60 min"),
                             ordered = TRUE)

# Study time - Thời gian học mỗi tuần
summary(d$studytime)
summary(factor(d$studytime))

# Ý nghĩa: 1 - <2 giờ, 2 - 2-5 giờ, 3 - 5-10 giờ, 4 - >10 giờ
d$studytime <- factor(d$studytime, 
                            levels = c(1, 2, 3, 4), 
                            labels = c("1-2 hours", "2-5 hours",
                                       "5-10 hours", "above 10 hours"),
                            ordered = TRUE)



# các biến nhị phân
str(d)

binaryVariables<-c("schoolsup", "famsup", "paid", "activities", 
                   "nursery", "higher", "internet", "romantic")

# Xem dữ liệu
d[,binaryVariables]


# Kiểm tra từng biến
lapply(d[,binaryVariables], summary)

lapply(d[,binaryVariables], factor)

lapply(d[,binaryVariables], function (x) {summary(factor(x))})

# Kiểm tra lại tất cả biến binary
lapply(d[, binaryVariables], function(x) {summary(factor(x))})

lapply(d[,binaryVariables], factor)

str(d)

d[,binaryVariables] <- lapply(d[,binaryVariables], factor)




# BƯỚC 6: Kiểm tra kết quả cuối cùng
# Xem cấu trúc dữ liệu sau khi clean
str(d)

# Tóm tắt thống kê
summary(d)

# Kiểm tra missing data
sum(!complete.cases(d))  # Phải = 0
View(d)
names(d)[colSums(is.na(d)) > 0]
which(is.na(d$famsize))
# 7. Lưu dữ liệu sạch
write.csv(d, "student_performance_clean.csv", row.names = FALSE)


