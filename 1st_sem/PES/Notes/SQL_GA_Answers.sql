use agri;

-- Section A (20 marks)
-- Q1. List all farmers who have sold more than 5000 kg of crops in total. (5 marks)
select f.farmer_id, f.farmer_name
from farmers f 
join sales s on f.farmer_id = s.farmer_id
group by f.farmer_id, f.farmer_name
having sum(s.quantity_kg) > 5000;

-- Q2. Display the crop-wise average price per kg and total sales amount (only for sales above ₹10,000). (5 marks)
select c.crop_name,
	avg(s.price_per_kg) as avg_price,
    sum(s.total_price) as total_sales
from sales s
join crops c on s.crop_id = c.crop_id
where s.total_price > 10000
group by c.crop_name;
    

-- Q3. Find markets located in cities starting with 'S' that have received sales of Cotton. (5 marks)
SELECT DISTINCT m.market_name, m.location
FROM Markets m
JOIN Sales s ON m.market_id = s.market_id
JOIN Crops c ON s.crop_id = c.crop_id
WHERE m.location LIKE 'S%'
  AND c.crop_name = 'Cotton';

-- Q4. Show the number of distinct crops sold by each farmer, sorted by descending count. (5 marks)
SELECT f.farmer_id, f.farmer_name,
       COUNT(DISTINCT s.crop_id) AS crop_count
FROM Farmers f
JOIN Sales s ON f.farmer_id = s.farmer_id
GROUP BY f.farmer_id, f.farmer_name
ORDER BY crop_count DESC;

-- Section B (20 marks)

-- Q5. Using subquery list farmers who got 'Approved' subsidies for crops 
-- that they have not sold (cross-check using Sales). (5 marks)

-- List of farmer's having multiple subsidies for different crop_id
SELECT distinct f.farmer_id, f.farmer_name, sub.crop_id
FROM Subsidies sub
INNER JOIN Farmers f ON sub.farmer_id = f.farmer_id
WHERE sub.status = 'Approved'
AND NOT EXISTS (
    SELECT 1
    FROM Sales s
    WHERE s.farmer_id = sub.farmer_id
      AND s.crop_id = sub.crop_id
);

-- List of farmer's who have received subsidies
SELECT distinct f.farmer_id, f.farmer_name
FROM Subsidies sub
INNER JOIN Farmers f ON sub.farmer_id = f.farmer_id
WHERE sub.status = 'Approved'
AND NOT EXISTS (
    SELECT 1
    FROM Sales s
    WHERE s.farmer_id = sub.farmer_id
      AND s.crop_id = sub.crop_id
);

-- Q6. Create a view combining Sales and Crops using INNER JOIN to show sale_id, crop_name, quantity, and 'Price_Category'
-- as 'High' if price_per_kg > 40, else 'Standard (4 marks)
-- and write a query to count the number of sales that fall under each Price_Category (2 marks) (Total : 4+2 = 6 marks)
CREATE VIEW Sales_View AS
SELECT s.sale_id,
       c.crop_name,
       s.quantity_kg,
       CASE 
           WHEN s.price_per_kg > 40 THEN 'High'
           ELSE 'Standard'
       END AS Price_Category
FROM Sales s
INNER JOIN Crops c ON s.crop_id = c.crop_id;

SELECT Price_Category, COUNT(*) AS total_sales
FROM Sales_View
GROUP BY Price_Category;


-- Q7. Simulate FULL OUTER JOIN to list all farmers and their total sales (if any).
-- Include farmers with no sales and sales with no matching farmer (data error cases). (4 marks)
SELECT f.farmer_id, f.farmer_name, 
       SUM(s.total_price) AS total_sales
FROM Farmers f
LEFT JOIN Sales s ON f.farmer_id = s.farmer_id
GROUP BY f.farmer_id, f.farmer_name

UNION

SELECT f.farmer_id, f.farmer_name, 
       SUM(s.total_price) AS total_sales
FROM Farmers f
RIGHT JOIN Sales s ON f.farmer_id = s.farmer_id
GROUP BY f.farmer_id, f.farmer_name;

-- Q8. Use a window function show each crop's sale_id, crop_name, sale_date, and cumulative quantity sold. (5 marks)
SELECT 
    s.sale_id,
    c.crop_name,
    s.sale_date,
    SUM(s.quantity_kg) OVER (
        PARTITION BY s.crop_id 
        ORDER BY s.sale_date
    ) AS cumulative_quantity
FROM Sales s
JOIN Crops c ON s.crop_id = c.crop_id;