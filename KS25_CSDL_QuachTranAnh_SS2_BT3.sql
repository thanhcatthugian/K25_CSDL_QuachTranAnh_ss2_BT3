/*
	customer:
    customerId: int, pk, auto_increment
    name: varchar(80), not null
    email: varchar(80) not null, unique
    orders:
    o_id: int, pk, auto_increment
    o_date: date, default: current date
    o_total: decimal(18,2)
    cus_id: int, not null, unique -> foreign key
*/
create database ss2bai3;
use ss2bai3;
create table customers(
customerId int primary key auto_increment,
cus_name varchar(80) not null,
email varchar(80) not null unique
);
create table orders(
o_id int primary key auto_increment,
o_date date default(current_date()),
o_total decimal(18,2) not null,
cus_id int not null unique,
foreign key(cus_id) references customers(customerId)
);
