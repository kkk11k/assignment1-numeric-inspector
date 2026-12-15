section .data
byte_value db 0x2A                     ; 1 byte
word_value dw 0x1234                   ; 2 bytes
dword_value dd 0x12345678              ; 4 bytes
qword_value dq 0x1122334455667788      ; 8 bytes
first_number dq 125                    ; 8 bytes
second_number dq 8                     ; 8 bytes
signed_number dq -37                   ; 8 bytes
MULTIPLIER equ 3                       ; constant, uses no memory

section .bss
stored_byte resb 1
stored_word resw 1
stored_dword resd 1
stored_qword resq 1
stored_first resq 1
stored_second resq 1
add_result resq 1
sub_result resq 1
mul_result resq 1
quotient resq 1
remainder resq 1
signed_result resq 1

section .text

global main
main:
mov rbp, rsp; for correct debugging
movzx rax, byte [byte_value]
movzx rbx, word [word_value]
mov ecx, [dword_value]
mov rdx, [qword_value]
mov rsi, [first_number]
mov rdi, [second_number]
  
mov [stored_byte], al
mov [stored_word], bx
mov [stored_dword], ecx
mov [stored_qword], rdx
mov [stored_first], rsi
mov [stored_second], rdi

xor r8, r8                ; clear r8
xor r9, r9                ; clear r9
mov r8b, [stored_byte]    ; load saved copy, memory to register
cmp r8b, [byte_value]     ; compare copy
sete r9b        

xor r10, r10                ; clear r10
xor r11, r11                ; clear r11
mov r10w, [stored_word]     ; load saved copy, memory to register
cmp r10w, [word_value]      ; compare copy
sete r11b 

xor r12, r12                ; clear r12
xor r13, r13                ; clear r13
mov r12d, [stored_dword]    ; load saved copy, memory to register
cmp r12d, [dword_value]     ; compare copy
sete r13b

xor r14, r14                ; clear r14
xor r15, r15                ; clear r15
mov r14, [stored_qword]     ; load saved copy, memory to register
cmp r14, [qword_value]      ; compare copy
sete r15b

mov rax, [first_number]     ; rax = 125
add rax, [second_number]    ; rax = 125 + 8 = 133
mov [add_result], rax       ; register to memory

mov rax, [first_number]     ; rax = 125
sub rax, [second_number]    ; rax = 125 - 8 = 117
mov [sub_result], rax       ; register to memory

mov rax, [first_number]     ; rax = 125
imul rax, [second_number]   ; rax = 125 * 8 = 1000
mov [mul_result], rax       ; register to memory

mov rax, [first_number]     ; rax = 125
xor rdx, rdx
mov rbx, [second_number]    ; rax = 125 / 8 
div rbx
mov [quotient], rax         ; quotient = 15
mov [remainder], rdx        ; remainder = 5

mov rax, [signed_number]    ; rax = -37
add rax, [second_number]    ; rax = -37 + 8 = -29
mov [signed_result], rax

    xor eax, eax
    ret