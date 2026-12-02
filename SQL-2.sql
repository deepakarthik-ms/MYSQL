-- create database school
create database school;
-- selecting database
use school;
create table students(
Id INT auto_increment,
Name varchar(30) not null,
Age tinyint check(Age>5),
Class tinyint,
Location varchar(50) default "INDIA",
primary key(Id)
);
create table Marks(
Std_Id Int,
sub1 tinyint unsigned,
sub2 tinyint unsigned,
sub3 tinyint unsigned,
Percentage float(4,2),
foreign key(Std_Id) references students(Id)
);
desc students;
desc marks;


-- inserting students data
insert into students(Name,Age,Class,Location)
values('Deepa',6,8,'Hyderabad'),
('Sowmya',6,7,'Tellapur'),
('Tahanseen',6,7,'Kurnool'),
('Gangothri',7,8,'Warangal'),
('Sushritha',6,8,'Ap');
-- show create table students;

select * from students;
insert into Marks(Std_Id,sub1,sub2,sub3,Percentage)
values(1,75,85,80,80.0),(2,78,79,80,79.0);
select *from Marks;
-- change percentage datatype with float(5,2)
alter table Marks modify percentage float(5,2);
desc Marks;
desc students;
drop table students;
drop table marks;
set sql_safe_updates =0;

-- updating commamd operations
-- get the class 7 data
select * from students
where class =7;

-- Update Std_Id 2 age by 1 year
-- Update 7 class students age by 1 year
-- promote all students to next class
select * from students
where Id = 5;
update students set age = age +1;
select * from students where class =7;
update students set age= age + 1 where class = 7;
update students set class = +1; 
