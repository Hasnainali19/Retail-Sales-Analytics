/* ===========================================================
   2) Sales trends by product category and region
   Inputs: p_start (DATE), p_end (DATE)
   Returns (result sets):
     - By Category: total revenue, orders, avg rev/order
     - By Region:   total revenue, orders, avg rev/order
     - Category x Region matrix 
   =========================================================== */
DELIMITER $
CREATE PROCEDURE sp_sales_trends (
  IN p_start DATE,
  IN p_end   DATE
)
BEGIN
  /* By Category */
  SELECT p.Category,
         ROUND(SUM(oi.Quantity * oi.UnitPrice),2)                                        AS total_revenue,
         COUNT(DISTINCT o.OrderID)                                                       AS orders_count,
         ROUND(SUM(oi.Quantity * oi.UnitPrice) / NULLIF(COUNT(DISTINCT o.OrderID),0),2)  AS avg_rev_per_order
  FROM Orders o
  JOIN OrderItems oi USING (OrderID)
  JOIN Products p     USING (ProductID)
  WHERE o.OrderDate BETWEEN p_start AND p_end
  GROUP BY p.Category
  ORDER BY total_revenue DESC ;

  /* By Region */
  SELECT s.Region,
         ROUND(SUM(o.TotalAmount),2)                                                     AS total_revenue,
         COUNT(*)                                                                        AS orders_count,
         ROUND(SUM(o.TotalAmount)/NULLIF(COUNT(*),0),2)                                  AS avg_rev_per_order
  FROM Orders o
  JOIN Stores s ON s.StoreID = o.StoreID
  WHERE o.OrderDate BETWEEN p_start AND p_end
  GROUP BY s.Region
  ORDER BY total_revenue DESC;

  /* Category × Region (matrix) */
  SELECT s.Region,
         p.Category,
         ROUND(SUM(oi.Quantity * oi.UnitPrice),2)                                        AS total_revenue,
         COUNT(DISTINCT o.OrderID)                                                       AS orders_count,
         ROUND(SUM(oi.Quantity * oi.UnitPrice) / NULLIF(COUNT(DISTINCT o.OrderID),0),2)  AS avg_rev_per_order
  FROM Orders o
  JOIN OrderItems oi USING (OrderID)
  JOIN Products p     USING (ProductID)
  JOIN Stores s       ON s.StoreID = o.StoreID
  WHERE o.OrderDate BETWEEN p_start AND p_end
  GROUP BY s.Region, p.Category
  ORDER BY total_revenue DESC, s.Region, p.Category;
END $
DELIMITER $

-- Calling the procedure 
CALL sp_sales_trends('2025-01-01','2025-10-31');