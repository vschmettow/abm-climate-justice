# Results

Tables written by the run scripts in mechanisms/. One row per run. Nothing here is edited by hand.

| File | Made by | What it holds |
|---|---|---|
| baseline.csv | mechanisms/run_baseline.R, 14 Dec 2026 | the base model (model 20) without a mechanism, seeds 100 to 109, one row per seed |
| trial_carbon_tax.csv | mechanisms/run_trial.R, 14 Dec 2026 | carbon tax M01 at 16 rates (0 to 200 US$ per tonne, plus 60 as the European reference), seeds 100 to 109, one row per run (160 rows) |
| baseline_b.csv | mechanisms/run_baseline_b.R, 14 Dec 2026 | growth variant (model 20b, exploratory) without a mechanism, seeds 100 to 109 |
| trial_carbon_tax_b.csv | mechanisms/run_trial_b.R, 14 Dec 2026 | carbon tax M01 on the growth variant (model 20b), same 16 rates and 10 seeds |
| climate_finance.csv | mechanisms/run_climate_finance.R, 15 Dec 2026 | climate finance M02 at 10 rates (0 to 10% of high income countries' income), seeds 100 to 109, one row per run (100 rows) |

## What is tracked and why

The research question asks which mechanisms improve wellbeing, and whether the answer depends on how wellbeing is counted. So every run is scored in several ways at once.

**Wellbeing of one country** is its income per person on the log scale of the UN Human Development Index, between 0 and 1, averaged over the years of the run. A country that is out scores 0 from then on. Each measure is given to 2100 (`_2100`, 75 years, the main horizon). If T in the model file is set longer, a second set for the end of the run is added (for example `_2300`).

| Column | What it is | Why it is tracked |
|---|---|---|
| util | mean wellbeing of all countries | the total. Every country counts the same (utilitarian) |
| util_pop | mean wellbeing weighted by population | the total counted per person, not per country |
| maximin | mean wellbeing of the worst-off income group | the position of the worst-off group (maximin) |
| gap | best group minus worst group | the distance between groups (egalitarian). Lower is more equal |
| worst | wellbeing of the single worst-off country | the worst-off as one country. Depends strongly on the random draw, so read with care |
| bottom10 | mean of the 10% of countries with the lowest wellbeing | the worst-off as a share of countries, whatever their group |
| top10 | mean of the 10% of countries with the highest wellbeing | the best-off, for comparison |
| gap10 | top10 minus bottom10 | the distance between the best-off and worst-off countries, whatever their group |

The group measures (maximin, gap) follow the four income groups of the model. The country measures (worst, bottom10, gap10) show whether a result holds when groups are ignored.

**What happened in the run** (to understand why the measures came out as they did):

| Column | What it is |
|---|---|
| mech, who, basis, dest, theta | the mechanism and its rate. none and 0 for the baseline |
| seed | the random seed |
| restrain_mean, restrain_end | share of countries restraining, mean over the run and in the last year |
| D_peak, D_end | highest CO2 in the air and the value at the end |
| warm_2100, warm_end | warming in 2100 and at the end, °C |
| out_g1 to out_g4 | countries out by the end, per income group (1 = high, 4 = low) |
| out_2100 | countries out by 2100 |
| inc_g1 to inc_g4 | mean income at the end as a share of the start, per group |
| world_inc_end | world income at the end as a share of the start, weighted by population |
| moved | money paid into the mechanism per year as a share of world income, mean over the run. 0 for the baseline |
| d_... | the same measure minus the baseline run with the same seed. Positive d_util and d_maximin are better; negative d_gap is more equal |

Mechanism runs are compared with the baseline run that has the same seed.
