# Design and Implementation of 8-bit RISC processor

## Overview
This project presents the **design and implementation of an 8-bit RISC (Reduced Instruction Set Computer) processor** using **Verilog HDL** and its deployment on an **FPGA platform**.  

The processor executes instructions through a structured **Fetch → Decode → Execute → Writeback** cycle controlled by a **Finite State Machine (FSM)**.

The design was verified using **simulation and waveform analysis** and then implemented on the **Nexys 4 DDR FPGA board**, where real-time outputs were demonstrated using **LEDs and a seven-segment display**.

---

## Project Objectives

- Design a **functional 8-bit RISC CPU**
- Implement the processor using **Verilog HDL**
- Develop a **modular CPU architecture**
- Verify functionality using **simulation waveforms**
- Deploy and test the processor on an **FPGA board**
- Demonstrate hardware outputs using **LEDs and 7-segment display**

---

## Processor Specifications

| Parameter | Value |
|-----------|------|
| Architecture | RISC |
| Data Width | 8-bit |
| Instruction Width | 16-bit |
| Register File | 16 Registers (8-bit each) |
| Execution Model | Multi-cycle |
| Stages | Fetch, Decode, Execute, Writeback |
| Implementation | Verilog HDL |
| Hardware Platform | Nexys 4 DDR FPGA |

---

## Processor Architecture

The CPU is composed of the following major modules:

- Program Counter (PC)
- Instruction Memory
- Control Unit (FSM)
- Register File (16 × 8-bit)
- Arithmetic Logic Unit (ALU)
- Clock Divider
- CPU Top Module Integration

### System Block Diagram

<img width="950" height="463" alt="image" src="https://github.com/user-attachments/assets/499731b8-4027-49de-ab2a-d50468c1dadd" />

---

## Instruction Set Architecture

The processor supports fundamental instructions including:

- Arithmetic Operations
  - ADD
  - SUB

- Logical Operations
  - AND
  - OR

- Data Movement
  - LOAD
  - STORE

- Control Instructions
  - Branch operations

### Instruction Format

<img width="901" height="86" alt="image" src="https://github.com/user-attachments/assets/1d0a0470-1aeb-436c-9119-9c7721b49ab5" />

---

## CPU Design Flow

The processor was designed following a structured **RTL design methodology**.

1. Define Instruction Set Architecture
2. Design individual modules
3. Implement modules in Verilog
4. Integrate modules in top CPU module
5. Perform simulation and verification
6. Synthesize and implement on FPGA

<img width="598" height="429" alt="image" src="https://github.com/user-attachments/assets/18ce5811-3620-40b8-b53f-ad6425e8592b" />

---

## Module Implementation

### Program Counter
Maintains the address of the current instruction and updates it every cycle.

<img width="473" height="251" alt="image" src="https://github.com/user-attachments/assets/907a1177-6f22-405b-8ea4-0f285a85b8ca" />

### Instruction Memory
Stores the 16-bit instruction set used by the CPU.

<img width="308" height="376" alt="image" src="https://github.com/user-attachments/assets/e0bfd48f-b4ae-4dfb-9816-24684b312293" />

### Register File
Contains **16 general purpose registers** used for data storage and operations.

<img width="626" height="350" alt="image" src="https://github.com/user-attachments/assets/fbb8a552-577e-4a7d-b5f6-77250f1cecc1" />

### Arithmetic Logic Unit (ALU)
Performs arithmetic and logical operations such as:

- ADD
- SUB
- AND
- OR

<img width="746" height="423" alt="image" src="https://github.com/user-attachments/assets/45dbf984-f741-4764-bcc3-1c853ddd69c4" />

---

## Simulation and Verification

Each module was tested individually using simulation waveforms.

### ALU Simulation

<img width="998" height="341" alt="image" src="https://github.com/user-attachments/assets/b785ff68-8193-4bf5-a4d7-c66c5562b8a2" />

### Register File Simulation

<img width="863" height="408" alt="image" src="https://github.com/user-attachments/assets/586e4b0d-bbb3-435e-a228-7d2f78f2f58e" />

### Program Counter Simulation

<img width="568" height="665" alt="image" src="https://github.com/user-attachments/assets/1694b23d-67f2-4608-8bd6-a1a65d634dde" />


### Clock Divider Simulation

<img width="996" height="115" alt="image" src="https://github.com/user-attachments/assets/fd4c70be-6c55-487e-8f7a-0cad5d0b238d" />

---

## FPGA Implementation

The processor was successfully implemented on the **Nexys 4 DDR FPGA board**.

### FPGA Board

<img width="474" height="438" alt="image" src="https://github.com/user-attachments/assets/c4cb6ed7-5c44-4e9a-935b-2ca650bbc706" />


### RTL Schematic

<img width="1007" height="216" alt="image" src="https://github.com/user-attachments/assets/4c290dfa-aea5-4b71-a226-33cd84cb0ac9" />


### Hardware Output

The processor execution results are displayed through:

- On-board LEDs
- Seven segment display

<img width="622" height="621" alt="image" src="https://github.com/user-attachments/assets/7a81ccf2-e114-4168-b3a9-fcc8ee5c0f97" />


---

## Hardware Execution Flow

1. Instruction fetched from memory
2. Opcode decoded by control unit
3. Register operands read
4. ALU performs computation
5. Result written back to register

---

## Results

The processor was successfully verified through:

- Functional simulation
- RTL synthesis
- FPGA implementation

The system correctly executes instructions and updates registers in real-time hardware.

---

## Future Improvements

Possible enhancements include:

- Pipeline architecture implementation
- Expanded instruction set
- Data memory integration
- Interrupt support
- Cache memory implementation

---

## Technologies Used

- Verilog HDL
- FPGA Design
- Digital Logic Design
- Computer Architecture
- EDA Simulation Tools

---

## Authors

**Kirtan Makwana**  
B.Tech ICT'26
Marwadi University

**Harshvardhan Soni**  
B.Tech ICT'26
Marwadi University

Guide: **Prof. Rakesh Oza**

---

## License

This project is developed for academic and educational purposes.
