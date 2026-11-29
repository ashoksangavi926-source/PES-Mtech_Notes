create database oct;
use oct;
-- this is a comment
# this is a comment 
/* this is 
multiple line comment */

-- Create a student table 
create table student (sid int ,sname varchar(20),marks int );
desc student; 
insert into student values(1,"sam",45);
insert into student values(2,"john",78),(3,"anu",56),(4,"gita",89);
insert into student values(8,"mark",35),(9,"raghu",78);
insert into student values(5,"johnny",null);  # intentionally u want null 
insert into student values(6,"marc"); -- error 
insert into student (sid,sname) values(7,"marc");
select * from student;

select * from student where marks>45;
select * from student where marks between 50 and 80;
select * from student where sid=1;
select * from student where sid=1 or sid=2 or sid=3;
select * from student where sid in (1,2,3);  -- multiple or 

select  * from student where marks like '4%';
select * from student where sname not like 'A%';
select * from student where sname  like '%s%';
select * from student where sname  like '__h%';
-- order by clause asc desc 
select * from student order by marks desc;
select * from student order by 2;
select * from student order by marks desc limit 1;
select * from student order by marks desc limit 1,1;  # offset, limit 
select * from student order by marks desc limit 3,2;
select * from student;

select distinct sname,sid from student;
select distinct (sname, sid) from student;
select distinct(sname),sid from student;
select * from student;
-- update 
update student set marks=marks+10  where marks<50;
select * from student where marks is null;
set sql_safe_updates=0;

-- delete 
delete from student where marks<50;
-- alter 
alter table student add column phone int ;
desc student ;
select * from student;
-- columns at first 
alter table student add column address char(20) first;
-- drop 
alter table student drop column address;
-- rename 
alter table student rename column sname to studentname; 
-- modify - to change the data type , increase or decrease the size of data 
alter table student modify column studentname char(30);
alter table student change column studentname sname varchar(20);


-- table 
rename table student to studentdetails ;
desc studentdetails;
create table student1 as select * from studentdetails;
truncate table studentdetails ;
select * from studentdetails;
select * from student1;
desc studentdetails;
drop table student1;
desc student1;

-- numeric functions 
select round(34.567,2),round(34.123,2),truncate(34.567,2),truncate(34.123,2);
select pow(2,3),sqrt(34),greatest(2,3,35),least(45,673,3);
select ceil(34.567),ceil(34.123),floor(34.567),floor(34.123);

-- string handling functions
select length("pes university"),left("pes university",5),
right("pes university",5),replace("pes univ","pes","srm"),
instr("pes univ","s"),substr("pes university",3,5),
reverse("pes uni"),trim("pes" from "pes university"),
concat("pes","univ"),concat_ws('#',"pes","uni");

-- date handling functions 
select curdate(),now(),
day('2025-07-23'),dayname(curdate()),
monthname(curdate()),year(curdate()),
current_time();

-- add sub dates 
select adddate(curdate(),interval -10 day),
adddate(curdate(),interval 3 month );

select subdate(curdate(),interval -3 year);

select datediff(curdate(),'2024-02-04'); -- return in days 

select period_diff('202602','202502') ; -- yyyymm  return in months 
select date_format(curdate(),"%D %M %Y");
select date_format(curdate(),"%a %b %c %y");

select str_to_date('1st February 2026',"%D %M %Y");

-- aggregate functions 
use hr;
select count(*) as totalemployees from employees;
select min(salary) as minimumsal,max(salary),avg(salary) from employees;
  
  select avg(commission_pct) as normaloneavg,
  avg(ifnull(commission_pct,0)) as normalised ,
  avg(coalesce(commission_pct,0)) as coalavg
  from employees;
  -- aggregates function ignores null values
  


















use hr;

-- 1.Write a query to show the employee details whose job id is  'IT_PROG'
select * from employees where job_id='IT_prog';
-- 2.Write a query to show the employee details hired between 1990 and 1995 
select * from employees where year(hire_date) between 1990 and 1995;
-- 3.Write a query to show the Department id  & hire_date for Neena  & bruce
select first_name,department_id,hire_date from employees where first_name in('Neena','Bruce');
-- 4.Write a query to show the Name and job id of the employees working as accountant or clerk.
select first_name,department_id,hire_date,job_id from employees where job_id like '%account%'  or job_id like '%clerk%';
-- 5.Write a query to show the employee details who has joined before 1995
select first_name,department_id,hire_date from employees where year(hire_date)<1995;
-- 6.Write a query to show the employee details who has not assigned any manager
select first_name,department_id,hire_date from employees where manager_id is null;
-- 7.Write a query to show the details of all employees whose job_id is IT_PROG name and earns salary more than 5,000.
select first_name,department_id,hire_date from employees where salary >5000 and job_id ='IT_PROG';
-- 8.Write a query to show all the employees not belonging from department id 90,80,70
select first_name,department_id,hire_date from employees where department_id not in (80,70,90);

