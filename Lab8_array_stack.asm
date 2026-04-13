include 'emu8086.inc'
.model small
.stack 100h
.data

array db 1,3,5,7

.code

 main proc  
    
    mov ax, @data
    
    mov ds, ax
    
    
    mov si, offset array
    
    mov cx,4
    
    loop1:
    
    mov bl, [si]
    mov bh, 0
    
    push bx
    
    inc si
    loop loop1
    
    mov cx,4
    
    loop2:
    
      pop ax
      mov dl, al     
     add dl, 48 
      
     mov ah,02h
     int 21h
      
      loop loop2
      
      
    main endp
 end main  
 
 