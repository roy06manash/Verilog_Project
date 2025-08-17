# Overlapping Sequence Detector (Mealy FSM)

## Problem Statement
Design a **Mealy-type finite state machine (FSM)** to detect the serial bit pattern **1101** with **overlap allowed**.  
- Input: `din` (serial bit stream)  
- Output: `y` (1-cycle pulse when the last `1` of the pattern arrives)  
- Reset: synchronous, active-high  

---

## State Machine Description
The FSM tracks the longest matched prefix of `1101`:

- **S0**: No match  
- **S1**: Saw `1`  
- **S2**: Saw `11`  
- **S3**: Saw `110`  

---

## State Diagram (Mealy FSM)

```mermaid
stateDiagram-v2
    [*] --> S0

    S0 --> S1: din=1
    S0 --> S0: din=0

    S1 --> S2: din=1
    S1 --> S0: din=0

    S2 --> S2: din=1
    S2 --> S3: din=0

    S3 --> S1: din=1 / y=1
    S3 --> S0: din=0
