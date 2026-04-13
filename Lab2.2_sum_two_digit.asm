include 'emu8086.inc'
 .model small
 .stack 100h
 
 .data
 .code 
 
   main proc 
    
    mov al,7
    mov bl,2
    
    add bl,al
    
    mov dl,bl
    add dl,48
     print 'the sum is:'
   mov ah,02h
    int 21h
    
    
    main endp
end main
    
    
    
 
 