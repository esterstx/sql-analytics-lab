-- Pedidos sem itens: um INNER JOIN esconderia esses registros da análise.
SELECT o.order_id
FROM orders o
LEFT JOIN order_items i ON i.order_id = o.order_id
WHERE i.order_id IS NULL;

-- Conferência do volume por status antes de calcular receita.
SELECT status, COUNT(*) AS orders_count
FROM orders
GROUP BY status
ORDER BY status;

-- Registros fora do domínio esperado (útil também em bases sem constraints).
SELECT order_id, product_id, quantity, unit_price
FROM order_items
WHERE quantity <= 0 OR unit_price < 0;
