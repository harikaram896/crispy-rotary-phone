CREATE DATABASE OCTOBER_BATCH
drop database OCTOBER_BATCH


create database assissgment 
/*question: 1

tables creation*/

create table departments(
departmentid int primary key,
departmentname varchar(50) not null unique
)


create table students(
studentid int primary key,
name varchar (50) not null,
age int check (age >= 17),
departmentid int foreign key references departments (departmentid))


create table course (
courseid int primary key,
coursename varchar (60) not null,
depatmentid int foreign key references departments (departmentid))


/*question :2

inserting
*/

insert into departments
(departmentid,departmentname)
select 1,'data science' union all
select 2, 'mechanical' union all
select 3, 'java'    union all
select 4,'python'    union all
select 5 ,'data analytics' 

select* from departments


insert into students
(studentid,name,age,departmentid)
values ( 101 ,'rahul ',21,1),
         (102,'deekshi',19,5),
         (103,'vara',22,2),
         (104,'sai',18,3),
         (105,'harika',23,4);

--insert courses
      insert into course(courseid ,coursename ,depatmentid)
       values
       (201,'DBMS',1),
       (202,'science',2),
       (203,'java',3),
       (204,'AI',1),
       (205,'analytics',5);




 /* question :3 */
  -- display all students whose age is greater than 20


  select*from students where age>20
         
  --display all the courses of the "computer science" department.
  select*from course as crs,departments as dep
  where crs.depatmentid=dep.departmentid and dep.departmentname='computer science '
  
  -- display all students who belong to the "electronics" depatment.
  select*from students as stud,departments as dep 
  where stud.departmentid=dep.departmentid and dep. departmentname='electronics'

--diplay students whose age is between 18 and 22.
select* from students as stud
where age between 18 and 22


--Q4:joins
--inner join students with departments (to show student names with their department names).

select stud.*,dep.departmentname from students as stud
inner join departments as dep on stud.departmentid=dep.departmentid

--left join courses with departments (to show all courses ,even if some department does not exist)

select crs.*,dep.departmentname from course as crs
left join departments as dep on crs.depatmentid=dep.departmentid

--right join students with courses (to show all courses ,even if no students has enrolled in them ).
    
select stud.*,crs.coursename from students as stud
right join course as crs on crs.courseid=stud.departmentid

