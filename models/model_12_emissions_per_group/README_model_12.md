# Model 12: emissions per group from data

## 1. What it is

Model 11 plus real emissions per group. In model 11 an agent's emissions followed its wellbeing (income per person) alone, so a country in the high-income class emitted 65 times more than one in the low-income class. Here a country of each class starts with the real average CO2 of its class. After that its emissions follow its own wellbeing one to one, as before.

emission of an agent = alpha · factor of its group · wellbeing

| Group | Class | Class CO2 2024 (Mt) | Countries | CO2 per country (Mt) | Start emission in the model |
|---|---|---|---|---|---|
| 1 | high income | 13,597 | 64 | 212 | 0.054 |
| 2 | upper middle | 19,522 | 58 | 337 | 0.086 |
| 3 | lower middle | 4,634 | 47 | 99 | 0.025 |
| 4 | low income | 224 | 25 | 9 | 0.002 |

Class CO2: World Bank (CO2 emissions excluding land use, 2024). CO2 per country is the class total over the number of UNFCCC countries. The model values are scaled so that the mean country emits alpha = 0.05 and total emissions in year 1 are the same as in model 11.

Shares of emissions at the start: high income 36%, upper middle 51%, lower middle 12%, low income 0.6%. These are the real shares of the classes in 2024.

## 2. What changed

One vector eG (four values) and its scaling line. In the commons step each emitter's wellbeing is multiplied by its group's factor. No change to anything else.

## 3. Why

Income per person alone gets emissions wrong for two reasons, and this step corrects both at once.

Population. A country's emissions follow the size of its whole economy, which is income per person times the number of people. Countries in the middle classes have on average more people (about 53 and 63 million) than high-income countries (about 22 million).

CO2 per dollar. A dollar of GDP causes about three times more CO2 in middle-income economies (0.61 and 0.68 kg) than in high-income ones (0.19 kg).

Income per person times population times CO2 per dollar is the CO2 of a country, so the real CO2 per country of each class covers both. Wellbeing stays the agent's only number that changes; the factor is a fixed setting per group. The factors are frozen at today's values: what has already happened is in the starting point, and any further fall has to come from a mechanism.

## 4. Baseline result

Compared with model 11: D peaks much lower and earlier (299 in year 17, was 339 in year 36) and falls to 132 by year 100 (was 228). High income: nobody goes out, 100% active at year 100 (was 80%). Upper middle: out between years 14 and 47 (was 13 to 38). Lower middle: all out by year 16. Low income: all out by year 4.

Half of the emissions now come from the upper middle group. When it collapses, emissions fall, the commons recovers, and the high-income group survives in full.

## 5. Limitations

Every country gets its class average. China alone produces two thirds of the emissions of the upper middle class and counts here like any other country of that class. The differences in CO2 per dollar have several causes (energy mix, share of industry, price levels, production moved abroad); they are taken as given. Emissions counted where they happen (territorial). CO2 data 2024, income levels 2025.

## 6. Files

model_12.R, README_model_12.md
