global _start

section .data
arr    dq 10, 20, 30, 40, 50
count  equ 5

section .text
_start:
    mov rbx, arr                ; rbx = 配列の先頭アドレス
    mov rcx, 0                  ; rcx = 添字（0から）
    mov rdi, 0                  ; rdi = 合計
sum_loop:
    add rdi, [rbx + rcx * 8]    ; 合計 += arr[rcx]
    inc rcx                     ; 添字を1増やす
    cmp rcx, count              ; 添字と要素数を比較する
    jl sum_loop                 ; 添字 < 要素数 なら、先頭に戻る

    mov rax, 60
    syscall
