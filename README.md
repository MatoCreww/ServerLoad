# ServerLoad

![C](https://img.shields.io/badge/Language-C-A8B9CC?style=flat-square&logo=c&logoColor=white)
![MIPS32](https://img.shields.io/badge/Assembly-MIPS32-2563EB?style=flat-square)
![Architecture](https://img.shields.io/badge/Architecture-Single--Cycle_CPU-7C3AED?style=flat-square)
![Status](https://img.shields.io/badge/Status-Completed-22C55E?style=flat-square)

## Overview

ServerLoad is a computer architecture project focused on server
workload monitoring, low-level programming, and CPU datapath analysis.

The system processes a simulated collection of server workloads,
identifies overloaded servers, and calculates statistical indicators
to evaluate their operational status.

The project demonstrates how a high-level algorithm written in C
can be translated into MIPS32 assembly and analyzed at the processor
architecture level.

Developed as part of the Computer Architecture course at
Universidad Tecnológica Metropolitana (UTEM), Chile, 2026.

## Objectives

- Implement a server workload monitoring algorithm in C.
- Translate high-level programming structures into MIPS32 assembly.
- Understand register management and memory addressing.
- Implement arithmetic operations, conditional branches, loops,
  and function calls at the assembly level.
- Analyze instruction execution through a single-cycle CPU datapath.
- Validate the consistency of results across implementations.

## Features

- Server workload monitoring.
- Configurable overload threshold.
- Total and average workload calculation.
- Maximum and minimum workload identification.
- Identification of overloaded servers.
- Normal server count.
- Overload percentage calculation.
- CPU datapath visualization and control signal analysis.

## Technologies and Tools

| Technology | Purpose |
|------------|---------|
| C | High-level algorithm implementation |
| MIPS32 | Low-level algorithm implementation |
| GCC | C compilation |
| MARS | MIPS32 assembly simulation |
| DrMIPS | CPU datapath visualization |
| VS Code | Source code development |
| LaTeX / Beamer | Technical documentation and presentation |
| Git / GitHub | Version control and project management |

## System Architecture

The project contains three related implementations:

### 1. C Implementation

The original implementation provides the complete algorithm using
high-level programming structures, including arrays, loops,
conditional statements, and a dedicated averaging function.

### 2. MIPS32 Implementation

The assembly implementation reproduces the functionality of the
C program using MIPS32 instructions.

It includes:

- Register initialization.
- Memory addressing and array traversal.
- Arithmetic operations.
- Conditional and unconditional branches.
- Function calls using `jal` and `jr`.
- Console output through MARS system calls.

### 3. DrMIPS Implementation

A simplified assembly implementation was developed specifically
for CPU datapath analysis using the DrMIPS single-cycle processor.

Due to the reduced instruction set supported by the selected CPU
model, this version replaces some instructions with compatible
alternatives.

Array traversal is performed using a pointer that advances four
bytes per iteration.

The implementation preserves workload accumulation, maximum and
minimum detection, overload counting, and normal server counting.

Average calculation, overload percentage, and console output are
omitted from this visualization-oriented version.

## CPU Datapath Analysis

The project analyzes the interaction between the following CPU
components:

- Program Counter (PC)
- Instruction Memory
- Control Unit
- Register File
- ALU Control
- Arithmetic Logic Unit (ALU)
- Data Memory
- Multiplexers
- Sign Extension
- Shift Left 2
- Adders
- AND Gate

The following instructions are used to demonstrate different
execution paths:

| Instruction | Operation |
|-------------|-----------|
| ADD | Workload accumulation |
| ADDI | Register initialization and pointer updates |
| LW | Reading server workloads from memory |
| SW | Storing maximum and minimum workload indices |
| SLT | Comparing workloads |
| BEQ | Conditional branching |
| J | Unconditional branching and loop execution |

### Datapath Example

The following example illustrates the execution of an arithmetic
instruction during the second iteration of the algorithm.

![ADD Datapath](docs/images/AcumulacionCirc.png)

The processor adds the accumulated workload (65) to the current
server workload (85), producing a result of 150.

## Example Input

The default dataset contains five simulated servers:

| Server | Workload | Status |
|--------|----------|--------|
| 1 | 65% | NORMAL |
| 2 | 85% | ALERT |
| 3 | 35% | NORMAL |
| 4 | 95% | ALERT |
| 5 | 45% | NORMAL |

Overload threshold: 80%.

A server is classified as overloaded when its workload is greater
than or equal to the specified threshold.

## Results

| Indicator | Result |
|-----------|--------|
| Total accumulated workload | 325 |
| Average workload | 65% |
| Maximum workload | 95% (Server 4) |
| Minimum workload | 35% (Server 3) |
| Servers in alert | 2 |
| Normal servers | 3 |
| Overload percentage | 40% |

### MARS Execution

![MARS Execution](docs/images/RUNIOMars.png)

## Testing and Validation

The MIPS32 implementation was tested using different scenarios:

| Scenario | Expected Alerts | Result |
|----------|-----------------|--------|
| Default dataset | 2 | Passed |
| All servers overloaded | 5 | Passed |
| No overloaded servers | 0 | Passed |
| Threshold boundary values | 3 | Passed |
| Equal server workloads | 0 | Passed |

The default dataset was also executed in C and DrMIPS to verify
the consistency of the results supported by each implementation.

## Repository Structure

```text
serverload/
|
|-- docs/
|   |-- images/
|   |-- presentation.pdf
|
|-- src/
|   |-- datapath.asm
|   |-- main.asm
|   `-- main.c
|
|-- .gitignore
`-- README.md
```

## Getting Started

### Requirements

- GCC compiler
- Java Runtime Environment
- MARS MIPS Simulator
- DrMIPS Simulator

### Running the C Implementation

From the repository root, compile the source code:

```bash
gcc src/main.c -o serverload.exe
```

Run the executable using Windows PowerShell:

```powershell
.\serverload.exe
```

### Running the MIPS32 Implementation

1. Open MARS.
2. Open `src/main.asm`.
3. Assemble the program using F3.
4. Execute the program using F5.
5. Inspect the results in the Run I/O window.

For instruction-level analysis, use breakpoints and step-by-step
execution with F7.

The documented execution assumes delayed branching is disabled.

### Running the DrMIPS Implementation

1. Open DrMIPS.
2. Select the single-cycle CPU model (`unicycle.cpu`).
3. Load `src/datapath.asm`.
4. Assemble the program.
5. Execute instructions step by step.
6. Inspect the datapath, registers, and data memory.


## Technical Presentation

The technical presentation describes the implementation of ServerLoad in C and MIPS32, including the analysis of instruction execution through the single-cycle CPU datapath.

The presentation covers arithmetic operations, memory access, conditional branches, unconditional jumps, and the validation of the algorithm's results.

[View Technical Presentation (PDF)](docs/presentation.pdf)


The original presentation source was developed using LaTeX
and the Beamer document class.

## Learning Outcomes

This project demonstrates practical knowledge of:

- Structured programming.
- Low-level programming and MIPS32 assembly.
- Register allocation and memory addressing.
- CPU architecture and datapath organization.
- Instruction decoding and control signals.
- Conditional branching and program flow.
- Software simulation and result validation.
- Technical documentation and version control.

## Academic Context

Computer Architecture Laboratory

Computer Engineering (Ingeniería Civil en Computación)

Universidad Tecnológica Metropolitana (UTEM)

Chile, 2026.
