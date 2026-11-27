# Model 15: restraining cost as a falling share

## 1. What it is

Model 14 with a new restraining cost. A country that restrains pays a share of its wellbeing. The share is highest in the first year and halves with every year the country has restrained, so most of the cost is paid in the first few years (building clean energy) and little after that. The three poorer groups pay twice the share of high income, as before.

cost this year = cG[group] · spread · 0.5^(years restrained / hl) · wellbeing

| Setting | Value | Meaning |
|---|---|---|
| ctot | 0.02 | total cost over all years, world average, share of wellbeing |
| hl | 1 | half-life in years restrained |
| m | 2 | poorer groups pay twice the share of high income |
| cG | 0.74% / 1.48% / 1.48% / 1.48% | first-year cost: high, upper middle, lower middle, low |

With hl = 1, half of the total is paid in year 1 and 97% within 5 years. The years restrained are counted in total and never reset: what a country has built stays built.

## 2. What changed

The fixed cost c = 0.1 is replaced by ctot, hl and a counter of years restrained per agent. The rule "cannot afford to restrain" is removed, because a share can always be paid. m and the cost spread sc stay.

## 3. Why

The fixed cost hit the poorest far harder than intended: with the real income gap, low income paid 31.7% of its wellbeing a year and high income 0.24%, a ratio of 131 instead of 2. As a share, the ratio is exactly m = 2. The size comes from IPCC AR6 WG3 (SPM C.12.2): pathways to 2 °C leave world GDP 1.3 to 2.7% lower in 2050; ctot = 2.0% is the middle. The cost is front-loaded because clean energy needs large investment first and is cheap to run later (IEA Net Zero Roadmap 2023). m = 2 follows the cost of capital (IEA 2024). The half-life has no direct source and is swept.

## 4. Baseline result

Seed 100, T = 100, damage type growth. Restraint falls from 47% in year 1 to 30% in year 2 and then stays around 30 to 36% to year 100. Nobody drops out. D peaks at 346 in year 56. Share of start wellbeing left at year 100: high 59%, upper middle 58%, lower middle 27%, low 27%. Fees paid over the run: 1 to 2% of start wellbeing.

**Warning: the restraint that survives is an artefact of the copying rule.** Countries copy the neighbour with the best absolute payoff. Now that damage and cost are shares, a poorer neighbour always loses less in absolute terms, so it is copied whatever it does, and strategies drift instead of being selected. In a test where countries compare the share of their own wellbeing lost, restraint falls to the 1.5% of accidental restraint by year 5, D peaks at 401, and the lower groups keep 18%. The copying rule needs to compare shares (next model).

## 5. Limitations

The half-life has no source. The IPCC cost is for the whole world on a 2 °C path, not one country going to zero, so it likely understates the cost per restraining country. Learning is per country only; in reality costs fall worldwide as more countries adopt. The cost falls to zero, not below, although running costs may end up below today's. Accidental restraint also counts toward the counter. Outside finance for poorer countries is left to the mechanisms.

## 6. Files

model_15.R, README_model_15.md, data/countries.csv at the top of the repo
