# 01
# Bước 1: Khai báo các thông số
chieu_dai <- 20
chieu_rong <- 10
don_vi <- "met"

# Bước 2: Tính toán chu vi và diện tích
chu_vi <- (chieu_dai+chieu_rong)*2
dien_tich <- chieu_dai*chieu_rong

# Bước 3: Sử dụng toán so sánh + logic
# Kiểm tra nếu diện tích > 150 và chiều dài có lớn hơn chiều rộng hay không
check_dk <- (dien_tich>150) & (chieu_dai>chieu_rong)

# Bước 4: In kết quả
print(paste("Chu vi la: ", chu_vi, don_vi))
ketQua <- paste("Diện tích là: ", dien_tich, don_vi)
ketQua

# Bước 5: Kiểm tra kiểu dữ liệu
class(don_vi)
class(check_dk)

a<-1.5
class(a)

b<-10
class(b)

is.integer(a)
is.integer(b)
is.numeric(b)

b<-6.89
class(b)
b<-as.integer(b)
class(b)
print(b)

# Bổ sung
help(print)
help(class)

class(check_dk) <- "character"
check_dk

# 02 # Kiểu dữ liệu của vector chính là kiểu dữ liệu của các phần tử trong nó.

# Sử dụng c()
v1<- c(1,2,3,4,5)
v2 <- c("A", "B", "C")

# Lưu ý:
#   
# Vector luôn chứa các phần tử cùng kiểu
# Nếu trộn các kiểu, R sẽ chuyển đổi tất cả về cùng một kiểu
# Thường là chuyển về kiểu dữ liệu "mạnh" nhất:
#   logical < integer < numeric < character
v_mix <-c(TRUE, 1, "A", 2, 1.5) 

# Sử dụng hàm khác
v3<-1:10
class(v3)

v4<-c(1.5:3.5)

v7<-rep(1, times=10)
v8<-rep(c(1,2), times=3)
v9<-rep(c(1,2,3), each=3)
v10<-rep(c(1,2), times=3, each=3)
v10

s1<-seq(1,5)
s2<-seq(from=10, to=20)
s3<-seq(from=1, to=10, by=2)

today<-as.Date(Sys.Date())
dates<-seq(today, as.Date("2030-12-31"), by="day")
dates

# Các phép toán
x<-c(1:4)
y<-seq(2,8, by=2)

x+y
x*y
x-y
x/y


#INDEX
x[1]
x[1:3]
y[c(1,3)]

c(c(2:5), x[1:4])

y[-2]

vectorNamed <- c("Tung", "Le", "18 years old")
names(vectorNamed)<-c("name", "surname", "age")
vectorNamed[1]
vectorNamed["name"]
vectorNamed[c("surname", "age")]




# 03 factor
colors <- facror (c("red","green","blue","yellow"))

ratings <- factor(c("low","high","medium","high"),
levels = c("low","medium","high"),
ordered = TRUE)
str(ratings)



education <- factor (c("High School","Bachelor","Master","PhD"),
                     levels =  c("High School", "Bachelor", "Master", "PhD"),
                     ordered = TRUE)
str(education)
levels(education)


grades <- factor (
   c("giỏi","khá","trung bình","giỏi","khá","yếu"),
   levels = c("yếu","trung bình","khá","giỏi"),
   ordered =TRUE
)
table(grades)


# Khảo sát khách hàng
satisfaction <- factor(
  c("Rất thích", "Thích", "Bình thường", "Không thích", 
    "Thích", "Rất thích", "Bình thường"),
  levels = c("Không thích", "Bình thường", "Thích", "Rất thích"),
  ordered = TRUE
)

table(satisfaction)

# Vẽ biểu đồ
barplot(table(satisfaction))

# Kích cỡ áo
sizes <- factor(
  c("M", "L", "S", "XL", "M", "S", "M", "L", "XL", "M"),
  levels = c("S", "M", "L", "XL"),
  ordered = TRUE
)

# Thống kê
summary(sizes)



# 04 Ma trix.R
# matrix baif tap 
mat1 <- matrix (1:6, nrow =2 ,ncol =3);
mat1

mat2 <- matrix(1:6, ncol=3,byrow = TRUE)
mat2

empty_mat <- matrix (NA,nrow = 3, ncol = 5)
empty_mat

zero_mat <- matrix (0,nrow = 3, ncol = 3)
zero_mat

grades <-matrix(
  c(
    8.5, 9, 7.5, 8.8, 
    9.2, 7.8, 8.5, 9.0, 
    7.6, 8.2, 8.9, 8.5
  ),
  nrow =3 ,
  ncol =4 ,
  byrow = TRUE
)
grades

rownames(grades) <- c("Phan Xuan Duong" ,"ga lang" ,"hutech")
colnames(grades) <- c("ly","hoa","sinh","python")
grades

sales <- matrix(
  c(
    150 ,200 ,180,
    120, 160 ,140,
    244, 233,582),
  nrow = 3,
  ncol =3,
  byrow = TRUE ,
  dimnames = list (
    c("sp1","sp2","sp3"),
    c("t1","t2","t3")
  )
  )
sales 

sales [1,2]

sales [1,]
sales [,2]

# nhieu hang nhieu cot
sales[1:2,]
sales[,2:3]

# tinh toan
rowSums(sales)
colSums(sales)
rowMeans(sales)
colMeans(sales)

barplot(rowSums(sales))


# 05 list.R
# bai tap list
# tao 1 list donbn gian
student <- list (
  name = 'tung',
  age =18,
  grades = c(8.5,9.5,7.5),
  passed = TRUE
)
# trruy cap du liieyu
#c1
student[1]
class(student[1])

