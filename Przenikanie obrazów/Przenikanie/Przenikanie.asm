option casemap:none

.data
one   REAL8 1.0
half  REAL8 0.5

.code
PUBLIC SetPixelsAsm

SetPixelsAsm PROC
    ; rcx = res
    ; rdx = top
    ; r8  = beginRow
    ; r9  = endRow
    ; [rsp+40] = stride
    ; xmm0 = ratio

    mov r10, qword ptr [rsp+40]   ; stride

    movsd xmm1, qword ptr [one]
    subsd xmm1, xmm0              ; inv = 1.0 - ratio

ROW_LOOP:
    cmp r8, r9
    jge DONE

    ; res row pointer
    mov r11, r8
    imul r11, r10
    add r11, rcx

    ; top row pointer
    mov r12, r8
    imul r12, r10
    add r12, rdx

    xor r13d, r13d                ; pixel offset

PIXEL_LOOP:
    cmp r13, r10
    jge NEXT_ROW

    ; compute pixel base addresses
    lea r14, [r11 + r13]          ; res pixel
    lea r15, [r12 + r13]          ; top pixel

    xor ecx, ecx                  ; channel = 0

CHANNEL_LOOP:
    movzx eax, byte ptr [r14 + rcx]
    cvtsi2sd xmm2, eax
    mulsd xmm2, xmm1

    movzx eax, byte ptr [r15 + rcx]
    cvtsi2sd xmm3, eax
    mulsd xmm3, xmm0

    addsd xmm2, xmm3
    addsd xmm2, qword ptr [half]

    cvttsd2si eax, xmm2
    cmp eax, 255
    jle STORE
    mov eax, 255

STORE:
    mov byte ptr [r14 + rcx], al

    inc ecx
    cmp ecx, 4
    jl CHANNEL_LOOP

    add r13, 4
    jmp PIXEL_LOOP

NEXT_ROW:
    inc r8
    jmp ROW_LOOP

DONE:
    ret
SetPixelsAsm ENDP

END
