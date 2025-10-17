# -=-=-=- limpeza -=-=-=- #
rm(list = ls())

# -=-=-=- Ativação das bibliotecas -=-=-=- #
library(ggplot2)
library(openxlsx)
library(dplyr)

# -=-=-=- Definição da pasta -=-=-=- #
PATH <- "D:/Fatec/Projeto IntegradorII/Data"  # Pasta para dados da diciplina de projeto integrador

setwd(PATH)

# -=-=-=- carregar biblioteca usada -=-=-=- #
populacao <- read.csv("estimativa_pop_idade_sexo_esp.csv", sep = ";", encoding = "latin1") # Censo 2022

rm_jundiai <- read.xlsx("RM JUNDIAI.xlsx") # Código IBGE

# -=-=-=- tratamento do arquivo -=-=-=- #

# ----- população ----- #
# Exibição de população
populacao

# Colunas
names(populacao)

# Tipos de dado
str(populacao)

# filtro para a região de jundiaí
regiao_jundiai <- populacao[populacao$cod_ibge %in% rm_jundiai$IBGE, ]

regiao_jundiai

# -=-=-=- GRAFICOS -=-=-=- #
# Variação populacional ao longo do tempo
pop_total <- regiao_jundiai %>%                   
  group_by(ano) %>%                               # Agrupa os dados por ano
    filter(idade != "total") %>%                  # Remove o total
    summarise(populacao = sum(populacao))         # Cria uma coluna 'populacao' que soma a população agrupada

ggplot(pop_total, aes(x = ano, y = populacao)) +      # Define os eixos do grafico
  geom_line(color = "purple") +                       # Define o tipo e propriedades do grafico
  geom_point() +                                      # Adiciona pontos no grafico
  labs(title = "População ao longo do tempo", x = "Ano", y = "População") # Define o tituo do grafico e dos eixos

# População por sexo em 2023
sex_2023 <- regiao_jundiai %>%
  filter(ano == 2023) %>%                         # Obtém os dados de 2023
  group_by(sexo) %>%                              # Agrupa os dados por sexo
  summarise(populacao = sum(populacao))           # Cria uma coluna 'populacao' que soma a população agrupada
  
ggplot(sex_2023, aes(x = sexo, y = populacao, fill = sexo)) +         # Define os eixos e a legenda o grafico
  geom_col() +                                                        # Define o tipo de grafico
  labs(title = "População por sexo (2023)", x = "Sexo", y = "População")  # Define o titulo do grafico e dos eixos

# População por Municipio em 2023
mun_2023 <- regiao_jundiai %>%
  filter(ano == 2023) %>%                         # Obtém os dados de 2023
  group_by(nome_mun) %>%                          # Agrupa os dados por Municipio
  summarise(populacao = sum(populacao))           # Cria uma coluna 'populacao' que soma a população agrupada

ggplot(mun_2023, aes(x = nome_mun, y = populacao, fill = nome_mun)) + # Define os eixos e a legenda do grafico
  geom_col(show.legend = FALSE) +                                     # Define o tipo de grafico e omite a legenda
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +          # Define as propriedades do eixo x
  labs(title = "População por Municipio (2023)", x = "Municipio", y = "População")  # Define o titulo do grafico e dos eixos

# Faixa etária por municipio em 2023
mun_idade_2023 <- regiao_jundiai %>%
  filter(ano == 2023 & idade != "Total") %>%      # Obtém os dados de 2023 e remove a idade total
  group_by(idade, nome_mun) %>%                   # Agrupa os dados por idade e municipio
  summarise(populacao = sum(populacao))           # Cria uma coluna 'populacao' que soma a população agrupada

ggplot(mun_idade_2023, aes(x = idade, y = populacao, fill = idade)) + # Define os eixos e a legenda do grafico
  geom_col() +                                                        # Define o tipo de grafico
  facet_wrap(~nome_mun) +                                             # Cria graficos individuais para cada municipio
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +          # Define as propriedades do eixo x
  labs(title = "Faixa Etária por Municipio (2023)", x = "Faixa Etária", y = "População")  # Define o titulo do grafico e dos eixos

# Piramide etária por ano
idade_ano <- regiao_jundiai %>%
  filter(idade != "Total") %>%                    # Remove a idade total
  group_by(ano, idade) %>%                        # Agrupa os dados por ano e idade
  summarise(populacao = sum(populacao))           # Cria uma coluna 'populacao' que soma a população agrupada

ggplot(idade_ano, aes(x = idade, y = populacao, fill = idade)) +      # Define os eixos e a legenda do grafico
  geom_col() +                                                        # Define o tipo de grafico
  facet_wrap(~ano) +                                                  # Cria graficos individuais para cada ano
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +          # Define as prorpiedades do eixo x
  labs(title = "Evolução da Piramide Etária por ano", x = "Faixa Etária", y = "População")  # Define o titulo do grafico e dos eixos

# Variação populacional por ano
pop_var <- regiao_jundiai %>%
  group_by(ano) %>%                               # Agrupa os dados por ano
  summarise(populacao = sum(populacao)) %>%       # Cria uma coluna 'populacao' que soma a população agrupada
  mutate(var = populacao - lag(populacao)) %>%    # Cria uma coluna 'var' que calcula a variação entre as populações em cada ano
  filter(!is.na(var))                             # Remove valores nulos da coluna var

ggplot(pop_var, aes(x = ano, y = var)) +                              # Define os eixos do grafico
  geom_line(color = "purple") +                                       # Define o tipo de grafico
  geom_point(color = "Purple") +                                      # Adiciona pontos ao grafico de linha
  labs(title = "Variação Populacional por ano", x = "Ano", y = "Variação populacional") # Define o titulo do grafico e dos eixos

# Sexo por faixa etária em 2023
sexo_idade_2023 <- regiao_jundiai %>%
  filter(ano == 2023 & idade != "Total") %>%      # Obtém os dados por ano e remove a idade total
  group_by(idade, sexo) %>%                       # Agrupa os dados por idade e sexo
  summarise(populacao = sum(populacao) / 1000)    # Cria uma coluna 'populacao' que soma os valores agrupados

ggplot(sexo_idade_2023, aes(x = idade, y = populacao, fill = sexo)) + # Define os eixos e a legenda do grafico
  geom_col(position = "dodge") +                                      # Define o tipo de grafico e a posição das barras
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +          # Define as propriedades do eixo x
  labs(title = "População por faixa etária por sexo (2023)", x = "Faixa Etária", y = "População (por Mil)") # Define o titulo do grafico e dos eixos

# Sexo da população por municipio em 2023
sexo_mun <- regiao_jundiai %>%
  filter(ano == 2023) %>%                         # Obtém os dados de 2023
  group_by(sexo, nome_mun)%>%                     # Agrupa os dados por sexo e municipio
  summarise(populacao = sum(populacao) / 1000)    # Cria uma coluna populacao que soma os valores agrupados

ggplot(sexo_mun, aes(x = sexo, y = populacao, fill = sexo)) +         # Define os eixos e a legenda do grafico
  geom_col() +                                                        # Define o tipo de grafico
  facet_wrap(~nome_mun) +                                             # Cria graficos individuais para os municipios 
  theme(axis.text.x = element_text(angle = 90, hjust = 1)) +          # Define as propriedades do eixo x
  labs(title = "Facetas por Municipio (2023)", x = "Sexo", y = "População (por mil)") # Define o titulo do grafico e dos eixos
