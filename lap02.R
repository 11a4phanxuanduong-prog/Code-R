#07  Dataframe_1.R

# tạo dataframe
# dataframe đc tạo ra từ các vector có cùng độ dài
column1 <- c(1:3)
column2 <- c("duong","teo", "tri")
column3 <- c(T,T,F)

dataset1 <- data.frame(column1, column2, column3)
dataset1 # hiển thị ra cửa sổ consle
View(dataset1) # hien thi ro ra

#ten cua cac cot
colnames(dataset1)
#doi ten cot 2
colnames(dataset1)[2]
dataset1
# doi ten cot hang loat
colnames(dataset1)<- c("#","name", "check")
dataset1

#2. Thêm dòng mới cho dataframe
newRow <- c(4, "Nhat Tung", T)
dataset2 <- rbind(dataset1, newRow)
dataset2

newRowDF <- data.frame(5, "Lisa", F)
names(newRowDF) <- c("#", "Name", "Check")
dataset3<-rbind(dataset2,newRowDF)
dataset3

#3. Thêm cột mới
newColumn <- c("a", "b", "c", "d", "f")
dataset4<-cbind(dataset3, newColumn)
dataset4

dataset4$newColumn2<-c(1,2,3,4,5)
# 4 truy xuat du lieu

# truy xuat bang chi so
dataset4[3,2] # dong 3 cot 2

# truy xuat du lieu bang chi so va ten cot
dataset4 [3, "check"]

# truy xuat bang ten cua cot
dataset4["name"]
dataset4[, "name"]
dataset4$
# 5. cac ham thuong dung 
head(dataset4)# hien thi vai dong dau
tail(dataset4)# hien thi vai dong cuoi
str(dataset4) # hien thi cau truc cua du lieu
summary(dataset4)

#6. thay doi du lieu cot
dataset4$check<-as.logical(dataset4$check)
summary(dataset4)

####### bai tap ########
# bo du lieu iris
data()# lay ra toan bo dataset buil trong R
iris
View(iris)
str (iris)
summary(iris)
head(iris)
tail(iris)

COS2
view(CO2)
# dataframe R2 08
### Các bài tập ######################################################################
### Sử dụng bộ dữ liệu có sẵn CO2 cho các nhiệm vụ sau:
# 1. In giá trị CO2 uptake từ lớn nhất đến nhỏ nhất.
data()
CO2
View(CO2)
summary(CO2)
sort(CO2$uptake, decreasing = TRUE)
# 2. Hiển thị các dòng của bộ dữ liệu CO2 có Type là Quebec và Treatment là chilled.
subset(CO2, Type == "Quebec" & Treatment == "Chilled")


# 3. Hiển thị các dòng của bộ dữ liệu CO2 có uptake lớn hơn 40 và 
# được sắp xếp theo giá trị conc từ nhỏ nhất đến lớn nhất.
# Điểm thưởng nếu giữ toàn bộ mã trong một dòng duy nhất. Nếu cần tạo
# một đối tượng trung gian, hãy đặt tên là 'temp'.
temp <- CO2[CO2$uptake > 40, ]; temp[order(temp$conc), ]



# 4. Làm thế nào để sắp xếp ngẫu nhiên bộ dữ liệu CO2? GỢI Ý: Bạn có thể cần tạo
# một vector với các chỉ số ngẫu nhiên từ kết quả của order(runif(...)).
# Tham khảo phần "Picking random rows from data".
# Điểm thưởng nếu viết mã trong một dòng duy nhất không có đối tượng trung gian.

CO2[order(runif(nrow(CO2))), ]



### Chạy mã này trước khi thực hiện các nhiệm vụ tiếp theo
set.seed(123)
missCO2 <- CO2
missCO2[c(as.integer(runif(10)*nrow(missCO2)),14:16),"uptake"] <- NA
missCO2[c(as.integer(runif(10)*nrow(missCO2)),14:16),"conc"] <- NA
missCO2$weight <- paste0(as.integer(runif(nrow(missCO2))*30),"kg")
missCO2
# 5. Hiển thị các dòng của bộ dữ liệu missCO2 có ít nhất một giá trị bị thiếu.
missCO2[!complete.cases(missCO2), ]
missCO2
# 6. Điền các giá trị uptake bị thiếu với giá trị 20.
missCO2$uptake[is.na(missCO2$uptake)]<-20
missCO2

# 7. Điền các giá trị conc bị thiếu với giá trị trung bình của conc.
missCO2$conc[is.na(missCO2$conc)]<- mean(missCO2$conc, na.rm = TRUE)
missCO2
# 8. Trích xuất giá trị số từ biến weight và lưu trong cột mới
# "weightNumber". Điểm thưởng nếu giữ mã trong một dòng,
# không sử dụng đối tượng trung gian nào.
missCO2$weightNumber <- as.numeric(gsub("[^0-9.]","",missCO2$weight))
missCO2


# 09-Dataframe-BaiTap.R
