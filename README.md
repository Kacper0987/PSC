# PSCProjekt
## 1. Project Information

| Parameter | Description |
|---|---|
| Author | Kacper, Łach |
| University | AGH University of Krakow |
| Course | Digital Systems Design |
| Academic Year | 2026/2027 |
| HDL | Verilog |
| Development Environment | Active-HDL |
| Hardware Platform | AMD |
| FPGA Device | Spartan-7 |
| Project Status | In Progress |

## 2. Project Overview

Short-pulses generator including PWM and Sigma-delta converter with adjustable duty cycle.

## 3. Initial Requirements

### Functional Requirements

- Implementation of PWM converter
- Implementation of Sigma-delta converter
- Adjustable duty cycle controled by switches
- adjustable clock prescaler
- debouncer
### Optional Features

- 7-seg display for displaying current duty cycle
- [ ] Optional feature 2

### Technical Requirements

- System clock frequency: 100MHz
- Input interfaces: Switches
- Output interfaces: Diodes, GPIO
- External peripherals: TBA
- Other constraints: TBA

## 4. System Architecture

Provide a block diagram of the proposed system.

Describe the main HDL modules, their responsibilities,
and the interfaces between them.

| Module | Description |
|---|---|
| `Main` | Module connecting other modules together  |
| `PWM` | PWM generator based on counting clock cycles |
| `SD` | Sigma-delta generator based on slicing PWM generator |
| `Prescaler` | Slowing down clock for user interface |
| `Debouncer` | Debouncing |
## 5. Simulation and Verification

Describe how the functionality of the system was verified.

Include:
- Testbench descriptions
- Simulation scenarios
- Timing diagrams
- Expected and observed results
- Hardware verification results

## 6. FPGA Implementation Results

| Parameter | Result |
|---|---|
| LUT utilization | TBD |
| Flip-flop utilization | TBD |
| Block RAM utilization | TBD |
| DSP utilization | TBD |
| Target clock frequency | 100MHz |
| Worst Negative Slack (WNS) | TBD |
| Timing constraints met | Yes / No |

## 7. References and External Resources

List all external resources used in the project:

- Documentation and datasheets
- Application notes
- Tutorials
- External HDL modules and IP cores
- Other relevant sources
