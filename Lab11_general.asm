include 'emu8086.inc'
.model small
.stack 100h
.data

array db 1,2,3

.code

 main proc  
    
    mov ax, @data
    
    mov ds, ax
    
    
    mov si, offset array 
    mov al,0
    
    mov cx,3
    
    loop1:
    
    add al,[si]
    inc si
    
    loop loop1
    
    print "sun of result: "
    
    mov dl,al
    add dl,48
    
    mov ah,02h
    int 21h
      
      
    main endp
 end main  
 
 