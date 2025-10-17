# Função de média
mediaelian <- function(x){ # Recebe como entrada um vetor (x)
  
  # Calcula a média do vetorx -> soma os elementos (sum(x)) e divide pelo tamanho do vetor (length(x))
  media <- sum(x) / length(x) 
  
  return(media) # Retorna o valor da média
}

# Função de mediana
medianaelian <- function(x){ # Recebe como entrada um vetor (x)
  
  # Ordena o vetor
  x <- sort(x)
  
  # Registra o tamanho do vetor
  tamanho <- length(x)
  
  # Verifica se o vetor é par ou impar
  if(tamanho %% 2 == 0){ # Se par
    
    # Obtém os indices do meio do vetor
    meio <- c(tamanho/2, tamanho/2 + 1)
    
    # Calcula a mediana -> soma os valores do meio (sum(x[meio])) e divide por 2
    mediana <- sum(x[meio])/2
    
    return(mediana)
  } else { # Se impar
    
    # Obtém o indice do meio do vetor
    meio <- tamanho%/%2 + 1
    
    # Obtém a mediana
    mediana <- x[meio]
    
    return(mediana)
  }
}

# Vetores de testes
vetor_par <- c(2, 5, 1, 6, 9, 3)
vetor_impar <- c(2, 5, 1, 6, 9)

# Testes com vetor par
print('O vetor par tem média:')
mediaelian(vetor_par)

print('O vetor par tem mediana:')
medianaelian(vetor_par)

# Testes com vetor impar
print('O vetor impar tem média:')
mediaelian(vetor_impar)

print('O vetor impar tem mediana:')
medianaelian(vetor_impar)