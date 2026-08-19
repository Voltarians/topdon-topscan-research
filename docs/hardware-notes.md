# Topdon TopScan Hardware Notes

## Device Information

Manufacturer: Topdon

Model: TopScan

## Main Processor

- Nation N32G455 (marking visible in `photos/obd-mainboard-mcu-side.jpg`)

## Board Construction

The photographed TopScan Lite-XJ uses two stacked boards:

- OBD/main MCU board marked `TopScan Lite-XJ 4170` and `3-TOPV-04`
- USB-C/radio board marked `TOPSCAN-XJ_TYPEC_V2_4`, dated `2024_03_01`
- Reverse side marking on the USB-C/radio board: `TopScan Lite-XJ` and `3-TSXJ-00`

The boards connect through a multi-pin board-to-board header.

## USB

- Enumerates as a USB Serial Device
- USB-C receptacle is mounted on the secondary board

## Debug Interface

A four-pad header on the OBD/main MCU board is visibly labeled:

1. `GND`
2. `CLK`
3. `DIO`
4. `3V3`

This labeling is consistent with an SWD-style debug connection, but the pin functions and voltage must be verified with a meter and oscilloscope before attaching a debugger. Do not connect 3.3 V from an external probe until the board's power arrangement is confirmed.

## Communications Hardware

- A shielded radio module and PCB antenna are present on the USB-C/radio board.
- Several IC markings remain unreadable or unidentified from the current overview photographs.
- CAN, LIN, and possible single-wire CAN transceivers have not yet been positively identified.
- The repeated protected channels near the OBD connector are consistent with automotive input/output conditioning, but their exact routing is not yet traced.

## Initial Observations

- PCB disassembled
- Both sides of both boards photographed
- OBD connector circuitry under investigation
- CAN transceivers not yet identified

## To Do

- Identify every integrated circuit
- Trace every OBD-II pin
- Electrically verify debug-header ground, target voltage, clock, and data pads
- Test whether MCU readout protection is enabled without attempting to bypass it
- Determine firmware update method
- Capture USB VID/PID, descriptors, serial traffic, and application traffic
