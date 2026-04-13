include 'emu8086.inc'

.model small
.stack 100h

.data
    n db ?
    
.code
    main proc
        
        mov ax, @data
        mov ds,ax
        
        
        print 'enter the number: '
        
        mov ah,01h
        int 21h
        
        mov n,al
        
        
         print 'your number is: '
         
         mov ah,02h
         mov dl,n
         int 21h