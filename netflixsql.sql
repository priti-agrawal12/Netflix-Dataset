drop database netflixdb;
show databases;
create database netflixdb;
use netflixdb;
show tables;
select*from netflixcleandata;
select count(*) as total_customers from netflixcleandata ;
select count(*)as active_customers from netflixcleandata
where Account_Status="Active";
select subscription_Plan,count(*)as customers from netflixcleandata
group by Subscription_Plan order by customers desc;
select Subscription_Plan,sum(customer_revenue)as revenue from netflixcleandata
group by subscription_Plan order by revenue desc;
select Genre,count(*)as popular_genre from netflixcleandata
group by Genre order by popular_genre desc;
select Country,count(*)as customers from netflixcleandata
group by Country order by Customers desc;
select Device,count(*)as device_usage from netflixcleandata
group by Device order by device_usage desc;
select Subscription_Plan,round(avg(Watch_Hours),2)as avg_watch_hours from netflixcleandata
group by Subscription_Plan order by avg_watch_hours desc;
select Customer_Name,customer_revenue  from netflixcleandata
order by customer_revenue desc limit 10;
select Content_Type,count(*)as total from netflixcleandata
group by Content_Type ;
select Account_Status,count(*)as customers from netflixcleandata
group by Account_Status order by customers desc;



