# Ex No: 02 - Design and Simulation of a CMOS AOI21 Complex Gate using EDA Tools

**Name:** Sivacharan S  |  **Register No.:** 212225060267  |  **Course:** 19EC410 - VLSI Design

## Aim
To design and simulate the Y = (A + BC)' circuit using Synopsys EDA tools, analyze its electrical characteristics, and study its transient response.

## Tools Required

### Synopsys EDA Suite
- Synopsys Custom Compiler – For CMOS schematic design.
- Synopsys PrimeWave Design Environment – For simulation setup and waveform analysis.
- Synopsys PrimeSim HSPICE / PrimeSim – For circuit simulation and analysis.

### Process Design Kit (PDK)
- CMOS technology library (e.g., 180nm, 45nm node)

### Computer System
- Minimum **4GB RAM** and a **multi-core processor**
- Linux-based operating system compatible with the installed Synopsys tools.

## Procedure
### 1. Launch Synopsys Custom Compiler Environment
1. Open Synopsys Custom Compiler and set up the working library.
2. Create a new design library and associate it with the appropriate CMOS technology PDK.
3. Create a new schematic cell view for the CMOS design.

### 2. Schematic Design
1. Select three NMOS transistors and three PMOS transistors from the technology library.
2. Construct the NMOS pull-down network (PDN) by connecting transistor N1 in parallel with the series combination of transistors N2 and N3.
3. Connect the gate terminal of N1 to input A, the gate terminal of N2 to input B, and the gate terminal of N3 to input C.
4. Connect the drain terminal of N1 and the drain terminal of N2 to the output node Y.
5. Connect the source terminal of N1 to GND and the source terminal of N3 to GND. Connect the source terminal of N2 to the drain terminal of N3.
6. Construct the PMOS pull-up network (PUN) as the complementary connection of the NMOS pull-down network.
7. Connect PMOS transistor P1 in series with the parallel combination of PMOS transistors P2 and P3.
8. Connect the gate terminal of P1 to input A, the gate terminal of P2 to input B, and the gate terminal of P3 to input C.
9. Connect the source terminal of P1 to VDD. Connect the drain terminal of P1 to the common source terminals of P2 and P3.
10. Connect the drain terminals of P2 and P3 to the output node Y, which is common to the NMOS pull-down network.
11. Connect the bulk terminals of all PMOS transistors to VDD and the bulk terminals of all NMOS transistors to GND.
12. Connect a DC voltage source (VDC) to provide the required supply voltage (VDD).
13. Connect three pulse voltage sources (VPULSE) to provide the input signals A, B and C with appropriate pulse widths and time periods.
14. Connect the ground terminals of the voltage sources to the common ground node.
15. Save the schematic and perform Check and Save to verify the circuit connectivity.

### 3. Simulation
1. Check the schematic for errors and verify the electrical connections.
2. Create a testbench for the CMOS design.
3. Launch Synopsys PrimeWave Design Environment.
4. Select the appropriate simulator, such as PrimeSim HSPICE.
5. Configure transient analysis to study the time-domain response.
6. Set the simulation parameters, including supply voltage, input pulse period, rise time, fall time, and simulation stop time.
7. Run the simulation and verify the simulation results.

### 4. Waveform Analysis
1. Observe the input and output voltage waveforms using the PrimeWave waveform viewer.
2. Verify the circuit operation by comparing the output with the expected truth table.

## Circuit Diagram
### 1. Transistor-level schematic
![Schematic](images/schematic.png)

### 2. Transient simulation setup
```spice
.option post
.tran 10p 80n
.probe v(a) v(b) v(c) v(y)
```

## Truth Table
| A | B | C | Y = (A + BC)' |
|:---:|:---:|:---:|:---:|
| 0 | 0 | 0 | 1 |
| 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 |
| 0 | 1 | 1 | 0 |
| 1 | 0 | 0 | 0 |
| 1 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 0 |

## HSPICE Netlist (equivalent of the schematic)
Also available as [`netlist/aoi21.sp`](netlist/aoi21.sp). The generic level-1 models let it run standalone; in the lab, replace them with the PDK `.lib` include.

```spice
* Ex 02 - CMOS AOI21 complex gate : Y = (A + B.C)'
.option post
.param supply=1.8
* generic 180 nm level-1 models (replace with the PDK .lib include in the lab)
.model nmos1 nmos level=1 vto=0.45  kp=170u lambda=0.05 gamma=0.4 phi=0.8
.model pmos1 pmos level=1 vto=-0.45 kp=60u  lambda=0.05 gamma=0.4 phi=0.8

vdd vdd 0 'supply'
* A is the MSB (slowest), C the LSB -> all 8 input combinations in 80 ns
va a 0 pulse(0 'supply' 40n 100p 100p 40n 80n)
vb b 0 pulse(0 'supply' 20n 100p 100p 20n 40n)
vc c 0 pulse(0 'supply' 10n 100p 100p 10n 20n)

* pull-down network: N1 parallel with (N2 series N3)
mn1 y  a 0  0 nmos1 w=1u l=0.18u
mn2 y  b n1 0 nmos1 w=2u l=0.18u
mn3 n1 c 0  0 nmos1 w=2u l=0.18u

* pull-up network: P1 series with (P2 parallel P3)
mp1 x a vdd vdd pmos1 w=4u l=0.18u
mp2 y b x   vdd pmos1 w=4u l=0.18u
mp3 y c x   vdd pmos1 w=4u l=0.18u
cl  y 0 10f

.tran 10p 80n
.probe v(a) v(b) v(c) v(y)
.end
```

## Output
### 1. Transient Analysis Output
![Simulated waveform](images/waveform.png)

*Simulated waveform of this circuit. It was produced by an ngspice cross-check run (netlist, models and full log in [`crosscheck/`](crosscheck/)); the cross-check uses its own device sizes, so absolute delays differ slightly from the HSPICE netlist above, while the logic behaviour is identical.*

<details><summary>Simulation log (functional check)</summary>

```
Ex 02 - CMOS AOI21 : Y = (A + B.C)'
Simulator: ngspice-42 (generic 180 nm Level-1 models, VDD=1.8 V)

    A |     B |     C |  Y(V) | Y(exp) | result
-----------------------------------------------
    0 |     0 |     0 |    1.800 |        1 | PASS
    0 |     0 |     1 |    1.800 |        1 | PASS
    0 |     1 |     0 |    1.800 |        1 | PASS
    0 |     1 |     1 |    0.000 |        0 | PASS
    1 |     0 |     0 |    0.000 |        0 | PASS
    1 |     0 |     1 |    0.000 |        0 | PASS
    1 |     1 |     0 |    0.000 |        0 | PASS
    1 |     1 |     1 |    0.000 |        0 | PASS

Functional check: 8/8 input combinations PASS
```
</details>

## Repository Structure
```
.
├── README.md
├── netlist/        HSPICE netlist for the Synopsys flow (aoi21.sp)
├── images/         schematic and waveform images
└── crosscheck/     ngspice cross-check: netlist, models and simulation log
```

## Results
1. Successfully designed the CMOS AOI21 complex gate schematic using Synopsys EDA tools.
2. The circuit functionality was verified using transient analysis by applying all combinations of input signals A, B and C. The simulated output response matched the expected truth table.
