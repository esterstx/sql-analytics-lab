-- 1. Indicadores gerais. Agrego por pedido antes de calcular o ticket médio.
WITH order_totals AS (
    SELECT o.order_id, o.customer_id, SUM(i.quantity * i.unit_price) AS revenue
    FROM orders o
    JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY o.order_id, o.customer_id
)
SELECT COUNT(*) AS completed_orders,
       COUNT(DISTINCT customer_id) AS buyers,
       ROUND(SUM(revenue), 2) AS revenue,
       ROUND(AVG(revenue), 2) AS average_order_value
FROM order_totals;

-- 2. Receita mensal e variação em relação ao mês anterior observado.
-- LAG retorna NULL no primeiro mês, pois não existe uma referência anterior.
WITH monthly AS (
    SELECT SUBSTR(o.order_date, 1, 7) AS month,
           SUM(i.quantity * i.unit_price) AS revenue
    FROM orders o
    JOIN order_items i ON i.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY SUBSTR(o.order_date, 1, 7)
), comparison AS (
    SELECT month, revenue, LAG(revenue) OVER (ORDER BY month) AS previous_revenue
    FROM monthly
)
SELECT month, ROUND(revenue, 2) AS revenue,
       ROUND(100.0 * (revenue - previous_revenue) / NULLIF(previous_revenue, 0), 2) AS growth_pct
FROM comparison
ORDER BY month;

-- 3. Desempenho por canal. A taxa usa todos os pedidos, não apenas os concluídos.
WITH order_totals AS (
    SELECT o.order_id, o.channel, o.status,
           COALESCE(SUM(i.quantity * i.unit_price), 0) AS order_value
    FROM orders o
    LEFT JOIN order_items i ON i.order_id = o.order_id
    GROUP BY o.order_id, o.channel, o.status
)
SELECT channel, COUNT(*) AS total_orders,
       SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed_orders,
       ROUND(100.0 * SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) / COUNT(*), 2) AS completion_pct,
       ROUND(SUM(CASE WHEN status = 'completed' THEN order_value ELSE 0 END), 2) AS revenue
FROM order_totals
GROUP BY channel
ORDER BY revenue DESC, channel;

-- 4. Ranking de produtos dentro da categoria, incluindo itens sem venda concluída.
WITH product_totals AS (
    SELECT p.product_id, p.product_name, p.category,
           SUM(CASE WHEN o.status = 'completed' THEN i.quantity * i.unit_price ELSE 0 END) AS revenue
    FROM products p
    LEFT JOIN order_items i ON i.product_id = p.product_id
    LEFT JOIN orders o ON o.order_id = i.order_id
    GROUP BY p.product_id, p.product_name, p.category
)
SELECT category, product_name, ROUND(revenue, 2) AS revenue,
       DENSE_RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS category_rank
FROM product_totals
ORDER BY category, category_rank, product_name;

-- 5. Clientes recorrentes: pelo menos dois pedidos concluídos no período.
SELECT c.customer_id, c.region, COUNT(o.order_id) AS completed_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.region
HAVING COUNT(o.order_id) >= 2
ORDER BY completed_orders DESC, c.customer_id;

-- 6. Segmentação simples de clientes, inclusive quem ainda não comprou.
WITH customer_orders AS (
    SELECT c.customer_id, COUNT(o.order_id) AS completed_orders
    FROM customers c
    LEFT JOIN orders o ON o.customer_id = c.customer_id AND o.status = 'completed'
    GROUP BY c.customer_id
), segments AS (
    SELECT CASE WHEN completed_orders = 0 THEN 'Sem compra'
                WHEN completed_orders = 1 THEN 'Compra unica'
                ELSE 'Recorrente' END AS segment
    FROM customer_orders
)
SELECT segment, COUNT(*) AS customers_count
FROM segments
GROUP BY segment
ORDER BY customers_count DESC, segment;
