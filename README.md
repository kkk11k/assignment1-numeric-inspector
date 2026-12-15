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
Negative numbers are stored in two's complement. To get -37: take 37 = `00100101`, invert the bits to get `11011010`, and add 1. It turns out `11011011` in 8 bits. The result is `11011011` in 8 bits.

### Little-endian
In little-endian order the lowest byte is stored at the lowest address. The bytes in memory are: `88 77 66 55 44 33 22 11`.
