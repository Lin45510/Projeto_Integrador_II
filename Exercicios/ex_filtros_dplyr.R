# -=-=-=-=-=- limpeza -=-=-=-=-=- #
rm(list = ls())

# -=-=-=-=-=- Bibliotecas -=-=-=-=-=- #
library('dplyr')

# -=-=-=-=-=- Definir diretório de dados -=-=-=-=-=- #
PATH <- ("D:/Fatec/Projeto IntegradorII/Data") # Pasta para dados da diciplina de projeto integrador

setwd(PATH)

# -=-=-=-=-=- DADOS -=-=-=-=-=- #
dados <- read.csv('estimativa_pop_idade_sexo_esp.csv', header = TRUE, sep = ';', encoding = 'latin1')

# -=-=-=-=-=- Exercícios para entregar -=-=-=-=-=- #
#1. Filtragem simples por município:
#  Filtre os dados para exibir apenas os registros referentes ao município de Jundiaí
dados %>%
  filter(nome_mun == 'Jundiaí')

#2. Seleção de colunas específicas:
#  Selecione apenas as colunas nome_mun, sexo e populacao da base de dados.
dados %>%
  select(nome_mun, sexo, populacao)

#3. Filtragem composta:
#  Filtre os dados do ano de 2023, considerando apenas o sexo 'Mulheres'.
dados %>%
  filter(ano == 2023, sexo == 'Mulheres')
 
#4. Criação de nova coluna:
#  Crie uma nova coluna chamada milhares, correspondente à população dividida por 1.000.
dados <- dados %>%
  mutate(milhares = populacao / 1000)

#5. Ordenação decrescente:
#  Liste os 10 registros com maior população, independentemente do município ou faixa etária.
dados[c(1:10), ] %>%
  arrange(desc(populacao))
  
#6. Agrupamento e somatório:
#  Agrupe os dados por município considerando apenas o ano de 2023, apresente a população
#total de cada município.
dados %>%
  group_by(nome_mun) %>%
    filter(ano == 2023) %>%
      summarise(populacao_2023 = sum(populacao))
 
#7. Cálculo de médias por faixa etária:
#  Para o ano de 2023, agrupe os dados por faixa etária (idade) e apresente a média da população
#em cada faixa.
dados %>%
  filter(ano == 2023) %>%
    group_by(idade) %>%
      summarise(populacao_media = mean(populacao))

#8. Contagem por categoria:
#  Conte o número total de registros existentes para cada sexo na base de dados.
dados %>%
  count(sexo)

#9. Filtro por valor máximo:
#  Filtre e exiba todos os registros em que a população seja maior que 5.000 pessoas.
dados %>%
  filter(populacao > 5000)
 
#10. Renomeação de coluna:
#  Renomeie a coluna nome_mun para municipio. Após isso, visualize as primeiras linhas da nova tabela.
dados[c(1:10), ] %>%
  rename(municipio = nome_mun)

#11. Filtro com o código do IBGE, o nome dos municípios e apresente a quantidade total da população de cada município em 2023
teste <- dados %>%
  group_by(cod_ibge) %>%
    filter(ano == 2023) %>%
      filter(idade != 'total') %>% # remove a linha que já contém o valor total de Abitantes
        summarise(total = sum(populacao))