.code
SetPixelAsm proc
    ; Compute offset = y * stride + x * 4
    imul    r9d, edx        ; r9d = y * stride
    lea     eax, [r8d*4]    ; eax = x * 4
    add     r9d, eax        ; r9d = offset
    add     rcx, r9         ; rcx = pixel address

    ; Write red pixel (B,G,R,A)
    mov byte ptr [RCX], 0 ; B
    mov byte ptr [RCX+1], 0 ; G
    mov byte ptr [RCX+2], 255 ; R
    mov byte ptr [RCX+3], 255 ; A
    ret
SetPixelAsm endp

end

