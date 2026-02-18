show databases;

create database bmw_cars;

use bmw_cars;

show tables;

select * from bmw;

select distinct model from bmw;
select distinct transmission from bmw;
select distinct fuelType from bmw;
select distinct engineSize from bmw;

/*price*/
select max(price) from bmw;
select avg(price) from bmw;
select min(price) from bmw;

/* model */
select count(model) from bmw;

SELECT model, count(*)
FROM bmw
GROUP BY model;

SELECT year, count(*)
FROM bmw
GROUP BY year;

SELECT year, model, count(*)
FROM bmw
GROUP BY year,model 
order by year desc;

SELECT transmission, model, count(*)
FROM bmw
GROUP BY transmission,model ;

SELECT fuelType, model, count(*)
from bmw
GROUP BY fuelType, model
order by model;

SELECT 
AVG(mileage) AS AverageMileage,
MAX(mileage) AS MaxMileage 
from bmw;

SELECT 
AVG(price) AS AveragePrice,
MAX(price) AS MaxPrice 
from bmw;

SELECT price, model
from bmw
GROUP BY price,model
order by price desc;

SELECT price
from bmw
order by price desc;

SELECT * FROM bmw
where price = 123456;

SELECT model, transmission
FROM bmw
WHERE price = (SELECT price FROM bmw WHERE mileage = 67068);











