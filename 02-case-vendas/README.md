# Análise de vendas

O objetivo deste case é entender como uma loja fictícia de eletrônicos vende por canal, quais produtos concentram receita e quantos clientes voltam a comprar.

A base é pequena de propósito: 8 clientes, 5 produtos, 16 pedidos e 22 linhas de itens, de janeiro a abril de 2026. Os valores são fictícios, em reais. Não há dados de empresas ou clientes reais.

## Modelo

```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--o{ order_items : contains
    products ||--o{ order_items : appears_in
```

- `customers`: uma linha por cliente.
- `orders`: uma linha por pedido, com data, canal e status.
- `order_items`: uma linha por combinação de pedido e produto.
- `products`: catálogo com nome e categoria.

Receita = quantidade × preço unitário dos itens de pedidos concluídos. Não há custos, descontos, impostos, frete ou estornos nesta amostra. O ticket médio usa o total do pedido, não o valor médio de uma linha de item. A taxa de conclusão divide pedidos concluídos por todos os pedidos registrados; não é uma taxa de conversão de visitantes.

## Resultados

| Indicador | Valor |
| --- | ---: |
| Pedidos registrados | 16 |
| Pedidos concluídos | 13 |
| Clientes compradores | 7 |
| Receita | R$ 6.695,00 |
| Ticket médio | R$ 515,00 |
| Clientes com duas ou mais compras | 5 |

| Mês | Receita | Variação |
| --- | ---: | ---: |
| Jan/2026 | R$ 1.570 | — |
| Fev/2026 | R$ 1.770 | +12,74% |
| Mar/2026 | R$ 1.800 | +1,69% |
| Abr/2026 | R$ 1.555 | -13,61% |

Paid Search concentrou R$ 3.370 de receita (50,3% do total) e concluiu 5 dos 6 pedidos registrados. Isso não demonstra retorno de mídia, pois a base não contém investimento ou visitas.

A receita de abril caiu 13,61% em relação a março. Em uma base real, investigaria volume, mix de produtos e ticket antes de recomendar qualquer ação.

O monitor respondeu por R$ 3.600 de receita. A webcam não teve venda registrada. A consulta inclui os produtos sem venda para não ocultar esse cenário.

A checagem inicial não encontrou pedidos sem itens ou quantidades/preços inválidos. Dois pedidos estavam cancelados e um pendente; os três ficaram fora da receita.

## Reprodução

No MySQL 8.0.16 ou superior, crie um banco vazio de estudo e selecione-o:

```sql
CREATE DATABASE sales_lab;
USE sales_lab;
```

Execute os arquivos `01_schema.sql`, `02_data.sql`, `03_quality.sql` e `04_analysis.sql`, nessa ordem. Use uma base nova se precisar repetir a carga.

As nove consultas foram conferidas em SQLite 3.46.1. O SQL do case usa recursos comuns ao SQLite e MySQL 8; a execução em um servidor MySQL ainda precisa ser conferida. A série tem todos os meses com vendas no período; para uma série real com lacunas, inclua uma dimensão calendário.
