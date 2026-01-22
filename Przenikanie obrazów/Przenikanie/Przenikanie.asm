.data
one REAL4 1.0

.code
SetPixelsAsm PROC
; rcx = res
; rdx = top
; r8  = begin
; r9  = end
; xmm0 = ratio (double)

    cvtsd2ss xmm0, xmm0     ; convert ratio to float
    shufps xmm0, xmm0, 0    ; fill xmm0 with four float ratio values

    movss xmm1, [one]       ; xmm1(bottom value) = 1
    shufps xmm1, xmm1, 0    ; xmm1 = 1
    subps xmm1, xmm0        ; xmm1 = 1 - ratio

    add rcx, r8             ;add begin offset
    add rdx, r8             

ROW_LOOP:
    cmp r8, r9               ; compare current offset with end offset
    jge DONE                 ; exit loop if all bytes processed

    movd xmm2, dword ptr [rcx] ; load result pixel into xmm2
    movd xmm3, dword ptr [rdx] ; load top pixel into xmm3

    punpcklbw xmm2, xmm7     ; expand 8-bit channels to 16-bit
    punpcklbw xmm3, xmm7

    punpcklwd xmm2, xmm7     ; expand 16-bit values to 32-bit
    punpcklwd xmm3, xmm7

    cvtdq2ps xmm2, xmm2      ; convert result pixel channels to float
    cvtdq2ps xmm3, xmm3      ; convert top pixel channels to float

    mulps xmm2, xmm1         ; result * (1 - ratio)
    mulps xmm3, xmm0         ; top * ratio
    addps xmm2, xmm3         ; add 

    cvtps2dq xmm2, xmm2      ; convert float values to 32-bit integers

    packusdw xmm2, xmm2      ; pack 32-bit integers into 16-bit
    packuswb xmm2, xmm2      ; pack 16-bit integers into 8-bit

    
    movd dword ptr [rcx], xmm2  ; store blended pixel in result

    ; advance to next pixel
    add rcx, 4               ; move to next result pixel
    add rdx, 4               ; move to next top pixel
    add r8, 4                ; increment counter
    jmp ROW_LOOP

DONE:
    ret
SetPixelsAsm ENDP
end
