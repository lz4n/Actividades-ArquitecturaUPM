	.data
	.org 0x100
vector:	.word32 0,0,0,0,0,0,0,0,0,0

	.text
	daddi R2,R0,10
	daddi R4,R0,0
	daddi R11,R0,4
	daddi R12,R0,0
etq:	slt R7,R4,R2
	beqz R7,fin
	dmul R12,R11,R4
	daddi R4,R4,1
	sw R4,vector(R12)
	j etq
fin:	halt