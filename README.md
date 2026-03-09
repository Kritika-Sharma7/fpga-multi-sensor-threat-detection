# FPGA Multi-Sensor Threat Detection Engine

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

# System Architecture

The hardware architecture follows a **stream processing pipeline**:

Sensor Inputs
↓
Sensor Interface
↓
FIFO Streaming Buffer
↓
Feature Extraction Engine
↓
Sliding Window Analyzer
↓
Parallel Pattern Comparator
↓
Threat Classification FSM
↓
Alert Controller

The architecture simulates **real-time multi-sensor event detection**.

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
  audio_energy = audio_sample × audio_sample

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

Transitions are triggered by detected sensor patterns.

---

## 7. Alert Controller

Generates the final alert signal when the FSM reaches the **CRITICAL state**.

---

# Simulation

The system is verified using **RTL simulation with Icarus Verilog and GTKWave**.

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

# Project Structure

```
MINOR_FPGA
│
├── rtl
│   ├── sensor_interface.v
│   ├── fifo_stream_buffer.v
│   ├── feature_extractor.v
│   ├── sliding_window_analyzer.v
│   ├── pattern_detector.v
│   ├── threat_fsm.v
│   ├── alert_c_
```
