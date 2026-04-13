include 'emu8086.inc'
.model samll
.stack 100h
.data


.code

 main proc
           
       print 'I am rayhan'    
           
     call udf
     
     print 'i am back'
     
     mov ah,04ch
     int 21h      
    
    main endp
              
              
              
              udf proc
                
              print 'i am user define function'                                    
              ret
                
                udf endp
 
 end main