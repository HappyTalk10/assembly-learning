global add_asm
global sum_array

section .text

add_asm:                        ; int add_asm(int a, int b)
    mov eax, edi                ; eax = a
    add eax, esi                ; eax = a + b
    ret

sum_array:                      ; long sum_array(const long *arr, long n)
    mov rax, 0                  ; 合計 = 0
    mov rcx, 0                  ; 添字 = 0
sum_check:
    cmp rcx, rsi                ; 添字と要素数を比較する
    jge sum_done                ; 添字 >= 要素数 なら終わり
    add rax, [rdi + rcx * 8]    ; 合計 += arr[添字]
    inc rcx                     ; 添字を1増やす
    jmp sum_check               ; 比較に戻る
sum_done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
