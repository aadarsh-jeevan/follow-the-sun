# Circuit and pin map

**Draft for review.** This is v0.1 of the circuit, plus the v0.2 additions from the simulation. Check every part against its datasheet and have a qualified person review the wiring before power-up.

## Power circuit

```mermaid
flowchart LR
    PV["20 W panel"] --> F1["F1 3 A"] --> M1["M1 INA226<br/>panel"] --> SW["Panel test switch<br/>relay, NC contact (v0.2)"] --> PVT["Controller<br/>PV in"]
    BATT["Controller<br/>BAT"] --> M2["M2 INA226<br/>battery"] --> F2["F2 5 A<br/>at the battery"] --> ISO["Master<br/>isolation switch"] --> B["LiFePO4 12.8 V 6 Ah<br/>with BMS"]
    LOAD["Controller<br/>LOAD out"] --> M3["M3 INA226<br/>load"] --> LAMP["3 W LED lamp"] --> Q1["MOSFET Q1"] --> GND(("Common<br/>ground"))
    M3 --> RL["15 Ω 50 W test load (v0.2)"] --> Q2["MOSFET Q2"] --> GND
    ISO --> F3["F3 1 A"] --> BUCK["12 V to 5 V buck"] --> ESP["ESP32 logger"]
```

How to read it:

- The panel's positive goes through fuse **F1** and measuring point **M1**, then the panel test switch, into the controller's PV terminal.
- The controller's battery terminal goes through **M2**, fuse **F2** (as close to the battery as possible) and the master isolation switch to the battery.
- The controller's load output goes through **M3** to the lamp and the test load. Each has a MOSFET on its negative side, so the ESP32 switches them.
- The logger takes its supply from the battery side of the isolation switch, through **F3** and a 5 V buck converter. Turning the switch off shuts down everything.
- All negatives meet at one common ground point.

## ESP32 pin map

| Signal | ESP32 pin | Connects to | Notes |
| --- | --- | --- | --- |
| I2C data (SDA) | GPIO21 | M1, M2, M3, light sensor, clock | One shared bus; 4.7 kΩ pull-ups (often already on the modules) |
| I2C clock (SCL) | GPIO22 | Same | |
| I2C addresses | — | M1 0x40, M2 0x41, M3 0x44, BH1750 0x23, DS3231 0x68 | Set M2 and M3 with each INA226 module's A0/A1 pads |
| 1-Wire | GPIO4 | Both DS18B20 temperature probes | One 4.7 kΩ pull-up to 3.3 V |
| SPI clock / MISO / MOSI / CS | GPIO18 / 19 / 23 / 5 | microSD card module | 3.3 V logic |
| Lamp (Q1 gate) | GPIO25 | MOSFET gate | 100 Ω in series, 100 kΩ to ground so the lamp stays off at boot |
| Test load (Q2 gate) | GPIO26 *(proposed)* | MOSFET gate | Same gate network as the lamp |
| Panel test switch | GPIO27 *(proposed)* | Relay module input | Check it triggers from 3.3 V |
| Power in | 5V pin | Buck converter output | Set the buck to 5.0 V before connecting |

## Five checks on the bench

1. **Pick a common-negative charge controller.** Many cheap PWM controllers switch the negative side, so their panel, battery and load negatives are not joined. That would break the measurements and could short through the logger. Test it before buying: unpowered, PV−, BAT− and LOAD− should all show continuity to each other.
2. **Change the shunt on the INA226 modules.** Most modules come with a 0.1 Ω shunt, which saturates at about 0.8 A. Fit a 0.02 Ω shunt (good to about 4 A) and set that value in the code.
3. **Measure on the positive side.** All three INA226s are high-side, so the common ground stays clean.
4. **Wire sizes.** About 1.5 mm² for the panel, battery and load runs; thin hook-up wire for the sensors, kept away from the power wires.
5. **Keyed connectors** (XT60 or Anderson style) on the panel and battery leads, so nothing can be plugged in backwards.

## v0.2 additions from the simulation

- **3 W lamp** instead of 5 W, all night.
- **Daytime test load:** a 15 Ω, 50 W resistor switched by a MOSFET. The ESP32 turns it on once the battery is full, so sunshine that would be wasted runs the experiments (heat loss, shading, I-V curve). It dissipates about 12 W, so mount it on an aluminium plate outside the sealed box.
- **Panel test switch:** a relay in the panel's positive line, after M1, that opens for about one second every 10 minutes so M1 reads the open-circuit voltage. Use the normally-closed contact, so the panel stays connected if the logger fails.
- **Smart logger firmware:** deep sleep between one-minute readings. Below 11.8 V it drops to one reading every 10 minutes, and returns to normal above 12.8 V.
- **BH1750 at MTreg 31**, or it saturates in bright sun.
