create database shopdb;
use shopdb;

create table customers (
    id int primary key,
    name varchar(100)
);

insert into customers (id, name) values
(1, 'Nguyen Van Minh'),
(2, 'Tran Thi Ha');

create table orders (
    id int primary key,
    totalamount int,
    customerid int
);

insert into orders (id, totalamount, customerid) values
(101, 500, 1),
(102, 300, 1),
(103, 200, null);

select customerid
from orders
where customerid is not null;

select *
from (
    select customerid, sum(totalamount) as total
    from orders
    where customerid is not null
    group by customerid
) as t;

select c.name, o.totalamount
from customers c
inner join orders o on c.id = o.customerid;