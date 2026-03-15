use mydb;
select * from emp;

-- 1 Write a query to find total salary department-wise.
select dept ,sum(salary) from emp 
	group by dept;
    
-- 2 Display department and gender wise salary total.
select dept, gender,sum(salary)
	from emp group by dept,gender 
    order by dept;
   
-- 3 Find average salary of each department.
select dept,round(avg(salary) ,2) as avg_salary
	from emp
    group by dept;

-- 4. List employees whose per-day salary > 800.
select empid,ename,dept,
	gender,salary,
	salary/30 as perday
    from emp 
    where salary/30>800;

-- 5. Display employees whose experience is more than 5 years.
select empid,ename,dept,gender, 
	year(current_date())-year(dojoin) as experience
    from emp 
    where year(current_date())-year(dojoin) > 5;
    
-- 6. Show only Sales and IT department employees.
select * from emp 
	where dept in ('sales','it')
    order by dept,gender;
    
-- 7. Display departments whose total salary > 100000.
select dept,sum(salary) as total_sal
	from emp
    group by dept
    having total_sal>100000;
    
-- 8.Show gender-wise employee count.
select gender, count(empid) as counts
	from emp
    group by gender;

-- 9. Find departments having more than 5 employees.
select dept, count(empid) as employees
	from emp group by dept 
    having employees>3;

-- 10.Display departments whose average salary > 30000.
select dept ,round(avg(salary) ,2)as avg_sal
	from emp 
    group by dept
    having avg_sal>30000;
    
-- 11.Show department + gender wise total salary
select dept,gender,sum(salary) as total
	 from emp 
     group by dept,gender
     order by dept;
     
-- 12.Display department & designation wise salary summary with grand total.
select dept,desig,
	count(empid)as employee,
    sum(salary) as tot_sal
	from emp 
    group by dept,DESIG
    order by dept;
    
-- 13. Generate department wise + overall salary total using ROLLUP.
select dept,sum(salary)
	from emp
    group by dept with rollup;
     
-- 14. Create gender-wise + department-wise salary summary including subtotal and grand total.
select dept,gender,sum(salary)
	from emp
    group by dept,gender
    with rollup;

-- 15. Display: empid, ename, dept, salary, perday_salary,age,experience
select empid,ename,salary,
	round(salary/30,2) as perday_sal,
    salary*12 as annual_salary,
    year(current_date())-year(dobirth) as age,
    year(current_date())-year(dojoin) as experience
    from emp;
    
-- 16.Find employees whose age > 45 and experience > 5.
select empid,ename,
	year(current_date())-year(dobirth)as age,
    year(current_date())-year(dojoin) as experience
    from emp
    where year(current_date())-year(dobirth)>45 and 
    year(current_date())-year(dojoin)>5;
    
-- 17.Find employees whose salary deviation > 5000.
select empid,ename, salary-23750 as deviation
	from emp
    where salary-23750>5000;
    
-- 18. Display employees whose joining quarter is Q2.
select empid,ename,
	case
    when month(dojoin) in (4,5,6) then 'q1'
    when month(dojoin)in (7,8,9) then 'q2'
    when month(dojoin) in (10,11,12) then 'q3'
    when month(dojoin) in (1,2,3) then 'q4'
    end as quarters
    from emp
    having quarters='q2';
    
-- 19.Create a view for IT department employees only.
create view  it_dept as
	select * from emp
    where dept='it';
    
select * from it_dept;

-- 20.Create a view that hides salary and DOB for security purpose.
create view secured as
	select empid,ename,dept,desig,gender,dojoin,
		location,type,mobile
        from emp;
        
select * from secured;

-- 21.Modify a view to include joining quarter column.
alter view secured as 
	select empid,ename,dept,desig,gender,dojoin,
		location,type,mobile,
        case 
			when month(dojoin) in (4,5,6) then 'q1'
            when month(dojoin) in (7,8,9) then 'q2'
            when month(dojoin) in (10,11,12) then 'q3'
            when month(dojoin) in (1,2,3) then 'q4'
            end as quarters
        from emp;
        
