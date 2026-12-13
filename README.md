# SQL Analytics Lab

Comecei este repositório com exercícios de criação de tabelas e filtros. Hoje, o foco é usar SQL para responder perguntas de negócio e conferir a qualidade dos dados antes de calcular indicadores.

## Conteúdo

| Pasta | O que tem |
| --- | --- |
| [01-fundamentos](01-fundamentos/) | Exercícios iniciais de MySQL: DDL, DML, filtros e agregações. |
| [02-case-vendas](02-case-vendas/) | Análise de vendas, receita, ticket médio, canais, produtos e recorrência de clientes. |

## Case de vendas

Uma base fictícia de uma loja de eletrônicos, com quatro tabelas relacionadas. O case começa pela modelagem e pela conferência dos registros, depois passa para seis perguntas analíticas.

- Como evoluiu a receita ao longo dos meses?
- Quais canais concentram receita e pedidos concluídos?
- Quais produtos vendem mais dentro de cada categoria?
- Quantos clientes retornaram para comprar novamente?

As consultas usam JOIN, GROUP BY, HAVING, CASE, CTEs, LAG, DENSE_RANK e tratamento de valores nulos. Os resultados e as limitações da análise estão na [documentação do case](02-case-vendas/README.md).

## Executar

Os exercícios iniciais usam MySQL 8. O case também pode ser reproduzido localmente com Python 3.10+ e SQLite, sem instalar dependências:

```bash
python validate_case.py
```
sql mysql data-analysis data-analytics business-intelligence data-quality window-functions
O validador cria um banco em memória, executa os scripts e confere os principais resultados. A execução em MySQL ainda não foi validada neste ambiente.

Para rodar no MySQL Workbench, siga a ordem dos arquivos indicada na documentação do case.

Os dados são simulados para estudo.
