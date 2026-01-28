/*Top-Selling Products by Revenue*/
SELECT
   Product_Name, SUM(Quantity *unit_price) AS TotalRevenue
FROM
    ordersuperstore o
JOIN
    productssuperstore p ON o.Row_id = p.Row_id
GROUP BY
    p.Product_Name
ORDER BY
    TotalRevenue DESC
LIMIT 10; 



/*Ranking Based on the Sales */
SELECT Customer_name ,Country,City,Sales,DENSE_RANK() OVER (ORDER BY Sales ASC) AS Ranking 
FROM customersuperstore c join productssuperstore p on p.Row_id=c.Row_id;

/* Orders and Products to calculate total revenue and High Demand of Product Name*/
SELECT p.Product_Name,p.Product_ID,
       SUM(p.Quantity * p.unit_price) AS total_Amount,
       SUM(p.Quantity) AS Quantity_sold
FROM productssuperstore p
JOIN ordersuperstore o ON p.Row_id = o.Row_id
GROUP BY p.Product_Name
ORDER BY total_Amount DESC;
