SELECT 
    substr(o.order_purchase_timestamp, 1, 7) AS mes,
    SUM(oi.price) AS receita
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY mes
ORDER BY mes;