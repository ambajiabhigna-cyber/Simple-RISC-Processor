# Simple RISC Processor using Verilog

## Project Description

This project implements a simple 8-bit RISC processor using Verilog HDL.

The processor demonstrates the basic CPU operations:

- Instruction Fetch
- Instruction Decode
- Instruction Execute
- Register operations
- Memory operations

## Processor Specifications

| Feature | Description |
|---|---|
| Data Width | 8-bit |
| Registers | 4 |
| Memory | 256 × 8-bit |
| Program Counter | 8-bit |
| HDL | Verilog |
| Simulation | Icarus Verilog / GTKWave |

## Registers

The processor contains four 8-bit registers:

```text
R0
R1
R2
R3
```

## Instruction Set

| Opcode | Instruction | Description |
|---     |---          |---          |
| 01     | LOAD        | Load immediate value|
| 02     | ADD         | Add two registers   |
| 03     | SUB         | Subtract two registers |
| 04     | STORE       | Store register to memory |
| FF     | HALT        | Stop processor |

## Example Program

```text
LOAD R0, 10
LOAD R1, 20
ADD R2, R0, R1
SUB R3, R2, R0
STORE R2, 100
HALT
```

## Expected Output

```text
R0 = 10
R1 = 20
R2 = 30
R3 = 20
Memory[100] = 30
```

## Files

```text
Simple-RISC-Processor/
│
├── simple_risc_processor.v
├── simple_risc_processor_tb.v
├── simulation.txt
└── README.md
```

## Simulation

Compile the Verilog files:

```bash
iverilog -o risc_sim simple_risc_processor.v simple_risc_processor_tb.v
```

Run the simulation:

```bash
vvp risc_sim
```

Open the waveform:

```bash
gtkwave simulation.vcd
```

## Result

The processor successfully executes LOAD, ADD, SUB, STORE and HALT instructions.

## Future Enhancements

- More registers
- AND, OR and XOR instructions
- Jump instructions
- Conditional branching
- Multiplication and division
- Input/output instructions
- Seven-segment display interface
- FPGA implementation

## Author

abhigna

## License

This project is created for educational purposes.