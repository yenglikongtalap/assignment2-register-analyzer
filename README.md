# Assignment 2: Registers, Addressing Modes, Processor Flags, and Bitwise Operations

## A. Project Overview
This project introduces assembly programming with NASM x86-64, focusing on how the processor handles registers, memory addresses, flags, and bitwise operations. It is split into a few short experiments, each illustrating a single concept so the results are easy to inspect in the SASM debugger.

## B. Register Organization
The opening section demonstrates general-purpose registers and their sub-registers. It loads values into RAX, RBX, RCX, AL, and DX, showing how different register widths work together. For instance, RAX is 64 bits wide, with EAX (32 bits), AX (16 bits), and AL (the lowest 8 bits) occupying its lower parts.
I used this test value to trace the relationships: `0x123456789ABCDEF0`
Updating AL, AX, and EAX one after another showed how the full RAX value changes:
**Initial value:** `0x123456789ABCDEF0`
**After changing AL:** `0x123456789ABCDE55`
**After changing AX:** `0x123456789ABC1122`
**After changing EAX:** `0x00000000AABBCCDD`
One key takeaway is that writing to AL or AX leaves the upper bits untouched, whereas writing to EAX in 64-bit mode clears the upper 32 bits of RAX.

### Special-purpose registers
I also checked several special-purpose registers in the debugger:
**RIP** holds the address of the instruction being executed or the next instruction, depending on the debugger state.
**RSP** points to the top of the stack.
**RBP** is commonly used as a base pointer for a stack frame.
**EFLAGS** stores the processor status flags.
**CS, DS, SS, ES, FS, and GS** are segment registers.
Because the code initializes RBP with `mov rbp, rsp`, both registers should have the same value at the corresponding checkpoint. I inspected these registers in the debugger rather than changing their values manually.

### Register screenshots
![Register assignment](docs/screenshots/register_assignment.png)

![Initial register value](docs/screenshots/register_initial.png)

![After changing AL](docs/screenshots/register_after_al.png)

![After changing AX](docs/screenshots/register_after_ax.png)

![After changing EAX](docs/screenshots/register_after_eax.png)

![Special-purpose registers](docs/screenshots/special_registers.png)


## C. Addressing Modes
This section covers different ways to access data in assembly. After starting with register and immediate operands, the program works with an array called `numbers`: ```asm 
numbers dq 10, 20, 30, 40, 50```
Each element takes 8 bytes because it is declared with `dq`. The addressing modes covered are:
### 1. Register addressing
Copies a value from one register to another.
```asm
mov rax, rbx
```
### 2. Immediate addressing
Loads a constant directly into a register.
```asm
mov rcx, 100
mov rdx, 0x1234
```
### 3. Direct memory addressing
Reads the first array element directly using its label.
```asm
mov rax, [numbers]
```
### 4. Register indirect addressing
Loads the array's address into RBX, then uses it to access the first element.
```asm
lea rbx, [numbers]
mov rax, [rbx]
```
### 5. Based-indexed addressing
Uses RBX as the base address, RCX as the index, and 8 as the scale factor, matching the size of each array element.
```asm
mov rcx, 2
mov rax, [rbx + rcx*8]
```
This reads the third element, which is 30.

### 6. Displacement and indexed addressing
Uses fixed offsets and indexes to reach specific elements in the array.
**Second element:** `[rbx + 8]` → `20`
**Third element:** `[rbx + 2*8]` → `30`
**Fifth element:** `[rbx + 4*8]` → `50`
Each result was saved to its own variable so it could be checked during debugging. The program uses `direct_result`, `indirect_result`, `indexed_result`, `second_element`, `third_element`, and `fifth_element` to store the results.

### Addressing screenshots

![Register and immediate addressing](docs/screenshots/register_immediate_addressing.png)

![Direct addressing](docs/screenshots/direct_addressing.png)

![Register indirect addressing](docs/screenshots/indirect_addressing.png)

![Based-indexed addressing](docs/screenshots/based_indexed.png)

![Second array element](docs/screenshots/second_element.png)

![Third array element](docs/screenshots/third_element.png)

![Fifth array element](docs/screenshots/fifth_element.png)


## D. Processor Flags
Processor flags summarize the outcome of arithmetic instructions. In this assignment, I focused on ZF, CF, SF, and OF. I used three arithmetic cases to see how the flags change:
**`25 - 25`** produces `0`. ZF is set to 1 because the result is zero. CF, SF, and OF are 0.
**`3 - 5` (16-bit)** produces `0xFFFE`. CF and SF are set to 1, while ZF and OF are 0.
**`127 + 1` (8-bit)** produces `0x80`. SF and OF are set to 1, while ZF and CF are 0.

Quick reference for the flags:
**ZF (Zero Flag)** is set when the result is zero.
**CF (Carry Flag)** indicates an unsigned carry or borrow.
**SF (Sign Flag)** reflects the sign bit of the result.
**OF (Overflow Flag)** indicates signed arithmetic overflow.

Adding 127 and 1 in an 8-bit register produces `0x80`. This sets OF because the result is outside the range of an 8-bit signed integer. I checked the flags immediately after each arithmetic operation in the debugger.

### Processor flags screenshots

![Zero flag](docs/screenshots/zero_flag.png)

![Carry and sign flags](docs/screenshots/carry_sign_flags.png)

![Overflow flags](docs/screenshots/overflow_flags.png)

## E. Bitwise Operations
The last part covers four bitwise operations: AND, OR, XOR, and NOT. It starts with two 8-bit values:
```asm
bit_a db 0x3C
bit_b db 0x0F
```
Their binary representations are:
`bit_a = 00111100`
`bit_b = 00001111`
The operations produced these results:
**AND:** `00111100 AND 00001111 = 00001100` (`0x0C`)
**OR:** `00111100 OR 00001111 = 00111111` (`0x3F`)
**XOR:** `00111100 XOR 00001111 = 00110011` (`0x33`)
**NOT:** `NOT 00111100 = 11000011` (`0xC3`)
AND keeps bits that are set in both operands. OR sets a bit if at least one operand has it. XOR sets bits that are different, while NOT flips every bit. Each output was saved to its own variable and inspected in the debugger. The NOT instruction does not modify the processor flags.

### Bitwise operation screenshots

![AND operation](docs/screenshots/and_operation.png)

![OR operation](docs/screenshots/or_operation.png)

![XOR operation](docs/screenshots/xor_operation.png)

![NOT operation](docs/screenshots/not_operation.png)

## F. How to Compile and Run
The program is written in NASM x86-64 assembly and was tested using SASM.
To run it:
1. Open `src/register_analyzer.asm` in SASM.
2. Select the NASM x86-64 configuration.
3. Build the program.
4. Start debugging to inspect the registers and results.
5. Use the checkpoints in the source code to pause at specific operations.
The screenshots in this repository were taken during debugging in SASM.

## G. Reflection
Working through this assignment made the mechanics of registers and memory addressing much clearer. At first, tracking how sub-registers interact with the full 64-bit register felt awkward, but stepping through the values in the debugger helped me understand it better. Array indexing with bases, scales, and displacements also became easier once I could compare the offsets. The flag experiments showed me how a single arithmetic instruction can affect multiple flags at once. Overall, this assignment gave me a better understanding of low-level programming and made me more comfortable reading and debugging assembly code.
