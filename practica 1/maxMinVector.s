.data
vector: .byte 9,1,2,3,4,5,10,7,8
MIN:	.byte 255
MAX:	.byte 0

.text
		daddi R5,R0,8 		;R5 -> i (Indice del vector (recorremos de forma inversa))
		lb R2,MIN(R0)		;R2 -> MIN
		lb R3,MAX(R0)		;R3 -> MAX
WHILE: 		lb R1,vector(R5) 	;val = vector[R5]
		
		sltu R4,R3,R1 		
		beqz R4,NO_MAX		;if (MAX < val) {NO_MAX}
		dadd R3,R0,R1 		;MAX = val

NO_MAX:		sltu R4,R1,R2 		
		beqz R4,NO_MIN		;if (valor < MIN) {NO_MIN}
		dadd R2,R0,R1 		;MIN = val

NO_MIN:		daddi R5,R5,-1
		bnez R5,WHILE 		;if (r5 != 0) {WHILE} (iteramos hasta recorrer todo el vector)

		sb R2,MIN(R0)
		sb R3,MAX(R0)
		halt