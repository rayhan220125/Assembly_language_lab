include 'emu8086.inc'
 .model small
 .stack 100h
 
 .data 
  num db -1
 .code 
 
   main proc
    
    mov ax, @data
    mov ds,ax 
    
    mov al,num
    cmp al,0
    
    jge skip
    
    neg al
    
    
    
    skip:
    
    mov dl,al
    add dl,48 
    
    mov ah,02h
    int 21h
    
     
    
   
    
    
    
    main endp
end main
    
    
    
 
 