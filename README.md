# Análise da Inflação Brasileira (IPCA) - 2020-2026

Análise exploratória do IPCA usando dados do SIDRA/IBGE, buscando responder qual grupo de consumo mais contribuiu para a inflação acumulada no período.

## Estrutura
- `scripts/` — coleta, limpeza e análise exploratória em R
- `Análise da Inflação Brasileira (IPCA) - 2020-2026.qmd` — relatório reproduzível em Quarto
- `Análise da Inflação Brasileira (IPCA) - 2020-2026.html` — relatório renderizado

## Metodologia
Dados obtidos via API do SIDRA/IBGE (tabela 7060). A contribuição de cada grupo para a inflação acumulada foi calculada multiplicando sua variação mensal pelo peso relativo no índice.

## Principais achados
Alimentação e bebidas foi o grupo que mais contribuiu para a inflação acumulada no período, superando Transportes mesmo com variação média mais estável — resultado do maior peso no orçamento das famílias.