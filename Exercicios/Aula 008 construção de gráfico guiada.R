#limpeza
rm(list=ls())

#Biblioteca
library(readr)   # Para CSV
library(readxl)  # Para XLSX
library(dplyr)   # Manipulação de dados
library(ggplot2) # Visualização de dados
library(writexl) # Exportação para Excel

#Caminho
PATH<-"D:/Fatec/Projeto IntegradorII/Data"
setwd(PATH)


# Lê os dados populacionais (com separador ; e encoding LATIN1 por causa dos acentos)
dados001 <- read_csv2("estimativa_pop_idade_sexo_esp.csv", locale = locale(encoding = "LATIN1"))
rmjd<-read_excel("RM JUNDIAI.xlsx", col_names = T)  
  
dados001
str(dados001)
names(dados001)

rmjd
str(rmjd)
names(rmjd)


#separando cada municipio interessante
parte001<-dados001 %>%filter(dados001$cod_ibge == rmjd$IBGE[1])
parte002<-dados001 %>%filter(dados001$cod_ibge == rmjd$IBGE[2])
parte003<-dados001 %>%filter(dados001$cod_ibge == rmjd$IBGE[3])
parte004<-dados001 %>%filter(dados001$cod_ibge == rmjd$IBGE[4])
parte005<-dados001 %>%filter(dados001$cod_ibge == rmjd$IBGE[5])
parte006<-dados001 %>%filter(dados001$cod_ibge == rmjd$IBGE[6])
parte007<-dados001 %>%filter(dados001$cod_ibge == rmjd$IBGE[7])

#colando as linhas com a função rbind.dataframe()
dadosrmjd<-rbind.data.frame(parte001,
                            parte002,
                            parte003,
                            parte004,
                            parte005,
                            parte006,
                            parte007)

#pode ser útil
# ------------------------------------------------------------
# Funções principais do dplyr:
# - filter(): filtrar linhas
# - select(): selecionar colunas
# - mutate(): criar novas colunas
# - arrange(): ordenar linhas
# - summarise(): resumir dados
# - group_by(): agrupar dados
# - %>% : encadeia operações (pipe)
# ------------------------------------------------------------

#organizando os dados dos exemplos
mtcars
names(mtcars)
str(mtcars)
y<-mtcars
str(y)
y$cyl<-factor(y$cyl)
str(y)

# Exemplo
# =================== 1. Gráfico de dispersão simples ===================
ggplot(mtcars, aes(x = wt, y = mpg)) +        # Define dados e mapeia eixos
  geom_point() +                              # Adiciona os pontos
  labs(title = "Peso vs Consumo")             # Define o título do gráfico

#Exercício 01 - (Resolvido)
#Utilizando a tabela "dadosrmjd" criar um gráfico
#igual do exemplo 1 que mostre a dispersão da população da rmjd
#eixo x municipios da RM jundiai e eixo y população Total 

#fazer o código neste espaço


#filtrei os dados desejados
dadosrmjd$idade
graf001<-dadosrmjd %>% filter(dadosrmjd$idade=="Total")
graf001           

#gráfico
ggplot(graf001, aes(x = nome_mun, y = populacao)) +        # Define dados e mapeia eixos
  geom_point() +                                           # Adiciona os pontos
  labs(title = "Municipio x População",
       subtitle = "Dados de 2000 até 2023",
       x = "População",
       y = "Município")             



#Exemplo
# =================== 2. Dispersão com cor por categoria ===================
ggplot(mtcars, 
       aes(x = wt, y = mpg, color = factor(cyl))) +  # Adiciona cor por número de cilindros
  geom_point() +                                              # Adiciona os pontos
  labs(title = "Dispersão por Número de Cilindros")           # Título

#Exercício 02 
#Utilizando a tabela "dadosrmjd" criar um gráfico
#igual do exemplo 2 que mostre a dispersão da população total da rmjd
#eixo x municipios da RM jundiai e eixo y população Total e 
#acrescente os anos como legenda

