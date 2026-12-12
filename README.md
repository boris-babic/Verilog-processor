# Single-cycle RISC-V processor in Verilog

A 32-bit processor I wrote in Verilog. It runs a subset of RV32I, plus two packed-byte instructions of its own.

**Instructions**

- Arithmetic and logic: `add`, `addi`, `sub`, `and`, `srl`
- Memory: `lw`, `sw`
- Control flow: `beq`, `blt`, `jal`, `jalr`
- Custom: `add_v`, `avg_v` (four 8-bit lanes in one 32-bit register)

**Test program**

`Babic_Boris_prog1.asm` is a 3-value median filter over an array, written in assembly with a subroutine call for the median. The `.hex` file is its machine code.

**Files**

- `Babic_Boris_CPU.v`: ALU, register file, control unit, immediate decoder, datapath
- `Babic_Boris_prog1.asm`: assembly source
- `Babic_Boris_prog1.hex`: assembled program

Boris Babic, cybersecurity student
