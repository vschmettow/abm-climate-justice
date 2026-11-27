# Model 13: real population sizes

## 1. What it is

Model 12 with real population sizes. Each agent now stands for one of the 194 countries, with its own number of people. Population is used for one thing only: emissions.

emission of an agent = wellbeing per person · people · CO2 per dollar of its class

| Piece | Where it comes from |
|---|---|
| wellbeing per person | the agent's own number, as before (class level times spread) |
| people | population of that country in 2025 (World Bank), read from data/countries.csv |
| CO2 per dollar | one value per income class: 0.19 / 0.61 / 0.68 / 0.37 kg per US$ (class CO2 2024 over class GDP 2024, World Bank) |

Emissions are scaled so that total emissions in year 1 are the same as before. Population stays fixed for the whole run. Wellbeing, damage, restraining cost and copying do not use it.

The grid has 196 cells and there are 194 countries, so two cells stay empty.

## 2. What changed

The model reads data/countries.csv (country, income class, population). Each cell gets one country. The emission factor of an agent is its population times the CO2 per dollar of its class, replacing the class average of model 12. The group sizes are now exactly 64 / 58 / 47 / 25.

## 3. Why

In model 12 every country of a class emitted the class average. But the averages are carried by a few giants: China produces two thirds of the emissions of the upper middle class, India two thirds of the lower middle class, the United States one third of the high-income class. With real populations a large country emits a lot and a small one little.

Shares of emissions at the start (seed 100): high income 33%, upper middle 54%, lower middle 13%, low income 0.5% (real: 36 / 51 / 12 / 0.6%). China 28% (real 33%), United States 9% (real 12%), India 7% (real 8%). The five largest emitters produce 53% of the total.

## 4. Baseline result

Close to model 12 for the groups: low income all out by year 4, lower middle by year 16, upper middle between years 17 and 66 (model 12: 14 to 47). High income: first agent out in year 87, 97% still active at year 100 (model 12: 100%). D peaks at 298 in year 19 and is 128 at year 100.

What is new is that single countries matter. India goes out in year 9, Indonesia in year 29, China in year 41, Brazil in year 43. The United States stays active. Each exit of a large emitter takes a visible share of emissions with it.

## 5. Limitations

A country's wellbeing is still its class level times a random spread, not its real income, so China's or the United States' share of emissions depends on the draw (here China drew above its class average). CO2 per dollar is one value per class. The result now depends more on the seed, because a few agents carry most of the emissions. Population 2025, CO2 and GDP 2024.

## 6. Files

model_13.R, README_model_13.md, and data/countries.csv at the top of the repo
