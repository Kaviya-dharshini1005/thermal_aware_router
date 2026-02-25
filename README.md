Project Overview

This project implements a thermal-aware routing mechanism for 3D Network-on-Chip (NoC) architecture, designed specifically for FPGA-based validation on the Arty S7 platform.

The router dynamically adapts to temperature and traffic conditions using a fully digital thermal estimation model, eliminating the need for physical thermal sensors.

🚀 Key Contributions
⭐ 1. Dynamic Multi-Parameter Rerouting (DMPR)

Routing decisions are made using:

Estimated local temperature

Neighbor router load levels

Predefined thermal thresholds

This enables:

Hotspot avoidance

Congestion mitigation

Balanced traffic distribution

Stable routing behavior

⭐ 2. Progressive Thermal Throttling (PTT)

Instead of abrupt shutdown mechanisms:

Multi-level throttling is applied

Traffic rate reduces gradually

System stability is preserved

Benefits:

Smooth performance degradation

No packet loss bursts

Controlled thermal recovery

🏗 System Architecture

The router consists of:

Input Buffers (FIFO-based)

Digital Thermal Estimation Unit

Neighbor Load Monitor

Routing Decision Logic (DMPR)

Progressive Thermal Throttling Unit (PTT)

Arbiter

Output Ports

📷 Refer to: docs/architecture.png

🔁 Routing Algorithm Flow

Packet Arrival

Temperature Estimation

Neighbor Load Evaluation

Threshold Comparison

Dynamic Multi-Parameter Rerouting

Progressive Thermal Throttling (if needed)

Packet Forwarding

📷 Refer to: docs/routing-flow.png

🌡 Digital Thermal Estimation Model

Unlike conventional thermal-aware NoC systems:

No physical temperature sensors are used

Temperature is estimated digitally

Traffic activity influences temperature register

Feedback loop improves routing adaptivity

📷 Refer to: docs/thermal-model.png

⚙ FPGA Implementation Details
Parameter	Value
FPGA Board	Arty S7
Toolchain	Xilinx Vivado
Clock Frequency	100 MHz
BRAM Usage	0
DSP Usage	0
Timing Status	Met (Positive Slack)
Design Style	Fully synthesizable

📷 Refer to: docs/results.png

🧪 Simulation Results

Simulation validates:

Thermal threshold detection

Dynamic path switching

Throttling activation during high temperature

Stable routing output

No timing violations

📷 Refer to:

simulations/waveform_results.png

simulations/latency_report.txt
How to Run (Vivado)

Open Xilinx Vivado

Create a new RTL project

Add all files from src/

Set top_router.v as Top Module

Add XDC constraints for Arty S7

Run Synthesis

Run Implementation

Generate Bitstream

Program FPGA

🔬 Functional Behavior Summary
Condition	Action
Normal Temperature	Default Routing
High Temperature	Alternate Route
Severe Temperature	Throttling Activated
Low Load	No Throttling
📊 Performance Highlights

Real-time adaptive routing

Hardware-efficient design

Low logic resource usage

No external sensor dependency

Scalable for multi-router mesh expansion

🔮 Future Enhancements

Integration of physical on-chip thermal sensors

Machine learning-based temperature prediction

Multi-layer 3D mesh extension

ASIC-level optimization

Power-aware scheduling

📚 Research Significance

This project demonstrates that:

Thermal-aware routing can be implemented without physical sensors

Digital estimation is sufficient for adaptive control

FPGA validation confirms real-time feasibility

Lightweight architecture improves deployability

The approach is suitable for:

Many-core processors

3D stacked architectures

High-performance embedded systems

👨‍💻 Author

Kaviya Dharshini G
FPGA & NoC Research Enthusiast