#fazer o código neste espaço



ggplot(dadosrmjd, aes(x = nome_mun, y = populacao, color = factor(ano))) + 
  geom_point() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
  labs(title = "Disperção de total dehabitantes por municipio", x = "Municipio", y = "População", fill = "Ano")





# =================== 3. Dispersão com variação de tamanho ===================
ggplot(mtcars, aes(x = wt, y = mpg, size = hp)) +     # Mapeia tamanho dos pontos à variável hp
  geom_point(alpha = 0.6) +                           # Adiciona os pontos com transparência
  labs(title = "Dispersão com Tamanho por HP")        # Título

#Exercício 03 
#Utilizando a tabela "dadosrmjd" criar um gráfico
#igual do exemplo 3 que mostre a dispersão da população total da rmjd
#eixo x anos e eixo y os município e 
#a dimensão do ponto a população

#fazer o código neste espaço
ggplot(dadosrmjd, aes(x = ano, y = nome_mun, size = populacao)) +
  geom_point(alpha = 0.6) +
  labs(title = "População por municipio por ano", x = "Ano", y = "Municipio", size = "População")





# =================== 5. Barras horizontais ===================
ggplot(mtcars, aes(x = reorder(row.names(mtcars), mpg), y = mpg)) +  # Ordena modelos por mpg
  geom_bar(stat = "identity", fill = "lightblue") +                  # Usa valores reais de mpg
  coord_flip() +                                                     # Inverte os eixos
  labs(title = "MPG por Modelo", x = "Modelo")                       # Título e rótulo x

#Exercício 04 
#Utilizando a tabela "dadosrmjd" criar um gráfico
#igual do exemplo 5 que mostre a dispersão da população total da rmjd
#eixo x populacao e eixo y os município (obs: os eixos estão invertidos)

#fazer o código neste espaço
ggplot(dadosrmjd %>% filter(idade == "Total"), aes(x = reorder(nome_mun, populacao), y = populacao)) +
  geom_bar(stat = "identity") +
  coord_flip() +
  labs(title = "População total por municipio", x = "Municipio", y = "População")





# =================== 9. Boxplot ===================
ggplot(iris, aes(x = Species, y = Sepal.Length)) +   # Mapeia espécie e comprimento
  geom_boxplot(fill = "orange") +                    # Adiciona boxplots laranja
  labs(title = "Boxplot por Espécie")                # Título

#Exercício 05 
#Utilizando a tabela "dadosrmjd" criar um gráfico
#igual do exemplo 9 que mostre o boxplot da população de cada município 
#no ano de 2023 

#fazer o código neste espaço
ggplot(dadosrmjd %>% filter(ano == 2023 & idade == "Total"), aes(x = nome_mun, y = populacao)) +
  geom_boxplot() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  labs(title = "População por Municipio (2023)", x = "Municipios", y = "População")





# =================== 19. Rótulos nos pontos ===================
ggplot(mtcars, aes(x = wt, y = mpg, label = rownames(mtcars))) +  # Mapeia rótulos com nomes dos carros
  geom_point() +                                                   # Adiciona pontos
  geom_text(size = 3, vjust = -0.5) +                              # Adiciona textos acima dos pontos
  labs(title = "Labels nos Pontos")                                # Título


#Exercício 6
#Utilizando a tabela "dadosrmjd" criar um gráfico
#igual do exemplo 19 que mostre os dados da população total de jundiai
#no eixo x os anos no eixo y a população 
#na legenda o sexo e nos rótulos dos pontos a população

jd <-dadosrmjd %>% 
  filter(cod_ibge == "3525904") %>%
  group_by(ano, sexo) %>%
  summarize(total = sum(populacao))



ggplot(jd,  aes(x = factor(ano), y = total, fill = sexo, label = total)) +
  geom_point() +
  geom_text(size = 3, vjust = -0.5) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1)) +
  labs(title = "População por sexo em cada ano", x = "Ano", y = "População")