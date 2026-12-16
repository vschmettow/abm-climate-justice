# Mechanisms

Mechanisms are tested on the frozen base model (models/model_20_lasting_warming/model_20.R). The base is never changed here. A mechanism is one extra step on top of it.

## Files

| File | What it is |
|---|---|
| run_baseline.R | runs the base model as it is with seeds 100 to 109 and writes results/baseline.csv. Done |
| mech.R | the base model plus one mechanism step (3b). Four settings choose the mechanism: who, basis, dest, theta. With theta = 0 it gives exactly the base model (checked). To try a mechanism by hand: set theta in this file and run it |
| run_trial.R | the carbon tax for 16 rates (0 to 200 US$ per tonne, plus 60 as the European reference) and 10 seeds. Writes results/trial_carbon_tax.csv |
| run_climate_finance.R | climate finance M02 for 10 rates and 10 seeds. Writes results/climate_finance.csv |
| mech_b.R, run_baseline_b.R, run_trial_b.R | the same on the growth variant (models/model_20b_growth, exploratory, not the base) |
| run_all.R (planned) | all mechanisms, all rates, all seeds. Writes one row per run to results/ |

## What a mechanism is

Three choices and one rate.

| Part | Question |
|---|---|
| who | who pays |
| basis | what the amount is based on |
| dest | where the money goes |
| theta | the rate. The one number that is swept |

Payments and receipts come out of this year's income. They change wellbeing in that year and what a country compares when it copies. They do not lower the income of later years, unlike climate damage and the cost of restraining.

## Catalogue

One row per mechanism. Status: planned, run, in thesis.

| ID | who | basis | dest | formula | real-world example | status |
|---|---|---|---|---|---|---|
| M01 | 4 every country that emits | 3 tonnes of CO2 emitted | 1 taken out | pay = theta · tonnes emitted. theta in US$ per tonne | carbon tax, revenue not returned | run (trial) |
| M02 | 1 high income countries | 1 own income | 3 lower middle and low income, equal per person | pay = theta percent of income; received = all money paid / people in lower middle and low income | climate finance from rich to poor (COP29 goal: 300 bn US$ a year by 2035) | run (trial) |
