# UART ASIC Project

A synthesizable UART RTL design targeting the SkyWater SKY130 process
using OpenLane 1 for RTL-to-GDSII implementation.

## Directory structure

- rtl/      Synthesizable Verilog modules
- tb/       Simulation testbenches
- sim/      Simulation outputs
- docs/     Design notes and verification records

## Planned verification

1. RTL compilation and lint
2. Self-checking UART simulation
3. Synthesis
4. Floorplanning, placement, and routing
5. Timing and physical-design checks
6. GDSII generation
