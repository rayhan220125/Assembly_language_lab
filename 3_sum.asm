include 'emu8086.inc'

.model small
.stack 100h

.data
   
    
.code
    main proc
              
              
        print 'Enter the 1st number: '      
        mov ah,01h
        int 21h 
        
        mov bl,al 
        
        print 'Enter the 2nd number: '      
        mov ah,01h
        int 21h 
        
        mov bh,al
        
        add bl, bh
        
        sub bl,48
        
       
         print 'Sum of the numbers:'
        
        mov ah, 02h
        mov dl,bl
        int 21h
        
        
        
        
      
      
      
      
      main endp
    
    
    
    end main