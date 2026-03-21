# bai tap 1 co so ham

# 1 vieet hàm tính diện tích hình chử nhật
dientichhcn <- function(chieu_dai, chieu_rong){
  dien_tich <- chieu_dai * chieu_rong
  return(dien_tich)
}
dientichhcn(3,4)
# 2 viet hàm tính chu vi hình tròn
chuvihtron <- function(ban_kinh){
  chuvihtron <- 2* ban_kinh * pi
  return(chuvihtron)
}
chuvihtron(4)
# hàm chuển đổi nhiệt độ  từ c sang f
chuyenCtoF <- function(C) {
  F <- (C * 9/5) + 32
  return(F)
}
chuyenCtoF(30)

# bài 2 :
#kiemTraChanLe <- function(n) {

# kiểm tra có phải số nguyên không
kiemTraChanLe <- function(n) {
  
  # kiểm tra có phải số nguyên không
  if (!is.numeric(n) || n %% 1 != 0) {
    stop("Input phải là số nguyên")
  }
  
  if (n %% 2 == 0) {
    return("Chẵn")
  } else {
    return("Lẻ")
  }
}
# ví dụ
kiemTraChanLe(6)
kiemTraChanLe(7)

# function tính điểm trung bình
tinhDiemTB <- function(diem) {
  
  # loại bỏ NA
  diem <- diem[!is.na(diem)]
  
  # kiểm tra điểm hợp lệ
  if (any(diem < 0 | diem > 10)) {
    stop("Điểm phải nằm trong khoảng 0 đến 10")
  }
  
  return(mean(diem))
}
# ví dụ 
diem <- c(8, 7.5, NA, 9, 6)
tinhDiemTB(diem)






# bài 3 :
# func tính toán tổng quan
thongKeTongQuan <- function(x) {
  kq <- list(
    mean = mean(x),
    median = median(x),
    sd = sd(x),
    min = min(x),
    max = max(x),
    range = max(x) - min(x)
  )
  return(kq)
}
a <- c(3,5,7,9,10)

thongKeTongQuan(a)


# fun tính toán
hoanVi <- function(n, r) {
  kq <- factorial(n) / factorial(n - r)
  return(kq)
}
hoanVi(5,2)

# Function tính tổ hợp C(n,r)
toHop <- function(n, r) {
  kq <- factorial(n) / (factorial(r) * factorial(n - r))
  return(kq)
}
# ví dụ
toHop(5,2)

# function tìm các số tổ hợp từ 1 -n 
soNguyenTo <- function(n) {
  kq <- c()
  
  for (i in 2:n) {
    laNT <- TRUE
    
    for (j in 2:(i-1)) {
      if (i %% j == 0) {
        laNT <- FALSE
        break
      }
    }
    if (laNT) {
      kq <- c(kq, i)
    }
  }
  return(kq)
}
# ví dụ
soNguyenTo(20)

#function tọa tam giác Pascal với n hàng
tamGiacPascal <- function(n) {
  
  for (i in 0:(n-1)) {
    
    for (j in 0:i) {
      cat(choose(i, j), " ")
    }
    
    cat("\n")
  }
}
# ví dụ 
tamGiacPascal (5)


#Function phân loại sinh viên theo điểm + GPA 4.0
xepLoaiSV <- function(diem) {
  
  if (diem >= 9) {
    return(list(XepLoai="Xuất sắc", GPA=4.0))
  } 
  
  else if (diem >= 8) {
    return(list(XepLoai="Giỏi", GPA=3.5))
  }
  
  else if (diem >= 6.5) {
    return(list(XepLoai="Khá", GPA=3.0))
  }
  
  else if (diem >= 5) {
    return(list(XepLoai="Trung bình", GPA=2.0))
  }
  
  else {
    return(list(XepLoai="Yếu", GPA=1.0))
  }
# ví dụ  
xepLoaiSV(8.2)

#----------------------------------------------------------
# bài 5 ứng dụng thực tế 
# 1. Viết function tính lương ròng
tinhLuongRong <- function(luongCoBan, phuCap, soNgay, gioTangCa) {
  
  luongNgay <- luongCoBan / 26
  luongGio <- luongNgay / 8
  
  luongChinh <- luongNgay * soNgay
  luongTangCa <- gioTangCa * luongGio * 1.5
  
  tongLuong <- luongChinh + phuCap + luongTangCa
  
  thue <- tongLuong * 0.10
  
  luongRong <- tongLuong - thue
  
  return(luongRong)
}
# ví dụ
tinhLuongRong(8000000, 1000000, 24, 10)

# function chuẩn hóa điểm thi từ 0 đến 100 
chuanHoaDiem <- function(diem) {
  
  minD <- min(diem)
  maxD <- max(diem)
  
  diemChuanHoa <- (diem - minD) / (maxD - minD) * 100
  
  return(diemChuanHoa)
}

# ví dụ
diem <- c(5,7,8,9,6)

chuanHoaDiem(diem)


# function phân tích dữ liệu sinh viên 
phanTichSinhVien <- function(df) {
  
  thongKe <- list(
    soSinhVien = nrow(df),
    tuoiTrungBinh = mean(df$tuoi),
    diemTrungBinh = mean(df$diem),
    diemCaoNhat = max(df$diem),
    diemThapNhat = min(df$diem),
    doLechChuan = sd(df$diem)
  )
  
  return(thongKe)
}

# ví dụ
sinhvien <- data.frame(
  ten = c("An","Binh","Chi","Dung"),
  tuoi = c(20,21,20,22),
  diem = c(8,7.5,9,6.5)
)

phanTichSinhVien(sinhvien)









