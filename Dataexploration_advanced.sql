-- find out how many new customers were acquired in the year 2014

select count(*) as 'Total Count' from
(select CustomerName, min(OrderDate) as 'MIN ORDER'
from OrderList group by CustomerName 
having year(MIN(orderDate))=2014
) as Customer2014


-- Calculate the percentage of total profit contributed by each sub category to the overall profit

select SubCategory, sum(profit) as 'Total Profit', 
sum(profit)/(select sum(profit) from EachOrderBreakdown)*100 AS PERCENTAGE
from EachOrderBreakdown 
group by SubCategory

--Find the average Sales per customer, considering only customers  who have made more than TEN order

select * from OrderList
select * from EachOrderBreakdown

WITH regcustomer AS
(select CustomerName, avg(sales) as 'Average Sales', count(distinct(o.OrderID)) as 'OrderCount'
from OrderList o JOIN EachOrderBreakdown e
ON o.orderID = e.OrderID
group by CustomerName)
select * from regcustomer where OrderCount > 10

-- Identiy the top performing sub category in each category based on total sales 
-- Include the subcategory name, total sales, and a ranking of sub category within each category

WITH TOPPER AS
(select category, SubCategory, sum(sales) as 'Total Sales',
rank() over(partition by category order by sum(sales) desc) as 'THE RANK'
from EachOrderBreakdown group by category, subcategory) select * from TOPPER where [THE RANK] = 1

