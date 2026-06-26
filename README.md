# Hardware-Based CAN Message Timing Anomaly Detection on FPGA

Real-time FPGA implementation of a hardware pipeline for detecting abnormal CAN message timing using timestamp-based interval measurement, DSP filtering, and finite state machine control. The system captures pre-fault timing history in Block RAM and validates hardware behavior using Xilinx Integrated Logic Analyzer (ILA) and Virtual Input/Output (VIO).

---

## Why this Project?

Modern automotive ECUs rely on deterministic CAN communication. While CAN payload validation is common, abnormal **inter-frame timing** often indicates bus congestion, ECU malfunction, scheduling violations, or communication faults before complete failure.

This project demonstrates how such timing anomalies can be detected entirely in hardware with deterministic latency.

---

## Key Highlights

* Designed complete RTL in **Verilog HDL**
* Real-time timestamp-based CAN frame interval (dt) measurement
* DSP-based Moving Average filter for noise reduction
* Threshold-based anomaly detection
* FSM-controlled fault handling and capture logic
* Circular BRAM implementation for **pre-fault data recording**
* Hardware debugging using **Xilinx ILA** and **VIO**
* Successfully synthesized, implemented and validated on FPGA

---

## Hardware Architecture

```
CAN Pulse
    │
Timestamp Counter
    │
Inter-frame Interval (dt)
    │
Moving Average Filter
    │
Threshold Comparator
    │
Finite State Machine
    │
Capture Controller
    │
Circular BRAM
    │
ILA / VIO
```

---

## Technical Skills Demonstrated

* RTL Design (Verilog)
* FPGA Design Flow
* Digital Signal Processing (Moving Average Filter)
* Finite State Machine Design
* Block RAM Integration
* Clock Domain Generation (MMCM)
* Timing-Based Fault Detection
* Hardware Debugging with ILA & VIO
* Vivado IP Integration
* Functional Simulation & Hardware Validation

---

## Hardware Validation

The complete design was validated on Xilinx FPGA hardware.

Validation included:

* Stable timestamp generation
* Accurate inter-frame interval computation
* DSP filter verification
* Threshold crossing detection
* FSM state transitions
* Trigger-based waveform capture using ILA
* Runtime monitoring through VIO
* Pre-fault data capture using circular BRAM

Simulation and hardware behavior matched expected results.

---

## Tools

* Verilog HDL
* Xilinx Vivado
* Xilinx Block Memory Generator
* Clocking Wizard (MMCM)
* Integrated Logic Analyzer (ILA)
* Virtual Input Output (VIO)

---

## Applications

* Automotive Embedded Systems
* CAN Bus Diagnostics
* ECU Health Monitoring
* Predictive Fault Detection
* Real-Time FPGA Signal Processing

---

## Future Improvements

* Interface with real CAN controller instead of pulse generator
* CAN FD support
* Adaptive thresholding
* AXI-based processor interface
* UART/Ethernet event logging
* Machine-learning-assisted anomaly classification

---

**Keywords:** FPGA • Verilog • RTL Design • Embedded Systems • Automotive Electronics • CAN Bus • Digital Design • DSP • Hardware Debugging • Vivado
