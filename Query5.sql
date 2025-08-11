create database shop;
use shop;
create table customers(c_id int not null,c_name char(255),c_no int not null,c_address char(255),o_id int not null);
create table orders(o_id int null, item_name char(255),o_totalamount int not null,c_id int not null);

desc customers;
drop table orders;

insert into customers value('1','ram','9896','kop','111');
insert into customers value('2','sham','9276','sangli','112');
insert into customers value('3','raju','9145','satara','113');
insert into customers value('4','babu','9732','solapur','114');
insert into customers value('5','gullu','9293','pune','115');

select * from customers;

insert into orders value('111','pen','20','1');
insert into orders value('112','ink','35','2');
insert into orders value('115','pencil','10','5');
insert into orders value('116','rubber','5','6');
insert into orders value('113','box','76','3');
insert into orders value('114','diary','60','4');
insert into orders value('117','bag','90','7');

select * from orders;

select customers.c_id,c_address, orders.o_totalamount from customers inner join orders on customers.c_id=orders.c_id;

select customers.c_id,c_name, orders.item_name from customers left outer join orders on customers.c_id=orders.c_id;

select customers.c_id,c_address, orders.o_totalamount from customers right outer join orders on customers.c_id=orders.c_id;

select customers.c_id,c_address, orders.o_totalamount from customers full join orders on customers.c_id=orders.c_id;


