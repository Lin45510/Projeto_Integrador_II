library(dplyr)
 
# Visualizando as primeiras linhas do dataset mtcars
mtcars
 
dados001<-mtcars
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
mtcars
 
# 1. Selecionar colunas
mtcars %>%
  select(mpg, cyl)
 
mtcars[,c(1,2)]
 
# 2. Filtrar linhas
dados_cyligual8<- mtcars %>% 
  filter(cyl > 6)
 
mtcars %>%
  filter(mpg > 20, cyl == 4)
 
dados001 %>% 
  filter(disp<=100, gear==4)
 
# 3. Criar novas colunas com mutate
dados002<- dados001 %>%
  mutate(km_litro = mpg * 0.4251)
 
# 4. Ordenar linhas com arrange
mtcars %>%
  arrange(cyl)  # ordem crescente
 
mtcars %>%
  arrange(desc(cyl))  # ordem decrescente
 
# 5. Resumo simples com summarise
mtcars %>%
  summarise(media_mpg = mean(mpg))
 
#Useful functions
#Center: mean(), median()
#Spread: sd(), IQR(), mad()
#Range: min(), max(),
#Position: first(), last(), nth(),
#Count: n(), n_distinct()
#Logical: any(), all()
 
# 6. Agrupar e resumir
dados001 %>%
  group_by(cyl)%>%
  summarise(media_mpg = mean(mpg))
 
mtcars %>%
  group_by(am) %>%
  summarise(qtd = n())
 
mtcars %>%
  group_by(am) %>% 
  summarise(media = mean(wt))
 
# 7. Encadeando múltiplas operações
mtcars %>%
  filter(mpg > 20) %>%
  mutate(km_litro = mpg * 0.4251) %>%
  group_by(cyl) %>%
  summarise(media_km_l = mean(km_litro))
 
dados001 %>%
  filter(hp>200) %>%
  mutate(carb1000 = carb*1000) %>%
  select(carb1000, disp, gear, hp)
# 8. Renomear colunas
mtcars %>%
  rename(milhas_por_galao = mpg)
 
dados003<- dados001 %>%
  filter(hp>200) %>%
  mutate(carb1000 = carb*1000) %>%
  select(carb1000, disp, gear, hp) %>%
  rename(HOURSE_POWER = hp)