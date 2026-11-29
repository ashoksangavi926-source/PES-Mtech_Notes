use hr;
#Q1. WAQ to display the details of employees like id, names , salary ,
# and the names of the departments they work in.  
select e.employee_id, e.first_name, e.salary, d.department_name
	from employees e join departments d
		on e.department_id=d.department_id;
  
#Q2. WAQ to display the details of employees like id, names , salary ,
# and the names of the departments they work in. Also include such
#employees who are not assigned to any departments yet.  
select e.employee_id, e.first_name, e.salary, d.department_name
	from employees e left join departments d
		on e.department_id=d.department_id;
 
 
# Q3. WAQ to display the details of employees like id, names , salary ,
# and the names of the departments they work in. Include the list of departments
#where no employees are working. 
select e.employee_id, e.first_name, e.last_name, e.salary, d.department_name
	from employees e right join departments d 
		on e.department_id=d.department_id;
 
 
 
#Q4. WAQ to display the details of employees like id, names , salary ,
# and the names of the departments they work in. Also include such
#employees who are not assigned to any departments yet and the list of 
#departments where no employees are working.
select e.employee_id, e.first_name, e.last_name, e.salary, d.department_name
	from employees e left join departments d 
		on e.department_id=d.department_id
        union
select e.employee_id, e.first_name, e.last_name, e.salary, d.department_name
	from employees e right join departments d 
		on e.department_id=d.department_id;
# Full join will not supports in SQL so we use union insted of full join
 
 
 
#Q5. WAQ to display the details of employees along with the departments, cities and 
#the country they work in.
select e.*, d.department_name, l.city, c.country_name from hr.employees e join hr.departments d
	on e.department_id=d.department_id
		join hr.locations l on l.location_id=d.location_id
        join hr.countries c on c.country_id=l.country_id;            # To get the column names use db.table
 
 
#Q6. WAQ to get the count of employees working in different cities.
#display such cities which has more than 20 employees working in them.
select city, count(*) from hr.employees e join hr.departments d
	on e.department_id=d.department_id
    join hr.locations l on l.location_id=d.location_id
		group by city having count(*) > 20;
       
     
#Q7. Display the list of employees who are based out of America Region.
select e.* from hr.employees e
left join hr.departments d on e.department_id = d.department_id
left join hr.locations l on l.location_id = d.location_id
left join hr.countries c on l.country_id = c.country_id
left join hr.regions r on c.region_id = r.region_id
where r.region_name like ('%america%');

#Q8. WAQ to list the employees working in 'Seattle'.
select e.* from hr.employees e
left join hr.departments d on e.department_id = d.department_id
left join hr.locations l on l.location_id = d.location_id
where l.city = 'Seattle';

#Q9. WAQ to list the details of employees, their department names and the job titles.
select e.*, d.department_name, j.job_title from hr.employees e
left join hr.departments d on e.department_id = d.department_id
left join hr.jobs j on e.job_id = j.job_id;

-- --------------------------------------
#Natural join - primitive join - uses any columns with same name and datatype to perform the 
#join.

#Write a query to find the addresses (location_id, street_address, city, state_province, 
#country_name) of all the departments.
select 
	location_id, street_address, city, state_province, country_name 
from hr.departments d
natural join hr.locations l
natural join hr.countries c;


#write a query to display job title, firstname , difference between max salary and 
#salary of all employees using natural join 
select j.job_title, e.first_name,  (j.max_salary - e.salary) as diff from hr.employees e
natural join hr.jobs j;

-- ----------------------------------------------------------------
 -- ---------------------------------------------------------------------------------------

 #Self join 
-- Write a query to find the name (first_name, last_name) and hire date of the employees 
#who was hired after 'Jones'.
select e1.first_name, e1.last_name, e1.hire_date from hr.employees e1 
join hr.employees e2 
where e2.last_name = 'Jones' and e1.hire_date > e2.hire_date;


# Write a query to display first and last name ,salary of employees who earn less than the 
#employee whose number is 182 using self join  
select e1.* from hr.employees e1 
join hr.employees e2
where e2.employee_id = 183 and e1.salary < e2.salary;
 
-------------------------------------------------------------------

/*
#Cross Join - cartersian product between tables
			- every row of 1 table mapped to every row of other table.
            - m*n rows
            - cross join   ,   join 

*/

select * from hr.employees, hr.departments;
select * from hr.employees cross join hr.departments;
select * from hr.employees join hr.departments;

-- extra practices 
 
  
 -- 1.Display the first name, last name, department id and department name, for all employees for departments 80 or 40.
select e.first_name, e.last_name, e.department_id, d.department_name from hr.employees e
left join hr.departments d on e.department_id = d.department_id
where d.department_id in (80, 40);
 
-- 2. Write a query in SQL to display the full name (first and last name), and salary of those employees who working in
--  any department located in London. */
select e.first_name, e.last_name, e.salary from hr.employees e
left join hr.departments d on e.department_id = d.department_id
left join hr.locations l on d.location_id = l.location_id
where l.city = 'London';

 -- 3.	Write a query in SQL to display those employees who contain a letter z to their first name and also display their last name,
 -- department, city, and state province. (3 rows)
select e.first_name, e.last_name, d.department_name, l.city, l.state_province from hr.employees e
left join hr.departments d on e.department_id = d.department_id
left join hr.locations l on d.location_id = l.location_id
where e.first_name like ('%z%');

-- 4.	Write a query in SQL to display the job title, department id, full name (first and last name) of employee, starting date 
-- and end date for all the jobs which started on or after 1st January, 1993 and ending with on or before 31 August, 2000. (use employee,job_history)
select concat(e.first_name, e.last_name) as full_name, j.job_title, jh.start_date, jh.end_date from hr.employees e
left join hr.job_history jh on e.job_id = jh.job_id
left join hr.jobs j on e.job_id = j.job_id
where jh.start_date >= '1993-01-01' and jh.end_date <= '2000-08-31';

   
-- 5.	.Display employee name if the employee joined before his manager.
select e1.first_name, e2.last_name, e1.hire_date, e1.manager_id, e2.hire_date from hr.employees e1
join hr.employees e2 on e1.manager_id= e2.employee_id
where e1.hire_date < e2.hire_date;



-- 6 •Write a query in SQL to display the name of the department, average salary and number of employees working in that department who 
-- got commission. */
select d.department_name, avg(e.salary) as avg_sal, count(e.employee_id) as ct from hr.employees e
left join hr.departments d on e.department_id = d.department_id
where e.commission_pct is not null
group by d.department_name;


  

-- 7. Write a query in SQL to display the details of jobs which was done by any of the employees who is  earning a salary on and above 12000( use job_history,employee) */
select job.job_title, j.* from hr.job_history j 
left join hr.jobs job on j.job_id = job.job_id
left join hr.employees e on j.job_id = e.job_id
where e.salary >= 12000;


-- 8. Write a query in SQL to display the employee ID, job name, number of days worked in for all those jobs in department 80.(use job, job_history)
select e.employee_id, j.job_title, jh.end_date, jh.start_date, datediff(jh.end_date, jh.start_date) as days_worked from hr.employees e
inner join hr.jobs j on e.job_id = j.job_id
inner join hr.job_history jh on e.job_id = jh.job_id;