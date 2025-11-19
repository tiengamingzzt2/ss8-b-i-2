-- Bài 1 --

create database session08;
use session08;
create table Products1(
	pros_id int primary key,
	pros_name varchar(150) ,
	pros_price decimal,
	stock_quantity int
);
insert into products1 
values (1, 'Laptop A', 15000000, 20),
	(2, 'Chuột không dây Logitech', 450000, 120),
    (3, 'Bàn phím cơ AKKO', 1200000, 35),
	(4, 'Tai nghe Bluetooth Sony', 850000, 50),
    (5, 'Màn hình Samsung 27 inch', 4500000, 15),
    (6, 'Ổ cứng SSD 500GB Kingston', 1250000, 60);
    
create table Customerss(
	customer_id int primary key,
	customer_name varchar (250),
	customer_city varchar (150)
);
insert into customerss
values ('101', 'Nguyen Van Nam', 'Hanoi'),
	('102', 'Tran Thi Hoa', 'Hanoi'),
    ('103', 'Le Van Quang', 'Da Nang'),
    ('104', 'Pham Minh Anh', 'HCM'),
    ('105', 'Nguyen Thi My Linh', 'Hai Phong');
    
create table Orders1( 
	orderr_id int primary key,
	customer_id INT,
	foreign key (customer_id) references customerss(customer_id), 
	orderr_date DATE,
	orderr_total_amount DECIMAL
);

insert into orders1
values (2001, 101, '2023-05-21', 3200000),
	(2002, 102, '2023-07-15', 2600000),
    (2003, 101, '2023-08-02', 5400000),
    (2004, 103, '2023-03-20', 1250000),
	(2005, 105, '2023-10-05', 780000);
    
SELECT COUNT(*) AS total_products
FROM Products1;

select sum(orderr_total_amount) as total_revenue
from orders1;

select avg(pros_price) as average_price
from products1;

select max(orderr_total_amount) as max_orderr_total_amount,
MIN(orderr_total_amount) AS min_orderr_total_amount
FROM Orders1;

select count(customer_city) as hanoi_customers_count
FROM Customerss
WHERE customer_city = 'Hanoi';


-- bài 2 ---

create table employeess(
	employ_id INT Primary key,
	employ_full_name VARCHAR (200),
	employ_department VARCHAR (200),
	employ_salary DECIMAL,
	employ_hire_date date 
);
 
 insert into employeess
VALUES (1, 'Nguyen Van A', 'IT', 18000000, '2020-05-15'),
	(2, 'Tran Thi B', 'Sales', 15000000, '2019-08-01'),
	(3, 'Le Van C', 'HR', 13000000, '2021-01-20'),
	(4, 'Pham Minh D', 'IT', 20000000, '2018-11-10'),
	(5, 'Hoang Thi E', 'Sales', 14000000, '2022-03-12');

 
 select count(*) as number_of_employees
 from employeess;
 
 select sum(employ_salary) as total_monthly_salary
 from employeess;
 
 select avg(employ_salary) as average_salary
 from employeess;
 
 select max(employ_salary) as employ_highest_salary,
 min(employ_salary) as employ_lowest_salary
 from employeess;
 
 select min(employ_hire_date) as earliest_hire_date
 from employeess;
 
 select sum(employ_salary) as it_department_salary
 from employeess
 where employ_department = 'IT';
 
 