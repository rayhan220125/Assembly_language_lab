include 'emu8086.inc'    
.model small
.stack 100h
.data
.code

 main proc 
    
    mov cx,5
    
    
    
    loopx:
    mov dl,'*'
    
    mov ah,02h
    int 21h 
    
    loop loopx
    
    
    
    
    main endp
 
 end main