#c2
student[[1]]
class(student[[1]])

student[[3]][c(1,3)]
#c3
student$grades
#them gia tri vao
student$id <- '012345678'
print(student)
# cap nhap gia trri
student$grades <- c(10,10,10)
student



# 06 - bài tập tổng hợp
# ### BÀI TẬP TỔNG HỢP ###
# 
# 1. Tạo một factor với các giá trị "a", "b", "c" có độ dài 7. 
# Thêm nhãn "Letter A", "Letter B", "Letter C". 
# Tóm tắt giá trị của factor.
# 
# 2. Tạo một vector số có giá trị từ 1-4 và độ dài 10. 
# Bạn có thể sử dụng bất kỳ hàm nào để tạo vector. 
# Giá trị có thể được sắp xếp ngẫu nhiên. 
# Tóm tắt biến và kiểm tra kiểu của nó. 
# Sau đó sử dụng vector này để tạo một factor có thứ tự. 
# Đặt các mức "low" "medium" "high" "very high". 
# Tóm tắt giá trị và so sánh với vector ban đầu.

# 3. Tạo một ma trận có 5 hàng và 2 cột, điền số 0. 
# Lưu vào biến "table".
# a) Điền cột 1 với giá trị 3
# b) Đặt phần tử thứ 3 của cột 2 thành 20
# c) In các giá trị của cột 2. Kiểm tra kiểu giá trị trong cột này
# d) Thay đổi phần tử thứ 4 của cột 2 thành "twelve". 
# In lại giá trị của cột 2. Kiểm tra kiểu của chúng. Có gì khác?
# e) Kiểu giá trị của cột 1 là gì? Tại sao?
#   
# 4. Tạo bốn biến với các kiểu khác nhau (vectors, matrices, 
#                                           single values).
# Tạo một list từ các đối tượng này đặt tên "myList".
# a) Lấy phần tử thứ hai của list và thêm một giá trị vào đó.
# Lưu thay đổi để nó hiển thị trong list.
# b) Thêm phần tử mới vào cuối list - tạo thành vector 6 phần tử 
# với bất kỳ kiểu nào.
# c) In phần tử thứ 4 của đối tượng cuối cùng trong list.
# d) Thay đổi giá trị của phần tử thứ 5 của đối tượng cuối cùng 
# thành NA.


# ==============
# SOLUTION
# ### BÀI TẬP ###
# 
# 1. Tạo một factor với các giá trị "a", "b", "c" có độ dài 7. 
# Thêm nhãn "Letter A", "Letter B", "Letter C". 
# Tóm tắt giá trị của factor.

v <- c("a", "b", "c", "c", "b", "a", "b")

v_factor <- factor(v,
                   levels = c("a", "b", "c"),
                   labels = c("Letter A", "Letter B", "Letter C")
)
summary(v_factor)
str(v_factor)

# 2. Tạo một vector số có giá trị từ 1-4 và độ dài 10. 
# Bạn có thể sử dụng bất kỳ hàm nào để tạo vector. 
# Giá trị có thể được sắp xếp ngẫu nhiên. 
# Tóm tắt biến và kiểm tra kiểu của nó. 
# Sau đó sử dụng vector này để tạo một factor có thứ tự. 
# Đặt các mức "low" "medium" "high" "very high". 
# Tóm tắt giá trị và so sánh với vector ban đầu.

x <- sample(1:4, 10, replace = TRUE)
print(x)
class(x)
summary(x)

# Chuyển vector thành factor
x_factor <- factor(x,
                   levels = c(1:4),
                   labels = c("low", "medium", "high", "very high"),
                   ordered = TRUE
)
summary(x_factor)

# 3. Tạo một ma trận có 5 hàng và 2 cột, điền số 0. 
# Lưu vào biến "table".
# a) Điền cột 1 với giá trị 3
# b) Đặt phần tử thứ 3 của cột 2 thành 20
# c) In các giá trị của cột 2. Kiểm tra kiểu giá trị trong cột này
# d) Thay đổi phần tử thứ 4 của cột 2 thành "twelve". 
# In lại giá trị của cột 2. Kiểm tra kiểu của chúng. Có gì khác?
# e) Kiểu giá trị của cột 1 là gì? Tại sao?

table <- matrix(0, nrow=5, ncol=2)

table[,1] <- 3

table[3,2] <- 20

print("Giá trị cột 2:")
print(table[,2])
class(table[,2])

table[4,2] <- "twelve" 
class(table[,2])
class(table[,1])


# 4. Tạo bốn biến với các kiểu khác nhau (vectors, matrices, 
#                                           single values).
# Tạo một list từ các đối tượng này đặt tên "myList".
# a) Lấy phần tử thứ nhất của list và thêm một giá trị vào đó.
# Lưu thay đổi để nó hiển thị trong list.
# b) Thêm phần tử mới vào cuối list - tạo thành vector 6 phần tử 
# với bất kỳ kiểu nào.
# c) In phần tử thứ 4 của đối tượng cuối cùng trong list.
# d) Thay đổi giá trị của phần tử thứ 5 của đối tượng cuối cùng 
# thành NA.

# Taoh các biên khác nhau
vec1 <- c("a", "b", "c")
mat1 <-matrix(1:6, nrow=2)
single_val <-100
vec2 <- c(1,2,3)

# Tạo list
myList <- list(vec1, mat1, single_val, vec2)

# a
myList[[1]]<-c(myList[[1]], c("d"))

#b
length(myList)

myList[[length(myList)+1]] <- c(5,6,7,8,9)

#c
myList[[length(myList)]][4]

#d
myList[[length(myList)]][5] <-NA