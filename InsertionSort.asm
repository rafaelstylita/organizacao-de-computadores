# void insertionSort(int arr[], int n) {
#    int i, key, j;
#   for (i = 1; i < n; i++) {
#        key = arr[i];
#       j = i - 1;
#
#        /* Move os elementos do arr[0..i-1] que são maiores que a chave para uma posição à frente de sua posição atual */
#       while (j >= 0 && arr[j] > key) {
#           arr[j + 1] = arr[j];
#           j = j - 1;
#        }
#        arr[j + 1] = key;
#    }
# }

ADD $s0, $zero, $gp	#5, 3, 8, 9, 0, 7, 1, 6, 4, 2

ADDi $s1, $zero, 5
SW $s1, 0($s0)  #carrega o valor contido  em $s1 para a porcao de memoria apontada por $s0 -> $gp
ADDi $s1, $zero, 3   #um int ocupa 4 bytes, por isso, na memoria, os valores estarao deslocados a 4 bytes de distancia
SW $s1, 4($s0)
ADDi $s1, $zero, 8
SW $s1, 8($s0)
ADDi $s1, $zero, 9
SW $s1, 12($s0)
ADDi $s1, $zero, 0
SW $s1, 16($s0)
ADDi $s1, $zero, 7
SW $s1, 20($s0)
ADDi $s1, $zero, 1
SW $s1, 24($s0)
ADDi $s1, $zero, 6
SW $s1, 28($s0)
ADDi $s1, $zero, 4
SW $s1, 32($s0)
ADDi $s1, $zero, 2
SW $s1, 36($s0)

ADDi $s1, $zero, 1     
ADDi $s2, $zero, 0    
ADDi $s3, $zero, 10  
ADDi $s5, $zero, 4
ADDi $s7, $zero, -1

# $s0 ---> apontador para o vetor contiguo em memoria
# $s1 ---> contador i do for
# $s2 ---> contador j do for
# $s3 ---> tamanho do vetor
# $s4 ---> key que trabalha nas comparacoes
# $s5 ---> armazena o tamanho da distancia em bytes de um dado para o outro na memoria
# $s6 ---> controla a quantidade de bytes que o apontador do vetor deve andar
# $s7 ---> valor -1

#utlizar o incremento de 4 na variavel que aponta para o endereco da cabeca do vetor para percorre-lo

FOR_E:
	BEQ $s1 $s3 FIM_FOR_E   #i == n
	ADD $s0, $zero, $gp   #retorna o apontador do vetor para o inicio
	ADDi $s2, $zero, 0 # zera o j
	ADDi $s6, $zero, 0
	MUL $s6, $s5, $s1  #faz o calculo de quanto o apontador deve andar
	ADD $s0, $s0, $s6  #direciona o apontador para a posicao desejada
	LB $s4, 0($s0) 	   #carrega o valor contido na posicao desejada
	SUB $s2, $s1, 1    #j = i - 1
	
	WHILE:
		BEQ $s2, $s7, FIM_WHILE #se o j for igual a -1, sai do while
		
		ADD $s0, $zero, $gp #retorna o apontador do vetor para o inicio	
		ADDi $s6, $zero, 0  #zera o controlador das posicoes que o apontador do vetor deve andar
		MUL $s6, $s5, $s2  #faz o calculo de quanto o apontador deve andar
		ADD $s0, $s0, $s6 #direciona o apontador para a posicao desejada
		LB $t0, 0($s0)  #vetor[j]
		
		BLE $t0, $s4, FIM_WHILE  #verifica se vetor[j] eh maior que a ke
		
		ADD $s0, $s0, $s5  #posiciona o apontador para j + 1
		SW $t0, 0($s0)  #v[j + 1] = v[j]
		SUB $s2, $s2, 1   #j = j - 1
		
		J WHILE
		
		
	FIM_WHILE:
	
	ADD $s0, $zero, $gp   #retorna o apontador do vetor para o inicio
	ADDi $s6, $zero, 0   #zera o controlador das posicoes que o apontador deve andar
	ADDi $s2, $s2, 1   #j + 1
	MUL $s6, $s5, $s2
	ADD $s0, $s0, $s6
	SW $s4, 0($s0)
	
	ADDi $s1, $s1, 1    #i++
	
	J FOR_E

FIM_FOR_E:

