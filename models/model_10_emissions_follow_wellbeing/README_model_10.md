# Model 10: emissions follow wellbeing

## 1. What it is

Model 09 with one rule changed: an emitter no longer adds a fixed amount of CO2. It adds in proportion to its current wellbeing.

emission of an agent = alpha · wellbeing / r0

| Parameter | Value | Meaning |
|---|---|---|
| alpha | 0.05 | emission per year of an emitter with mean wellbeing r0 = 10 |

That is 0.005 per unit of wellbeing. At the start a rich agent (25) adds 0.125 a year, a poor agent (6.25) adds 0.031. The rich are 20% of the agents and produce half of the emissions. Total emissions in year 1 are the same as in model 09, because mean wellbeing is r0.

## 2. What changed

One line in the commons step: the sum of the emitters' wellbeing replaces the count of emitters. No new parameter.

## 3. Why

Wellbeing stands for GDP, and emissions rise with GDP. Across 80 countries, 10% more income per head goes with about 8% more emissions (Liddle 2015). Emissions also fall when output falls (2009 financial crisis, 2020 lockdowns: Peters et al. 2012, Le Quéré et al. 2020), so the rule uses current wellbeing. The link is set to 1 to 1: that is what it was before rich countries began to decouple (Cohen et al. 2018), and decoupling is partly the result of climate policy (Eskander and Fankhauser 2020), which enters this model only through mechanisms.

## 4. Baseline result

The commons grows more slowly, because agents emit less as damage lowers their wellbeing. D peaks at 320 in year 25 (model 09: 361 in year 29). Half of the poor are out by year 32 (model 09: year 29). One poor agent is still active at year 100. First rich agent out in year 92 (model 09: 72), 97% of the rich active at year 100.

The poor still collapse. The damage feeds back on emissions, but too weakly to save them.

## 5. Limitations

1 to 1 overstates the link for rich countries today (income elasticity 0.6 to 0.7 in OECD countries, Liddle 2015). No decoupling over time. To be swept with an exponent from 0.5 to 1.5. Emissions counted where they happen (territorial).

## 6. Files

model_10.R, README_model_10.md
