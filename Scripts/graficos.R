# Carregar o pacote ggplot2 na sessão
library(ggplot2)

# =================== 1. Gráfico de dispersão simples ===================
ggplot(mtcars, aes(x = wt, y = mpg)) +        # Define dados e mapeia eixos
  geom_point() +                              # Adiciona os pontos
  labs(title = "Peso vs Consumo")             # Define o título do gráfico
 
# =================== 2. Dispersão com cor por categoria ===================
ggplot(mtcars, aes(x = wt, y = mpg, color = factor(cyl))) +  # Adiciona cor por número de cilindros
  geom_point() +                                              # Adiciona os pontos
  labs(title = "Dispersão por Número de Cilindros", x = "Peso", y = "Milhas (/galão)")           # Título
 
# =================== 3. Dispersão com variação de tamanho ===================
ggplot(mtcars, aes(x = wt, y = mpg, size = hp)) +     # Mapeia tamanho dos pontos à variável hp
  geom_point(alpha = 0.6) +                           # Adiciona os pontos com transparência
  labs(title = "Dispersão com Tamanho por HP")        # Título
 
# =================== 4. Gráfico de barras ===================
ggplot(mtcars, aes(x = factor(cyl))) +        # Eixo x com número de cilindros (como fator)
  geom_bar(fill = "steelblue") +              # Barras azuis
  labs(title = "Contagem de Cilindros")       # Título
 
# =================== 5. Barras horizontais ===================
ggplot(mtcars, aes(x = reorder(row.names(mtcars), mpg), y = mpg)) +  # Ordena modelos por mpg
  geom_bar(stat = "identity", fill = "lightblue") +                  # Usa valores reais de mpg
  coord_flip() +                                                     # Inverte os eixos
  labs(title = "MPG por Modelo", x = "Modelo")                       # Título e rótulo x
 
# =================== 6. Barras lado a lado ===================
ggplot(diamonds, aes(x = cut, fill = clarity)) +     # Mapeia corte e preenchimento por clareza
  geom_bar(position = "dodge") +                     # Posiciona barras lado a lado
  labs(title = "Clareza por Tipo de Corte")          # Título
 
# =================== 7. Barras empilhadas ===================
ggplot(diamonds, aes(x = cut, fill = clarity)) +     # Mapeia corte e preenchimento por clareza
  geom_bar(position = "stack") +                     # Barras empilhadas
  labs(title = "Corte de Diamantes (Empilhado)")     # Título
 
# =================== 8. Histograma ===================
ggplot(iris, aes(x = Sepal.Length)) +                # Mapeia comprimento da sépala
  geom_histogram(binwidth = 0.3, fill = "salmon", color = "black") +  # Define bin, cor de fundo e borda
  labs(title = "Histograma do Comprimento da Sépala")                 # Título
 
# =================== 9. Boxplot ===================
ggplot(iris, aes(x = Species, y = Sepal.Length)) +   # Mapeia espécie e comprimento
  geom_boxplot(fill = "orange") +                    # Adiciona boxplots laranja
  labs(title = "Boxplot por Espécie")                # Título
 
# =================== 10. Violin plot ===================
ggplot(iris, aes(x = Species, y = Sepal.Length)) +   # Mapeia espécie e comprimento
  geom_violin(fill = "lightgreen") +                 # Adiciona violino verde claro
  labs(title = "Violin Plot por Espécie")            # Título
 
# =================== 11. Densidade ===================
ggplot(iris, aes(x = Petal.Length, fill = Species)) +  # Mapeia comprimento da pétala com preenchimento
  geom_density(alpha = 0.5) +                          # Densidade com transparência
  labs(title = "Densidade por Espécie")                # Título
 
# =================== 12. Linha (série temporal) ===================
ggplot(economics, aes(x = date, y = unemploy)) +     # Mapeia datas e desemprego
  geom_line(color = "purple") +                      # Linha roxa
  labs(title = "Desemprego ao Longo do Tempo")       # Título
 
# =================== 13. Área ===================
ggplot(economics, aes(x = date, y = psavert)) +      # Mapeia data e taxa de poupança
  geom_area(fill = "skyblue") +                      # Preenche com azul claro
  labs(title = "Poupança Pessoal nos EUA")           # Título
 
# =================== 14. Tendência com LOESS ===================
ggplot(mtcars, aes(x = wt, y = mpg)) +               # Mapeia peso e mpg
  geom_point() +                                     # Adiciona pontos
  geom_smooth(method = "loess", color = "red") +     # Adiciona linha de suavização LOESS
  labs(title = "Tendência: Peso vs MPG")             # Título
 
# =================== 15. Facetas com wrap ===================
ggplot(iris, aes(x = Petal.Length, y = Petal.Width)) +  # Mapeia comprimento e largura da pétala
  geom_point() +                                         # Adiciona pontos
  facet_wrap(~Species) +                                 # Cria uma faceta por espécie
  labs(title = "Facetas por Espécie")                    # Título
 
# =================== 16. Facetas em grade ===================
ggplot(diamonds, aes(x = price, fill = cut)) +        # Mapeia preço e preenchimento por corte
  geom_histogram(binwidth = 500) +                    # Define largura dos bins
  facet_grid(cut ~ clarity) +                         # Cria grade com corte vs clareza
  labs(title = "Preço por Corte e Clareza")           # Título
 
# =================== 17. Tema minimalista ===================
ggplot(iris, aes(x = Sepal.Length, y = Sepal.Width, color = Species)) +  # Mapeia sépala e espécie
  geom_point(size = 3) +                            # Adiciona pontos maiores
  theme_minimal() +                                 # Aplica tema clean
  labs(title = "Gráfico com Tema Minimal")          # Título
 
# =================== 18. Anotação com texto ===================
ggplot(mtcars, aes(x = wt, y = mpg)) +              # Mapeia peso e consumo
  geom_point() +                                    # Adiciona pontos
  annotate("text", x = 5, y = 30, label = "Exemplo anotado", color = "blue") +  # Adiciona anotação
  labs(title = "Gráfico com Anotação")              # Título
 
# =================== 19. Rótulos nos pontos ===================
ggplot(mtcars, aes(x = wt, y = mpg, label = rownames(mtcars))) +  # Mapeia rótulos com nomes dos carros
  geom_point() +                                                   # Adiciona pontos
  geom_text(size = 3, vjust = -0.5) +                              # Adiciona textos acima dos pontos
  labs(title = "Labels nos Pontos")                                # Título
 
# =================== 20. Regressão linear ===================
ggplot(mtcars, aes(x = hp, y = mpg)) +              # Mapeia HP e consumo
  geom_point() +                                    # Adiciona pontos
  geom_smooth(method = "lm", se = FALSE, color = "darkgreen") +  # Linha de regressão
  labs(title = "Regressão Linear: HP vs MPG")       # Título