# 32-bit RISC-V Single-Cycle Processor

A 32-bit RISC-V single-cycle processor designed and implemented using Verilog HDL in Xilinx Vivado 2026.1.

This project was developed to understand how a processor works internally, including instruction fetching, decoding, execution, memory operations, and register write-back.

## Architecture

The processor follows a single-cycle architecture. Each instruction is processed within one clock cycle.

### Reference Architecture

This textbook datapath image is included as a general single-cycle architecture reference.

![Textbook single-cycle datapath reference](architecture.png)

### Implemented Architecture

The following is the Vivado RTL schematic snapshot of the processor implementation.

![Implemented processor RTL schematic](implemented_archi.png)

The following block diagram summarizes the RISC-V datapath and control flow represented by the RTL.

![RISC-V processor datapath architecture](waveform/architecture.svg)

## Modules

The processor is divided into the following Verilog modules:

| Module | Function |
|---|---|
| `program_counter.v` | Holds the address of the current instruction |
| `instruction_memory.v` | Stores and provides instructions |
| `instruction_decoder.v` | Extracts fields from the instruction |
| `control_unit.v` | Generates control signals |
| `reg_file.v` | Contains 32 32-bit registers; `x0` always reads as zero |
| `immediate_generator.v` | Generates immediate values |
| `Alu_control.v` | Determines the ALU operation |
| `alu.v` | Performs arithmetic and logical operations |
| `data_memory.v` | Handles load and store operations |
| `branch_control.v` | Handles branches, jumps, and next PC selection |
| `riscv_processor.v` | Connects all modules to form the processor |

## Supported Instructions

The control and ALU logic implement the following instruction subset:

- **Register-register ALU:** `ADD`, `SUB`, `SLL`, `SLT`, `SLTU`, `XOR`, `SRL`, `SRA`, `OR`, `AND`
- **Immediate ALU:** `ADDI`, `SLLI`, `SLTI`, `SLTIU`, `XORI`, `SRLI`, `SRAI`, `ORI`, `ANDI`
- **Memory:** word load (`LW`) and word store (`SW`)
- **Branches:** `BEQ`, `BNE`, `BLT`, `BGE`, `BLTU`, `BGEU`
- **Jumps:** `JAL`, `JALR`

This is a subset, not a complete RV32I implementation. Although the immediate generator can create U-type immediates, `LUI` and `AUIPC` are not currently enabled for register write-back by the main control unit.

## Tools Used

- Verilog HDL
- Xilinx Vivado 2026.1
- Vivado XSim Simulator
- Target FPGA: Zynq-7000 (`xc7z020cl400-1I`)

## Simulation and Testing

Verilog testbenches are provided in `tb/` for the individual modules and the top-level processor. The top-level testbench executes the built-in arithmetic program and checks the expected values in registers `x1` through `x5`. The focused testbenches exercise individual module behavior.

Run these testbenches with Vivado XSim or another Verilog simulator. Simulation results depend on the simulator and configuration used; no pass status is asserted here.

## Future Work

- Implement a five-stage pipelined RISC-V processor.
- Add hazard detection and data forwarding.
- Optimize memory for FPGA Block RAM.
- Analyze FPGA resource utilization and maximum operating frequency.

## Author

**Prashant Bhusal**

Electronics and Communication Engineering  
Institute of Engineering, Thapathali Campus  
Tribhuvan University