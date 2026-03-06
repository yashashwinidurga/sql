create database comp;
create table offices(office_id int ,office_location varchar(50),manager_id int);
insert into offices(office_id,office_location,manager_id)
values
(1,'NewYork',101),
(2,'London',102),
(3,'Bangalore',103);
select * from offices;

create table departments(department_id int,department_name varchar(50),office_id int);
insert into departments(department_id,department_name,office_id)
values
(1,'Human Resources',1),
(2,'Finance',2),
(3,'IT',3),
(4,'Marketing',1);
select * from departments;

create table employees(
employee_id int,first_name varchar(50),last_name varchar(50),email varchar(50),hire_date date,department_id int);
INSERT INTO employees 
(employee_id, first_name, last_name, email, hire_date, department_id)
VALUES
(101, 'Alice', 'Johnson', 'alice.j@company.com', '2020-05-10', 1),
(102, 'Bob', 'Smith', 'bob.s@company.com', '2019-03-15', 2),
(103, 'Charlie', 'Brown', 'charlie.b@company.com', '2021-07-20', 3),
(104, 'Diana', 'Lee', 'diana.l@company.com', '2018-11-01', 4),
(105, 'Ethan', 'Miller', 'ethan.m@company.com', '2022-01-12', 2),
(106, 'Fiona', 'Davis', 'fiona.d@company.com', '2020-09-23', 3),
(107, 'George', 'Wilson', 'george.w@company.com', '2021-04-18', 1),
(108, 'Hannah', 'Moore', 'hannah.m@company.com', '2019-08-30', 4),
(109, 'Ivan', 'Taylor', 'ivan.t@company.com', '2022-11-05', 3),
(110, 'Julia', 'Anderson', 'julia.a@company.com', '2023-02-10', 2);
select * from employees;

create table salaries(salary_id int,employee_id int ,base_salary int,bonus int);
insert into salaries(salary_id,employee_id,base_salary,bonus)
values
(1,101,90000,10000),
(2,102,95000,12000),
(3,103,100000,15000),
(4,104,88000,9000),
(5,105,65000,6000),
(6,106,70000,7000),
(7,107,55000,5000),
(8,108,60000,4500),
(9,109,72000,7500),
(10,110,63000,5500);
select*from salaries;

select  (first_name + ' ' + last_name) as Full_Name from employees;
select employee_id , department_id ,SUBSTRING(email,1,10) as email_pre from employees;
select distinct department_id from employees;
select *, len(first_name+last_name)as name_length from employees;
select top 5* from employees order by employee_id ;
select *,substring(email,CHARINDEX('@',email),len(email)) as domain from employees;
select e.employee_id,e.first_name,e.last_name,e.email,e.hire_date,e.department_id,s.bonus from employees e join salaries s on e.employee_id=s.employee_id where s.bonus > 5000;
select *,REPLICATE('*',CHARINDEX('@',email)-1)+ substring(email,CHARINDEX('@',email),len(email)) as masked_mail from employees;

select * from employees where department_id=1;
select * from employees where hire_date>'2020-01-01';
select * from employees where department_id in(2,3,4);
select * from salaries  where base_salary between 60000 AND  80000;
select * from employees where last_name like 'M%';
select * from employees where email like '%@company.com';
select * from employees where first_name like '%an%';
select * from employees where hire_date NOT between '2019' and '2022';
select e.*,d.* from employees e join departments d on e.department_id=d.department_id where d.office_id is null;
select * from offices where manager_id is NULL;

select * from employees order by hire_date asc;
select * ,(base_salary + bonus) as total from salaries;
select * from employees order by department_id , last_name ;
select * from employees order by len(first_name);
select * from offices order by manager_id asc;
select *, year(hire_date) as year_ from employees order by year_;
select * from employees order by case when department_id is null then 0 else 1 end , department_id ;


select count(*) from employees;
select department_id,COUNT(department_id) as cd from employees group by department_id;
select min(base_salary)as mini,max(base_salary) as maxi from salaries;
select avg(bonus) as avg_b from salaries;
select e.department_id, sum(s.base_salary+s.bonus) as total from employees e join salaries s on e.employee_id=s.employee_id group by e.department_id;
select count(employee_id) as emp,o.office_id from employees e join departments d on e.department_id=d.department_id join offices o on o.office_id=d.office_id group by o.office_id;
