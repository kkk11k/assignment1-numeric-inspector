# Assignment 1: Numeric Data Inspector

## A. Project Overview 
The main goal of this project is to understand the basic architecture of an x86-64 processor, including registers and memory. The assignment shows how data of different sizes is stored in memory and how the processor works with it. It declares variables and a constant using NASM directives, loads values into registers, stores them back in memory and performs addition, subtraction, multiplication and division in a low-level language.

## B. Environment and Program Structure

### Development environment
The program was written in SASM on Windows. SASM uses the NASM assembler with Intel syntax. The settings were configured to x86-64, because the program uses 64-bit registers such as `rax` and `rdx`.

### Program structure
- `section .data` contains variables
- `section .bss` reserves memory without initial values, used for stored copies and results
- `section .text` contains the code
- `global main` makes `main` visible as the program entry point and 'main' is the label where execution starts
  
### Registers and memory
Registers are small, fast storage inside the CPU. Memory is much larger and slower. The program loads values from memory to registers, calculates and stored results back to memory.

## C. Data Representation 

| Variable | Directive | Size (bytes) | Value |
|---|---|---|---|
| byte_value | db | 1 | 0x2A |
| word_value | dw | 2 | 0x1234 |
| dword_value | dd | 4 | 0x12345678 |
| qword_value | dq | 8 | 0x1122334455667788 |
| first_number | dq | 8 | 125 |
| second_number | dq | 8 | 8 |
| signed_number | dq | 8 | -37 |

Constant: MULTIPLIER equ 3, uses no memory

### Signed integers
Negative numbers are stored in two's complement. To get -37: take 37 = `00100101`, invert the bits to get `11011010`, and add 1. The result is `11011011` in 8 bits.

### Little-endian
In little-endian order the lowest byte is stored at the lowest address. The bytes in memory are: `88 77 66 55 44 33 22 11`.

## D. Implementation and Results

### Data transfer instructions
- mov copies a value between a register and memory.
- movzx loads a small value (byte or word) into a 64-bit register and fills the upper bits with zeros.
- Values were stored back to .bss with mov [stored_byte], al and similar lines.

### Arithmetic instructions
- add and sub add and subtract second_number from first_number.
- imul multiplies two signed numbers.
- div divides rdx:rax by a register. rdx is cleared first with xor rdx, rdx. The quotient is in rax, the remainder is in rdx.
- The signed operation adds second_number to signed_number.

### Expected and actual results

| Operation | Expected | Actual |
|---|---|---|
| ADD | 133 | 133 |
| SUB | 117 | 117 |
| IMUL | 1000 | 1000 |
| DIV quotient | 15 | 15 |
| DIV remainder | 5 | 5 |
| Signed add | -29 | -29 |

### Screenshots

Registers after loading values (Task 1):

<img width="2880" height="1920" alt="Снимок экрана 2026-12-15 200256" src="https://github.com/user-attachments/assets/a1d98787-7881-45b1-8507-4eaefb441b9e" />


Stored values in memory:

<img width="2880" height="1920" alt="Снимок экрана 2026-12-15 182956" src="https://github.com/user-attachments/assets/bd086cb5-04e7-4f36-94bf-fa2ba4744e83" />

Comparison check, r9, r11, r13, r15 equal 0x1:

<img width="2880" height="1920" alt="Снимок экрана 2026-12-15 182758" src="https://github.com/user-attachments/assets/b63ec481-95f5-4c08-81d4-9a09da256cad" />


Arithmetic results (`x/6gd &add_result`):

<img width="2880" height="1920" alt="Снимок экрана 2026-12-15 190346" src="https://github.com/user-attachments/assets/d99a81da-bcdd-4eec-9bc6-c4d201063498" />

## E. Instructions to Assemble and Run

Source file: `numeric_inspector.asm`

1. Open SASM. In settings choose NASM assembler and x86-64 mode.
2. Open the file numeric_inspector.asm. 
3. Press the hammer icon (Build). The log should say that the program was built successfully.
4. Press the green arrow (Run). The program prints nothing, because it only works with registers and memory.
5. To check the results, put a breakpoint on the line`xor eax, eax`, press Debug and then Continue.
6. In the GDB command field write `info registers r9 r11 r13 r15` and `x/6 gd&add_result.` Then check the values.
   
## F. Reflection

In this assignment I learned the basics of assembly programming. I learned how to declare variables and constants, how to load values from memory to registers and how to store them back. I also learned how to use `add`, `sub`, `imul` and `div`. Registers are small and fast storage inside the CPU, and memory is bigger and slower. Instructions move data between them and make calculations.

There were some problems during the work. At first SASM was in 32-bit mode, so 64-bit registers gave errors. I also made mistakes in the `div` instruction and used register names that do not exist, for example `r16`. The debugger helped me to find and fix these mistakes. Assembly is different from high-level languages, because there are no ready variables or functions. I must control every register, the size of data and every step by myself.

## Data Representation Analysis

1. Binary, decimal and hexadecimal. Decimal uses 10 digits (0-9). Binary uses only 0 and 1. Hexadecimal uses 16 symbols (0-9 and A-F). 

2. 42 in binary and hexadecimal. 42 in binary is 101010. In hexadecimal it is 0x2A.

3. Bits in data sizes. Byte = 8 bits, word = 16 bits, doubleword = 32 bits, quadword = 64 bits.

4. Signed and unsigned. Unsigned integers have only positive values and zero. Signed integers can be positive and negative. In signed numbers the highest bit shows the sign.

5. Two’s complement. To get a negative number, take the positive number, invert all bits and add 1. For example, 37 = 00100101, inverted is 11011010, plus 1 is 11011011, and this is -37 in 8 bits.

6. Little-endian. In little-endian the lowest byte is stored at the lowest address. For qword_value = 0x1122334455667788 the bytes in memory are 88 77 66 55 44 33 22 11. x86-64 makes some operations with different sizes easier.

7. Register and memory location. A register is a small and very fast storage inside the CPU. A memory location is a place in RAM with an address. Memory is much bigger, but slower.

8. movzx into a 64-bit register. movzx takes a small value (byte or word) and puts it into the lower part of the register. All upper bits are filled with zeros. For example, movzx rax, byte [byte_value] gives rax = 0x2A.

9. mov and movzx. mov copies a value when the sizes are the same. movzx copies a smaller value into a bigger register and extends it with zeros, so the sizes can be different.

10. Instruction pointer and general-purpose registers. The instruction pointer (`rip`) keeps the address of the next instruction to execute, so the CPU knows what to do next. General-purpose registers (`rax`, rbx, rcx, rdx and others) store data and results of calculations while the program works.