-- 9.Write a query to display employee id, first name, last name, job id  of first 5 highest salaried employees.
select first_name,department_id,employee_id,last_name,salary from employees order by salary desc limit 5;
-- 10.Write a query to display third highest salaried employee details having 'ST_MAN' job id.
select first_name,department_id,hire_date,salary from employees where job_id ='st_man' order by salary desc limit 2,1;
-- 11.Write a query to display the average, highest, lowest, and sum of monthly salaries for all sales representatives
select avg(salary),min(salary),max(salary),sum(salary) from employees where job_id like'%REP%';
-- 12.Write a query to show the earliest and latest join dates of employees
select min(hire_date),max(hire_date) from employees;
-- 13. Write a query to display the no. of weeks the employee has been employed for all employees in department 90
select datediff(curdate(),hire_date)/7  from employees where department_id=90; 
-- 14.Write a query to display hire date, date after 100 days of joining and date before 1 Month of joining for those belong  department id 90
select adddate(hire_date,100) ,adddate(hire_date,interval -1 month) from employees where  department_id=90; 
-- 15.Write a query to display salay, and sal_grade as ‘Good’ if salary >15000 other wise ‘Bad’
select salary, if(salary>15000 ,'good','bad') from employees;
-- 16.Write a query to display id, firstname,department_id salary and list 0 if commission_pct value is NULL for those employees belong to department id 80 and 90 */
 select department_id,first_name,salary,coalesce(commission_pct,0) from employees  where department_id in (90,80); 






/*  Execution Order:
FROM 
WHERE
GROUP BY
HAVING
SELECT
ORDER BY
LIMIT
*/
-- 
# Synatx 
# select columns from tabname where condition group by columns having condition order by column.


# use employees table 
# Question 1: display the number of employees in each department. 
select department_id, count(*) as cntempl from employees 
    group by department_id;

# Question 2:  display total salary paid to employees  in each department

select department_id, sum(salary) as total from employees 
    group by department_id;
# Question 3: display number of employees, avg salary paid to employees in each department.

# Question 4: display the department id, job id, min salary paid to employees group by department_id, job_id.


# Question 5: find the sum of salary, count of employees who belong to the department id 80 and 90  


# Question 6: display the count of the employees based on year( hiredate )


# Question 7: sort and group  the employees based on year and month wise with count of employees 
select month(hire_date),year(hire_date), count(*)
  from employees 
     group by year(hire_date),month(hire_date) 
         order by year(hire_date),month(hire_date)desc ;
          

# Question 8: display the department id, number of employees of those groups that have more than 2 employees -- having clause 
select department_id, count(*) as cntempl 
  from employees 
     group by department_id 
        having cntempl >2;  -- having count(*)>2;
# Question 9:  display the departments which has sum of salary 
#greater than 35000
select department_id, sum(salary) as total
  from employees 
     group by department_id 
        having total>35000;


   /*
CASE <input>
    WHEN <eval_expression_1> THEN <expression if true>
    WHEN <eval_expression_2> THEN <expression if true>
    …
    WHEN <eval_expression_N> THEN <expression if true>
    ELSE <default expression> END 
*/

-- salary  >20000 good 10000 and 20000 avg < less paid 
select salary,
case
when salary >20000 then 'good salary'
when salary between 10000 and 20000 then'avg pay' 
else 'less pay'
end as salarygrade
from employees;

-- categorize employees based on their year of service <365 as less than 1 yr, <730 as 1-2 yrs <1095 as 2-3 yrs else more than 3 yrs 
-- consider todays date as 2000-12-31.
select hire_date,
case 
when datediff('2000-12-31',hire_date)<365 then 'less than a year'
when datediff('2000-12-31',hire_date)<730 then '1-2 year'
when datediff('2000-12-31',hire_date)<1095 then '2-3 year'
else 'more than 3 yr'
end as cat
from employees;

































