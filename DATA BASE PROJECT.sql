drop database if exists ecommerce;
create database ecommerce;
use ecommerce;

-- creating tables
create table products (
    productid int auto_increment primary key, 
    productname varchar(150), 
    price decimal(10,2)
);

create table customers (
    customerid int auto_increment primary key,
    customername varchar(500),
    address varchar(250),
    email varchar(100), 
    city varchar(150)
);

create table orders (
    orderid int auto_increment primary key,
    customerid int,
    productid int,
    orderdate date,
    quantity int,
    foreign key (customerid) references customers(customerid),
    foreign key (productid) references products(productid)
);

-- input the data in tables
insert into products (productname, price) values
('laptop', 80000),
('mouse', 1200),
('keyboard', 2500),
('monitor', 15000),
('usb cable', 500);

insert into customers (customername, city, email, address) values 
('fateh', 'peshawar', 'fateh.shah@gmail.com', 'tajabad'),
('khalifa', 'waziristan', 'khalifa@gmail.com', 'upper waziristan'),
('humam', 'peshawar', 'humam@gmail.com', 'abdara');

insert into orders (customerid, productid, orderdate, quantity) values 
(1, 1, '2025-06-01', 1),
(2, 2, '2025-06-05', 2),
(1, 3, '2025-06-10', 1),
(3, 1, '2025-06-12', 1),
(3, 4, '2025-06-15', 1);

-- create a view for peshawar orders
create view peshawarorders as
select 
    o.orderid, 
    c.customername, 
    p.productname, 
    o.orderdate, 
    o.quantity
from orders o
join customers c on o.customerid = c.customerid
join products p on o.productid = p.productid
where c.city = 'peshawar';

-- checking order duplication
select 
    p.productname as productname, 
    count(*) as timesordered
from orders o
join products p on o.productid = p.productid
group by o.productid
having count(*) > 1;

-- left join 
select 
    p.productname, 
    o.orderid
from products p
left join orders o on p.productid = o.productid;

-- right join 
select 
    c.customername, 
    o.orderid
from orders o
right join customers c on o.customerid = c.customerid;

-- self join 
select 
    a.productname as producta, 
    b.productname as productb, 
    a.price, 
    b.price
from products a
join products b on a.price < b.price;

-- -------------------------------------- cross join-------------------------------------------------------
select 
    c.customername, 
    p.productname
from customers c
cross join products p;

create user if not exists 'fateh'@'localhost' identified by 'password123';
-- granting permission
grant insert on ecommerce.orders to 'fateh'@'localhost';

-- revoke permmission
revoke insert on ecommerce.orders from 'fateh'@'localhost';

-- displayin tables
select * from products;
select * from customers;
select * from orders;
select * from peshawarorders;
-- **finsihed program **