	.data
	.org 0x0
vector:	.word16 0,1,4,5,0,2,6,0

	.text
MAIN:	daddi R1,R0,9 		;r1 = 8 -> indice vector
	daddi R10,R0,0		;r10 = 0 -> contador
	daddi R5,R0,2		;r5 = 2 -> (2bytes = word16)
	daddi R6,R0,5		;r6 = 5

WHILE:	beqz R1,FIN		;if (r1==0) {FIN}
	daddi R1,R1,-1		;r1--
	dmul	R3,R1,R5	;r3 = r1*r5 -> dir. de memoria (2bytes = word16)
	lh R2,vector(R3)	;r2 = vector[i]
	
	sltu R7,R2,R6		;r7 = r2<5
	bnez R7,PASS		;if (!r7) {PASS}
	daddi R10,R10,1		;r10++

PASS:	j WHILE			;WHILE

FIN:	halt