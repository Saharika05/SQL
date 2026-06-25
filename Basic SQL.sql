#---SELECT---

SELECT * 
FROM parks_and_recreation.employee_demographics;

SELECT first_name, gender, birth_date
FROM employee_demographics;

SELECT first_name, gender, birth_date, age+20
FROM employee_demographics;

SELECT dept_id
FROM employee_salary;

SELECT DISTINCT dept_id
FROM employee_salary;
    

#---GROUP BY---
 
SELECT gender
FROM employee_demographics
GROUP BY gender
;

#---ORDER BY---

SELECT *
FROM employee_salary
ORDER BY salary DESC
;

#---AGGREGATE FUNCTIONS---

SELECT gender, MIN(age), MAX(age), COUNT(age),AVG(age)
FROM employee_demographics
GROUP BY gender
;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
;

#---WHERE---

SELECT *
FROM employee_salary
WHERE salary > 50000;

SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM employee_demographics
WHERE gender = 'Female';

#---HAVING---

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40
;

#---LIKE---

SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a%';


SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__';


SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%';  

#---LIMIT---

SELECT *
FROM employee_demographics
ORDER BY first_name    
LIMIT 4;

SELECT *
FROM employee_demographics
ORDER BY first_name
;

SELECT *
FROM employee_demographics
ORDER BY first_name
LIMIT 3,2;

#---ALIAS---

SELECT gender, AVG(age) AS Avg_age
FROM employee_demographics
GROUP BY gender
;