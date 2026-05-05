-- Aula 01: Criação de banco, tabela, inserção e consultas básicas
-- Projeto: AuraTech
-- Objetivo: praticar os primeiros comandos SQL

-- Criação do banco de dados AuraTech
CREATE DATABASE AuraTech;

-- Seleção do banco de dados AuraTech
USE AuraTech;

-- Criação da tabela Produto
CREATE TABLE Produto (
    id_produto INT,
    nome VARCHAR(30),
    preco DOUBLE,
    descricao TEXT
);

-- Visualização da estrutura da tabela Produto
DESC Produto;

-- Selecionando todos os dados da tabela Produto
SELECT * FROM Produto;

-- Inserindo dados na tabela Produto
INSERT INTO Produto
(id_produto, nome, preco, descricao)
VALUES
(1, 'RTX 4090', 2500.99, 'Placa Nvidia'),
(2, 'Ryzen 9 7950X', 999.99, 'Processador AMD'),
(3, 'i9 13900K', 899.99, 'Processador Intel'),
(4, 'RTX 4080', 1199.99, 'Placa Nvidia'),
(5, 'RX 7900 XT', 899.99, 'Placa AMD');

-- Consultando todos os produtos
SELECT * FROM Produto;

-- Selecionando apenas nome e preço
SELECT nome, preco
FROM Produto;

-- Buscando um produto específico pelo nome
SELECT *
FROM Produto
WHERE nome = 'RTX 4090';

-- Buscando produtos com preço acima de 1000
SELECT *
FROM Produto
WHERE preco > 1000;

-- Buscando produtos com preço abaixo de 1000
SELECT *
FROM Produto
WHERE preco < 1000;

-- Buscando produtos da Nvidia
SELECT *
FROM Produto
WHERE descricao = 'Placa Nvidia';

-- Buscando produtos que tenham AMD na descrição
SELECT *
FROM Produto
WHERE descricao LIKE '%AMD%';

-- Ordenando produtos do menor para o maior preço
SELECT *
FROM Produto
ORDER BY preco ASC;

-- Ordenando produtos do maior para o menor preço
SELECT *
FROM Produto
ORDER BY preco DESC;

-- Buscando placas Nvidia com preço acima de 1000
SELECT *
FROM Produto
WHERE descricao = 'Placa Nvidia'
AND preco > 1000;

-- Buscando produtos AMD ou Intel
SELECT *
FROM Produto
WHERE descricao LIKE '%AMD%'
OR descricao LIKE '%Intel%';

-- Atualizando o preço de um produto específico
UPDATE Produto
SET preco = 2599.99
WHERE id_produto = 1;

-- Conferindo a alteração
SELECT *
FROM Produto
WHERE id_produto = 1;

-- Deletando um produto específico
DELETE FROM Produto
WHERE id_produto = 5;

-- Conferindo os dados após o DELETE
SELECT * FROM Produto;

-- Contando a quantidade de produtos
SELECT COUNT(*) AS total_produtos
FROM Produto;

-- Consultando o maior preço
SELECT MAX(preco) AS maior_preco
FROM Produto;

-- Consultando o menor preço
SELECT MIN(preco) AS menor_preco
FROM Produto;

-- Consultando o preço médio dos produtos
SELECT AVG(preco) AS preco_medio
FROM Produto;