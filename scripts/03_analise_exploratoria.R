library(tidyverse)
library(scales)

# Filtra só o índice geral pra começar
ipca_geral <- ipca_limpo %>%
  filter(categoria == "Índice geral")

ggplot(ipca_geral, aes(x = data, y = variacao)) +
  geom_line(color = "steelblue") +
  geom_hline(yintercept = 0, linetype = "dashed", color = "gray50") +
  scale_y_continuous(labels = label_percent(scale = 1)) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
  labs(
    title = "IPCA - Variação mensal (2020-presente)",
    x = NULL,
    y = "Variação (%)"
  ) +
  theme_minimal()




ipca_sem_geral <- ipca_limpo %>%
  filter(categoria != "Índice geral")

ggplot(ipca_sem_geral, aes(x = data, y = variacao, color = categoria)) +
  geom_line(linewidth = 0.6) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "gray50") +
  scale_y_continuous(labels = label_percent(scale = 1)) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y") +
  labs(
    title = "IPCA por grupo - Variação mensal",
    x = NULL,
    y = "Variação (%)",
    color = "Grupo"
  ) +
  theme_minimal() +
  theme(legend.position = "bottom")



ggplot(ipca_sem_geral, aes(x = data, y = variacao)) +
  geom_line(color = "steelblue", linewidth = 0.5) +
  geom_hline(yintercept = 0, linetype = "dashed", color = "gray70") +
  facet_wrap(~ categoria, ncol = 3) +
  scale_y_continuous(labels = label_percent(scale = 1)) +
  scale_x_date(date_breaks = "2 years", date_labels = "%Y") +
  labs(
    title = "IPCA por grupo - Variação mensal",
    x = NULL,
    y = "Variação (%)"
  ) +
  theme_minimal() +
  theme(
    strip.text = element_text(face = "bold", size = 8),
    axis.text.x = element_text(size = 7)
  )


info_sidra(x = 7060)


ipca_pesos <- get_sidra(
  x = 7060,
  variable = 66,
  period = "all",
  geo = "Brazil"
) %>%
  as_tibble() %>%
  filter(str_detect(`Geral, grupo, subgrupo, item e subitem`, "^\\d\\.")) %>%
  select(
    mes_cod = `Mês (Código)`,
    categoria = `Geral, grupo, subgrupo, item e subitem`,
    peso = Valor
  ) %>%
  mutate(
    data = ym(mes_cod),
    categoria = str_remove(categoria, "^\\d\\.")
  ) %>%
  select(data, categoria, peso)

glimpse(ipca_pesos)


ipca_contribuicao <- ipca_sem_geral %>%
  inner_join(ipca_pesos, by = c("data", "categoria")) %>%
  mutate(contribuicao = variacao * (peso / 100))

glimpse(ipca_contribuicao)


ranking_contribuicao <- ipca_contribuicao %>%
  group_by(categoria) %>%
  summarise(
    contribuicao_total = sum(contribuicao),
    variacao_media = mean(variacao)
  ) %>%
  arrange(desc(contribuicao_total))

print(ranking_contribuicao)


ggplot(ranking_contribuicao, aes(x = contribuicao_total, y = reorder(categoria, contribuicao_total))) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Contribuição acumulada por grupo do IPCA",
    subtitle = "Soma da contribuição mensal (variação × peso) - 2020 a 2026",
    x = "Contribuição acumulada (pontos)",
    y = NULL
  ) +
  theme_minimal()

