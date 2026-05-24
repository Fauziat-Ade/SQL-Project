SELECT
  *
FROM 
	departments;
SELECT 
    *
FROM
    employees
WHERE
    first_name = 'Elvis'; 
    
SELECT 
    *
FROM
    employees
WHERE
    first_name = 'Kellie'
AND 
    gender = 'F';   
    
SELECT 
    *
FROM
    employees
WHERE  
   gender ="F" 
AND   
    (first_name = 'Kellie'
OR 
	first_name = 'Aruna');
    
SELECT 
    *
FROM
    employees
WHERE
    first_name NOT IN ('John' , 'Mark', 'Jacob');   
    
SELECT 
    *
FROM
    employees
WHERE
    hire_date LIKE ('%2000%');
    
SELECT 
    *
FROM
    salaries
WHERE
    salary BETWEEN 66000 AND 70000;    
    
SELECT 
    *
FROM
    employees
WHERE
    first_name IS NOT NULL;    
    
SELECT 
    *
FROM
    salaries
WHERE
    salary > 150000;
    
SELECT first_name FROM employees;

SELECT DISTINCT (first_name) FROM employees;

SELECT count(first_name) FROM employees;

SELECT sum(salary) FROM salaries;    

SELECT count(dept_no) FROM dept_manager;

SELECT * FROM employees
order by hire_date desc;

SELECT gender, count(gender) as Total_By_gender FROM employees
group by gender;

SELECT * FROM salaries
order by salary desc
limit 3;


INSERT INTO employees VALUES
(122888, "1993-10-26", "Yusuf", "Adenike", "F", "2021-11-10");

SELECT * FROM employees
order by hire_date desc;



   