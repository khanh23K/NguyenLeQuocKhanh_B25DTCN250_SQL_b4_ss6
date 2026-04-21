use ss6;
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    hotel_id VARCHAR(10),
    status VARCHAR(20),
    total_price DECIMAL(15,0)
);
SELECT hotel_id
FROM Orders
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
-- having là tính sau khi gom nhóm
   AND AVG(total_price) > 3000000;
   