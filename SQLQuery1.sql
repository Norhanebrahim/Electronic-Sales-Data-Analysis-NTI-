select * from ['Electronic_sales_Sep2023-Sep202$']

SELECT DISTINCT *
FROM ['Electronic_sales_Sep2023-Sep202$']


select *
from ['Electronic_sales_Sep2023-Sep202$']
WHERE [Add-ons Purchased] is null

/*[Add-ons Purchased] 48 rows is null*/

UPDATE ['Electronic_sales_Sep2023-Sep202$']
SET [Add-ons Purchased] = 'No Add-on'
WHERE [Add-ons Purchased] IS NULL

select *
from ['Electronic_sales_Sep2023-Sep202$']
WHERE [Add-ons Purchased] IS NULL


/*formate date from datetime to date */


ALTER TABLE ['Electronic_sales_Sep2023-Sep202$']
ALTER COLUMN [Purchase Date] DATE

ALTER TABLE ['Electronic_sales_Sep2023-Sep202$']
ADD Purchase_Year INT,
    Purchase_Month INT;


UPDATE ['Electronic_sales_Sep2023-Sep202$']
SET Purchase_Year = YEAR([Purchase Date]),
    Purchase_Month = MONTH([Purchase Date]);


select  
[Order Status],
count(*)as status
from ['Electronic_sales_Sep2023-Sep202$']
group by [Order Status]

SELECT 
  [order status],
  sum (quantity) as total_quantity,
  SUM([Total Price]) AS Sales, 
  COUNT(*)   AS orders_count 
FROM ['Electronic_sales_Sep2023-Sep202$']
group by  [order status]

select 
[Order Status],
avg(Quantity) AS avg_quantity,
AVG([Unit Price]) AS avg_unit_price,
avg([Total Price]) as avg_total_price
from ['Electronic_sales_Sep2023-Sep202$']
group by [Order Status]

select 
Purchase_Month,
Purchase_Year,
[Order Status],
sum (quantity) as total_quantity,
AVG([Unit Price]) AS avg_unit_price,
avg([Total Price]) as avg_total_price
from ['Electronic_sales_Sep2023-Sep202$']
group by [Order Status],Purchase_Month,Purchase_Year
order by Purchase_Month,Purchase_Year


select 
[Order Status],
Purchase_Year,
sum([Total Price]) total_sales
from ['Electronic_sales_Sep2023-Sep202$']
group by [Order Status],Purchase_Year
order by  total_sales DESC

select 
[Order Status],
Purchase_Month,
Purchase_Year,
sum([Total Price]) total_sales
from ['Electronic_sales_Sep2023-Sep202$']
where [Order Status]='completed' and  Purchase_Year=2024
group by [Order Status],Purchase_Month,Purchase_Year
order by  total_sales DESC

select 
[Order Status],
Purchase_Month,
Purchase_Year,
sum([Total Price]) total_sales
from ['Electronic_sales_Sep2023-Sep202$']
where [Order Status]='completed' and  Purchase_Year=2023
group by [Order Status],Purchase_Month,Purchase_Year
order by  total_sales DESC

select
 distinct([Product Type])
from ['Electronic_sales_Sep2023-Sep202$']

SELECT TOP 5
    [Product Type],                
    SUM([Total Price]) AS revenue, 
    SUM(Quantity)      AS units,   
    COUNT(*)           AS orders  
FROM ['Electronic_sales_Sep2023-Sep202$']
WHERE [Order Status] ='completed'
GROUP BY [Product Type]
ORDER BY revenue DESC;            

select
 count(distinct(Age))
from ['Electronic_sales_Sep2023-Sep202$']

SELECT TOP 10
[Customer ID],
    age,
    SUM([Total Price]) AS revenue
FROM ['Electronic_sales_Sep2023-Sep202$']
WHERE [Order Status] ='completed'
GROUP BY [Product Type],Age ,[Customer ID]
ORDER BY revenue DESC; 

select
 count(distinct([Payment Method]))
from ['Electronic_sales_Sep2023-Sep202$']

SELECT TOP 5
    [Payment Method],
    SUM([Total Price]) AS revenue
FROM ['Electronic_sales_Sep2023-Sep202$']
WHERE [Order Status] ='completed'
GROUP BY [Product Type],[Payment Method]
ORDER BY revenue DESC; 


select 
[Product Type],
CAST(AVG(Rating) AS INT) AS avg_rating,
count(*) as num_of_rating
from ['Electronic_sales_Sep2023-Sep202$']
where [Order Status]='completed'
group by [Product Type]

SELECT 
  [Loyalty Member],                                
  COUNT(*) AS orders,                               
  SUM([Total Price]) AS revenue,                   
  AVG([Total Price]) AS average_total                       
FROM ['Electronic_sales_Sep2023-Sep202$']
WHERE [Order Status]='completed'
GROUP BY [Loyalty Member];

select 
[Product Type]
[Add-ons Purchased],
count(*)as added
from ['Electronic_sales_Sep2023-Sep202$']
where [Add-ons Purchased]='No Add-on'
group by [Add-ons Purchased],[Product Type]

SELECT 
    TRIM(value) AS AddOnType,          
    COUNT(*) AS orders_count        
FROM ['Electronic_sales_Sep2023-Sep202$']
CROSS APPLY STRING_SPLIT([Add-ons Purchased], ',') 
GROUP BY TRIM(value)
ORDER BY orders_count DESC;

select 
sum([Add-on Total]) total,
avg([Add-on Total])average
from ['Electronic_sales_Sep2023-Sep202$'] 

SELECT 
    [Shipping Type],                            
    COUNT(*) AS orders, 
	avg([Total Price]) as avg_total_price
FROM ['Electronic_sales_Sep2023-Sep202$']
WHERE[Order Status] = 'completed'   
GROUP BY [Shipping Type]
ORDER BY orders DESC;                           


SELECT 
    e.SKU, 
    e.[Product Type], 
    e.[Unit Price],
    avg_prices.avg_price
FROM ['Electronic_sales_Sep2023-Sep202$'] e
JOIN (
    SELECT [Product Type], AVG([Unit Price]) AS avg_price
    FROM ['Electronic_sales_Sep2023-Sep202$']
    GROUP BY [Product Type]
) AS avg_prices
ON e.[Product Type] = avg_prices.[Product Type]
WHERE e.[Unit Price] > avg_prices.avg_price
ORDER BY e.[Product Type], e.[Unit Price] DESC

  select * from ['Electronic_sales_Sep2023-Sep202$']
  where SKU='sku1003'









