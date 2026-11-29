create database ashok;
use ashok;
create table student(sid int, sname char, sub varchar(10));
-- This is a comment
# This is a comment
/*This is a
multiline comment */
select * from student;
drop table student;
create table student (sid int, sname varchar(20), marks int);
desc student;
select * from student;
insert into student values(1, "Ashok", 45);
insert into student values(2, "Anand", 44);
insert into student values(3,"Dev",39),(4, "shree", 88),(5, "Ram", 99);
select * from student;
insert into student values(6,"sam",null);
insert into student values(6,"sam"); -- error
insert into student(sid, marks) values(7,65);
insert into student values(8,"did",75);
select * from student where marks>45;
select sname from student where marks between 45 and 75; -- It will include 45 and 75 also
select * from student where sid=1;
select * from student where sid=1 or sid=2 or sid=3;
select * from student where sid in (1,2,3); -- multiple or
select * from student where sid not in (4,5,6);
select * from student where sname like '%d'; -- ends with d
select * from student where sname like '%h%'; -- contains h
select * from student where marks like '4%';
select * from student order by marks desc;
select marks, sid, sname from student order by 2; -- Orders by the 2nd column
select * from student order by 2;
select * from student order by marks desc limit 1; # Limits output to number of records
select * from student order by marks desc limit 1,1; #2nd highest - offset (from where to start), limit (how many records to fetch from offset)
select * from student order by marks desc limit 3,2;

insert into student values (10,"shree",35),(11,"dev",66);
select * from student;
select sname from student; -- it will give all records 
select distinct(sname) from student; -- unique values removes duplicates
select distinct(sname), marks from student order by sname;


-- update 

update student set marks=marks+10 where marks<50; 
set sql_safe_updates=0;
select * from student;
update student set marks=75 where sname="ashok";
update student set marks=50 where marks is null;
update student set sname="sid" where sname is null;

-- delete

delete from student where marks=45;

-- alter
alter table student add column addr char(20);
alter table student add column phone int;
alter table student add column (email1 char, email2 char);
alter table student add column gender char after sname;
alter table student rename column sname to stuname;
alter table student drop gender;
-- modify to change the datatype, increse or decrese the size of the data
alter table student modify column sname char(25);
alter table student change column stuname sname varchar(20);

-- wrt table - rename, truncate, drop

rename table student to studentdetails; -- To cahnge the table name 
create table student as select * from studentdetails; -- to create another table using existing table

truncate table studentdetails;  -- removes all data from table but table will be there
select * from studentdetails;

drop table studentdetails;  -- it will delete the whole table

-- numeric functions

select round(34.567,2), round(34.123,2),truncate(34.567,2);  -- 34.57, 34.12, 34.56
select ceil(34.56), floor(34.24); -- 35, 34


-- date function practice(missed)

select date_format(curdate(), "%D %M %Y");   

select date_format(curdate(), "%a %b %c %y");

select str_to_date('1st February 2026', "%D %M %Y");   -- converting string to date

-- Need to download the schema and click on file - open SQL script - upload - ctrl+A - run so it will be loaded. In final exam we need to do this.

-- aggregate functions - min(), max(), sum(), avg(), count() etc. - If missing values are there then first need to fill with 0 then we need to work othrwise we will get wrong answers
use hr;
select count(*) as totalemployees from employees;
select min(salary) as minsalary from employees;
select max(salary) from employees;
select avg(salary) from employees;
select avg(commission_pct) from employees;   -- Normal avg but it is wrong due to null values so fill null then calculate avg.
select avg(ifnull(commission_pct,0)) from employees;
select avg(coalesce(commission_pct,0)) from employees;  -- same as ifnull fill null values with zero then execute

/*  Execution Order:
FROM 
WHERE
GROUP BY
HAVING
SELECT
ORDER BY
LIMIT
*/


