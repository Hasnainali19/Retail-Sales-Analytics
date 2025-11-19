/* ===========================================================
   4) Payment method distribution in top revenue-generating region
   Input: none
   Returns (result sets):
     - The name of the top region by revenue
     - Distribution of payment methods in that region with % of orders and % of revenue
   =========================================================== */
DELIMITER $
CREATE PROCEDURE sp_payment_distribution ()
BEGIN
  DECLARE v_region VARCHAR(80);

  /* Find top revenue region */
  SELECT s.Region
  INTO v_region
  FROM Orders o
  JOIN Stores s ON s.StoreID = o.StoreID
  GROUP BY s.Region
  ORDER BY SUM(o.TotalAmount) DESC
  LIMIT 1;

  /* Echo chosen region */
  SELECT v_region AS top_revenue_region;

  /* Payment breakdown in that region */
  SELECT
    v_region                                     AS Region,
    o.PaymentMethod,
    COUNT(*)                                     AS num_orders,
    ROUND(SUM(o.TotalAmount),2)                  AS revenue,
    ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 2)                 AS pct_of_orders,
    ROUND(100 * SUM(o.TotalAmount) / SUM(SUM(o.TotalAmount)) OVER (), 2) AS pct_of_revenue
  FROM Orders o
  JOIN Stores s ON s.StoreID = o.StoreID
  WHERE s.Region = v_region
  GROUP BY o.PaymentMethod
  ORDER BY revenue DESC;
END $

DELIMITER $

-- Calling the Stored Procedure 
CALL sp_payment_distribution();