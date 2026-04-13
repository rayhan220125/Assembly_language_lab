include 'emu8086.inc'
.model small
.stack 100h
.data
   val db ?
   
 .code 
 main proc 
    mov ax, @data
    mov ds, ax
    
    print "Enter a number (0-9): "
    mov ah, 01h
    int 21h
    sub al, 48          
    mov val, al        
    printn "" 
    
   ; SHL
   
   mov al, val
   
   shl al,1
   add al,48
   
   print "SHL Result: "
    mov dl, al
    mov ah, 02h
    int 21h
    printn ""  
    
      
      
    ;SHR
    
    mov al, val
    shr al, 1
    add al, 48
    print "SHR Result: "
    mov dl, al
    mov ah, 02h
    int 21h
    printn ""   
    
    ;ROL 
    mov al, val
    rol al, 1
    add al, 48
    print "ROL Result: "
    mov dl, al
    mov ah, 02h
    int 21h
    printn ""

    ; ROR 
    mov al, val
    ror al, 1
    add al, 48
    print "ROR Result: "
    mov dl, al
    mov ah, 02h
    int 21h

   
    mov ah, 4ch
    int 21h
main endp
    
    