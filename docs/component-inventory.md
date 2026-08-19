# Component and connector inventory

Confidence meanings:

- **Confirmed** — readable marking or unambiguous mechanical/layout evidence.
- **Probable** — circuit context supports the classification, but measurement or marking is still required.
- **Unknown** — insufficient evidence; no function is assigned.

| ID | Board | Description or marking | Confidence | Next evidence required |
| --- | --- | --- | --- | --- |
| M1 | OBD/main | Nation `N32G455` | Confirmed | Full suffix, package and pin-1 macro image; verify supply rails |
| D1 | OBD/main | `GND / CLK / DIO / 3V3` pads | Confirmed labels; probable SWD-style function | Ground continuity, target voltage and passive scope observation |
| U1 | OBD/main | Multi-pin IC, marking unreadable | Unknown | Macro photograph and trace connections |
| U2 | OBD/main | QFP device, marking unreadable | Unknown | Macro photograph and trace connections |
| U3 | OBD/main | Multi-pin IC, marking unreadable | Unknown | Macro photograph and trace connections |
| U4 | OBD/main | Multi-pin IC, marking unreadable | Unknown | Macro photograph and trace connections |
| U5 | OBD/main | Multi-pin IC, marking unreadable | Unknown | Macro photograph and trace connections |
| IO1/IO2 | OBD/main | Repeated protected channels | Probable automotive signal conditioning | DLC continuity map and individual device markings |
| PS1 | OBD/main | Inductor/diode power section | Probable DC-DC converter | Input/output voltage and controller marking |
| P1 | OBD/main | 16-position SAE J1962 connector | Confirmed | Electrical pin map |
| J1 | Both | Multi-pin board-to-board connector | Confirmed | Pin count, pin-1 convention and continuity map |
| R1 | USB-C/radio | Shielded module connected to printed antenna | Probable radio module | Square-on macro photograph of complete marking |
| A1 | USB-C/radio | Meandered PCB antenna | Confirmed | Operating frequency from radio identification or RF measurement |
| BZ1 | USB-C/radio | Polarized round sounder | Probable buzzer | Resistance/diode-mode result and controlled functional test |
| U6 | USB-C/radio | Multi-pin IC, marking unreadable | Unknown | Macro photograph and connectivity |
| PS2 | USB-C/radio | Power-conditioning components | Probable | USB-C voltage/current measurements and part markings |
| J2 | USB-C/radio | USB-C receptacle | Confirmed | CC, VBUS, ground and data-line continuity |
| ID1 | USB-C/radio | `TopScan Lite-XJ`, `3-TSXJ-00` | Confirmed | Preserve additional lot/production codes verbatim |

## Identification rules

- Preserve the exact visible marking before searching for a datasheet.
- Do not promote a probable identification to confirmed solely because the package and pin count match.
- Record board state, supply method and instrument ground for every powered measurement.
- Never connect a programmer or debugger until ground and target voltage have been independently verified.

