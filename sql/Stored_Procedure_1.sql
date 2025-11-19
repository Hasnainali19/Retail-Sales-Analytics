USE retail_sales_analytics;

DELIMITER $

/* ===========================================================
   1) Total & average sales by day, month, and year
   Inputs: p_start (DATE), p_end (DATE)
   Returns (result sets):
     - daily totals, avg daily
     - monthly totals, avg monthly
     - yearly totals, avg yearly
   =========================================================== */
CREATE PROCEDURE sp_sales_summary (
  IN p_start DATE,
  IN p_end   DATE
)
BEGIN
  /* Daily totals */
  SELECT DATE(o.OrderDate) AS day,
         ROUND(SUM(o.TotalAmount),2) AS total_sales
  FROM Orders o
  WHERE o.OrderDate BETWEEN p_start AND p_end
  GROUP BY day
  ORDER BY day;

  /* Average daily sales (avg of daily totals) */
  SELECT ROUND(AVG(d.daily_total),2) AS avg_daily_sales
  FROM (
    SELECT DATE(o.OrderDate) AS dday, SUM(o.TotalAmount) AS daily_total
    FROM Orders o
    WHERE o.OrderDate BETWEEN p_start AND p_end
    GROUP BY dday
  ) d;

  /* Monthly totals */
  SELECT DATE_FORMAT(o.OrderDate, '%Y-%m') AS month,
         ROUND(SUM(o.TotalAmount),2) AS total_sales
  FROM Orders o
  WHERE o.OrderDate BETWEEN p_start AND p_end
  GROUP BY month
  ORDER BY month;

  /* Average monthly sales (avg of monthly totals) */
  SELECT ROUND(AVG(m.month_total),2) AS avg_monthly_sales
  FROM (
    SELECT DATE_FORMAT(o.OrderDate, '%Y-%m') AS mth, SUM(o.TotalAmount) AS month_total
    FROM Orders o
    WHERE o.OrderDate BETWEEN p_start AND p_end
    GROUP BY mth
  ) m;

  /* Yearly totals */
  SELECT YEAR(o.OrderDate) AS year,
         ROUND(SUM(o.TotalAmount),2) AS total_sales
  FROM Orders o
  WHERE o.OrderDate BETWEEN p_start AND p_end
  GROUP BY year
  ORDER BY year;

  /* Average yearly sales (avg of yearly totals) */
  SELECT ROUND(AVG(y.year_total),2) AS avg_yearly_sales
  FROM (
    SELECT YEAR(o.OrderDate) AS yr, SUM(o.TotalAmount) AS year_total
    FROM Orders o
    WHERE o.OrderDate BETWEEN p_start AND p_end
    GROUP BY yr
  ) y;
END $
DELIMITER ;

-- Calling the sotre prodecure 
CALL sp_sales_summary('2025-01-01','2025-10-31');