#Criação do vetor

addi $t0, $zero, 5		#5, 3, 8, 9, 0, 7, 1, 6, 4, 2
sw $t0, 0($gp) 
addi $t0, $zero, 3
sw $t0, 4($gp)
addi $t0, $zero, 8
sw $t0, 8($gp)
addi $t0, $zero, 9
sw $t0, 12($gp)
addi $t0, $zero, 0
sw $t0, 16($gp)
addi $t0, $zero, 7
sw $t0, 20($gp)
addi $t0, $zero, 1
sw $t0, 24($gp)
addi $t0, $zero, 6
sw $t0, 28($gp)
addi $t0, $zero, 4
sw $t0, 32($gp)
addi $t0, $zero, 2
sw $t0, 36($gp)

#Selelection sort
add $t0, $0, $0 # indice i

add $s0, $zero, $gp # posição i no vetor
fori:
add $s2, $0, $s0 # posição min

addi $s1, $s0, 4 #recebe posição 1 do vetor posição j
addi $t1, $t0, 1 # carrega indice j em relação ao indice i
forj:
lw $t3, ($s1) # carrega o valor da posição j do vetor
lw $t5, ($s2) # valor de vetor[min]
blt  $t3, $t5, if1 # if 
j endj

if1:
add $s2, $0, $s1 # min recebe j

endj:
addi $s1, $s1, 4
addi $t1, $t1, 1
bne $t1, 10, forj 

lw $t5, ($s2) #t5 recebe vetor[min]
lw $t6, ($s0) #t6 recebe vetor[i] 
sw $t5, ($s0) # vetor[i] recebe vetor[min]
sw $t6, ($s2) # vetor[min] recebe t6

endi:
addi $s0, $s0, 4
addi $t0, $t0, 1
bne $t0, 9, fori


