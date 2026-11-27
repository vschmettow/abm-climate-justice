# Model 11: four groups

## 1. What it is

Model 10 with four groups instead of two. The groups are the four World Bank income classes. Each group has a share of the agents and a start level of wellbeing. The level is the income per person in that class. Everything else is as in model 10.

| Group | Class | Countries | Share | Agents | Income per person (US$) | Start wellbeing |
|---|---|---|---|---|---|---|
| 1 | high income | 64 | 33% | 65 | 52,957 | 24.7 |
| 2 | upper middle | 58 | 30% | 59 | 10,938 | 5.1 |
| 3 | lower middle | 47 | 24% | 47 | 2,488 | 1.2 |
| 4 | low income | 25 | 13% | 25 | 811 | 0.38 |

Shares: number of UNFCCC countries per class. The World Bank classifies 218 economies (July 2026). 24 of them are not Parties to the UNFCCC (22 high-income territories such as Hong Kong, Puerto Rico, Greenland, Bermuda; Taiwan; Kosovo) and are left out. That leaves 194 countries. Three Parties have no World Bank class (Cook Islands, Niue, Holy See).

Levels: GNI per capita per class, Atlas method, 2025 (World Bank). Start wellbeing = r0 · level / mean level, so the mean over all agents stays at r0 = 10 and only the ratios between groups come from the data (65 : 13.5 : 3.1 : 1). The wellbeing spread (sigma) and the cost spread (sc) apply inside each group as before.

Restraining cost: group 1 pays the low cost, groups 2 to 4 pay m = 2 times that (0.06 and 0.12, mean 0.1).

## 2. What changed

pA and k are replaced by two vectors, pG (shares) and lev (levels). rA, rB and cA, cB become rG and cG, one value per group. The group map holds values 1 to 4. The output tracks four groups instead of two.

## 3. Why

Two groups (rich and poor) hide the middle. Income classes are used instead of negotiating blocs because blocs overlap (one country can sit in several) and mix income levels, so countries would have to be assigned by hand. Income classes are non-overlapping and are defined by income per person, which is what wellbeing stands for here.

## 4. Baseline result

The three lower groups collapse fast. Low income: all out by year 4. Lower middle: all out by year 16. Upper middle: out between years 13 and 38. High income: first agent out in year 65, 80% still active at year 100. D peaks at 339 in year 36.

The high-income group starts with 81% of total wellbeing and so produces about 81% of the emissions.

The gap between groups is now about 65 to 1 (it was 4 to 1). Damage is the same absolute amount for everyone (0.14 a year at the start), so a group that starts with 0.38 is gone within a few years.

## 5. Limitations

Emissions follow income per person and ignore how many people a country has, so a small rich country emits like a large one and the high-income share of emissions (81%) is far above the real one (36%). Population size is added in the next model. The levels are class averages per person and still include the territories. Damage is absolute and was sized for a 4 to 1 gap. Cost rule for four groups (group 1 vs the rest) is a simple reading of advanced vs emerging and developing economies.

## 6. Files

model_11.R, README_model_11.md
