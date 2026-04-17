name "Laiba Arshad_FinalProject_045_BSCS-3B"  
.MODEL SMALL
.STACK 100H
.DATA
 
MSG0 DB 10,13,              'Please choose an operation $'
MSG1 DB 10,13,              ' Addition       :1$'
MSG2 DB 10,13,              ' Subtraction    :2$'
MSG3 DB 10,13,              ' Multiplication :3$'
MSG4 DB 10,13,              ' Division       :4$' 
MSG5 DB 10,13,              ' Exit           :5$'

MSG6 DB 10,13,
MSG7 DB 10,13,10,13,
MSG8 DB 10,13,
MSG9 DB 10,13,10,13, 
MSG10 DB 10,13,10,13,
MSG_INVALID DB 10,13,

NUM1 DB ?
NUM2 DB ?

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX  

MENU:

    LEA DX,MSG0
    MOV AH,9
    INT 21H
    
    LEA DX,MSG1
    MOV AH,9
    INT 21H
    
    LEA DX,MSG2
    MOV AH,9
    INT 21H
    
    LEA DX,MSG3
    MOV AH,9
    INT 21H
    
    LEA DX,MSG4
    MOV AH,9
    INT 21H 
    
    LEA DX,MSG5
    MOV AH,9
    INT 21H
    
    LEA DX,MSG6
    MOV AH,9
    INT 21H

    MOV AH,1
    INT 21H
    SUB AL,30H
    
    CMP AL,1
    JE ADD
    
    CMP AL,2
    JE SUB
     
    CMP AL,3
    JE MUL
    
    CMP AL,4
    JE DIV 
    
    CMP AL,5
    JE EXIT
    
    JMP INVALID_CHOICE

 ADD:
    LEA DX,MSG7
    MOV AH,9
    INT 21H 
    
    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV BL,AL
    
    LEA DX,MSG8
    MOV AH,9
    INT 21H 
    
    MOV AH,1
    INT 21H
    SUB AL,30H
    
    ADD AL,BL
    AAM
    
    ADD AH,30H
    ADD AL,30H
    
    MOV BX,AX
    
    LEA DX,MSG9
    MOV AH,9
    INT 21H
    
    MOV AH,2
    MOV DL,BH
    INT 21H
    
    MOV AH,2
    MOV DL,BL
    INT 21H
    
    JMP MENU

SUB:
    LEA DX,MSG7
    MOV AH,9
    INT 21H 
    
    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV BL,AL
    
    LEA DX,MSG8
    MOV AH,9
    INT 21H 
    
    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV CL,AL

    LEA DX,MSG9
    MOV AH,9
    INT 21H

    CMP BL,CL
    JGE POSITIVE

    MOV AH,2
    MOV DL,'-'
    INT 21H
    MOV AL,BL
    MOV BL,CL
    MOV CL,AL

POSITIVE:
    SUB BL,CL
    ADD BL,30H
    
    MOV AH,2
    MOV DL,BL
    INT 21H
    
    JMP MENU

MUL:
    LEA DX,MSG7
    MOV AH,9
    INT 21H

    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV BL,AL        

    MOV AH,1
    INT 21H
    SUB AL,30H       

    MOV AH,0
    MOV CL,10
    MUL CL
    ADD AL,BL
    MOV NUM1,AL
    LEA DX,MSG8
    MOV AH,9
    INT 21H

    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV BL,AL

    MOV AH,1
    INT 21H
    SUB AL,30H

    MOV AH,0
    MOV CL,10
    MUL CL
    ADD AL,BL
    MOV NUM2,AL

    MOV AL,NUM1
    MOV AH,0
    MUL NUM2       

    LEA DX,MSG9
    MOV AH,9
    INT 21H
    MOV BX,10

    MOV CX,0

STORE:
    XOR DX,DX
    DIV BX        
    PUSH DX       
    INC CX
    CMP AX,0
    JNE STORE

PRINT:
    POP DX
    ADD DL,30H
    MOV AH,2
    INT 21H
    LOOP PRINT

    JMP MENU 

DIV:
    LEA DX,MSG7
    MOV AH,9
    INT 21H

    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV BL,AL

    MOV AH,1
    INT 21H
    SUB AL,30H

    MOV AH,0
    MOV CL,10
    MUL CL
    ADD AL,BL
    MOV NUM1,AL

    
    LEA DX,MSG8
    MOV AH,9
    INT 21H

    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV BL,AL

    MOV AH,1
    INT 21H
    SUB AL,30H

    MOV AH,0
    MOV CL,10
    MUL CL
    ADD AL,BL
    MOV NUM2,AL

    CMP NUM2,0
    JE MENU

    MOV AL,NUM1
    MOV AH,0
    DIV NUM2

    MOV BL,AL     
    MOV CL,AH     

 
    MOV AL,CL
    MOV AH,0
    MOV DL,10
    MUL DL
    DIV NUM2
    MOV CH,AL
    LEA DX,MSG9
    MOV AH,9
    INT 21H
    MOV DL,BL
    ADD DL,30H
    MOV AH,2
    INT 21H
    MOV DL,'.'
    INT 21H

    MOV DL,CH
    ADD DL,30H
    INT 21H

    JMP MENU


INVALID_CHOICE:
    LEA DX,MSG_INVALID
    MOV AH,9
    INT 21H
    JMP MENU   


EXIT:
    LEA DX,MSG10
    MOV AH,9
    INT 21H
    MOV AH,4CH
    INT 21H

MAIN ENDP
END MAIN
