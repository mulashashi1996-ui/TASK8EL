select * from online_retail;
  select * from customersuperstore;
      select * from catergorysuperstore;
        select * from ordersuperstore;
          select * from productssuperstore;

ALTER TABLE online_retail
CHANGE `Customer_ID` `CustomerID` VARCHAR(260);
ALTER TABLE online_retail
CHANGE `InvoiceDate` `Orderdate` VARCHAR(260);

/*total sales per customer using group by*/
 SELECT
    CustomerID,
    SUM(Quantity*Price) AS TotalSales
FROM online_retail
GROUP BY CustomerID ORDER BY TotalSales DESC;

  

/*Row Number Partition by Region */    
SELECT
    Customer_name,Region,
     sales,
ROW_NUMBER() OVER ( Partition by Region Order by sales desc) AS Ranking
FROM
    productssuperstore p join customersuperstore cu on cu.Row_id=p.Row_id
    JOIN ordersuperstore o  ON o.Row_id = cu.Row_id
JOIN catergorysuperstore c ON c.Row_id = o.Row_id
;

   /*RANK Function*/
SELECT
    Customer_name,Region,
     sales,
RANK()OVER ( Partition by Region Order by sales desc) AS Ranking
FROM
    productssuperstore p join customersuperstore cu on cu.Row_id=p.Row_id
    JOIN ordersuperstore o  ON o.Row_id = cu.Row_id
JOIN catergorysuperstore c ON c.Row_id = o.Row_id
;

  /*DENSE RANK FUNCTION */
SELECT
    Customer_name,Region,
     sales,
DENSE_RANK()OVER ( Partition by Region Order by sales desc) AS Ranking
FROM
    productssuperstore p join customersuperstore cu on cu.Row_id=p.Row_id
    JOIN ordersuperstore o  ON o.Row_id = cu.Row_id
JOIN catergorysuperstore c ON c.Row_id = o.Row_id
;

  /*Running Total Sales*/
SELECT
    Customer_name,
    SUM(Sales) AS daily_sales,
    SUM(SUM(Sales)) OVER ( ORDER BY Region) AS running_total_sales
FROM    productssuperstore p join customersuperstore cu on cu.Row_id=p.Row_id
    JOIN ordersuperstore o  ON o.Row_id = cu.Row_id
JOIN catergorysuperstore c ON c.Row_id = o.Row_id
GROUP BY Segment
;

 /*Top 3 Products using DENSE RANK FUNCTION */
with Productranking as(
SELECT
Customer_name,Region,
     sales,
DENSE_RANK()OVER ( Partition by Region Order by sales desc) AS Ranking
FROM
    productssuperstore p join customersuperstore cu on cu.Row_id=p.Row_id
    JOIN ordersuperstore o  ON o.Row_id = cu.Row_id
JOIN catergorysuperstore c ON c.Row_id = o.Row_id
group by Product_Name)
select *  from Productranking 
where Ranking<=3;


