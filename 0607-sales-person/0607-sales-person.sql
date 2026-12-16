# Write your MySQL query statement below
SELECT s.name
FROM Salesperson s
LEFT JOIN Orders o
ON s.sales_id=o.sales_id
LEFT JOIN Company c 
ON o.com_id=c.com_id
GROUP BY s.sales_id, s.name
HAVING COUNT(CASE WHEN c.name = 'RED' THEN 1 END) = 0;