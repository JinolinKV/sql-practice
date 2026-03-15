use mydb;
drop table  if exists dept;
create table dept(deptid int primary key,deptname varchar(20));
INSERT INTO dept values (10,'Sales');
INSERT INTO dept values (20,'Accounts');
INSERT INTO dept values (30,'IT');
INSERT INTO dept values (40,'Marketing');
INSERT INTO dept values (50,'HR');

drop table if exists employee;
create table employee(empid int primary key,ename varchar(30),deptid int,salary int);
INSERT into employee values (108,'Ashok Kumar',30,12000);

INSERT into employee values (101,'Rajaram',10,12000);
INSERT into employee values (102,'Rajesh Kumar',10,10000);
INSERT into employee values (103,'Naveen',20,10000);
INSERT into employee values (104,'Shabeer',20,10000);
INSERT into employee values (105,'Suresh Kumar',10,38000);
INSERT into employee values (106,'Kesavan',30,60000);		
INSERT into employee values (107,'Naveen',30,12000);

INSERT into employee values (109,'Charles',10,38000);
INSERT into employee values (110,'Ashok',30,45000);
select * from employee;
select * from dept;

-- 1.Display employee name and department name.
select e.empid,e.ename,d.deptid,d.deptname
	from employee as e
		inner join dept as d
        on e.deptid=d.deptid;
 
-- 2.Display employees who do not belong to any department.
select e.* from employee e
	left join dept d
	on e.deptid = d.deptid
	where d.deptid is null;    
    
-- 3.Display departments with no employees.
select d.*
	from dept d left join 
    employee e on e.deptid=d.deptid
    where e.empid is null;
    
-- 4.Display department with highest total salary.
select d.deptid,d.deptname,t.total from dept d join
	(select deptid,sum(salary) as total
	from employee
	group by deptid
    order by total desc
    limit 1 ) t
    on t.deptid=d.deptid;
    

    
-- 5.Find second highest salary overall (2 different methods).
with cte as
(select empid,ename,deptid,salary,
	dense_rank() over(order by salary desc) as ranking
    from employee)
    select * from cte 
    where ranking=2;
    
select *
from employee
where salary = (
    select max(salary)
    from employee
    where salary < (
        select max(salary)
        from employee));
        
-- 6.Find employees earning more than the average salary of their department.(No window function. Use subquery.)
  select e.* ,d.avge from employee e
	join 
	(select deptid,avg(salary) as avge
	from employee
    group by deptid) d 
    on e.deptid=d.deptid
    where e.salary>d.avge;

-- 7.Find departments having more than 2 employees.
select * from (
select deptid,count(*) as employees
	from employee
    group by deptid) t
    where employees>2;
   
-- 8.Find the third highest salary.
select max(salary) from employee
	where salary<(select max(salary) from employee 
		where salary<(select max(salary) from employee));
        
select * from 
(select empid,ename,deptid,salary,
	dense_rank() over(order by salary desc) as rn
	from employee) t
    where rn=3;
    
-- 9.Find employees who share the same salary as someone else.
select e.* from employee e join 
	(select salary,count(*) as counting from employee
	group by salary) d on e.salary=d.salary
    where d.counting>1;
    
-- 10.Find duplicate employee names.
select e.* ,d.counting from employee e join 
	(select ename,count(*) as counting from employee
	group by ename) d on e.ename=d.ename
    where d.counting>1;
    
-- 11.Write query to find employees whose salary is greater than their manager's salary.
select e.* from einfo e
	join einfo m
    on e.managerid=m.empid
    where e.salary>m.salary;
    
-- 12.Find employees whose salary is greater than the average salary of their managers’ team.
select e.*
from einfo e
join (
    select managerid, avg(salary) as avg_sal
    from einfo
    group by managerid
) t
on e.managerid = t.managerid
where e.salary > t.avg_sal;