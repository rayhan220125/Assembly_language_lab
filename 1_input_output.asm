 include 'emu8086.inc'
 
 .model small
 .stack 100h
 
 .data
 
 
 .code
 
  main proc 
    print 'enter the number: ' 
    
    mov ah,01h
    int 21h 
    
    mov bl,al
    
    
    
    
    mov dl,10
     mov ah,02h
     int 21h 
      
      mov dl,13
     mov ah,02h
     int 21h 
      
     mov dl,bl
     
    mov ah, 02h
    int 21h  
    
    mov ah, 4ch
    
    main endp
  
  end main