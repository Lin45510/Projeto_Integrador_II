# --------- Ativar Pacotes --------- #
library(ISLR)

# --------- Carregar Dataframe --------- #

# Carrega os dados do dataframe Carseats
dados <- ISLR::Carseats

dim(dados) # Dimensões
dados

# --------- Filtros --------- #

# shelvelok = Bad
badcarseats <- dados[dados$ShelveLoc == "Bad", ]
badcarseats

# Urban = YES
urbancarseats <- dados[dados$Urban == "Yes", ]
urbancarseats

# Comprice > 110
compriceseats <- dados[dados$CompPrice > 110, ]
compriceseats

# Comprice > 110 E shelvelok = Good
comprice110_and_goodshelvelok <- dados[(dados$CompPrice > 110) & (dados$ShelveLoc == "Good"), ]
comprice110_and_goodshelvelok

# Comprice > 110 E shelvelok = Medium
comprice110_and_mediumshelvelok <- dados[(dados$CompPrice > 110) & (dados$ShelveLoc == "Medium"), ]
comprice110_and_mediumshelvelok

# Dataframe unico com badcarseats e urbancarseats
bad_and_urban_carseats <- rbind(badcarseats, urbancarseats)
bad_and_urban_carseats
