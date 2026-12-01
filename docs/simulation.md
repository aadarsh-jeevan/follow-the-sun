# What the simulation found

**The first design would have failed on 116 nights of 2025. Two cheap changes took it to zero.**

Before buying any parts, the whole station was simulated over a full year: every 5 minutes of 2025, on real weather for HSR Layout, Bengaluru (NASA POWER hourly data). The panel model was fitted to a 20 W panel's datasheet. The battery, PWM controller, lamp, logger and each sensor's limits were modelled too.

## The headline

| Design | Nights the lamp went out early | Lowest battery |
| --- | --- | --- |
| First design: 5 W lamp all night, logger always on | 116 | 0% |
| **Recommended: 3 W lamp all night, smart logger** | **0** | **15%** |
| 5 W lamp dusk to midnight, smart logger | 0 | 29% |
| 5 W, smart logger, 12 Ah battery | 11 | 2% |
| 5 W, smart logger, 40 W panel | 2 | 1% |
| 5 W, smart logger, worn battery (70% health) | 365 | 0% |

Night counts come from the 5-minute model; the lowest-battery figures and the midnight row come from the 15-minute interactive version, which agrees with it within about 10%.

The cause: a 77 Wh battery holds about one night's need, with no reserve for a cloudy spell. A bigger battery or panel helps, but a smaller lamp and a logger that sleeps fix it for less.

## Other findings that shaped the kit

- **The battery is full by late morning.** About half the usable sunshine is thrown away. That's why the kit adds a daytime test load: the wasted energy runs the experiments at no cost to the lamp.
- **PWM costs power.** The panel works at about 16.6 W against 19.8 W at its best point. That gap becomes a "PWM vs MPPT" lesson.
- **Heat loss hides in battery mode.** The panel reaches about 46 °C at a typical noon and up to 66 °C. Open-circuit voltage readings every 10 minutes recover the temperature effect (about −72 mV/°C), hence the panel test switch.
- **Sensors need setting up.** A 0.1 Ω INA226 shunt would clip 39% of the energy, so the kit uses 0.02 Ω. The BH1750 saturates in half of daylight minutes at default settings; MTreg 31 fixes it.
- **Faults show up in the data.** Dust is flagged at 5% loss. Shading one cell cuts power by 74%; half a cell by 34%, with a hot spot of about 4.6 W. A loose wire shows as path resistance rising from 0.17 to 0.76 Ω. A worn battery shows in its evening voltage dip (52 vs 155 mΩ).

## The interactive Test Bench

The simulation also runs as an interactive page. Students change the panel, battery, lamp, logger or controller and see the whole year re-run in about a tenth of a second, then design a station that survives with a reserve.

*Link coming soon.*

## Limits

The model is a planning tool. It can't see wiring mistakes, real electrical noise, whether parts physically fit, or cloud flicker shorter than an hour. Temperature coefficients and controller set-points are typical values until confirmed on the real parts. The bench prototype and its first weeks of data are what check the model.
