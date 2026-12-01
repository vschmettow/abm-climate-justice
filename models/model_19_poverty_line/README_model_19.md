# Model 19: the poverty line as the floor

**This is the frozen base model (30 Nov 2026).** All mechanisms are tested on this file with these settings. Settings are changed only in the sensitivity analysis, one at a time.

## 1. What it is

Model 18 with a new rule for when a country is out. A country is out when its income per person falls below the international extreme poverty line: 3 dollars per person per day (World Bank, 2021 prices), which is 1,095 dollars a year. Before, a country was out when it fell below 10% of its own start level.

| Setting | Value | Meaning |
|---|---|---|
| pl | 3 · 365 = 1,095 | poverty line, PPP dollars per person per year |

Income per person in PPP dollars = model number · k · ppp[group], the same conversion as for wellbeing.

## 2. What changed

fl is replaced by pl, and the check in the pay step compares income per person in PPP dollars with pl. Nothing else.

## 3. Why

The 10% floor had no source and was almost never reached. The poverty line is a real, published threshold and the same for every country. Reading: when the average person in a country lives in extreme poverty, the country has lost its capacity to act on the climate. A floor relative to a country's own start let a rich country fall much further in absolute terms than a poor one.

## 4. Baseline result

Seed 100, 2026 to 2300. As model 18 for three groups. New: low-income countries drop out. The first one in year 72, 15 of 25 by year 175, all 25 by year 232. No country of the other three groups drops out. Low-income countries start at 2,559 PPP dollars on average (lowest 1,420).

D, warming and world income are as in model 18 (warming 2.2 °C in 2100; world income left 88% in 2100, 54% in 2300), since low-income countries emit very little.

Wellbeing over the run: 0.94 / 0.79 / 0.60 / 0.26. Fairness measures: utilitarian 0.72, maximin 0.26, gap 0.67 (model 18: 0.74, 0.39, 0.55). To 2100 only: 0.79, 0.47, 0.50.

## 5. Limitations

The poverty line is defined for a person's daily consumption; here it is applied to a country's average income per person, which is higher than what the typical person consumes. The line is in 2021 dollars, the incomes in current PPP dollars. A country's start income is its class level times a random spread, so which low-income countries go first depends on the draw. Countries that are out stop emitting and are scored with wellbeing 0. All limitations of model 18 apply.

## 6. Files

model_19.R, README_model_19.md, data/countries.csv at the top of the repo
