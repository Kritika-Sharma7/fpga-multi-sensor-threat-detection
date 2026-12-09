# FPGA Multi-Sensor Threat Detection Engine

<div align="center">
<img src="docs/fpga-banner.svg" width="100%" alt="FPGA threat detection — digital hardware architecture" />
</div>

`Verilog` · `RTL design` · `Icarus Verilog` · `GTKWave`

**Status:** RTL design and simulation milestone; physical FPGA deployment has not been verified.

## Overview

This project implements a **hardware-first multi-sensor threat detection engine using Verilog**, designed for FPGA deployment.

The system processes **streaming sensor data through a pipelined hardware architecture** to detect suspicious activity in real-time.

The design demonstrates:

* Streaming hardware pipeline
* FIFO buffering
* Hardware feature extraction
* Temporal sliding window analysis
* Parallel pattern detection
* FSM-based threat classification
* Alert generation

This project was developed as part of an **FPGA RTL design and simulation milestone before hardware deployment**.

---

## System architecture

```mermaid
flowchart TD
 A[Audio and motion inputs] --> B[Sensor interface]
 B --> C[FIFO streaming buffer]
 C --> D[Feature extractor]
 D --> E[Sliding window analyzer]
 E --> F[Pattern detector]
 F --> G[Threat classification FSM]
 G --> H[Alert controller]
```

Pipeline based on the existing documentation and inspected RTL modules.

---

# Modules

## 1. Sensor Interface

Packages audio and motion sensor streams into a structured data packet.

Inputs:

* audio_sample
* motion_value

Output:

* sensor_packet

---

## 2. FIFO Streaming Buffer

Buffers incoming sensor packets to support streaming data processing.

Features:

* Parameterized FIFO depth
* Circular buffer implementation
* Read and write pointers
* FIFO count tracking

---

## 3. Feature Extraction Engine

Computes signal features from raw sensor values.

Features computed:

* **Audio Energy**
  The 8-bit audio energy output uses the upper eight bits of the 16-bit squared audio sample.

* **Motion Event Detection**
  motion_event = motion_value > threshold

---

## 4. Sliding Window Analyzer

Performs temporal signal analysis.

Features:

* 4-sample shift register
* Moving average computation
* Persistence counter for sustained events

---

## 5. Pattern Detector

Uses parallel comparators to detect suspicious signal patterns.

Patterns detected:

* audio_pattern
* motion_pattern
* combined_pattern

---

## 6. Threat Classification FSM

Finite State Machine with states:

SAFE
MONITOR
SUSPICIOUS
CRITICAL

```mermaid
stateDiagram-v2
 [*] --> SAFE
 SAFE --> MONITOR: motion_pattern
 MONITOR --> SUSPICIOUS: audio_pattern
 SUSPICIOUS --> CRITICAL: combined_pattern
 CRITICAL --> CRITICAL: latched
 CRITICAL --> SAFE: reset
```

The inspected RTL holds each state until its transition condition is met. A synchronous reset returns any state to SAFE; CRITICAL otherwise remains latched.

---

## 7. Alert Controller

Generates the final alert signal when the FSM reaches the **CRITICAL state**.

---

# Simulation

The original documentation reports RTL simulation using **Icarus Verilog and GTKWave**. Simulation has not been rerun during this documentation update.

The testbench simulates realistic sensor behavior:

| Time Range     | Sensor Activity    |
| -------------- | ------------------ |
| 0–50 cycles    | Normal environment |
| 50–100 cycles  | Motion spike       |
| 100–150 cycles | Audio spike        |
| 150–200 cycles | Combined activity  |

FSM transitions observed:

SAFE → MONITOR → SUSPICIOUS → CRITICAL

---

## RTL modules

```text
rtl/
├── sensor_interface.v
├── fifo_stream_buffer.v
├── feature_extractor.v
├── sliding_window_analyzer.v
├── pattern_detector.v
├── threat_fsm.v
└── alert_controller.v
```

## Engineering limitations

The inspected FSM escalates sequentially and requires reset to clear CRITICAL. The sliding window is implemented with four registers and a 4-bit persistence counter. Hardware timing, resource utilization, sensor integration and physical deployment remain unverified. This is an academic detection prototype, not a certified safety system.

<div align="center"><sub>KS / DIGITAL LAB · DESIGNED TO LEARN. BUILT TO CREATE.</sub></div>
