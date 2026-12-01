# Model 18: the numbers put straight

Frozen as the base on 30 Nov 2026 and replaced the same day by model 19, which adds the poverty line as the floor.

## 1. What it is

Model 17 with three calibration fixes. The rules are the same; the numbers behind them now match their sources.

1. **Damage is sized through warming.** CO2 in the air is turned into degrees of warming, and each degree costs a share of income per year, taken from Burke, Hsiang and Miguel (2015).
2. **CO2 per dollar uses GNI**, the same kind of dollar as the income levels (before: GDP).
3. **Wellbeing uses income in PPP dollars**, as the UN Human Development Index does (before: plain US$).

| Setting | Value | Meaning |
|---|---|---|
| Tnow | 1.36 | warming today, °C above pre-industrial (human-induced, 2024) |
| Tb | 0.9 | warming in the reference climate of the damage estimate (around 2010) |
| Dpre | 503 | pre-industrial CO2 in the air in units of D (278 ppm) |
| cb | 0.0017 | share of income lost per year per °C above Tb (losses stay) |
| cd | 0.00344 | level type only: share lost this year per °C squared (DICE-2023) |
| dirt | 0.194 / 0.613 / 0.673 / 0.392 | kg CO2 per US$ of GNI per class, 2024 |
| ppp | 1.32 / 2.31 / 4.33 / 3.27 | PPP dollars per US$ per class, 2025 |
| T | 275 | 2026 to 2300 |

warming = Tnow · ln(1 + D / Dpre) / ln(1 + D0 / Dpre)

share lost per year = cb · (warming − Tb) · v[group] / mean v

## 2. What changed

The damage line and its settings (sd removed; Tnow, Tb, Dpre, cb, cd, vbar added), the CO2 per dollar vector, a PPP factor in the wellbeing step, warming recorded each year (dashed line in the commons panel) and printed for 2100 and the end.

## 3. Why

In models 14 to 17 the damage size was set by a rough shortcut and came out about twice too strong: the world lost about half of its income by 2100 at about 2 °C, while Burke et al. (2015) find about 23% by 2100 under unmitigated warming of more than 4 °C. Now the size follows from their result: 23% lost by 2100 when warming rises from the 2010 level to about 4.4 °C gives 0.17% of income per year per °C. Warming follows the logarithm of CO2 in the air, scaled to today's 1.36 °C (Forster et al. 2025). The damage factor v is divided by its income-weighted mean so that the world average stays at the literature value.

GNI for CO2 per dollar and PPP for the wellbeing index remove two mismatches between the data and the formulas they feed.

## 4. Baseline result

Seed 100. Restraint about 1%. Nobody drops out. D rises to 500 by 2100, peaks at 579, and is 491 in 2300. Warming 2.2 °C in 2100 and in 2300.

| | 2100 | 2300 |
|---|---|---|
| World income left (weighted by people) | 88% | 54% |
| High / upper middle income left | 92% / 88% | 58% / 56% |
| Lower middle / low income left | 75% / 72% | 24% / 23% |

World loss by 2100 is 12% at 2.2 °C, in line with Burke et al. for that much warming.

Wellbeing over the run: 0.94 / 0.79 / 0.60 / 0.39. Fairness measures over the run: utilitarian 0.74, maximin 0.39, gap 0.55. To 2100 only: 0.79, 0.47, 0.50.

Level type (DICE): world loss 3% by 2100; D keeps rising to 958, warming 3.4 °C by 2300.

## 5. Limitations

Tb = 0.9 and the 4.4 °C used to size cb are read from the literature by hand and should be checked against the paper; cb is swept. Warming follows CO2 in the air, so it would fall if D fell; real warming would persist. The world total of emissions includes CO2 from land use, the split between groups uses fossil CO2 only. CO2 per dollar is for 2024 (2025 not published). The PPP factor is per class and in current dollars; the UN uses 2021 dollars. Years after 2100 rest on inputs frozen at today's values.

## 6. Files

model_18.R, README_model_18.md, data/countries.csv at the top of the repo
