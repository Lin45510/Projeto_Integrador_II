# Carregar dados
dados001 <- mtcars
dados001

#------------------- Colar Colunas -------------------#

# Selecionar colunas 2 e 3 em novo dataframe
dados001_col2e3 <- dados001[, c(2,3)]
dados001_col2e3
dim(dados001_col2e3)

# Selecionar colunas 5 e 6 em novo dataframe
dados001_col5e6 <- dados001[, c(5,6)]
dados001_col5e6
dim(dados001_col5e6)

# Juntar colunas de dataframe de tamanho igual
dados001_col235e6 <- cbind(dados001_col2e3, dados001_col5e6)

#------------------- Colar Linhas -------------------#

# Selecionar Linhas 3 e 7 em um novo Dataframe
dados001_lin3e7 <- dados001[c(3,7), ]
dados001_lin3e7

# Selecionar Linhas 13 a 18
dados001_lin13a18 <- dados001[c(13:18), ]
dados001_lin13a18

# Juntar linhas de tamanho igual
dados001_lin3e7e13a18 <- rbind(dados001_lin13a18, dados001_lin3e7)
dados001_lin3e7e13a18

#------------------- Selecionar com Filtro (Condição) -------------------#

# Selecionar pela quantidade de cyl = 4
cyl4 <- dados001[dados001$cyl == 4, ]
cyl4

# Selecionar pela quantidade de cyl E gear = 4
cyl4egear4 <- dados001[(dados001$cyl == 4) & (dados001$gear == 4), ]
cyl4egear4

# Selecionar pela quantidade de cyl OU gear = 4
cyl4ougear4 <- dados001[(dados001$cyl == 4) | (dados001$gear == 4), ]
cyl4ougear4

# Selecionar pela quantidade de cyl >= 5
cylmaiorouigual5 <- dados001[dados001$cyl >= 5,]
cylmaiorouigual5

# Selecionar pelo nome dos elementos -> Nome de Linha contendo "Merc"
merc <- dados001[grepl("^Merc", row.names(dados001)), ]
merc