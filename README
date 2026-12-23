# Assignment 2 — Register and Memory Operations Analyzer

**Student:** Mansur Konyrov  
**Group:** IT-2607  
**Language:** NASM x86-64  
**Environment:** SASM

## A. Project Overview

The purpose of this assignment is to understand how processor registers, memory addressing, processor flags and bitwise operations work in x86-64 assembly.

The program demonstrates:

- General-purpose registers and their relationships.
- Special-purpose registers.
- Register and immediate addressing.
- Different memory addressing modes.
- Processor flags (ZF, CF, SF and OF).
- Bitwise operations (AND, OR, XOR and NOT).

## B. Register Organization

### General-Purpose Registers

General-purpose registers are used to store data, perform calculations and access memory.

| Register | Common purpose |
|---|---|
| RAX | Arithmetic operations and results |
| RBX | Data storage and base addresses |
| RCX | Counters and indexes |
| RDX | Data storage and arithmetic operations |

### Register Relationships

A 64-bit register contains smaller registers that allow access to different parts of its value.

| 64-bit | 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|---|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

The program demonstrates how changing smaller registers affects the full 64-bit register.

| Instruction | RAX value |
|---|---|
| mov rax, 0x123456789ABCDEF0 | 0x123456789ABCDEF0 |
| mov al, 0x55 | 0x123456789ABCDE55 |
| mov ax, 0x1122 | 0x123456789ABC1122 |
| mov eax, 0xAABBCCDD | 0x00000000AABBCCDD |

Changing AL modifies only the lowest 8 bits. Changing AX modifies the lowest 16 bits.

Writing to EAX automatically clears the upper 32 bits of RAX. This is a rule of the x86-64 architecture.

### Screenshots

Initial RAX value:

![Initial RAX](docs/screenshots/register_initial.png)

After changing AL:

![AL modification](docs/screenshots/register_al.png)

After changing AX:

![AX modification](docs/screenshots/register_ax.png)

After changing EAX:

![EAX modification](docs/screenshots/register_eax.png)

### Special-Purpose Registers

| Register | Purpose |
|---|---|
| RIP | Stores the address of the next instruction |
| RFLAGS | Stores processor flags |
| RSP | Points to the top of the stack |
| RBP | Commonly used as a base pointer for stack access |
| CS | Code segment |
| DS | Data segment |
| SS | Stack segment |
| ES | Extra segment |

RAX, RBX, RCX and RDX are general-purpose registers. RSP and RBP are also general-purpose registers, but they have common roles in stack operations.

RIP changes during program execution because the processor moves to the next instruction. The amount of change depends on the instruction size.

Segment registers were not modified during this assignment.

![Special registers](docs/screenshots/special_registers.png)

## C. Addressing Modes

### Register and Immediate Addressing

Register addressing transfers data between registers. Immediate addressing uses a constant value directly in an instruction.

| Instruction | Destination | Source | Addressing mode |
|---|---|---|---|
| mov rax, rbx | RAX | RBX | Register |
| mov rcx, 100 | RCX | 100 | Immediate |
| mov rdx, 0x1234 | RDX | 0x1234 | Immediate |

![Register and immediate addressing](docs/screenshots/register_immediate.png)

### Memory Addressing

The program uses an array of five 64-bit integers:

```nasm
numbers dq 10, 20, 30, 40, 50
```

Each element occupies 8 bytes.

Direct memory addressing accesses data using a memory label.

Register indirect addressing uses a register that contains a memory address.

Based-indexed addressing uses a base register and an index register.

Displacement addressing adds a constant offset to the base address.

The effective address is calculated using:

Effective Address = Base + Index * Scale + Displacement

- Base: starting address of the array.
- Index: position used to access an element.
- Scale: size of each element, which is 8 bytes.
- Displacement: additional offset in bytes.

### Memory Results

