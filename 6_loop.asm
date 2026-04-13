include 'emu8086.inc'

.model small
.stack 100h

.data

.code
    main proc
        
      mov cx,10 
     
      mov bl,1
        
       start:
              
              
        mov ah, 02h
        mov dl,bl 
        add dl,48
        int 21h
        
        inc bl
        
        mov ah,02h
        mov dl,10
        int 21h
         mov ah,02h
        mov dl,13
        int 21h
        
        
        loop start
        
        main endp
    
    end main