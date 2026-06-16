create database decolab;
use decolab;
show tables;
alter table `clean_dataset for data analytics`
rename to clean_dataset;

select * from clean_dataset
limit 10;
alter table clean_dataset
drop column MyUnknownColumn;

/*Total Orders*/
select count(*) as Total_Orders 
from clean_dataset;

/*Total Revenue*/
select sum(TotalPrice) as Total_Revenue 
from clean_dataset;

/* Average Order Value */
select avg(TotalPrice) as Avg_Order_Value 
from clean_dataset;

/*Total 10 Highest Orders*/
select OrderID, CustomerID,TotalPrice 
from clean_dataset
order by TotalPrice desc
limit 10;

/*Top Payment Method*/
select PaymentMethod,sum(TotalPrice)as Sum_of_totalPrice
from clean_dataset
group by PaymentMethod
order by Sum_of_totalPrice desc;

/*Product wise Revenue*/
select Product,sum(TotalPrice)as Revenue
from clean_dataset
group by Product
order by Revenue desc;

/*Average Quantity per Product */
select Product, avg(Quantity)as Avg_Quantity
from clean_dataset
group by Product
order by Avg_Quantity desc;

/*Order by Coupon*/
select CouponCode,count(CouponCode)as Total_CouponCode
from clean_dataset
group by CouponCode
order by Total_CouponCode desc;

/* Referral Source Analysis*/
select ReferralSource,count(*)as Total_Orders
from clean_dataset
group by ReferralSource
order by Total_Orders desc;

/* Highest Top 10 Spending Customers*/
select CustomerID,sum(TotalPrice)as Total_Spend
from clean_dataset
group by CustomerID
order by Total_Spend desc
limit 10;

/*Average items in cart*/
select avg(ItemsInCart)as Average_items_in_Cart
from clean_dataset;
