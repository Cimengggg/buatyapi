org 100h

; f(x) = (100 - x^2) * 21
;      = 100 - 4 = 96 * 21
;      = 2016  
;      = cmp ax 1000
.data
input db 'Masukkan input X:$' 
nilaiaman db 0dh, 0ah,'Nilai Aman$'
nilaikecil db 0dh, 0ah,'Nilai Terlalu Kecil$' 

hasil db 'Hasil = $'

.code
    mov ah, 09h 
    mov dx, offset input
    int 21h
    
    inputan:
        mov ax, 0
        int 16h
        
        mov dx, ax
        mov ah, 02h
        int 21h
        
        sub ax, 30h
        
        mov ah, 0
        
        kalikan:
            mov bx, ax
            mov dx, 0
            
            mul bx
            
            kurangan: 
                mov cx, ax
                mov ax, 100
                
                sub ax, cx 
                
                kalikan21:
                    mov bx, 21 
                    mov dx, 0
                    mul bx     
                           
                    mov bx, 10
                    mov dx, 0 
                    mov cx, 0  
                             
                    push ax
                           
                    simpan:  
                        mov dx, 0
                        div bx
                        push dx
                        
                        inc cx
                        
                        cmp ax, 0
                        
                        je spasi 
                                                
                        jmp simpan
                          
                     spasi:
                        call newline
                        call hasill
                        
                        
                     output:
                        pop dx
                        add dx, 30h
                        
                        mov ah, 02h
                        int 21h
                        
                        loop output   
                      
                    pop ax
                    cmp ax, 1000
                    
                    jge amanbro
                    
                    jle tidakbro
                    
                    
                    amanbro:
                        call amann
                        
                        mov ah, 4ch
                        int 21h
                               
                    
                        
                    tidakbro:
                        call kecill
                        
                        mov ah, 4ch
                        int 21h
                        
                    
                   
                    
                    

    amann proc
        push ax
        push dx
        
        mov ah, 09h
        mov dx, offset nilaiaman
        int 21h
        
        pop dx
        pop ax
        ret
        amann endp
    
    kecill proc
        push ax
        push dx
        
        mov ah, 09h
        mov dx, offset nilaikecil
        int 21h
        
        pop dx
        pop ax  
        ret
        kecill endp   
    
    newline proc
        push ax
        push dx
        
        mov ah, 02h
        mov dx, 0dh
        int 21h
        
        mov dx, 0ah
        int 21h 
        
        pop dx
        pop ax
        ret
        newline endp  
    
    hasill proc
        push ax
        push dx
        
        mov ah, 09h
        mov dx, offset hasil
        int 21h
        
        pop dx
        pop ax
        ret
        
        hasill endp
                    
                    
        
                
                
            
            
                
                
            
        
