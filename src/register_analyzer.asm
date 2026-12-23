; Assignment 2

default rel
section .data

; Register operations and organization
value_a     dq 100
value_b     dq 250
value_c     dq 500
byte_data   db 0x3A
word_data   dw 0x1234
register_test_value dq 0x123456789ABCDEF0

; Addressing modes
numbers     dq 10, 20, 30, 40, 50
direct_result       dq 0
indirect_result     dq 0
indexed_result      dq 0
second_element      dq 0
third_element       dq 0
fifth_element       dq 0

; Processor flags
zero_flag_result   dq 0
carry_flag_result  dw 0
overflow_result    db 0

; Bitwise operations
bit_a db 0x3C
bit_b db 0x0F
and_result db 0
or_result  db 0
xor_result db 0
not_result db 0

section .text
global main
main:
    mov rbp, rsp; for correct debugging

; REGISTER OPERATIONS
; Task 1: Register assignment
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]
register_assignment_checkpoint:

; Task 2: Register relationships
    mov rax, 0x123456789ABCDEF0
register_initial_checkpoint:
    mov al, 0x55
register_al_checkpoint:
    mov ax, 0x1122
register_ax_checkpoint:
    mov eax, 0xAABBCCDD
register_eax_checkpoint:
special_register_checkpoint:

; ADDRESSING MODES
; Register addressing
    mov rbx, 200
    mov rax, rbx
; Immediate addressing
    mov rcx, 100
    mov rdx, 0x1234
immediate_checkpoint:

; Task 1: Direct memory addressing
    mov rax, [numbers]
    mov [direct_result], rax
direct_addressing_checkpoint:

; Task 2: Register indirect addressing
    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax
indirect_addressing_checkpoint:

; Task 3: Based-indexed addressing
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax
based_indexed_checkpoint:

; Task 4: Displacement and indexed addressing
    mov rax, [rbx + 8]
    mov [second_element], rax
second_element_checkpoint:
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [third_element], rax
third_element_checkpoint:
    mov rcx, 4
    mov rax, [rbx + rcx*8]
    mov [fifth_element], rax
fifth_element_checkpoint:

; PROCESSOR FLAGS
    mov rax, 25
    sub rax, 25
zero_flag_checkpoint:
    mov [zero_flag_result], rax
    mov ax, 3
    sub ax, 5
carry_sign_checkpoint:
    mov [carry_flag_result], ax
    mov al, 127
    add al, 1
overflow_flag_checkpoint:
    mov [overflow_result], al

; BITWISE OPERATIONS
    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al
and_checkpoint:
    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al
or_checkpoint:
    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al
xor_checkpoint:
    mov al, [bit_a]
    not al
    mov [not_result], al
not_checkpoint:
program_end:
    ret