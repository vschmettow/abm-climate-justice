# Model 09: restraining cost spread

## 1. What it is

Model 08 plus one dial, sc: how much the restraining cost scatters inside a group. Each agent gets its group's cost (cA or cB) times a random factor. m = 2 as in model 08.

| Parameter | Value | Meaning |
|---|---|---|
| sc | 0.3 | spread of the restraining cost within a group. 0 = everyone in a group pays the same, as in model 08 |

The factor is exp(rnorm(0, sc) − sc²/2), a lognormal with mean 1, so the group means stay at cA and cB. With sc = 0.3 the rich pay between 0.03 and 0.10, the poor between 0.05 and 0.22. The two groups overlap: some poor agents restrain more cheaply than some rich agents.

## 2. What changed

One parameter, one array (cost), one setup loop that draws each agent's own cost. The act step and the pay step read the agent's own cost instead of its group's cost. The cost is drawn once at the start and stays fixed.

## 3. Why

Inside a group not every agent faces the same cost of restraining. This gives each group a mean and a variance, the same way model 03 did for wellbeing. It allows asking how far apart the two groups' costs must be before the groups differ in wellbeing, and whether a spread inside two groups acts like a third group.

## 4. Baseline result

No change from model 08. Poor first out in year 15, last in year 81. 95% of the rich still active at year 100. D peaks at 361 in year 29. Restraint falls from 47% in year 1 to 2% in year 3.

As in model 08: nobody keeps restraining, so the cost is hardly ever paid, whatever its spread.

## 5. Limitations

sc = 0.3 has no source; it copies the wellbeing spread. To be swept. The cost is not linked to an agent's wellbeing inside a group. No effect until restraining can pay.

## 6. Files

model_09.R, README_model_09.md
