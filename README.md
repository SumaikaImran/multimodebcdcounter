# Multi-Mode BCD Counter using Verilog (FPGA)

##  Overview
This project implements a multi-mode Binary Coded Decimal (BCD) counter using Verilog HDL on FPGA. The system supports multiple counting modes and displays output on a 7-segment display in real time.

## Features
- Up-count and down-count modes  
- Divide-by-4 counting mode  
- Manual load mode using switches  
- Real-time 7-segment display output  
- Modular and reusable Verilog design  

##  System Architecture
The design is divided into the following modules:
- **Clock Divider** – Generates 1 Hz signal from FPGA clock  
- **BCD Core** – Implements counting logic and modes  
- **Display Driver** – Controls multiplexed 7-segment display  
- **Top Module** – Integrates all components  

##  Technologies Used
- Verilog HDL  
- FPGA (Vivado)  
