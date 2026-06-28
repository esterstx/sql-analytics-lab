-- =====================================================
-- Módulo 02 | Consultas, filtros e operadores
-- Projeto: AuraTech
-- Neste arquivo, pratico consultas mais direcionadas na tabela Produto.
-- A ideia aqui é sair do SELECT básico e começar a responder perguntas simples de análise.
-- Dialeto: MySQL 8.0+
-- =====================================================

USE AuraTech;

-- Conferindo se estou no banco correto antes de executar as consultas. 
SELECT DATABASE();

-- Dando uma olhada na estrutura da tabela para lembrar os campos disponíveis.
DESCRIBE Produto;

-- Consulta geral da base. 
-- Uso esse comando quando quero visualizar todos os registros antes de aplicar filtros.
SELECT *
FROM Produto;

-- Selecionando apenas as colunas mais importantes para uma análise rápida.
SELECT
    nome,
    preco
FROM Produto;

-- Buscando um produto específico pelo nome.
-- Útil quando preciso conferir os dados de um item individual.
SELECT * 
FROM Produto
where nome = 'RTX 4090';

-- Produtos com preço acima de 1000.
-- Aqui começo a filtrar produtos de maior valor.
SELECT *
    nome,
    preco,
    descricao
from produto
where preco > 1000;

-- Produtos com preço abaixo de 1000.
-- Essa consulta ajuda a separar os produtos mais acessíveis.
SELECT *
    nome,
    preco,
    descricao
from produto
where preco < 1000;

-- Produtos com preço entre 900 e 2000.
-- Uso BETWEEN quando quero analisar uma faixa de valores.
SELECT *
    nome,
    preco,
    descricao
from produto
where preco between 900 and 2000;

-- busca por produtos que contenham a palavra 'Placa' na descrição.
SELECT *
    nome,
    preco,
    descricao
from produto
where nome in ('RTX 4090', 'RTX 4080', 'RX 7900 XT');   