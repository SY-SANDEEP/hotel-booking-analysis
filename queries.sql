-- name: kpis
SELECT COUNT(*) AS "Bookings", ROUND(100.0*AVG(is_canceled),1) AS "Cancellation rate %",
  ROUND(SUM((1-is_canceled)*adr*(stays_in_weekend_nights+stays_in_week_nights))) AS "Estimated room revenue (EUR)" FROM t;

-- name: lead
SELECT CASE WHEN lead_time<=7 THEN '0-7 days' WHEN lead_time<=30 THEN '8-30 days' WHEN lead_time<=90 THEN '31-90 days' WHEN lead_time<=180 THEN '91-180 days' ELSE '181+ days' END AS label, ROUND(100.0*AVG(is_canceled),1) AS value
FROM t  GROUP BY 1 ORDER BY 2 DESC;

-- name: segment
SELECT market_segment AS label, ROUND(100.0*AVG(is_canceled),1) AS value
FROM t  GROUP BY 1 HAVING COUNT(*)>100 ORDER BY 2 DESC;

-- name: hotel
SELECT hotel AS label, ROUND(100.0*AVG(is_canceled),1) AS value
FROM t  GROUP BY 1 ORDER BY 2 DESC;

-- name: adr
SELECT CASE arrival_date_month WHEN 'January' THEN 1 WHEN 'February' THEN 2 WHEN 'March' THEN 3 WHEN 'April' THEN 4 WHEN 'May' THEN 5 WHEN 'June' THEN 6 WHEN 'July' THEN 7 WHEN 'August' THEN 8 WHEN 'September' THEN 9 WHEN 'October' THEN 10 WHEN 'November' THEN 11 WHEN 'December' THEN 12 END AS label, ROUND(AVG(adr),1) AS value FROM t WHERE is_canceled=0 GROUP BY 1 ORDER BY 1;

-- name: status
SELECT CASE WHEN is_canceled=1 THEN 'Cancelled' ELSE 'Not cancelled' END AS label, COUNT(*) AS value FROM t GROUP BY 1 ORDER BY 1;

-- name: mix
SELECT hotel AS label, SUM(is_canceled=0) AS "Not cancelled", SUM(is_canceled=1) AS "Cancelled" FROM t GROUP BY 1;

-- name: share
SELECT market_segment AS label, COUNT(*) AS value FROM t GROUP BY 1 HAVING COUNT(*)>1000 ORDER BY 2 DESC;
