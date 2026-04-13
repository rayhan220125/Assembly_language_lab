include 'emu8086.inc'
.model samll
.stack 100h
.data  

array db 2,2,4,1,5


.code

 main proc  
    mov ax,@data
    mov ds,ax
    
    mov cx,5 
    mov si, offset array 
    mov bl,[si]
    
    
    loopx:
        
        cmp [si],bl
        jle update
                   resume:
                   inc si
                   
                   
        loop loopx  
        
        
        print "smallest value: "
        
        add bl,48
        
        mov dl,bl
        mov ah,02h
        int 21h
        
        
        update:
        mov bl,[si]
        jmp resume
    
    
    
    main endp
 end main