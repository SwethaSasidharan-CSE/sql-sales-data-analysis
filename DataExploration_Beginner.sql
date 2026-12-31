-- List the top 10 orders with the highest sales from EachOrderBreakdown table

select * from EachOrderBreakdown

select top 10 *
from EachOrderBreakdown
order by Sales desc

-- Show the number of orders for each product category in EachOrderBreakdown table

select Category, count(*) as 'Number of Orders'
from EachOrderBreakdown
group by Category

-- Find the total Profit for each SubCategory

select SubCategory, sum(Profit) as 'Total Profit'
from EachOrderBreakdown
group by SubCategory 
