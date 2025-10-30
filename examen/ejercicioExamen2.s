	.data
	.org 0x0
vector: .word16 0,1,2,4,5,0,2,6,0

	.text
	daddi R1,R0,16		;r1 = 16 (8 datos * 2bytes)
	daddi R10,R0,0		;r10 = 0

WHILE:	lh R2,vector(R1)	;r2 = vector[r1]

	daddi R3,R2,-6		;r3 = r2 -6
	slt R4,R3,R0		
	bnez R4,NOSUM		;if (r2 >= 0) {NOSUM}
	daddi R10,R10,1		;r10++

NOSUM:	daddi R1,R1,-2 		;r1 -= 2
	beqz R1,0		;if (r1 == 0) {FIN}

FIN:	halt
	