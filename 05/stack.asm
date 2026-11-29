global _start

section .text
_start:
    mov rax, 30
    mov rbx, 12

    push rax            ; 30 をスタックに預ける
    push rbx            ; 12 をスタックに預ける
    pop rax             ; 最後に預けた12を取り出す → rax = 12
    pop rbx             ; 次に30を取り出す → rbx = 30

    mov rdi, rax        ; rax の値を終了コードにする
    mov rax, 60
    syscall
