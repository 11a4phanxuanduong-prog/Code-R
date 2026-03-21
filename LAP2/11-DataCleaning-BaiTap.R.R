# câu 1
#1. Đọc mô tả dữ liệu phân tích tính cách khách hàng và tải 
clients <- read.csv(file.choose())

# xem dữ liệu
View(clients)
# xem vài dòng đầu
head(clients)

#2 kiễm tra cấu trúc str()
str (clients)

# tóm tắt thông kê

summary(clients)
# xem kiểu từng biến 
sapply(clients, class)



# 3 sử lý dữ liệu n/a
# a kiễm tra toàn bộ dataset
sum(is.na(clients))

#  biến nào có na
colSums(is.na(clients))



#b điền n/a mean/median vi du với income
clients$Income[is.na(clients$Income)] <- median(clients$Income, na.rm = TRUE)

#c) Bạn sử dụng đoạn mã nào để điền các giá trị bị thiếu của Year_Birth (nếu có)?
clients$Year_Birth[is.na(clients$Year_Birth)] <- 
round(median(clients$Year_Birth, na.rm = TRUE))
# 4 kiễm tra lại na
# a kiễm tra còn na hay k
sum(is.na(clients))

# b hiển thị các dòng na
clients[!complete.cases(clients), ]

# 5 chuyển biến sang factor
# a  ) là những biến như Education , Marital_Status,
# các gia trị nhâp như AcceptedCmp1 ,AcceptedCmp2 ,AcceptedCmp3 ,AcceptedCmp4 ,AcceptedCmp5
# Complain ,Response

# b code ngắn nhất để chuyển mảital
clients$Marital_Status <- as.factor(clients$Marital_Status)

# 6
# a biến nên chuyển thành ordered factor
#biến education (vì trình độ học  vấn có thứ tự rõ ràng)
#biến kid home vì trong nhà có thể chứa 1 2 hay 3 đứa trẻ
#biến teenhome vì trong nhà có thể chứa 1 2 hay 3 thiếu niên trog nhà
# b code chuyển education thành ordered factor
clients$Education <- factor(clients$Education,
                            levels = c("tieuhoc","trunghoc","trunghocpt","daihoc"),
                            ordered = TRUE)
# 7 chuyển các biến sang kiểu thích hợp
clients$Marital_Status <- as.factor(clients$Marital_Status)

clients$Education <- factor(clients$Education,
                            levels = c("tieuhoc","trunghoc","trunghocpt","daihoc"),
                            ordered = TRUE)


# 8 lưu dataset
save(clients, file="clientsInR.RData")





