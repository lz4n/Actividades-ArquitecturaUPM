.data
matriz: .byte 0,2,3,4,0,6,7,8,0
nulos: .space 10

.text
		daddi R1,R0,0		;i = 0 -> Índice de la metriz
		daddi R4,R0,9		;R4 = 0 -> Num elementos de la matriz
		daddi R2,R0,0		;R2 -> j (Indice del vector de nulos)

WHILE:		lb R3,matriz(R1) 	;val = matriz[R1]

		bnez R3,NO_0		;if (val != 0) {NO_0}
		sb R1,nulos(R2)		;nulos[j] = i;
		daddi R2,R2,1		;j++;

NO_0:		daddi R1,R1,1		;i++
		bne R1,R4,WHILE 	;if (i != R4) {WHILE} (iteramos hasta recorrer todo el vector)

		daddi R1,R0,255		;j = 255
		sb R1,nulos(R2)		;nulos[j] = i;
		halt