.data
one REAL8 1.0

.code
SetPixelsAsm PROC
; rcx = res pointer
; rdx = top pointer
; r8  = begin (byte offset)
; r9  = end   (byte offset)
; xmm0 = ratio

    movsd xmm1, qword ptr [one]   ; xmm1 = 1.0
    subsd xmm1, xmm0              ; xmm1 = 1.0 - ratio

    add rcx, r8        ; res = res + begin
    add rdx, r8        ; top = top + begin

ROW_LOOP:
    cmp r8, r9
    jge DONE

    xor r10d, r10d      ; channel index = 0

CHANNEL_LOOP:
    movzx eax, byte ptr [rcx + r10]   ; res[channel]
    cvtsi2sd xmm2, eax
    mulsd xmm2, xmm1

    movzx eax, byte ptr [rdx + r10]   ; top[channel]
    cvtsi2sd xmm3, eax
    mulsd xmm3, xmm0

    addsd xmm2, xmm3
    cvttsd2si eax, xmm2
    mov byte ptr [rcx + r10], al

    inc r10d
    cmp r10d, 4
    jl CHANNEL_LOOP

    add rcx, 4          ; next pixel
    add rdx, 4
    add r8, 4
    jmp ROW_LOOP

DONE:
    ret
SetPixelsAsm ENDP
end
