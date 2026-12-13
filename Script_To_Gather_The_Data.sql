------------ Filtering and Sorting ----------- 
--1. Find the 5 products with the lowest stock quantity and not equals to zero.
Select top 5 * from PRODUCTS where stock_qty > 0 order by stock_qty 

--2. Find customers who have not placed any orders.
Select * from CUSTOMERS where CUSTOMER_ID not in (select distinct CUSTOMER_id from ORDERS)

--3. Find products priced above the average product price.
Select * from PRODUCTS where UNIT_PRICE > (Select Avg(UNIT_PRICE) from PRODUCTS)

--4. Find orders that contain more than 2 different products.
Select order_id, COUNT( product_id) total_product 
from ORDER_ITEMS group by order_id
having COUNT( product_id) > 1

--5. Find customers who placed orders in December 2026.
Select * from ORDERS where ORDER_DATE between '01-dec-2026' and '31-dec-2026'

----------- Joins and Aggregations ----------- 
--6. Display customer name, total orders, and total amount spent.
Select c.CUSTOMER_ID,
       c.CUSTOMER_NAME,
       COUNT(DISTINCT o.ORDER_ID) Total_Orders,
       sum(oi.UNIT_PRICE * oi.QUANTITY * (1 - oi.DISCOUNT_PCT / 100)) Total_Amount_Spent
from CUSTOMERS c
inner join ORDERS o
on c.CUSTOMER_ID = o.CUSTOMER_ID
inner join ORDER_ITEMS oi
on o.ORDER_ID = oi.ORDER_ID
group by c.CUSTOMER_ID,
       c.CUSTOMER_NAME

--7. Find the top 5 best-selling products by quantity.
Select top 5
       oi.PRODUCT_ID,
       p.product_name,
       sum(oi.quantity) total_quantity
from ORDER_ITEMS oi  
inner join PRODUCTS P
 on oi.PRODUCT_ID = p.PRODUCT_ID
group by oi.PRODUCT_ID,
       p.product_name
order by total_quantity desc


--8. Find the total sales revenue for each product category.
--9. Display suppliers who supply more than 3 products.
--10. Find the total purchase quantity for each product.


----------- GROUP BY and HAVING ----------- 
--11. Find customers whose total order value exceeds ₹2,000.
--12. Find categories having more than 3 products.
--13. Find products whose total sold quantity is greater than 5.
--14. Find payment methods where successful payments exceed ₹2,000 in total.
--15. Find suppliers whose total purchase value is greater than the average purchase value.


----------- Subqueries and CTEs ----------- 
--16. Find the most expensive product in each category.
--17. Find customers who have placed more orders than the average number of orders per customer.
--18. Find products that have never been sold.
--19. Find the second-highest revenue-generating product.
--20. Find customers who have purchased products from more than 2 categories.


----------- Advanced SQL and Window Functions ----------- 
--21. Rank customers based on their total spending.
--22. Find the top 3 products in each category based on sales quantity.
--23. Calculate cumulative monthly revenue.
--24. Display each order with its previous order date for the same customer using LAG().
--25. Find the percentage contribution of each product to total store revenue.


----------- Real Business Scenarios ----------- 
--26. Identify products where current stock is below 20 units.
--27. Find products where total purchase quantity is less than total sold quantity.
--28. Find customers who have both COMPLETED and CANCELLED orders.
--29. Identify suppliers who provide products from more than 2 categories.
--30. Generate a monthly sales report showing total orders, unique customers, total quantity sold, and total revenue.