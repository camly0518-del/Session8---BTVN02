-- Tạo cơ sở dữ liệu
CREATE DATABASE CompanyHR;
USE CompanyHR;

-- Tạo bảng Employees (Nhân viên)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(255),
    department VARCHAR(100),
    salary DECIMAL(12,2),
    hire_date DATE
);

-- Thêm dữ liệu
INSERT INTO Employees (employee_id, full_name, department, salary, hire_date) 
VALUES (1, 'Nguyen Van A', 'IT', 18000000, '2018-03-12'),
(2, 'Tran Thi B', 'Sales', 15000000, '2019-07-01'),
(3, 'Le Van C', 'HR', 12000000, '2017-11-20'),
(4, 'Pham Thi D', 'IT', 22000000, '2016-05-15'),
(5, 'Hoang Van E', 'Sales', 14000000, '2021-01-10'),
(6, 'Vo Thi F', 'HR', 13000000, '2020-09-05'),
(7, 'Dang Van G', 'IT', 25000000, '2015-02-28'),
(8, 'Bui Thi H', 'Sales', 16000000, '2018-12-18');

-- COUNT – Tổng số nhân viên
SELECT COUNT(*) AS number_of_employees
FROM Employees;

-- SUM – Tổng quỹ lương hàng tháng
SELECT SUM(salary) AS total_monthly_salary
FROM Employees;

-- AVG – Lương trung bình của nhân viên
SELECT AVG(salary) AS average_salary
FROM Employees;

-- MAX – Lương cao nhất
SELECT MAX(salary) AS highest_salary
FROM Employees;

-- MIN – Lương thấp nhất
SELECT MIN(salary) AS lowest_salary
FROM Employees;

-- MIN (DATE) – Ngày vào làm sớm nhất
SELECT MIN(hire_date) AS earliest_hire_date
FROM Employees;

-- WHERE + SUM – Tổng lương phòng IT
SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';








