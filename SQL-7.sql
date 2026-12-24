create database IT_Company;
use IT_Company;
create table Employees(
ID varchar(15),
Name varchar(20),
Dept_id varchar(15),
Salary int
);
desc employees;
create table Department(
Dept_id varchar(15),
dept_Name varchar(20),
location varchar(30)
);
desc Department;

insert into Employees(ID,Name,Dept_id,Salary)
values('E1','Deepa','D1','30000'),
('E2','Sushritha','D2','25000'),
('E3','Sowmya','D3','27000'),('E4','Tahaseen','D4','23000'),('E5','Gangothri',null,'27000');

insert into Department(Dept_id,dept_name,location)
values('D1','IT','Hyderabad'),
('D2','Sales','Andhra'),
('D3','IT','Telangana'),('D4','Sales','Hyderabad');
select * from employees;
select* from Department;

-- return employee details with department name who belongs to any one department
select ID,Name,dept_name from Employees
inner join Department
on Employees.dept_id = Department.Dept_id;

-- return every employee details with dept name who belongs to some department with salary more than 25000
select ID,Name,dept_name from employees
inner join Department
on Employees.dept_id = Department.Dept_id
where salary > 25000;

select dept_id, count(*) from Employees
group by dept_id;

select dept_name, count(*) from Employees
inner join Department
on Employees.dept_id = Department.dept_id
group by dept_name;

-- return employee details with dept name who belongd to some dept using equie join 
select ID,name,Dept_name from Employees,Department
where Employees.dept_id =  Department.dept_id; 

-- return employee id with department name with natural join
select ID,Dept_name from employees
natural join department;

-- return every employee details with department name
select  ID,name,dept_name,location from Employees
left join department
on Employees.dept_id =  Department.dept_id; 

-- select the andhra location employees details
select ID,name,Dept_name from Employees
inner join department
on Employees.dept_id =  Department.dept_id
where location = 'Andhra';

-- return the employees details with deptname,by using right join
select  ID,name,dept_name,location from Department
right join Employees
on Employees.dept_id =  Department.dept_id; 
drop table employees;

-- return each dept employee details
(select ID,name,dept_name,location,salary,Employees.dept_id from Department
left join Employees
on Employees.dept_id =  Department.dept_id)
union all
(select ID,name,dept_name,location,salary,Employees.dept_id from Department
right join Employees
on Employees.dept_id =  Department.dept_id);

(select ID,name,dept_name,location,salary,Employees.dept_id from Department
left join Employees
on Employees.dept_id =  Department.dept_id)
union
(select ID,name,dept_name,location,salary,Employees.dept_id from Department
right join Employees
on Employees.dept_id =  Department.dept_id);
SELECT * FROM DEPARTMENT;
select * from employees;

-- return it department employees
select * from department
where dept_Name ='IT';

-- return where emp id is E1 department
 select * from employees where dept_id = (select dept_id from department where ID = 'E1');
 
 -- RETURN EMPLOYEES THOSE SALARY IS MORE THAN AVERAGE SALARY OF EMPLOYEES
 select * from employees
 where salary > (select avg(salary) from employees);
 
 -- RETURN THE DEPT WHOSE EMPLOYEES TOTAL COUNT IS MORE THAN THE D2 DEPT EMPLOYEE COUNT
 select dept_id,count(*) from employees
 group by dept_id
 having count(*) > (select count(*) from employees where dept_id ='D2');
 
 -- Return the depts which is average salary is more than 25k
 select dept_id,avg(salary)from employees
group by dept_id
having avg(salary)> 25000;

-- Derived from or temporary table
select * from (select dept_id, avg(salary) as avg_salary from employees
group by dept_id) as dept_avg_salary
where avg_salary > 25000;

-- subquery in select clause
select ( select count(*) from employees) as total_count;

-- Return employee details those we are belongs to D3 dept,(along with dept name)
select * from employees where dept_id = (select dept_id from employees where  dept_id ='D3');

-- Join employee table and Department table
select id,name,dept_name from employees e
inner join department d
on e.dept_id = d.dept_id
where e.dept_id =(select dept_id from employees where id ='E1');

-- return the employee details those are belongs to 'E1' DEPT, except 'E1'
select id,name,dept_id from employees
where dept_id =(select dept_id from employees where id ='E1') and id != 'E1';

-- select maximum salary
select max(salary) from employees;
-- select maximum salary employee details
select * from employees
order by salary desc
limit 1;
-- sub query
select * from employees
where salary =(select max(salary) from employees);

-- Multi row sub queries
-- Return the employee details whose salary is greater than any one of the sales(d2) dept employees salary
select * from employees
where salary > any(select salary from employees where dept_id ='d2');

 -- Return the employee details whose salary is greater than any one of the sales dept employees salary(Except sales dept)
 select * from employees
where salary > any(select salary from employees where dept_id ='d2') and iD != 'd2';

-- Return the sales(d2) dept employee details
select * from employees
where dept_id ='d2';

-- Return the employee details those salary is greater than all of sales(d2) dept employees salary
select * from employees
where salary > all(select salary from employees where dept_id ='d2');

-- use classicmodels
use classicmodels;

select * from customers;
select * from orders;

-- Return the customer details who placed order
select * from customers
where customernumber in(select customernumber from orders);

select * from orderdetails;
-- Return the customer details those who are placed order productcode = 'S10_1678'
SELECT * FROM CUSTOMERS
where customernumber in(select customernumber from orders
where ordernumber in(select ordernumber from orderdetails
where productcode ='S10_1678'));

select * from employees;

-- Find maximum salary in each dept
select dept_id, max(salary) from employees
group by dept_id;
-- find maximum salary employee details in each dept
select * from employees e
where e.salary = (select max(salary) from employees e1
where e1.dept_id = e.dept_id);

-- return the minimum salary employee details in each dept
select * from employees e
where e.salary = (select min(salary) from employees e1
where e1.dept_id = e.dept_id);

-- return the employee details those salary is more than their dept avg salary
select * from employees e
where e.salary = (select avg(salary) from employees e1
where e1.Dept_id = e.Dept_id);
desc employees;
