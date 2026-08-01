# UART Transmitter & Receiver — Verilog

A **UART (Universal Asynchronous Receiver-Transmitter)** designed from scratch in Verilog HDL using Finite State Machines. Includes separate TX and RX modules, individual testbenches, and a full loopback integration test.

---

## Features

| Feature | Detail |
|---|---|
| Architecture | FSM-based TX and RX |
| Data width | Parameterized |
| Bit order | LSB-first |
| Status signals | `tx_busy`, `rx_done` |
| Verification | TX, RX, and loopback testbenches |

---

## Project Structure

```
UART_Project/
├── rtl/
│   ├── uart_tx.v
│   └── uart_rx.v
├── tb/
│   ├── uart_tx_tb.v
│   ├── uart_rx_tb.v
│   └── uart_loopback_tb.v
├── waveforms/
│   ├── uart_tx_waveform.png
│   ├── uart_rx_waveform.png
│   └── uart_loopback_waveform.png
└── README.md
```

---

## FSM Design

Both TX and RX follow a 4-state FSM:

```
IDLE → START → DATA → STOP → IDLE
```

The TX shifts out bits LSB-first on each baud tick. The RX detects the start bit falling edge, then shifts in bits on each baud tick, and asserts `rx_done` after the stop bit.

---

## Verification

### UART Transmitter

Verified: start bit generation · LSB-first data shifting · stop bit · `tx_busy` de-assertion

![UART TX Waveform](waveforms/uart_tx_waveform.png)

---

### UART Receiver

Verified: start bit detection · serial-to-parallel shift register · correct received byte · `rx_done` pulse

![UART RX Waveform](waveforms/uart_rx_waveform.png)

---

### Loopback Integration

TX output connected directly to RX input — verifies complete end-to-end serial communication between both modules.

![UART Loopback Waveform](waveforms/uart_loopback_waveform.png)

> **Note on sampling:** This implementation samples on the baud tick rather than mid-bit, which is a known simplification for educational purposes. In a production UART, the receiver samples near the center of each bit period to maximize noise margin. Mid-bit sampling is planned as a future enhancement.

---

## Simulation

```bash
# Transmitter
iverilog -o uart_tx_sim tb/uart_tx_tb.v rtl/uart_tx.v && vvp uart_tx_sim

# Receiver
iverilog -o uart_rx_sim tb/uart_rx_tb.v rtl/uart_rx.v && vvp uart_rx_sim

# Loopback
iverilog -o uart_loopback_sim tb/uart_loopback_tb.v rtl/uart_tx.v rtl/uart_rx.v && vvp uart_loopback_sim

# View waveform
gtkwave uart_tx.vcd
```

---

## Tools

`Verilog HDL` · `Icarus Verilog` · `GTKWave` · `Git`

---

## Future Improvements

- [ ] Mid-bit (center) sampling receiver
- [ ] Configurable baud rate generator
- [ ] Parity bit support (even/odd)
- [ ] Multiple stop bits
- [ ] TX FIFO + RX FIFO integration
- [ ] APB / AXI-Lite interface

---

## Author

**Deepthi Dharmendra** — Electronics and Communication Engineering  
[GitHub](https://github.com/deepthidharmendra) · [LinkedIn](https://www.linkedin.com/in/deepthi-dharmendra-19291927b/)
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


