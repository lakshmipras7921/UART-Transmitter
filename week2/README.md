UART Transmitter – Week 2

Project Overview
This project implements an 8-bit UART (Universal Asynchronous Receiver Transmitter) transmitter using Verilog HDL.
The transmitter sends data serially using UART communication.

Design Modules
- baud_gen: Generates the baud-rate timing tick.
- uart_tx: Transmits 8-bit data using UART protocol.

Design Specifications
- Data width: 8 bits
- Baud rate: 9600 bps
- Clock frequency: 50 MHz
- Clock cycles per bit: 5208
- Transmission format: 1 Start bit, 8 Data bits, 1 Stop bit
- Data transmission order: LSB first

Tools Used
- Verilog HDL
- EDA Playground
- EPWave Simulator
- GitHub

Test Cases
Three input data patterns were tested using the same testbench:
Test Case| Input Data
1| 8'hA5
2| 8'h55
3| 8'hAA

Simulation Results
Test Case 1 – A5
"A5 Simulation" (UART_A5_Simulation.png)
Test Case 2 – 55
"55 Simulation" (UART_55_Simulation.png)
Test Case 3 – AA
"AA Simulation" (UART_AA_Simulation.png)

Project Files
- "design.sv" – Complete UART transmitter design.
- "testbench.sv" – UART transmitter testbench.
- Simulation screenshots – Waveform results for three test cases.Baud Generator Simulation Results

The parameterized baud generator was successfully simulated at two baud rates.
- 9600 baud: Measured tick period = 104160 ns.
- 115200 baud: Measured tick period = 8680 ns.
- Clock frequency = 50 MHz.
- Both measured periods match the expected theoretical values.

Conclusion week2,
The 8-bit UART transmitter was designed using Verilog HDL and simulated using EDA Playground. Three different input data patterns (A5, 55, and AA) were tested to observe the UART transmission waveforms.The baud generator periodic baud ticks for both tested baud rates
