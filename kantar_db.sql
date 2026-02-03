create database Kantar_db;

use kantar_db;

select * from data_a;

select * from data_b;

/*1) How to identify the Records (Order ID + Product ID combination) present in data1 but missing in data2 (Specify the number of records missing in your answer)*/
select count(*) as missing_records
from data_a da left join data_b db
on da.`Order Id` = db.`Order Id`
And da.`product Id` = db.`product Id`
where db.`order id`is null;

select da.`Order Id`, da.`product Id`
from data_a da left join data_b db
on da.`Order Id` = db.`Order Id`
And da.`product Id` = db.`product Id`
where db.`order id`is null;

select da.`Order Id`, da.`product Id`
from data_a da 
where not exists
(select * 
from data_b db
where da.`Order Id` = db.`Order Id`
And da.`product Id` = db.`product Id`);



/*2) How to identify the Records (Order ID + Product ID combination) missing in data1 but present in data2 (Specify the number of records missing in your answer)*/

select db.`Order Id`, db.`product Id`
from data_a da right join data_b db
on da.`Order Id` = db.`Order Id`
And da.`product Id` = db.`product Id`
where da.`order id`is null;


/*3) Find the Sum of the total Qty of Records missing in data1 but present in data2*/

select sum(db.qty) as missing_records
from data_a da right join data_b db
on da.`Order Id` = db.`Order Id`
And da.`product Id` = db.`product Id`
where da.`order id`is null;


/*4) Find the total number of unique records (Order ID + Product ID combination) present in the combined dataset of data1 and data2*/

select count(*) as total_unq_records from 
(select `Order Id`,`product Id`
from data_a
union
select `Order Id`,`product Id`
from data_b) 
as combined;

select `Order Id`,`product Id`
from data_a
union
select `Order Id`,`product Id`
from data_b;