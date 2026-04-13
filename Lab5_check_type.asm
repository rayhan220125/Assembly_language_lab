
                            include 'emu8086.inc'
.model small
.stack 100h

.data 
 cha db ?

.code 

main proc
    
    mov ax, @data
    mov ds,ax 
    
    print "Enter any: "
    mov ah,01h
    int 21h
    mov bl,al
    
    
    cmp bl, 'A'
    
    jl check_small
    
    cmp bl,'Z'
     
     jle capital 
     
    check_small:
    
     cmp bl,'a'
     jl check_number
     
    cmp bl,'z'
    jle small
    
    check_number:
    
     cmp bl,'0'
     jl special
     
     cmp bl, '9'
     jle number
     
     
      capital:
      print "Capital"
      mov ah,4ch
      int 21h
      
      small: 
      print "Small"
       mov ah,4ch
      int 21h
      
      number:
      print "Number" 
       mov ah,4ch
      int 21h
      
      special:
      print "Special" 
       mov ah,4ch
      int 21h
      
      
     
     
     
     
           
    
   
main endp

end main