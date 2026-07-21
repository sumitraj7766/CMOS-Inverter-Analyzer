# CMOS Inverter Analyzer

A MATLAB / GNU Octave project that analyzes the behavior of a CMOS inverter by simulating its Voltage Transfer Characteristic (VTC), NMOS/PMOS current characteristics, dynamic power consumption, propagation delay, and noise margins.

---

## Project Overview

This project demonstrates the working principle of a CMOS inverter using simplified analytical models. It is designed for students learning:

- VLSI Design
- CMOS Logic
- Digital Electronics
- MATLAB Programming
- GNU Octave

The analyzer allows users to enter CMOS parameters and visualize the inverter's electrical characteristics.

---

## Features

- Voltage Transfer Characteristic (VTC)
- NMOS Current Analysis
- PMOS Current Analysis
- Dynamic Power Calculation
- Propagation Delay Calculation
- Noise Margin Calculation
- Parameter Sweep Analysis
- Power vs Supply Voltage Graph
- Delay vs Supply Voltage Graph
- Command-Line Analysis Report

---

## Technologies Used

- MATLAB
- GNU Octave

---

## Mathematical Models

### Dynamic Power

P = α × CL × VDD² × f

where

- α = Switching Activity
- CL = Load Capacitance
- VDD = Supply Voltage
- f = Operating Frequency

---

### Propagation Delay

tp = 0.69 × R × CL

---

### Noise Margins

NMH = VOH − VIH

NML = VIL − VOL

---

## Project Workflow

User Input

↓

Generate Input Voltage

↓

Voltage Transfer Characteristic

↓

Current Analysis

↓

Power Analysis

↓

Delay Analysis

↓

Noise Margin Analysis

↓

Parameter Sweep

↓

Performance Graphs

↓

Analysis Report

---

## Output Graphs

The project generates:

- Voltage Transfer Characteristic (VTC)
- NMOS & PMOS Current Characteristics
- Dynamic Power vs Supply Voltage
- Propagation Delay vs Supply Voltage

---

## How to Run

1. Open MATLAB or GNU Octave.
2. Open `main.m`.
3. Click **Run**.
4. Enter:
   - Supply Voltage (VDD)
   - Threshold Voltage (Vth)
5. Observe the generated graphs and analysis report.

---

## Future Improvements

- Real MOSFET Current Equations
- SPICE-Based Modeling
- CMOS NAND Gate Analyzer
- CMOS NOR Gate Analyzer
- CMOS XOR Gate Analyzer
- Ring Oscillator Simulation
- Static Noise Margin Analysis
- GUI using MATLAB App Designer

---

## Author

**Sumit Kumar**

Electrical & Electronics Engineering Student

Interested in:

- VLSI
- Embedded Systems
- Robotics
- Artificial Intelligence

---

## License

This project is licensed under the MIT License.