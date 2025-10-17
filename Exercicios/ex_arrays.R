# Cração das tabelas
tabela1 <- data.frame(xi = c(2, 3, 4, 5), fi = c(2, 3, 6, 1))
tabela2 <- data.frame(xi = c(1, 3, 5, 7), fi = c(8, 3, 8, 1))
tabela3 <- data.frame(xi = c(2, 4, 6, 8), fi = c(4, 5, 5, 3))

# Função Média
mediaelian <- function(dataframe){
  
  # Cria a coluna XiFi
  dataframe$xifi <- dataframe$xi * dataframe$fi
  
  # Calcula a Média -> sum(XiFI) / sum(Fi)
  media <- sum(dataframe$xifi) / sum(dataframe$fi)
  
  return(media)
}

# Função Moda
modaelian <- function(dataframe){
  
  # Obtém o indice das modas
  moda_i <- which(dataframe$fi == max(dataframe$fi))
  
  # Retorna os valores Xi nos indices de maior Fi
  return(dataframe$xi[moda_i])
  
}

# Tabela 1 
print('A Tabela 1 tem média: ')
mediaelian(tabela1)
print('A Tabela 1 tem moda(s): ')
modaelian(tabela1)


# Tabela 2
print('A Tabela 2 tem média: ')
mediaelian(tabela2)
print('A Tabela 2 tem moda(s): ')
modaelian(tabela2)


# Tabela 3
print('A Tabela 3 tem média: ')
mediaelian(tabela3)
print('A Tabela 3 tem moda(s): ')
modaelian(tabela3)