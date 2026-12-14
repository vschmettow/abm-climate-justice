# One by one models

Each model here is the bare model plus exactly one change. Nothing else from the other models.
The main lineage in models/ stacks the changes. This folder shows what each change does on its own.

| Model | Adds to bare | Result (seed 100) |
|---|---|---|
| 00 bare | nothing | all out year 29 |
| 01 wellbeing gap | k = 4 | poor out 17, rich 41 |
| 02 group share | pA = 0.2 | no effect, all out 29 |
| 03 wellbeing spread | sigma = 0.3 | out between year 16 and 49 |
| 04 choice | pinit 0.5, prand 0.01 | restraint gone by year 3, all out 29 |
| 05 sink | s0 0.045, D_half 200 | all out 40 |
| 06 clustering | h = 1 | no effect, all out 29 |
| 07 copying weight | w = 0 | no effect, all out 29 |
| 08 restraining cost by group | m = 2 | no effect, all out 29 |
| 09 restraining cost spread | sc = 0.3 | no effect, all out 29 |
| 10 emissions follow wellbeing | no new parameter | all out 33 |
| 11 four groups | World Bank classes, shares and levels | out in years 3, 7, 21, 62 |
| 12 emissions per group from data | real CO2 per country per class | no effect, all out 29 |
| 13 real population sizes | population per country from data/countries.csv | no effect, all out 29 |
| 14 damage as a share | v = 1 / 2.5, floor 10%, level or growth | level: nobody out; growth: B out 57, A 90 |
| 15 falling restraining cost | share of wellbeing, total 2%, half-life 1 year | no effect, all out 29 |
| 16 wellbeing on a log scale | HDI income index read-out, three fairness measures | read-out only, all out 29 |
| 17 copying on shares | copy the smallest share lost | no effect, all out 29 |
| 18 damage sized through warming | 0.17% a year per deg C, v = 1 / 2.5, floor 10% | nobody out; A 8.3, B 6.2 at year 100 |
| 19 poverty line as the floor | out below 3 dollars a day | all out 28 |
| 20 lasting damage | damage follows the highest D so far | no effect, all out 29 |

Changes with no effect alone (02, 06, 07, 08, 09, 12, 13, 15, 17, 20) only act once groups differ or agents can choose.
