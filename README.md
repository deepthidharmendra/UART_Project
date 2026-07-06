# UART_Project
# UART Transmitter and Receiver in Verilog

A UART (Universal Asynchronous Receiver Transmitter) designed from scratch in Verilog HDL using Finite State Machines (FSMs). This project includes separate UART Transmitter and Receiver modules, individual testbenches, and an integrated loopback test.

---

# Features

- UART Transmitter (TX)
- UART Receiver (RX)
- FSM-based architecture
- Parameterized data width
- Shift-register based serial communication
- LSB-first transmission
- Busy and Done status signals
- Individual TX/RX verification
- UART loopback integration

---

# Project Structure

```
UART_Project
│
├── rtl
│   ├── uart_tx.v
│   └── uart_rx.v
│
├── tb
│   ├── uart_tx_tb.v
│   ├── uart_rx_tb.v
│   └── uart_loopback_tb.v
│
├── waveforms
│   ├── uart_tx_waveform.png
│   ├── uart_rx_waveform.png
│   └── uart_loopback_waveform.png
│
├── docs
├── README.md
├── LICENSE
└── .gitignore
```
---

# UART Transmitter FSM

```
IDLE
  │
  ▼
START
  │
  ▼
DATA
  │
  ▼
STOP
  │
  ▼
IDLE
```

---

# UART Receiver FSM

```
IDLE
  │
  ▼
START
  │
  ▼
DATA
  │
  ▼
STOP
  │
  ▼
IDLE
```

---

# Verification

## UART Transmitter

Verified:

- Start bit generation
- LSB-first transmission
- Stop bit generation
- tx_busy operation

Waveform:

![UART TX](waveforms/uart_tx_waveform.png)

---

## UART Receiver

Verified:

- Start bit detection
- Serial data reception
- Shift register operation
- Correct received byte
- rx_done generation

Waveform:

![UART RX](waveforms/uart_rx_waveform.png)

---

## UART Loopback

The UART transmitter output is directly connected to the UART receiver input.

This verifies complete end-to-end communication between both modules.

Waveform:

![UART Loopback](waveforms/uart_loopback_waveform.png)

### Note

This project uses a simplified educational UART receiver that samples the incoming serial data on the baud tick. During direct loopback, both the transmitter and receiver operate using the same baud tick, introducing a timing limitation due to simultaneous non-blocking updates.

In production UART designs, the receiver samples near the center of each bit (mid-bit sampling), eliminating this timing issue. Implementing a production-grade UART receiver is planned as a future enhancement.

---

# Tools Used

- Verilog HDL
- Icarus Verilog
- GTKWave
- Git
- GitHub

---

# Future Improvements

- Mid-bit sampling receiver
- Baud rate generator
- Configurable baud rate
- Parity support
- Multiple stop bits
- TX FIFO
- RX FIFO
- APB interface
- AXI-Lite interface

---

# Concepts Learned

- RTL Design
- Finite State Machines
- Shift Registers
- Counters
- UART Protocol
- Non-blocking Assignments
- Testbench Development
- Waveform Debugging
- Git & GitHub

---

# Author

**Deepthi Dharmendra**

Electronics and Communication Engineering


