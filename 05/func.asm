global _start

section .text
_start:
    mov rdi, 5
    call twice          ; twice(5) を呼ぶ → rax = 10

    mov rdi, rax        ; 結果を1つ目の引数にする
    mov rsi, 7          ; 2つ目の引数
    call add_nums       ; add_nums(10, 7) を呼ぶ → rax = 17

    mov rdi, rax        ; 結果を終了コードにする
    mov rax, 60
    syscall

twice:                  ; 引数 rdi を2倍して、rax で返す
    mov rax, rdi
    add rax, rdi
    ret

add_nums:               ; 引数 rdi と rsi を足して、rax で返す
    mov rax, rdi
    add rax, rsi
    ret
