-- Find the customer with the highest total sales across all orders

select * from OrderList
select * from EachOrderBreakDown

select Top 1 CustomerName, sum(Sales) as 'Total Sales'
from OrderList o JOIN EachOrderBreakDown e 
ON o.OrderID = e.OrderID
group by CustomerName
order by [Total Sales] desc

-- Find the month with the highest average sales in the orderlist table

select Top 1 Month(OrderDate) as 'Month', avg(sales) as 'Average Sales'
from OrderList o JOIN EachOrderBreakDown e
ON o.OrderId = e.OrderId
group by Month(OrderDate)
order by [Average Sales] desc

-- Find out the average quantity ordered by customers whose first name starts with 'S'

select avg(quantity) as 'Average Quantity'
from OrderList o JOIN EachOrderBreakDown e
ON o.orderId = e.OrderID
where LEFT(CustomerName, 1) = 'S'
