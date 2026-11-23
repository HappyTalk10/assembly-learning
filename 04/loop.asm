global _start

section .text
_start:
    mov rax, 0          ; 合計 = 0
    mov rcx, 1          ; カウンタ = 1
loop_start:
    add rax, rcx        ; 合計にカウンタを足す
    inc rcx             ; カウンタを1増やす
    cmp rcx, 10         ; カウンタと10を比較する
    jle loop_start      ; カウンタ <= 10 なら、先頭に戻る

    mov rdi, rax        ; 合計を終了コードにする
    mov rax, 60
    syscall
