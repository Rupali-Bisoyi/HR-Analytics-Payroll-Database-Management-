CREATE DATABASE IF NOT EXISTS HR_Payroll_DB;
USE HR_Payroll_DB;

-- Create Departments table
CREATE TABLE IF NOT EXISTS Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL,
    ManagerID INT
);

-- Create Employees table
CREATE TABLE IF NOT EXISTS Employees (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Role VARCHAR(50),
    DOJ DATE,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    SalaryBase DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Create Attendance table
CREATE TABLE IF NOT EXISTS Attendance (
    AttendanceID INT PRIMARY KEY AUTO_INCREMENT,
    EmpID INT,
    Date DATE,
    InTime TIME,
    OutTime TIME,
    WorkHours DECIMAL(5,2),
    FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

-- Create Performance table
CREATE TABLE IF NOT EXISTS Performance (
    PerformanceID INT PRIMARY KEY AUTO_INCREMENT,
    EmpID INT,
    ReviewDate DATE,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Comments TEXT,
    FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

-- Create Payroll table
CREATE TABLE IF NOT EXISTS Payroll (
    PayrollID INT PRIMARY KEY AUTO_INCREMENT,
    EmpID INT,
    Month VARCHAR(20),
    BasePay DECIMAL(10,2),
    OvertimePay DECIMAL(10,2),
    Bonus DECIMAL(10,2),
    Deductions DECIMAL(10,2),
    NetPay DECIMAL(10,2),
    FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

-- Insert departments
INSERT INTO Departments (DepartmentName, ManagerID) VALUES
('IT', NULL),
('HR', NULL),
('Finance', NULL);

-- Insert employees
INSERT INTO Employees (Name, DepartmentID, Role, DOJ, Email, Phone, SalaryBase) VALUES
('Ravi Kumar', 1, 'Software Engineer', '2024-01-15', 'ravi.k@example.com', '9876543210', 50000),
('Priya Sharma', 2, 'HR Executive', '2023-08-10', 'priya.s@example.com', '9123456780', 40000),
('Amit Verma', 1, 'Team Lead', '2022-06-20', 'amit.v@example.com', '9988776655', 70000);

-- Insert attendance
INSERT INTO Attendance (EmpID, Date, InTime, OutTime, WorkHours) VALUES
(1, '2025-08-01', '09:00:00', '17:00:00', 8),
(1, '2025-08-02', '09:15:00', '17:15:00', 8),
(2, '2025-08-01', '09:30:00', '17:30:00', 8),
(3, '2025-08-01', '09:00:00', '19:00:00', 10);

-- Insert performance reviews
INSERT INTO Performance (EmpID, ReviewDate, Rating, Comments) VALUES
(1, '2025-07-01', 4, 'Consistent performer'),
(2, '2025-07-05', 3, 'Good, needs improvement in communication'),
(3, '2025-07-10', 5, 'Excellent leadership skills');

-- Insert payroll records
INSERT INTO Payroll (EmpID, Month, BasePay, OvertimePay, Bonus, Deductions, NetPay) VALUES
(1, 'July 2025', 50000, 2000, 3000, 1000, 54000),
(2, 'July 2025', 40000, 0, 1500, 500, 41000),
(3, 'July 2025', 70000, 5000, 7000, 2000, 80000);

-- Employees who joined in the last 6 months
SELECT * FROM Employees
WHERE DOJ >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH);

-- Monthly net salary for each employee
SELECT EmpID, Month, NetPay FROM Payroll;

-- Top 5 performers in the last quarter
SELECT e.Name, p.Rating
FROM Employees e
JOIN Performance p ON e.EmpID = p.EmpID
ORDER BY p.Rating DESC
LIMIT 5;

-- Total overtime hours by department
SELECT d.DepartmentName, SUM(a.WorkHours - 8) AS TotalOvertime
FROM Attendance a
JOIN Employees e ON a.EmpID = e.EmpID
JOIN Departments d ON e.DepartmentID = d.DepartmentID
WHERE a.WorkHours > 8
GROUP BY d.DepartmentName;

-- Employees without performance review in the last 12 months
SELECT e.Name
FROM Employees e
LEFT JOIN Performance p ON e.EmpID = p.EmpID
WHERE p.ReviewDate IS NULL OR p.ReviewDate < DATE_SUB(CURDATE(), INTERVAL 12 MONTH);
