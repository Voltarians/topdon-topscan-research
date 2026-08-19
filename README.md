# Topdon TopScan Research

An open-source research project to understand, document, and extend the capabilities of the Topdon TopScan diagnostic interface.

## Objectives

- Document the hardware
- Identify all integrated circuits
- Map the OBD-II connector circuitry
- Analyze USB communications
- Investigate firmware architecture
- Determine J2534 compatibility
- Investigate ELM327 compatibility
- Investigate CAN, LIN, and SWCAN support
- Develop open-source software support

## Current Hardware

Main MCU:
- Nation N32G455

Current Status

- Device enumerates as a USB Serial Device on Windows.
- PCB has been disassembled for analysis.
- Four high-resolution board photographs have been added.
- Two-board construction is confirmed: an OBD/main MCU board and a USB-C/radio board.
- A four-pad debug header is visibly labeled `GND`, `CLK`, `DIO`, and `3V3`.
- An [annotated board map](docs/board-map.md) and [component inventory](docs/component-inventory.md) establish stable research identifiers and confidence levels.
- Hardware identification and OBD pin tracing are in progress.

## Planned Work

- Identify every IC
- Trace OBD-II pin routing
- Verify the labeled debug header electrically before connecting a probe
- Capture USB traffic
- Analyze firmware
- Build open-source driver support

Contributions are welcome.
