-- Phân tích bài toán 
/* 
- Đầu vào : Bảng customers
-  Đầu ra : chỉ lấy 2 cột fullname và email 
- không nên sử dụng select* vì có rất nhiều dòng , rất nhiều dữ liệu , nếu bắt máy thống kê hết sẽ bị chậm , tốn ram và đường chuyền bị tắc 
nghẽn . Chỉ nên lấy đúng 2 cột cần thiệt 
*/
-- Giải pháp 
/*
- lọc 4 điều kiện : 
+ vị trí : Hà nội
+ thời gian : Lấy mốc 01/04/2026 lùi lại 6 tháng là 01/10/2025. Ai mua hàng trước hoặc bằng ngày này là khách ngủ đông
+ email : is not null 
+ trạng thái : Active
*/

CREATE DATABASE session03;
USE session03;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, 
    Status VARCHAR(20),    
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES 
(N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'),  
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),   
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),               
(N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'),  
(N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');   

SELECT FullName, Email 
FROM CUSTOMERS
WHERE City = N'Hà Nội' AND Email IS NOT NULL AND Status = 'Active' AND LastPurchaseDate <= '2025-10-01'