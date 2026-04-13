include 'emu8086.inc'
.model small

.stack 100h

.data

  first db ?
  
  second db ?
 
 .code 
 main proc
    
    mov ax, @data
    mov ds,ax
    
    print "1st input: "  
    
    mov ah, 01h
    int 21h
    
    mov first,al
    sub first, 48
    printn "" 
    
    print "2nd input: "  
    
    mov ah, 01h
    int 21h
    
    mov second ,al 
    
    sub second,48  
     printn "" 
    
    ;AND
    
    mov al, first
    AND al,second
    ADD al,48
    
    mov dl, al
    mov ah, 02h
    int 21h 
      printn "" 
    
    ;0R 
    mov al, first
    OR al,second
    ADD al,48
    
    mov dl, al
    mov ah, 02h
    int 21h 
      printn "" 
    
    ;XOR  
    
    mov al, first
    XOR al,second
    ADD al,48
    
    mov dl, al
    mov ah, 02h
    int 21h 
    
    
    
     
    
    
    
    
    
    
    
