include 'emu8086.inc'    
.model small
.stack 100h
.data
.code

 main proc 
    
   mov al,4
   mov bl,2
   
   mul bl
   print "Multiplication:"
   mov dl,al
   add dl,48
    mov ah,02h
    int 21h
    
    
    mov dl,13
    mov ah,02h
    int 21h
    mov dl,10
    int 21h
 
    
     
    mov ax,0
    mov al,4
    mov bl,2
                
    div bl
    print "Division:" 
     mov dl,al 
     add dl,48
    mov ah,02h
    int 21h
    
    
    main endp
 
 end main
