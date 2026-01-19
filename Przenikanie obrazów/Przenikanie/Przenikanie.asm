.data
one REAL8 1.0

.code
SetPixelsAsm PROC
; rcx = res pointer
; rdx = top pointer
; r8  = begin
; r9  = end
; xmm0 = ratio

    movsd xmm1, qword ptr [one]   ; xmm1 = 1.0
    subsd xmm1, xmm0              ; xmm1 = 1.0 - ratio

    add rcx, r8        ; res = res + begin
    add rdx,  r8        ; top = top + begin

ROW_LOOP:
    cmp r8, r9
    jge DONE

    ; --- Blue ---
    movzx eax, byte ptr [rcx + 0]
    movzx r11d, byte ptr [rdx + 0]
    cvtsi2sd xmm2, eax      ; xmm2 = (double)res
    mulsd   xmm2, xmm1      ; res * (1 - ratio)

    cvtsi2sd xmm3, r11d     ; xmm3 = (double)top
    mulsd   xmm3, xmm0      ; top * ratio

    addsd   xmm2, xmm3      ; blended

    cvttsd2si eax, xmm2     ; back to int
    mov byte ptr [rcx + 0], al

    ; --- Green ---
    movzx eax, byte ptr [rcx + 1]
    movzx r11d, byte ptr [rdx + 1]
    cvtsi2sd xmm2, eax      ; xmm2 = (double)res
    mulsd   xmm2, xmm1      ; res * (1 - ratio)

    cvtsi2sd xmm3, r11d     ; xmm3 = (double)top
    mulsd   xmm3, xmm0      ; top * ratio

    addsd   xmm2, xmm3      ; blended

    cvttsd2si eax, xmm2     ; back to int
    mov byte ptr [rcx + 1], al

    ; --- Red ---
    movzx eax, byte ptr [rcx + 2]
    movzx r11d, byte ptr [rdx + 2]
    cvtsi2sd xmm2, eax      ; xmm2 = (double)res
    mulsd   xmm2, xmm1      ; res * (1 - ratio)

    cvtsi2sd xmm3, r11d     ; xmm3 = (double)top
    mulsd   xmm3, xmm0      ; top * ratio

    addsd   xmm2, xmm3      ; blended

    cvttsd2si eax, xmm2     ; back to int
    mov byte ptr [rcx + 2], al

    ; --- Alpha ---
    movzx eax, byte ptr [rcx + 3]
    movzx r11d, byte ptr [rdx + 3]
    cvtsi2sd xmm2, eax      ; xmm2 = (double)res
    mulsd   xmm2, xmm1      ; res * (1 - ratio)

    cvtsi2sd xmm3, r11d     ; xmm3 = (double)top
    mulsd   xmm3, xmm0      ; top * ratio

    addsd   xmm2, xmm3      ; blended

    cvttsd2si eax, xmm2     ; back to int
    mov byte ptr [rcx + 3], al

    add rcx, 4
    add rdx, 4
    add r8,  4
    jmp ROW_LOOP

DONE:
    ret
SetPixelsAsm ENDP
end
