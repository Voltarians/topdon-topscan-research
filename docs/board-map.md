# Board map

This map assigns stable research identifiers to visible hardware. The labels are project identifiers, not necessarily the manufacturer's reference designators. Original photographs remain unchanged in `photos/`; generated copies are in `photos/annotated/`.

## OBD/main board — MCU side

![Annotated OBD main board, MCU side](../photos/annotated/obd-mainboard-mcu-side-annotated.jpg)

| ID | Visible item | Status |
| --- | --- | --- |
| M1 | Nation N32G455 MCU | Confirmed by package marking |
| U1 | Multi-pin IC near the left edge | Unknown; obtain a perpendicular macro photograph |
| IO1 | Repeated protected interface channels | Function unknown; likely connected to vehicle-facing signals, requiring continuity testing |
| PS1 | Inductor, diode and support components | Probable switch-mode power-supply section |
| P1 | SAE J1962/OBD-II connector assembly | Confirmed mechanically; electrical pin map pending |

## OBD/main board — interface side

![Annotated OBD main board, interface side](../photos/annotated/obd-mainboard-interface-side-annotated.jpg)

| ID | Visible item | Status |
| --- | --- | --- |
| D1 | Four-pad header labeled `GND`, `CLK`, `DIO`, `3V3` | Confirmed labeling; probable SWD-style interface, electrically unverified |
| U2 | Central QFP device | Unknown; top marking is not legible in the overview photograph |
| U3 | Upper multi-pin IC | Unknown |
| U4 | Left multi-pin IC | Unknown |
| U5 | Right multi-pin IC | Unknown |
| IO2 | Repeated protection/conditioning channels | Function and associated DLC pins unknown |
| J1 | Board-to-board connector | Confirmed mechanically; pinout pending |
| P1 | SAE J1962/OBD-II connector assembly | Same connector as the MCU-side view |

## USB-C/radio board — component side

![Annotated USB-C and radio board, component side](../photos/annotated/typec-board-component-side-annotated.jpg)

| ID | Visible item | Status |
| --- | --- | --- |
| A1 | Printed RF antenna | Confirmed by layout |
| R1 | Shielded radio module | Radio function supported by antenna connection; exact module/SoC marking needs a macro photograph |
| BZ1 | Polarized round sounder | Probable buzzer |
| U6 | Upper-right multi-pin IC | Unknown |
| PS2 | Large diode and surrounding components | Probable power-input/power-conditioning section |
| J2 | USB-C receptacle | Confirmed mechanically; USB and power pin use pending |

## USB-C/radio board — reverse side

![Annotated USB-C and radio board, reverse side](../photos/annotated/typec-board-back-annotated.jpg)

| ID | Visible item | Status |
| --- | --- | --- |
| J2 | USB-C receptacle | Same connector as component-side view |
| J1 | Board-to-board connector | Mates with the OBD/main board |
| ID1 | Printed board identity area | `TopScan Lite-XJ`, `3-TSXJ-00`; other production markings partly obscured |

## Immediate measurement order

1. With the unit unpowered, establish P1 ground pins and continuity to D1 `GND`.
2. Power the unit normally and measure D1 `3V3` relative to D1 `GND`; do not inject external voltage.
3. Record resistance from every populated P1 pin to ground with both meter polarities.
4. Map continuity between P1, IO1/IO2, U3/U4/U5 and J1.
5. Photograph every unreadable IC square-on under diffuse light before assigning part numbers.