-- 22.Write a query using view to display employees with experience < 3 years.
create view employees as
	select empid,ename,dept,desig,gender,dojoin
		location,type,mobile,
        year(current_date())-year(dojoin) as experience
        from emp;
        
select * from employees
	where experience<3;
    
-- 23.Convert gender → f → Female, m → Male
select empid,ename,dept,
	if(gender='f','female','male') as gender
    from emp;

-- 24. Convert type → c → Contract t → Temporary r → Regular i → Intern
select empid,ename,dept,
	case 
		when type ='c' then 'contract'
        when type='t' then 'temporary'
        when type='r' then 'regular'
        when type ='i' then 'intern'
        end as type
        from emp;
        
-- 25.Display gender-wise salary breakup into columns:


-- SET OPERATIONS
-- 1.Find customers who used Zomato but never used Blinkit.
SELECT * FROM zomato
except 
select * from blinkit;

-- 2.Find customers who used Blinkit but never used Zomato.
select * from blinkit
except
select * from zomato;

-- 3.Find customers who used both Zomato and Blinkit.
select customer_id, customer_name  from zomato
intersect
select customer_id, customer_name  from blinkit;

-- 4.Find total unique customers across both platforms.
create view total as 
	select * from zomato
	union
	select * from blinkit;
    
select count(distinct customer_id) from total;
select distinct customer_id,customer_name from total;

-- 5.Display complete order history of both platforms together
select * from total;

-- 6. Display complete order history including duplicates.
select * from zomato
union all
select * from blinkit;

-- 7. Find total revenue generated by Zomato.
select sum(order_value) as revenue 
	from zomato;
-- 8.Find total revenue generated by blinkit.
select sum(order_value) as revenue
	from blinkit;
    
-- 9.Find overall combined revenue.
select sum(order_value) from total;
	
select sum(order_value) from
	(select order_value from zomato
    union all
    select order_value from blinkit) as t;
    
-- 10.Find revenue generated by each customer (combined platforms).
select customer_id,sum(order_value) from total
	group by customer_id;
    
-- 11. Find top 5 highest spending customers.
select customer_id,customer_name,
	sum(order_value) as sending from total
	group by customer_id,customer_name
    order by sum(order_value)  desc
    limit 5;
	
-- 12. Find month-wise total revenue.
select month(order_date), sum(order_value)
	from total
    group by month(order_date);
    
-- 13.Find month-wise order count.
select month(order_date), count(*)
	from total
    group by month(order_date);

-- 14.Find highest revenue generating month.
select month(order_date), sum(order_value)
	from total
    group by month(order_date)
    order by sum(order_value) desc
    limit 1;
    
-- 15.Compare January vs February revenue.
select month(order_date),count(*) as no_of_order,
	sum(order_value) as revenue
    from total
    group by month(order_date);

-- 16.Find customers who ordered in January but not in February.
select customer_id,customer_name
	from total
    where month(order_date)=1
    except
    select customer_id,customer_name
	from total
    where month(order_date)=2;
    
-- 17.Find customers who ordered in February but not in January.
select customer_id,customer_name
	from total
    where month(order_date)=2
    except
    select customer_id,customer_name
	from total
    where month(order_date)=1;
    
-- 18.Find customers who ordered in both January & February.
select customer_id,customer_name
	from total
    where month(order_date)=2
    intersect
    select customer_id,customer_name
	from total
    where month(order_date)=1;

-- 19.Create a view called all_orders
create view all_orders as 
	select * from zomato
	union
	select * from blinkit;
    
-- 20.Using view, display: customer_id | total_spent | total_orders
select customer_id,sum(order_value),
	count(*) from all_orders
    group by customer_id;
    
-- 21.Using view, find customer who spent the maximum amount.
select customer_id,sum(order_value)
	from total
    group by customer_id
    order by sum(order_value) desc
    limit 1;
    
-- 22.Find repeat customers (customers with more than 1 order).
select customer_id,sum(order_value) as order_value,
	count(*) as counts from total
    group by customer_id
    having counts>1;

-- 23.Find customers whose average order value > 500.
select customer_id,avg(order_value) as order_value
	from total
    group by customer_id
    having order_value>500;
     

