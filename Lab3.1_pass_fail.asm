include 'emu8086.inc'
 .model small
 .stack 100h
 
 .data 
 
num db ?
 .code 
 
   main proc 
    
   mov ax,@data
   mov ds,ax
   
   print "Enter the number(less than 5 for fail): "
   mov ah,01h
   int 21h 
   
   mov bl,al
   sub bl,48
   
   cmp bl,5
   
   
   jge pass 
      
      mov dl,10
      mov ah,02h
      int 21h
       
   
      print "Fail"
            jmp exit
      
    
   
   
   pass: 
        print "Pass"
        
        
      exit:
        mov ah,4ch
        int 21h
       
   
   
   
   
    
    
    main endp
end main
    
    
    
 
 