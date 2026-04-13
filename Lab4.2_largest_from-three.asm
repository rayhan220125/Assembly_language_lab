include 'emu8086.inc'
.model small
.stack 100h

.data 
 num1 db ? 
 num2 db ? 
 num3 db ?

.code 

main proc
    
    mov ax, @data
    mov ds,ax 
    
    print "Enter the 1st number: "
    mov ah,01h
    int 21h
    mov num1, al        
    
    call newline
    
    print "Enter the 2nd number: "
    mov ah,01h
    int 21h
    mov num2, al        
    
    call newline
    
    print "Enter the 3rd number: "
    mov ah,01h
    int 21h
    mov num3, al        
    
    call newline

 
    
    mov al, num1
    mov bl, num2
    
    cmp al,bl
    
    jg L1
       
       mov al,bl
    
    
    L1:
    
    mov bl,num3
    cmp al,bl
    
    jg L2
    mov al,bl
    
    
    L2:
    
    print "The largest: "
    
    mov dl, al
    mov ah,02h
    int 21h
    
    
    
   
    mov ah,4ch
    int 21h

main endp

newline proc
    mov dl,13
    mov ah,02h
    int 21h
    mov dl,10
    int 21h
    ret
newline endp

end main