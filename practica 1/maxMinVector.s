.data
vector: .byte 9,1,2,3,4,5,10,7,8
MIN:	.byte 0
MAX:	.byte 0

.text
		lb R1,vector(R5) ; Valor del vector
		daddi R2,R1,0 ;MIN
		daddi R3,R1,0 ;MAX
		daddi R4,R0,0 ;Aux
		daddi R5,R0,8 ;Indice del vector (recorremos de forma inversa)
WHILE: 		beqz R5,ENDWHILE ;Si R5==0 vamos a ENDWHILE
		lb R1,vector(R5) #Leemos valor del vector
		
		slt R4,R3,R1 ;R4 = MAX<valor vector?
		beqz R4,FIN_UPT_MAX
		dadd R3,R0,R1 ;Actualizamos MAX

FIN_UPT_MAX:	slt R4,R1,R2 ;R4 = valor<MIN?
		beqz R4,FIN_UPT_MIN
		dadd R2,R0,R1 ;Actualizamos MIN

FIN_UPT_MIN:	daddi R5,R5,-1
		j WHILE

ENDWHILE:	nop
		sw R2,MIN(R0)
		sw R3,MAX(R0)
		halt