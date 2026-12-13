-- Base fictícia, criada para praticar análise de vendas e retenção.
INSERT INTO customers VALUES
    (1, 'Sudeste'), (2, 'Sul'), (3, 'Sudeste'), (4, 'Nordeste'),
    (5, 'Sul'), (6, 'Centro-Oeste'), (7, 'Sudeste'), (8, 'Norte');

INSERT INTO products VALUES
    (1, 'Mouse', 'Acessorios'), (2, 'Teclado', 'Acessorios'),
    (3, 'Monitor', 'Hardware'), (4, 'Headset', 'Audio'),
    (5, 'Webcam', 'Video');

INSERT INTO orders VALUES
    (101, 1, '2026-01-05', 'Organic', 'completed'),
    (102, 2, '2026-01-12', 'Paid Search', 'completed'),
    (103, 3, '2026-01-20', 'Social', 'cancelled'),
    (104, 4, '2026-01-25', 'Social', 'completed'),
    (105, 1, '2026-02-03', 'Paid Search', 'completed'),
    (106, 5, '2026-02-10', 'Organic', 'completed'),
    (107, 3, '2026-02-14', 'Social', 'completed'),
    (108, 6, '2026-02-22', 'Paid Search', 'cancelled'),
    (109, 2, '2026-03-04', 'Organic', 'completed'),
    (110, 4, '2026-03-11', 'Social', 'completed'),
    (111, 7, '2026-03-15', 'Paid Search', 'completed'),
    (112, 1, '2026-03-23', 'Organic', 'completed'),
    (113, 5, '2026-04-05', 'Paid Search', 'completed'),
    (114, 3, '2026-04-12', 'Social', 'completed'),
    (115, 7, '2026-04-20', 'Organic', 'pending'),
    (116, 6, '2026-04-28', 'Paid Search', 'completed');

-- O preço é o praticado na venda, não o preço atual do catálogo.
INSERT INTO order_items VALUES
    (101, 1, 2, 80.00), (101, 2, 1, 180.00),
    (102, 3, 1, 900.00), (103, 4, 1, 250.00),
    (104, 4, 1, 250.00), (104, 1, 1, 80.00),
    (105, 3, 1, 850.00), (105, 1, 1, 80.00),
    (106, 2, 2, 180.00), (107, 4, 2, 240.00),
    (108, 3, 1, 900.00), (109, 1, 1, 75.00),
    (109, 2, 1, 170.00), (110, 3, 1, 900.00),
    (111, 2, 1, 180.00), (111, 4, 1, 250.00),
    (112, 1, 3, 75.00), (113, 3, 1, 950.00),
    (114, 4, 1, 260.00), (114, 2, 1, 185.00),
    (115, 3, 1, 950.00), (116, 1, 2, 80.00);
