-- Módulo 01 | Fundamentos de SQL
-- Projeto: AuraTech
-- Objetivo: criar uma base simples de produtos para praticar comandos essenciais de SQL,
-- incluindo criação de tabela, inserção de dados, consultas, filtros, ordenação,
-- atualização, remoção e funções agregadas.

CREATE DATABASE AuraTech;

USE AuraTech;

-- Estrutura inicial da tabela de produtos
CREATE TABLE Produto (
id_produto INT PRIMARY KEY,
nome VARCHAR(50),
preco DECIMAL(10,2),
descricao TEXT
);

DESC Produto;

-- Cadastro de produtos para simular uma pequena base de dados
INSERT INTO Produto
(id_produto, nome, preco, descricao)
VALUES
(1, 'RTX 4090', 2500.99, 'Placa Nvidia'),
(2, 'Ryzen 9 7950X', 999.99, 'Processador AMD'),
(3, 'i9 13900K', 899.99, 'Processador Intel'),
(4, 'RTX 4080', 1199.99, 'Placa Nvidia'),
(5, 'RX 7900 XT', 899.99, 'Placa AMD');

-- Consulta geral da base
SELECT *
FROM Produto;

-- Seleção de campos específicos para análise rápida
SELECT nome, preco
FROM Produto;

-- Filtros por nome, preço e descrição
SELECT *
FROM Produto
WHERE nome = 'RTX 4090';

SELECT *
FROM Produto
WHERE preco > 1000;

SELECT *
FROM Produto
WHERE preco < 1000;

SELECT *
FROM Produto
WHERE descricao = 'Placa Nvidia';

SELECT *
FROM Produto
WHERE descricao LIKE '%AMD%';

-- Ordenação dos produtos por preço
SELECT *
FROM Produto
ORDER BY preco ASC;

SELECT *
FROM Produto
ORDER BY preco DESC;

-- Combinação de condições usando operadores lógicos
SELECT *
FROM Produto
WHERE descricao = 'Placa Nvidia'
AND preco > 1000;

SELECT *
FROM Produto
WHERE descricao LIKE '%AMD%'
OR descricao LIKE '%Intel%';

-- Atualização de registro
UPDATE Produto
SET preco = 2599.99
WHERE id_produto = 1;

SELECT *
FROM Produto
WHERE id_produto = 1;

-- Remoção de registro
DELETE FROM Produto
WHERE id_produto = 5;

SELECT *
FROM Produto;

-- Indicadores básicos da base de produtos
SELECT COUNT(*) AS total_produtos
FROM Produto;

SELECT MAX(preco) AS maior_preco
FROM Produto;

SELECT MIN(preco) AS menor_preco
FROM Produto;

SELECT AVG(preco) AS preco_medio
FROM Produto;
