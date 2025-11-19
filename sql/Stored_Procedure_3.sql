/* ===========================================================
   3) Customer retention based on order frequency
   Input: p_min_orders (INT)
   Returns (result sets):
     - List of customers with >= p_min_orders (with counts & last order date)
     - Summary row with qualifying count, total customers, percentage
   =========================================================== */
DELIMITER $
CREATE PROCEDURE sp_customer_retention (
  IN p_min_orders INT
)
BEGIN
  /* Qualifying customers */
  SELECT c.CustomerID, c.Name, c.Email,
         COUNT(o.OrderID)        AS orders_placed,
         MAX(o.OrderDate)        AS last_order_date
  FROM Customers c
  JOIN Orders o ON o.CustomerID = c.CustomerID
  GROUP BY c.CustomerID, c.Name, c.Email
  HAVING orders_placed >= p_min_orders
  ORDER BY orders_placed DESC, last_order_date DESC;

  /* Percentage summary */
  SELECT
    /* number of customers with >= p_min_orders */
    (SELECT COUNT(*) FROM (
        SELECT o.CustomerID
        FROM Orders o
        GROUP BY o.CustomerID
        HAVING COUNT(*) >= p_min_orders
    ) q)                                              AS qualifying_customers,
    /* total customers in base */
    (SELECT COUNT(*) FROM Customers)                  AS total_customers,
    /* percentage */
    ROUND(
      100.0 * (SELECT COUNT(*) FROM (
                  SELECT o.CustomerID
                  FROM Orders o
                  GROUP BY o.CustomerID
                  HAVING COUNT(*) >= p_min_orders
               ) q) / NULLIF((SELECT COUNT(*) FROM Customers),0),
      2
    ) AS pct_of_total;
END $
DELIMITER $	

-- Calling the store procedure 
CALL sp_customer_retention(5);