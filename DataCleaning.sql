-- Establish relationship between 2 tables

Alter table OrderList 
Add Constraint pk_orderid PRIMARY KEY (OrderID)


Alter table EachOrderBreakdown
Add Constraint fk_orderid FOREIGN KEY (OrderID) references OrderList (OrderID)

-- Split City_State_Country into 3 columns City, State, Country 

Alter table OrderList
Add City nvarchar(50), State nvarchar(50), Country nvarchar(50)


update OrderList
set Country = parsename(replace(City_State_Country,',','.'),1),
State = parsename(replace(City_State_Country,',','.'),2),
City = parsename(replace(City_State_Country,',','.'),3)


Alter table OrderList
drop column City_State_Country

/*Add a new Category column using the following mapping as per the first 3 characters in 
the product name column 
TEC- Technology 
OFS - Office Supplies 
FUR - Furniture */

select * from EachOrderBreakdown

Alter table EachOrderBreakdown
Add Category nvarchar(50)

Update EachOrderBreakdown
set Category = CASE WHEN LEFT(ProductName,3)='OFS' THEN 'Office Supplies'
					WHEN LEFT(ProductName,3)='FUR' THEN 'Furniture'
					WHEN LEFT(ProductName,3)='TEC' THEN 'TECHNOLOGY'
				END


-- Extract the characters after hyphen in the product name column 

select * from EachOrderBreakdown

update EachOrderBreakdown
set ProductName =  Right(ProductName, Len(ProductName) - CHARINDEX('-',ProductName))

-- Remove duplicate rows from EachOrderBreakdown table
-- if all the column values are matching

WITH cte_duplicate
AS
(select *, row_number() over(PARTITION BY OrderID, ProductName, Discount, Sales, Profit, Quantity, SubCategory, Category
ORDER BY OrderID) as 'RN' from EachOrderBreakdown)
Delete from cte_duplicate where rn > 1

-- Replace blank with NA  in OrderPriority column in OrderList table 
update OrderList
set OrderPriority = 'NA'
where OrderPriority IS NULL
