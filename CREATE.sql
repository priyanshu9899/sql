  CREATE TABLE students (
    roll_no INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 15),
    grade VARCHAR(2) DEFAULT 'F'
   );
   
  CREATE TABLE  orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INT DEFAULT 1
   );
   
   CREATE TABLE departments (
     dept_id INT PRIMARY KEY,
     dept_name VARCHAR(50)
    );
    
   CREATE TABLE employees (
     emp_id INT PRIMARY KEY, 
     emp_name VARCHAR(50) UNIQUE,
     dept_id INT,
     FOREIGN KEY(dept_id) REFERENCES departments(dept_id)
    );
    
   CREATE TABLE high_salary_employees (
     emp_id INT PRIMARY KEY, 
     emp_name VARCHAR(50), 
     salary INT CHECK (salary > 50000)
    );
    
    CREATE VIEW student_view AS
    SELECT name, grade 
    FROM students;
