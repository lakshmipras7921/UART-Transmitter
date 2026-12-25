UART Transmitter – Week 2

1. Project Overview

This project implements an 8-bit UART (Universal Asynchronous Receiver Transmitter) transmitter using Verilog HDL.

The transmitter sends data serially using UART communication.

2. Design Modules

- baud_gen: Generates the baud-rate timing tick.
- uart_tx: Transmits 8-bit data using UART protocol.

3. Design Specifications

- Data width: 8 bits
- Baud rate: 9600 bps
- Clock frequency: 50 MHz
- Clock cycles per bit: 5208
- Transmission format: 1 Start bit, 8 Data bits, 1 Stop bit
- Data transmission order: LSB first

4. Tools Used

- Verilog HDL
- EDA Playground
- EPWave Simulator
- GitHub

5. Test Cases

Three input data patterns were tested using the same testbench:

Test Case| Input Data
1| 8'hA5
2| 8'h55
3| 8'hAA

6. Simulation Results

Test Case 1 – A5

"A5 Simulation" (UART_A5_Simulation.png)

Test Case 2 – 55

"55 Simulation" (UART_55_Simulation.png)

Test Case 3 – AA

"AA Simulation" (UART_AA_Simulation.png)

7. Project Files

- "design.sv" – Complete UART transmitter design.
- "testbench.sv" – UART transmitter testbench.
- Simulation screenshots – Waveform results for three test cases.

8. Conclusion

The 8-bit UART transmitter was designed using Verilog HDL and simulated using EDA Playground. Three different input data patterns (A5, 55, and AA) were tested to observe the UART transmission waveforms.
