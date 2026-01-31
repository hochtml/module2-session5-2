CREATE TABLE employees(
emp_id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR (100) NOT NULL,
department VARCHAR (100) NOT NULL,
salary DECIMAL(10,2) NOT NULL
);
-- Thống kê:
-- mỗi phòng ban có bao nhiêu nhân viên
-- Tính:
-- mức lương trung bình của từng phòng ban
-- Chỉ hiển thị:
-- các phòng ban có trên 3 nhân viên
-- Chỉ hiển thị:
-- các phòng ban có lương trung bình lớn hơn 12.000.000
SELECT 
department AS phong_ban,
COUNT(emp_id) AS so_nhan_vien,
AVG (salary) AS Luong_TB
FROM employees
GROUP BY department
HAVING 
COUNT(emp_id) > 3 
AND AVG (salary) >12000000; 