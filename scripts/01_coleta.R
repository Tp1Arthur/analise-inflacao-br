library(sidrar)
library(tidyverse)
library(lubridate)
library(GetBCBData)

# ===== IPCA por grupo (SIDRA/IBGE) =====
# Tabela 7060: IPCA - variação mensal por grupo de produtos/serviços
ipca_grupos <- get_sidra(
  x = 7060,
  variable = 63,       # variação mensal (%)
  period = "all",
  geo = "Brazil"
)

# Dá uma olhada na estrutura antes de mexer em mais nada
glimpse(ipca_grupos)

ipca_grupos %>%
  distinct(`Geral, grupo, subgrupo, item e subitem`) %>%
  print(n = 20)

ipca_grupos %>%
  as_tibble() %>%
  distinct(`Geral, grupo, subgrupo, item e subitem`) %>%
  print(n = 20)


ipca_gerais <- ipca_grupos %>%
  as_tibble() %>%
  filter(str_detect(`Geral, grupo, subgrupo, item e subitem`, "^(Índice geral|\\d\\.)"))

ipca_gerais %>%
  distinct(`Geral, grupo, subgrupo, item e subitem`)
