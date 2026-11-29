global _start

section .text
_start:
    mov rbx, 100        ; 呼び出し元が、rbx に大事な値を入れている
    mov rdi, 6
    call square         ; square(6) を呼ぶ → rax = 36

    add rax, rbx        ; 36 + 100（rbx が100のままなら、136）
    mov rdi, rax        ; 結果を終了コードにする
    mov rax, 60
    syscall

square:                 ; 引数 rdi を2乗して、rax で返す
    push rbx            ; rbx を退避する
    mov rbx, rdi        ; rbx を作業用に使う
    imul rbx, rbx       ; rbx = rdi * rdi
    mov rax, rbx        ; 結果を rax に入れる
    pop rbx             ; rbx を元に戻す
    ret
