Week 1 – Understand the UART Protocol

Introduction

UART stands for Universal Asynchronous Receiver Transmitter.
UART is a serial communication protocol used to transfer data between two devices. It sends data one bit at a time through a TX (Transmit) and RX (Receive) line.

UART Communication
UART communication uses two main signals:
- TX: Transmits data.
- RX: Receives data.
UART communication is asynchronous, which means it does not require a separate clock signal between the communicating devices.

UART Frame Structure
A standard UART frame consists of:
1. Idle Bit: The TX line remains HIGH (1).
2. Start Bit: LOW (0), indicates the beginning of data transmission.
3. Data Bits: 8 bits (D0 to D7), transmitted LSB first.
4. Stop Bit: HIGH (1), indicates the end of the frame.

UART 8-Bit Frame Diagram
![UART Frame Diagram](UART_8bit_Frame_Diagram-3.png)

Baud Rate
Baud rate is the number of signal symbols transmitted per second.
Common UART baud rates:
- 9600 baud
- 19200 baud
- 38400 baud
- 57600 baud
- 115200 baud
Both transmitter and receiver should use the same baud rate for reliable communication.

Clock Divider Calculation
Assume the system clock frequency is 50 MHz.
Formula:
Clock Divider = System Clock Frequency / Baud Rate
For 9600 baud:
50,000,000 / 9600 = 5208.33
Approximate clock divider = 5208
For 115200 baud:
50,000,000 / 115200 = 434.03
Approximate clock divider = 434

Baud Rate Mismatch
If the transmitter and receiver use different baud rates, data may be received incorrectly.
Therefore, both devices should use matching baud rates.

Planned UART Transmitter Module Ports
- "clk" – System clock input
- "rst" – Reset input
- "data_in[7:0]" – 8-bit input data
- "tx_start" – Starts transmission
- "tx" – Serial output
- "tx_busy" – Indicates transmission is in progress
- "tx_done" – Indicates transmission is complete

Tools Used
- GitHub
- diagrams.net (Draw.io)
  
Learning Outcomes
- Understood UART serial communication.
- Learned UART frame structure.
- Understood start bit, data bits and stop bit.
- Learned about baud rate.
- Calculated clock divider values for common baud rates.
- Created an 8-bit UART frame diagram.
  
Conclusion
In Week 1, I learned the fundamentals of UART communication, understood the 8-bit frame structure, studied baud rates and calculated clock divider values. I also created and uploaded the UART frame diagram to GitHub.
