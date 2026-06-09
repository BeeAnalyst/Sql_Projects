SELECT TOP (10) [Order_ID]
      ,[Year]
      ,[Order_Date]
      ,[Month]
      ,[Ship_Mode]
      ,[Customer_ID]
      ,[Customer_Name]
      ,[Segment]
      ,[City]
      ,[State]
      ,[Postal_Code]
      ,[Region]
      ,[Product_ID]
      ,[Category]
      ,[Sub_Category]
      ,[Sales]
      ,[Quantity]
      ,[Profit]
  FROM [SQL PROJECT].[dbo].[sales_data (1)]

--2.Total sales and total profit generated across all orders
  SELECT SUM([Sales]) AS Total_Sales, SUM([Profit]) AS Total_profit
  FROM [SQL PROJECT].[dbo].[sales_data (1)];

-- 3. Which region has the highest total sales
SELECT [Region], SUM([Sales]) AS Total_sales
 FROM [SQL PROJECT].[dbo].[sales_data (1)]
 GROUP BY [Region]
 ORDER BY SUM([Sales])DESC;


--4. Show the total sales and profit by product category, ordered by highest sales
 SELECT [Category], SUM ([Sales]) As Total_Sales, SUM ([Profit]) As Total_Profit 
 FROM [SQL PROJECT].[dbo].[sales_data (1)]
 GROUP BY [Category]
 ORDER BY Sum(Profit)DESC;

 
--5. What is the average sales per order for each customer segment
 SELECT [Segment], AVG([Sales]) AS Average_Sales
 FROM [SQL PROJECT].[dbo].[sales_data (1)]
 GROUP BY  [Segment];

--6. Retrieve orders where sales are greater than 1,000, sorted by sales in descending order.
  SELECT*
 FROM [SQL PROJECT].[dbo].[sales_data (1)]
  WHERE [Sales]> 1000
  ORDER BY [Sales]DESC;

--7. Identify the top 5 sub-categories by total profit....Concepts: GROUP BY, ORDER BY, LIMIT
  SELECT TOP 5 [Sub_Category], SUM([Profit]) As Total_Profit 
  FROM [SQL PROJECT].[dbo].[sales_data (1)]
  GROUP BY [Sub_Category]
  ORDER BY SUM([Profit]) DESC;

--8. Which product categories have total profit greater than 10,000....Concepts: GROUP BY, HAVING.
   SELECT [Category], SUM([Profit]) AS Total_Profit
   FROM [SQL PROJECT].[dbo].[sales_data (1)]
   GROUP BY [Category]
   HAVING SUM([Profit]) > 10000;
