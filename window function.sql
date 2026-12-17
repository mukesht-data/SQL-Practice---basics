TRUNCATE TABLE EMPLOYEE2;
DROP TABLE IF EXISTS employee2;

CREATE TABLE employee2 (

id serial PRIMARY KEY ,
name VARCHAR(50) NOT NULL,
salary NUMERIC (10,2)
);

SELECT * FROM EMPLOYEE2;


INSERT INTO EMPLOYEE2(NAME,SALARY)
       VALUES('A',50000),
	         ('B',70000),
			 ('C',70000),
			 ('D',90000);


SELECT name,salary,
DENSE_RANK() OVER (
 ORDER BY salary DESC
  )AS rnk
  FROM employee2;






