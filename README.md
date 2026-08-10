<div align="center">

# 📊 Análise da Inflação Brasileira (IPCA)
### Decomposição da inflação por grupo de consumo — 2020 a 2026

[![R](https://img.shields.io/badge/R-4.6-276DC3?style=flat-square&logo=r)](https://www.r-project.org/)
[![Quarto](https://img.shields.io/badge/Quarto-reprodutível-39A96B?style=flat-square)](https://quarto.org/)
[![Fonte](https://img.shields.io/badge/dados-SIDRA%2FIBGE-blue?style=flat-square)]()
[![Status](https://img.shields.io/badge/status-concluído-success?style=flat-square)]()

</div>

---

## 🎯 Sobre o projeto

Análise exploratória do **IPCA** (Índice de Preços ao Consumidor Amplo) com o objetivo de responder:

> **Quais grupos de consumo mais pressionaram a inflação brasileira entre janeiro de 2020 e junho de 2026?**

O diferencial desta análise é ir além da variação bruta e medir **contribuição real** de cada grupo — cruzando variação mensal com peso no orçamento das famílias, já que um grupo pode oscilar muito e pesar pouco no resultado final.

---

## 🏆 Principais achados

<div align="center">

| 🥇 Ranking | Grupo | Contribuição acumulada | Variação média mensal |
|:---:|---|:---:|:---:|
| 1º | **Alimentação e bebidas** | **10,0 pts** | 0,62% |
| 2º | Transportes | 7,3 pts | 0,45% |
| 3º | Habitação | 5,4 pts | 0,45% |
| 4º | Saúde e cuidados pessoais | 5,0 pts | 0,49% |
| 9º | Comunicação | 0,6 pts | 0,16% |

</div>

**Destaques da análise:**

🔸 **Alimentação e bebidas lidera com folga** — não por ter os picos mais dramáticos (esse posto é de Transportes), mas pela combinação de maior peso no índice (~19-20%) com variação consistentemente positiva ao longo de todo o período.

🔸 **Transportes é o grupo mais volátil** — oscilações abruptas de até 5 pontos percentuais em um único mês, refletindo a sensibilidade a preços de combustível.

🔸 **Educação segue um padrão sazonal quase perfeito** — picos concentrados no início do ano letivo, o único grupo com esse comportamento previsível.

🔸 **Comunicação é o grupo mais estável** — menor variação média e menor impacto acumulado entre os nove grupos analisados.

📄 **Relatório completo:** `Análise da Inflação Brasileira (IPCA) - 2020-2026.html`

---

## 🧮 Metodologia

**Fonte dos dados:** API do SIDRA/IBGE — tabela 7060, com variação mensal e peso relativo de cada grupo do IPCA desde janeiro de 2020.

**Fórmula de contribuição:**

```
contribuição do grupo = variação mensal (%) × (peso relativo / 100)
```

A contribuição mensal de cada grupo foi somada ao longo de todo o período, gerando o ranking de impacto acumulado — a métrica central desta análise.

**Pipeline de dados:**

```
1. Coleta        →  API do SIDRA (pacote sidrar)
2. Filtragem     →  9 grupos principais do IPCA
3. Limpeza       →  padronização de datas (lubridate)
4. Cálculo       →  join entre variação e peso (dplyr)
5. Visualização  →  gráficos exploratórios (ggplot2)
```

---

## 🛠️ Stack técnica

<div align="center">

| Categoria | Ferramentas |
|---|---|
| **Linguagem** | R |
| **Coleta de dados** | sidrar |
| **Manipulação** | tidyverse · dplyr · tidyr · stringr |
| **Datas** | lubridate |
| **Visualização** | ggplot2 · scales |
| **Documentação** | Quarto |
| **Ambiente** | Posit Cloud |

</div>

---

## 📁 Estrutura do repositório

```
analise-inflacao-br/
│
├── scripts/
│   ├── 01_coleta.R                  # Coleta via API do SIDRA/IBGE
│   ├── 02_limpeza.R                 # Tratamento e padronização
│   └── 03_analise_exploratoria.R    # Visualizações exploratórias
│
├── Análise da Inflação Brasileira (IPCA) - 2020-2026.qmd    # Relatório reprodutível
├── Análise da Inflação Brasileira (IPCA) - 2020-2026.html   # Relatório renderizado
└── README.md
```

---

## ▶️ Como reproduzir

**1.** Abra o projeto no Posit Cloud

**2.** Instale as dependências:
```r
install.packages(c("sidrar", "tidyverse", "lubridate", "scales"))
```

**3.** Renderize o relatório:
```r
quarto::quarto_render("Análise da Inflação Brasileira (IPCA) - 2020-2026.qmd")
```

---

<div align="center">

## 👤 Autor

**Arthur Ricardo**
Análise e Desenvolvimento de Sistemas · IFRO

[LinkedIn](https://linkedin.com/in/arthur-ricardo-silva) · [GitHub](https://github.com/Tp1Arthur)

</div>
