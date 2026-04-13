include 'emu8086.inc'
.model small
.stack 100h

.data 
 num1 db ? 
 num2 db ?

.code 

main proc
    
    mov ax, @data
    mov ds,ax 
    
    print "Enter the 1st number: "
    
    mov ah,01h
    int 21h
    mov num1, al        
    
   
    mov dl,13
    mov ah,02h
    int 21h
    mov dl,10
    int 21h
    
    print "Enter the 2nd number: "
    
    mov ah,01h
    int 21h
    mov num2, al        
    
    
    mov dl,13
    mov ah,02h
    int 21h
    mov dl,10
    int 21h
    
    mov bl, num1
    mov bh, num2
    
    cmp bl,bh 
    jg greater
    
    mov cl,bh
    jmp printb
    
greater:
    mov cl,bl 
    
printb:
    print "The largest: "
    
    mov dl,cl
    mov ah,02h
    int 21h

    mov ah,4ch
    int 21h

main endp
end main