#Aula 003
#ordenacao de vetores
x <- c(40,70,60,50,60,70,60,40) 	#vetor
x
sum(x) 				        # soma vetor
rev(x) 				        #inverte o vetor
xordenado<-sort (x) #ordena em ordem crescente
sort (x, decreasing = T) 			#ordena em ordem decrescente
order (x) 				    #retorna a posicao dos valores ordenados
rank (x) 		          #determina o rank onde x,5 esta empatado com outro valor
max(x)
min(x)
which (x==max(x)) 		#retorna todas as posicoes dos valores max
which (x==min(x)) 		#retorna todas as posicoes dos valores min
which (x == 60)  			# retorna a posicao do valor 7
which.max(x)    			# retorna a posicao do primeiro valor maximo 
which.min(x)    		  # retorna a posicao do primeiro valor minimo

x
unique(x)
sort(unique(x))                             #retorna os elementos de um vetor sem repetir    
match(x,sort(unique(x)))                    #localiza em um vetor x o elemento sugerido no caso "unique(x)"
tabulate(match(x,sort(unique(x))))          #tabula os valores encontrados


which(tabulate(match(x,unique(x)))==max(tabulate(match(x,unique(x)))))   #verifica posição de todos com valor maximo unique(x)[which(tabulate(match(x,unique(x)))==max(tabulate(match(x,unique(x)))))]


# "as" Define a classe  [forçar]
# "is" Questiona a classe do elemento [perguntar]
x<-5
x<-as.numeric(x) 	#forçar
x                	#apresentar
is.numeric(x)    	#perguntar

x<-as.vector(x)
x
is.vector(x)

x<-as.character(x)
x
is.character(x)

x<-as.matrix(x)
x
is.matrix(x)

x<-as.data.frame(x)
x
is.data.frame(x)

#data.frame
mtcars  		          #data.frame do sistema
is.data.frame(mtcars) #verifica se é um data.frame
dim(mtcars) 		      #tamanho do data.frame
names(mtcars)       	#nomes colunas data.frame
str(mtcars) 		      #nomes/tipo/valores das colunas

dados<-mtcars
dados
dim(dados)
dados$mpg
dados$mpg[3]
dados[3,1]
dados$mpg[3]<-30
dados$mpg
dados$mpg[3]<-22.8
dados$mpg

dados$names<-rownames(dados)
rownames(dados)<-NULL
dados

#criar data.frame
cor<-c("vermelho","preto","azul")  		#vetor cor 
valores<-c(1, 2, 3)                   #vetor valores
nomes<-c("linha1","linha2","linha3")  #vetor nomes
bolas<-data.frame(cores=cor, valor=valores,nomes=nomes, row.names = NULL)  #cria data.frame
bolas						                      #apresenta data.frame
dim(bolas)    					              #tamanho do data.frame
names(bolas)  					              #nomes data.frame
str(bolas)   	 				                #variavel/tipo/valores
rownames(bolas)[2]<-"linha2"  			    #apresenta nomes
bolas$total<-0                        				  #apresenta data.frame
bolas$colteste<-3       				      #insere nova coluna Valor =1
bolas                        				  #apresenta data.frame
bolas$colteste2<-1    				        #insere nova coluna Valor =1
bolas                        				  #apresenta data.frame
bolas$colteste2<-bolas$valor+bolas$colteste 	#operação entre colunas
bolas                        				  #apresenta data.frame)