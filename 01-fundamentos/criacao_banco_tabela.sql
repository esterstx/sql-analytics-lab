-- =====================================================
-- Módulo 01 | Fundamentos de SQL
-- Projeto: AuraTech
-- Objetivo: criar uma base simples de produtos para praticar comandos essenciais.
-- Dialeto: MySQL 8.0+
-- =====================================================

-- 1. CRIAR BANCO DE DADOS
CREATE DATABASE IF NOT EXISTS AuraTech;

-- 2. SELECIONAR BANCO DE DADOS
USE AuraTech;

-- 3. CONFIRMAR BANCO ATIVO
SELECT DATABASE();

-- 4. CRIAR TABELA DE PRODUTOS
CREATE TABLE IF NOT EXISTS Produto (
    id_produto INT PRIMARY KEY,
    nome VARCHAR(50),
    preco DECIMAL(10,2),
    descricao TEXT
);

-- 5. VERIFICAR TABELAS EXISTENTES
SHOW TABLES;

-- 6. VER ESTRUTURA DA TABELA
DESCRIBE Produto;

-- 7. INSERÇÃO INICIAL DE PRODUTOS
-- Caso o produto já exista, os dados serão atualizados.
INSERT INTO Produto
    (id_produto, nome, preco, descricao)
VALUES
    (1, 'RTX 4090', 2500.99, 'Placa Nvidia'),
    (2, 'Ryzen 9 7950X', 999.99, 'Processador AMD'),
    (3, 'i9 13900K', 899.99, 'Processador Intel'),
    (4, 'RTX 4080', 1199.99, 'Placa Nvidia'),
    (5, 'RX 7900 XT', 899.99, 'Placa AMD')
ON DUPLICATE KEY UPDATE
    nome = VALUES(nome),
    preco = VALUES(preco),
    descricao = VALUES(descricao);

-- 8. CONSULTA GERAL DA BASE
SELECT *
FROM Produto;

-- 9. SELEÇÃO DE CAMPOS ESPECÍFICOS PARA ANÁLISE RÁPIDA
SELECT
    nome,
    preco
FROM Produto;

-- 10. FILTROS POR NOME, PREÇO E DESCRIÇÃO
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

-- 11. ORDENAÇÃO DOS PRODUTOS POR PREÇO
SELECT *
FROM Produto
ORDER BY preco ASC;

SELECT *
FROM Produto
ORDER BY preco DESC;

-- 12. COMBINAÇÃO DE CONDIÇÕES USANDO OPERADORES LÓGICOS
SELECT *
FROM Produto
WHERE descricao = 'Placa Nvidia'
AND preco > 1000;

SELECT *
FROM Produto
WHERE descricao LIKE '%AMD%'
OR descricao LIKE '%Intel%';

-- 13. ATUALIZAÇÃO DE REGISTRO
UPDATE Produto
SET preco = 2599.99
WHERE id_produto = 1;

SELECT *
FROM Produto
WHERE id_produto = 1;

-- 14. REMOÇÃO DE REGISTRO
DELETE FROM Produto
WHERE id_produto = 5;

SELECT *
FROM Produto;

-- 15. INDICADORES BÁSICOS DA BASE DE PRODUTOS
SELECT COUNT(*) AS total_produtos
FROM Produto;

SELECT MAX(preco) AS maior_preco
FROM Produto;

SELECT MIN(preco) AS menor_preco
FROM Produto;

SELECT AVG(preco) AS preco_medio
FROM Produto;
