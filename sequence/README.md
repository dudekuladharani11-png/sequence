# 1011 Sequence Detector using Verilog

## Overview

This project implements a **1011 Sequence Detector** using Verilog HDL and a **Mealy Finite State Machine (FSM)**.

The detector monitors a serial input stream and asserts the `detected` output when the sequence **1011** is received. It supports **overlapping sequence detection**.

---

## Features

- Detects binary sequence **1011**
- Mealy FSM implementation
- Overlapping sequence detection
- Asynchronous reset
- Simulation-ready testbench
- GTKWave waveform support

---

## State Diagram

```
S0 --1--> S1 --0--> S2 --1--> S3 --1/detected--> S1
 ^         |         |         |
 |         1         0         0
 +---------+---------+---------+
```

---

## Inputs

| Signal | Description |
|--------|-------------|
| clk | System clock |
| rst | Asynchronous reset |
| din | Serial input bit |

---

## Outputs

| Signal | Description |
|--------|-------------|
| detected | HIGH when sequence `1011` is detected |

---

## Project Files

- `sequence_detector.v` – Verilog design
- `sequence_detector_tb.v` – Testbench
- `sequence_detector.vcd` – Waveform file
- `simulation.png` – Waveform screenshot
- `README.md` – Documentation

---

## How to Simulate

### Compile

```bash
iverilog -o detector sequence_detector.v sequence_detector_tb.v
```

### Run

```bash
vvp detector
```

### View Waveform

```bash
gtkwave sequence_detector.vcd
```

---

## Test Input

```
Input Stream: 1 0 1 1 0 1 1
```

The first **1011** sequence is detected. Because overlapping is supported, the FSM is ready to detect additional occurrences if they appear.

---

## Expected Output

| Input Bits | Detected |
|------------|----------|
| 1 | 0 |
| 10 | 0 |
| 101 | 0 |
| 1011 | 1 |
| Next Bits | Continue monitoring |

---

## Applications

- Digital communication systems
- Protocol monitoring
- Pattern recognition
- FPGA learning projects
- Finite State Machine (FSM) design

---

## Future Improvements

- Configurable sequence pattern
- Moore FSM implementation
- Multiple sequence detection
- Error detection integration

---

## License

MIT License

---

## Author

Your Name