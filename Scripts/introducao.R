#Aula 002

#Operadores Aritméticos

7+2      	#soma

7-2      	#subtração

7*2      	#multiplicação

7/2      	#divisão

7%/%2   #parte inteira da divisão

7%%2     #resto da divisão

7^2      	#potenciação

9^(1/2)  	#radiciação

sqrt(9)  	#raiz quadrada

#Operadores lógicos

3==3      	#igualdade

3>=4      	#desigualdade

3>4       	#desigualdade

3<=4      	#desigualdade

3<4       	#desigualdade

3!=3      	#diferente      

#(&&: e) (||: ou)
(3==5&&4==4)    #e

(3==5||4==4)    #ou

#Atribuir valor a uma variável

x<-4    #atribui valor 4 a variável x

x          #apresenta no console o valor

#Média

x <- (2 + 2 + 5 + 7 + 8 + 9 + 20) / 7  #Média x
x

y <- (3 + 3 + 4 + 5 + 5 + 7 + 8 + 9 + 9 + 14) /10  #Média y
y

z <- (2.34 + 4.56 + 5.35 + 6.45) / 4  #Média z
z

# Funções
minhafuncao<-function(x, y, z){
  res <- x + y - z
  return(res)
}

funcres <- minhafuncao(x, y, z)
funcres


# Condicionais
if(x >= 3 || z < 2){
  x
}else{
  y
}


#funcao

x<-3

z<-2

w<-5

minhafuncao<-function(x,z,w){
  
  calculo<-x+z-2*w
  
  return(calculo)
  
}

minhafuncao(x,z,w)

x1<-3

x2<-4

x3<-1

res1<-minhafuncao(x1,x2,x3)

#condicional (&& = e) (|| = ou)

x<-3

if (x>2&&x<4){
  
  z<-print("ok")
  
} else {
  
  z<-print("nao")
  
}

x<-2.999999

if (x>=3&&x<5) {
  
  y<-"Verdadeiro"
  
} else {
  
  y<-"Falso"
  
}

#funcao

x<-3

z<-2

w<-5

minhafuncao<-function(x,z,w){
  
  calculo<-x+z-2*w
  
  return(calculo)
  
}

minhafuncao(x,z,w)

x1<-3

x2<-4

x3<-1

res1<-minhafuncao(x1,x2,x3)

#condicional (&& = e) (|| = ou)

x<-3

if (x>2&&x<4){
  
  z<-print("ok")
  
} else {
  
  z<-print("nao")
  
}

x<-2.999999

if (x>=3&&x<5) {
  
  y<-"Verdadeiro"
  
} else {
  
  y<-"Falso"
  
}

#trabalho vetorial

x <- c(2/3,8.7,9.2,5.66666)   #carrega o vetor em x

x 		                        #apresenta o vetor

sum(x)                      	#soma o vetor

length(x) 	                  #tamanho do vetor

sort (x)                    	#ordena em ordem crescente

x < 8.7                     	#retorna verdadeiro ou falso 

x [3] 	                    	#retorna o valor pos 3

x [3:4]                     	#retorna o valor pos 3 e 4 

x[c(1,4)] 	                  #retorna o valor 1 e o valor 4

NOTA.CORTE <-8.7              #variável

x[x <= 8.7] 	                #retorna valores da condição

which(x <= NOTA.CORTE)        #localiza a condição

y <- which(x <= NOTA.CORTE)   #armazena a condição

y			                        #mosttra o vetor resultante

x[y] 		                      #mostra os valores da cond y

x[which(x <= NOTA.CORTE)]

#Criar uma função que calcule a media e a mediana de um vetor qualquer

x
