.MODEL SMALL  
.STACK 100H 
 
.DATA
    Addition DB 'For Add type   :'1'$'
    Subtraction DB 10,13,'For Sub type   :'2'$'
    Multiplication DB 10,13,'For Mul type   :'3'$'
    Division DB 10,13,'For Div type   :'4'$'   
    
    Operation DB 10,13,'Choose Any One:$'
    First_Input DB 10,13,10,13,'Enter 1st Number:$'
    Second_Input DB 10,13,'Enter 2nd Number:$'
    MSG DB 10,13,10,13,'The Result is:$'        
    
    Thank_You DB 10,13,10,13,'               ***THANK YOU FOR USING MY APP***$'
                           
    NUM1 DB ?
    NUM2 DB ?
    RESULT DB ?  
    
    
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    LEA DX, Addition
    MOV AH, 9
    INT 21H
    
    LEA DX, Subtraction
    MOV AH, 9
    INT 21H
    
    LEA DX, Multiplication
    MOV AH, 9
    INT 21H
    
    LEA DX, Division 
    MOV AH, 9
    INT 21H 
        
    
    LEA DX, Operation ; Choosing the operator
    MOV AH, 9
    INT 21H
    
  
    MOV AH, 1
    INT 21H
    MOV BH, AL
    SUB BH, 48
    
    CMP BH, 1
    JE ADD
    
    CMP BH, 2
    JE SUB
     
    CMP BH, 3
    JE MUL
    
    CMP BH, 4
    JE DIV
    
    
    
; ************************* For Addition ************************************    
      
  ADD:
    LEA DX, First_Input  ;ENTER 1ST NUMBER
    MOV AH, 9
    INT 21H 
    
    MOV AH, 1
    INT 21H
    MOV BL, AL
    
    LEA DX, Second_Input    ;ENTER 2ND NUMBER
    MOV AH, 9
    INT 21H 
    
    
    
    MOV AH, 1
    INT 21H
    MOV CL, AL
    
    ADD AL, BL
    MOV AH, 0
    AAA
    
    
    MOV BX, AX 
    ADD BH, 48
    ADD BL, 48 
    
 
    
    LEA DX, MSG
    MOV AH,9
    INT 21H
    
    
    MOV AH, 2
    MOV DL, BH
    INT 21H
    
    MOV AH, 2
    MOV DL, BL
    INT 21H
 
    
    JMP EXIT_P 
    
 
    
; ************************* For Subtraction ************************************    
        
   SUB:
 
    LEA DX, First_Input  ;ENTER 1ST NUMBER
    MOV AH, 9
    INT 21H 
    
    MOV AH, 1
    INT 21H
    MOV BL, AL
    
    LEA DX, Second_Input    ;ENTER 2ND NUMBER
    MOV AH, 9
    INT 21H 
    
    
    
    MOV AH, 1
    INT 21H
    MOV CL, AL
    
    SUB BL, CL
    ADD BL, 48
    
    
    
    
    LEA DX, MSG
    MOV AH, 9
    INT 21H
    
    
    MOV AH, 2
    MOV DL, BL
    INT 21H
    
    
    JMP EXIT_P 
    
    

; ************************* For Multiplication ************************************        
    
   MUL:
 
    LEA DX, First_Input
    MOV AH, 9
    INT 21H
    
    
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV NUM1, AL
    
    
    LEA DX, Second_Input
    MOV AH, 9
    INT 21H 
    
    
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV NUM2, AL
    
    
    MUL NUM1
    MOV RESULT, AL
    AAM  
    
    
    ADD AH, 30H
    ADD AL, 30H
    
    
    MOV BX, AX 
    
    
    LEA DX, MSG
    MOV AH, 9
    INT 21H 
    
    MOV AH, 2
    MOV DL, BH
    INT 21H
    
    MOV AH, 2
    MOV DL, BL
    INT 21H
    
    
    JMP EXIT_P  
    
   

; ************************* For Division ************************************       
   
   DIV:
    LEA DX, First_Input
    MOV AH, 9
    INT 21H
    
    
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV NUM1, AL
    
    
    LEA DX, Second_Input
    MOV AH, 9
    INT 21H 
    
    
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV NUM2, AL
    
    MOV CL, NUM1
    MOV CH, 00
    MOV AX, CX  
    
    DIV NUM2
    MOV RESULT,AL
    MOV AH, 00
    AAD  
    
    
    ADD AH, 30H
    ADD AL, 30H
    
    
    MOV BX,AX 
    
    
    LEA DX, MSG
    MOV AH, 9
    INT 21H 
    
    MOV AH, 2
    MOV DL, BH
    INT 21H
    
    MOV AH, 2
    MOV DL, BL
    INT 21H
    
    JMP EXIT_P
    
   
; ************************* For Exist ************************************             

EXIT_P: 
    LEA DX, Thank_You
    MOV AH, 9
    INT 21H 

    
END MAIN
