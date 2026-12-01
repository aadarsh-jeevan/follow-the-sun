# Follow the Sun

**A small, safe solar station that engineering students predict, measure, break and cost.**

Graduates often join utilities and plants knowing the theory of solar but not the job. Follow the Sun is a hands-on training kit for solar monitoring and O&M (operations and maintenance). Students commission a real low-voltage PV system, log its data, diagnose deliberate faults, and put a rupee figure on every loss.

![Follow the Sun assembly: panel on 3D-printed tilt brackets, electronics tray and battery cradle](images/assembly.png)

> **Status:** v0.1, designed and simulated; the first prototype is being built. Expect changes once real measurements come in.

## What's in the kit

| Part | v0 choice |
| --- | --- |
| Panel | 20 W, 12 V nominal (open-circuit voltage about 22 V) |
| Charge controller | 12 V PWM, about 10 A, LiFePO4 setting, load output, **common-negative** |
| Battery | LiFePO4 12.8 V, about 6 Ah (77 Wh), built-in BMS |
| Load | 3 W LED lamp, all night, switched by the logger |
| Logger | ESP32 with three INA226 power meters, two DS18B20 temperature probes, a BH1750 light sensor, a DS3231 clock and microSD backup |
| Printed parts | Tilt brackets with 5° detents, panel arms, electronics tray, battery cradle, sensor housing, shade cards |

The logger measures three points: **M1** what the panel produces, **M2** what goes into or out of the battery, and **M3** what the load uses. It reads every 10 seconds, stores one-minute averages, and keeps a copy on the SD card if Wi-Fi drops.

## The learning loop

1. **Predict:** how much energy should this panel make today, here, at this tilt?
2. **Measure:** log the real system and compare.
3. **Break it:** dust, a bird-dropping patch, shade cards over one cell or a row, the wrong tilt, heat. Each fault is set as an O&M job ticket.
4. **The business case:** turn every loss into kWh and rupees, and decide whether the fix pays.

## Why the design changed before a single part was bought

A year-long simulation on 2025 weather for Bengaluru showed the first design would leave the lamp dark on **116 nights**. The battery held only about one night's energy, with no reserve. A 3 W lamp and a logger that sleeps between readings took that to **0 nights**, at slightly lower cost. → [Simulation summary](docs/simulation.md)

## Repository

| Folder | What's inside |
| --- | --- |
| [`cad/`](cad/) | OpenSCAD source and print guide |
| [`stl/`](stl/) | Ready-to-print parts |
| [`images/`](images/) | Renders |
| [`docs/circuit.md`](docs/circuit.md) | Circuit, ESP32 pin map and bench checks |
| [`docs/simulation.md`](docs/simulation.md) | What the year-long simulation found |
| [`docs/safety.md`](docs/safety.md) | Safety rules that ship with every kit |

## Safety first

Everything stays at low-voltage DC (under about 22 V). There's a fuse on every source, a master isolation switch, keyed connectors, and the battery is LiFePO4 with a BMS in its own sealed, shaded box. Students work on the panel side and the data; wiring changes are done by faculty. Read [docs/safety.md](docs/safety.md) before building.

This is a draft design for teaching. It is not a certified product. Check every part against its datasheet and have a qualified person review the wiring before power-up.

## How it was built

Designed by Aadarsh ([@aadarsh-jeevan](https://github.com/aadarsh-jeevan)), an electrical and automation engineer, for [Elysian Trails](https://elysiantrails.com)' engineering modules. The models, simulation, code and documents were developed with AI (Claude, by Anthropic) under his direction. The engineering choices, assumptions and checks are his.

## Licence

[CC BY-NC-SA 4.0](LICENSE). You may build, adapt and share this design for non-commercial use, with credit, and share your changes under the same licence. For commercial use, including selling kits, get in touch.
