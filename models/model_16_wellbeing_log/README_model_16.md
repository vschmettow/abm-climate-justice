# Model 16: wellbeing on a log scale

## 1. What it is

Model 15 with the same dynamics. What changes is how wellbeing is read. Each country's number is its income per person (GNI per capita, held flat). Wellbeing is read from it every year on a log scale, using the income index of the UN Human Development Index:

wellbeing = (ln(income per person in US$) − ln 100) / (ln 75,000 − ln 100), between 0 and 1

A country that is out scores 0. The three fairness measures are scored on wellbeing averaged over the run.

| Setting | Value | Meaning |
|---|---|---|
| k | 2,145 | US$ per person per model unit (the mean country has 10 units) |
| hlo, hhi | 100, 75,000 | HDI goalposts, US$ per person |

## 2. What changed

New: k, hlo, hhi, arrays well (wellbeing this year) and cum (averaged over the run), a step 5 that computes wellbeing, a sixth plot panel (wellbeing), and the three fairness measures printed at the end. The old "wellbeing" panel now shows income per person. Nothing in steps 1 to 4 changed, so every run is identical to model 15.

## 3. Why

Wellbeing in this thesis means objective, material wellbeing: what a country's people have and are able to do. It is not happiness. Income per person is the resource that carries it. Wellbeing rises with the log of income, not with income itself: each extra dollar adds less (UNDP Human Development Report technical notes; Stevenson and Wolfers 2008, 2013). Read directly, high-income countries would be 65 times as well off as low-income ones; on the log scale the gap is 0.95 to 0.32. The HDI income index is a standard, citable formula and stays between 0 and 1.

## 4. Baseline result

Seed 100, T = 100. Dynamics as in model 15.

| Group | Wellbeing year 1 | Wellbeing year 100 | Averaged over the run |
|---|---|---|---|
| High | 0.94 | 0.86 | 0.90 |
| Upper middle | 0.70 | 0.62 | 0.66 |
| Lower middle | 0.48 | 0.28 | 0.38 |
| Low | 0.30 | 0.11 | 0.21 |

Fairness measures: utilitarian (mean of all countries) 0.61; maximin (worst group) 0.21, low income; egalitarian (best minus worst group) 0.69.

On the log scale the lower groups lose much more wellbeing than the upper ones: the same share of income lost costs more wellbeing at the bottom.

## 5. Limitations

The UNDP applies the formula to GNI per capita in PPP dollars; here it is applied to Atlas US$, so the values are not the official UNDP index. Wellbeing only covers the material part: health, education, social and subjective aspects are not included. Countries count equally, not by population. Model 15's copying artefact (restraint drifting at about 30%) is still in the dynamics.

## 6. Files

model_16.R, README_model_16.md, data/countries.csv at the top of the repo
