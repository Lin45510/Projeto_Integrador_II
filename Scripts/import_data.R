# -=-=-=- limpeza -=-=-=- #
rm(list = ls())

# -=-=-=- Definição da pasta -=-=-=- #
PATH <- "D:/Fatec/Projeto IntegradorII/Data"  # Pasta para dados da diciplina de projeto integrador

setwd(PATH)

# -=-=-=- carregar biblioteca usada -=-=-=- #
library("openxlsx")

# -=-=-=- leitura dos dados -=-=-=- #
censo2022 <- read.csv ("censo2022_populacao.csv", header = T, sep =";",encoding = "latin1")

rm_jundiai <- read.xlsx("RM JUNDIAI.xlsx", startRow = 1, colNames = T)

# -=-=-=- tratamento do arquivo -=-=-=- #

# ----- censo2022 ----- #
# Exibição de censo2022
censo2022

# Colunas
names(censo2022)

# Tipos de dado
str(censo2022)

# Correção de tipos para tabelas com valores numéricos
censo2022$censo2000 <- as.numeric(censo2022$censo2000) * 1000 # censo 2000

censo2022$censo2010 <- as.numeric(censo2022$censo2010) * 1000 # censo 2010

censo2022$censo2022 <- as.numeric(censo2022$censo2022) * 1000 # censo 2022

censo2022$tc2000_2010 <- as.numeric(censo2022$censo2022) # variação populacional

censo2022$tc2010_2022 <- as.numeric(censo2022$tc2010_2022) # variação populacional

# ----- rm_jundiai ----- #
# Exibição de rm_jundiai
rm_jundiai

# Colunas
names(rm_jundiai)

# Tipos de dado
str(rm_jundiai)

# Correção de tipos para tabelas com valores numéricos
rm_jundiai$IBGE <- as.numeric(rm_jundiai$IBGE)

# filtro para a região de jundiaí
regiao_jundiai <- censo2022[censo2022$cod_ibge %in% rm_jundiai$IBGE, ]

regiao_jundiai

#gravar o arquivo
write.csv(regiao_jundiai, "final.csv", row.names = FALSE)
