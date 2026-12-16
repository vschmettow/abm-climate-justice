# Model 20: lasting warming

**This is the frozen base model (9 Dec 2026).** All mechanisms are tested on this file with these settings. Settings are changed only in the sensitivity analysis, one at a time.

## 1. What it is

Model 19 with one new rule: warming follows the highest CO2 in the air reached so far, not the CO2 of this year. When CO2 falls, warming stays where it was.

| Setting | Value | Meaning |
|---|---|---|
| Dmax | starts at D0 | highest D reached so far |

## 2. What changed

One state Dmax. Each year Dmax = max(Dmax, D), and warming is computed from Dmax instead of D. Nothing else.

## 3. Why

After CO2 emissions stop, CO2 in the air falls slowly, but the ocean takes up less heat. The two roughly cancel, so global temperature stays about flat for centuries (zero emissions commitment close to zero; MacDougall et al. 2020, Biogeosciences 17, 2987 to 3016, doi:10.5194/bg-17-2987-2020). Warming only falls with large net negative emissions, which the model does not have. In model 19 warming fell back with CO2: when all countries restrained, warming went to about 0 °C by 2300, which overstated the benefit of every mechanism that works.

## 4. Baseline result

Main horizon: 2026 to 2100 (T = 75, set 14 Dec 2026). The numbers below to 2300 come from the earlier long run and are kept as an outlook.

Seed 100, 2026 to 2300. D peaks in year 163 at 581, then falls to 484. Warming 2.2 °C in 2100, 2.45 °C at the end (model 19: 2.17 °C at the end). Low-income countries drop out from year 72, all 25 by year 230. No country of the other groups drops out.

Wellbeing over the run: 0.94 / 0.79 / 0.60 / 0.26. Fairness measures: utilitarian 0.72, maximin 0.26, gap 0.67, almost the same as model 19. To 2100 the run is identical to model 19 (CO2 still rising).

## 5. Limitations

No net negative emissions, so warming can never fall. The small extra warming or cooling after emissions stop (zero emissions commitment, a range around zero) is set to zero. Warming cannot fall below today's level (1.36 °C). All limitations of model 19 apply.

## 6. Files

model_20.R, README_model_20.md, data/countries.csv at the top of the repo
