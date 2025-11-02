.code
MyProc1 proc
    ; RCX = scan0
    ; RDX = width
    ; R8  = height
    ; R9  = x
    ; [rsp+40h] = y

    mov r10, [rsp+40h]     ; r10 = y
    mov r11, RDX           ; r11 = width
    add  r10, R9           ; + x
    add  RCX, r10          ; scan0 + offset

    ; ARGBA = (A=0xFF, R=0xFF, G=0x00, B=0x00)
    mov byte ptr [RCX], 0 ; B
    mov byte ptr [RCX+1], 0 ; G
    mov byte ptr [RCX+2], 0 ; R
    mov byte ptr [RCX+3], 0 ; A
MyProc1 endp
end