| Variable | Expected value | Hexadecimal |
|---|---:|---|
| direct_result | 10 | 0x0A |
| indirect_result | 10 | 0x0A |
| based_indexed_res | 30 | 0x1E |
| disp_second_elem | 20 | 0x14 |
| disp_third_elem | 30 | 0x1E |
| disp_fifth_elem | 50 | 0x32 |

The results are stored in separate memory variables.

![Memory addressing](docs/screenshots/memory_addressing.png)

## D. Processor Flags

Processor flags provide information about the results of arithmetic operations.

| Flag | Name | Description |
|---|---|---|
| ZF | Zero Flag | Set when the result is zero |
| CF | Carry Flag | Indicates an unsigned carry or borrow |
| SF | Sign Flag | Shows the highest bit of the result |
| OF | Overflow Flag | Indicates signed arithmetic overflow |

### Flag Analysis

| Operation | Result | ZF | CF | SF | OF |
|---|---|---|---|---|---|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

### Zero Flag

The result of 25 - 25 is zero, so ZF becomes 1.

![Zero Flag](docs/screenshots/flags_zero.png)

### Carry and Sign Flags

The operation 3 - 5 requires a borrow in unsigned arithmetic, so CF becomes 1.

The highest bit of the 16-bit result is 1, so SF also becomes 1.

![Carry and Sign Flags](docs/screenshots/flags_carry_sign.png)

### Overflow Flag

The maximum positive signed 8-bit integer is 127. Adding 1 produces a value outside the signed range, so OF becomes 1.

![Overflow Flag](docs/screenshots/flags_overflow.png)

### Signed Overflow and Unsigned Carry

CF indicates a carry or borrow in unsigned arithmetic.

OF indicates that a signed result is outside the supported range.

These flags are important because they help the processor detect different arithmetic conditions.

## E. Bitwise Operations

Bitwise operations work with individual bits of a value.

The program uses two 8-bit values:

| Operand | Hexadecimal | Binary |
|---|---|---|
| bit_a | 0x3C | 00111100 |
| bit_b | 0x0F | 00001111 |

### Bitwise Results

| Operation | Operand A | Operand B | Result | Binary result |
|---|---|---|---|---|
| AND | 0x3C | 0x0F | 0x0C | 00001100 |
| OR | 0x3C | 0x0F | 0x3F | 00111111 |
| XOR | 0x3C | 0x0F | 0x33 | 00110011 |
| NOT | 0x3C | — | 0xC3 | 11000011 |

### AND Operation

AND returns 1 only when both corresponding bits are 1. Bits 2 and 3 remain set.

![AND operation](docs/screenshots/bitwise_and.png)

### OR Operation

OR returns 1 when at least one corresponding bit is 1. Bits 0 through 5 are set.

![OR operation](docs/screenshots/bitwise_or.png)

### XOR Operation

XOR returns 1 when the corresponding bits are different. Bits 0, 1, 4 and 5 are different.

![XOR operation](docs/screenshots/bitwise_xor.png)

### NOT Operation

NOT changes every 0 to 1 and every 1 to 0.

The NOT instruction does not modify processor flags because the x86 architecture defines it as a flag-independent operation.

![NOT operation](docs/screenshots/bitwise_not.png)

## F. Instructions to Compile and Run

### Requirements

- SASM
- NASM assembler
- x86-64 mode

### Instructions

1. Open SASM.
2. Open Settings and select NASM as the assembler.
3. Select x64 mode.
4. Open `src/register_analyzer.asm`.
5. Click Build and Run.
6. Start Debug mode to inspect registers and memory.
7. Use breakpoints to check the results of each operation.

The program does not print results to the console because the results are checked using the debugger.

## G. Reflection

During this assignment, I learned how different processor registers work and how smaller registers are connected to larger registers. I also learned how addressing modes can be used to access different elements in memory.

Processor flags helped me understand how the processor handles arithmetic results. I also learned that bitwise operations can be useful for working with binary data, bit masks and individual bits. One of the main challenges was understanding how to check registers, memory and flags in the SASM debugger. After practicing with breakpoints and GDB commands, I understood these concepts better.
