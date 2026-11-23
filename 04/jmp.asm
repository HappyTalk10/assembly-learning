global _start

section .text
_start:
    mov rdi, 10
    jmp skip         ; skip: の位置へ飛ぶ
    mov rdi, 99      ; この行は実行されない
skip:
    mov rax, 60
    syscall
