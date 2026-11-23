global _start

section .data
a   dq 30
b   dq 12

section .text
_start:
    mov rax, [a]        ; rax = a
    mov rbx, [b]        ; rbx = b

    cmp rax, rbx        ; rax と rbx を比較する
    jge a_is_big        ; rax >= rbx なら a_is_big へ飛ぶ

    mov rdi, rbx        ; rax < rbx のとき：大きい方は b
    jmp finish          ; a_is_big の処理を飛ばす
a_is_big:
    mov rdi, rax        ; rax >= rbx のとき：大きい方は a
finish:
    mov rax, 60
    syscall
