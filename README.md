# UART-Transmitter
## UART 8-BIT Frame Structure
![UART Frame Diagram](UART_8bit_Frame_Diagram-3.png)
Explanation
UART (Universal Asynchronous Receiver Transmitter) is a serial communication protocol.
- Idle Bit: The line remains HIGH (1).
- Start Bit: Communication begins with LOW (0).
- Data Bits: 8-bit data is transmitted (D0–D7).
- Stop Bit: The frame ends with HIGH (1).
- Idle State: The line returns to HIGH (1).
Conclusion
UART enables asynchronous serial communication between two devices using a simple frame structure.
