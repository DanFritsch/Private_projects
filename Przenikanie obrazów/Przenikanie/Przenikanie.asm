
.code
SetPixelsAsm proc
; rcx = scan0, rdx = begin, r8 = end
add rcx, rdx        ; start pointer = scan0 + begin

mov r9, rdx         ; counter pointer

ROW_LOOP:
cmp r9, r8          ; end of loop?
jge DONE

cmp byte ptr [rcx + 2], 155
jg MORE
add byte ptr [rcx + 2], 100   ; pixel more red
jmp BIT_CHANGED
MORE:
mov byte ptr [rcx + 2], 255
BIT_CHANGED:

add rcx, 4          ; next pixel
add r9, 4           ; counter +=4
jmp ROW_LOOP

DONE:
ret
SetPixelsAsm endp


END