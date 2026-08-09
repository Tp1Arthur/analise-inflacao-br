library(tidyverse)
library(lubridate)

ipca_limpo <- ipca_gerais %>%
  select(
    mes_cod = `Mês (Código)`,
    mes_nome = Mês,
    categoria = `Geral, grupo, subgrupo, item e subitem`,
    variacao = Valor
  ) %>%
  mutate(
    data = ym(mes_cod),                  # converte "202001" -> data 2020-01-01
    categoria = str_remove(categoria, "^\\d\\.")  # remove o "1.", "2." etc do nome
  ) %>%
  select(data, categoria, variacao)

glimpse(ipca_limpo)
