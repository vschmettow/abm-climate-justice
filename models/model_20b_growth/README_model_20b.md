# Model 20b: growth (exploratory variant, not the base)

**A side branch of model 20, made 14 Dec 2026 to see how much growth changes. Model 20 stays the frozen base.**

## 1. What it is

Model 20 plus growth. At the start of each year every country's income per person grows at the rate of its group.

| Setting | Value | Meaning |
|---|---|---|
| gr | 1.6% / 3.7% / 3.5% / 0% | growth per year: high / upper middle / lower middle / low income |

## 2. What changed

One line at the start of each year: income times (1 + gr of the group). Nothing else.

## 3. Why

To see whether leaving growth out changes the results. Rates: World Bank GDP per capita growth, mean of 2015 to 2024 per income group. Low income is set to 0 (the data mean is -0.5%, partly because countries move between groups).

## 4. Baseline result (10 seeds, to 2100)

Income in 2100 compared with the start: 2.6 / 11.8 / 7.1 / 0.46 times. Emissions grow with income (no decoupling), so warming reaches 5.4 °C by 2100 (model 20: 2.2 °C) and 5.3 low-income countries drop out (model 20: 0.7). Utilitarian 0.88, maximin 0.45, gap 0.55.

## 5. Limitations

No decoupling: emissions grow one to one with income, which overstates warming. Growth does not depend on emitting or restraining. Growth rates are fixed for 75 years.

## 6. Files

model_20b.R, README_model_20b.md. Mechanisms on this variant: mechanisms/mech_b.R, run_baseline_b.R, run_trial_b.R; results in results/baseline_b.csv and results/trial_carbon_tax_b.csv.
