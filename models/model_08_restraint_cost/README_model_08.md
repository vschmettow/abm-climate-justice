# Model 08: restraining cost by group

## 1. What it is

Model 07 plus one dial, m: how much more the poor group pays to restrain than the rich group. Group B (poor) pays m times group A (rich). The mean cost over all agents stays at c = 0.1.

| Parameter | Value | Meaning |
|---|---|---|
| m | 2 | cost ratio B to A. 1 = equal, as in model 07 |
| cA | 0.056 | cost of restraining per year, group A (from c, m, pA) |
| cB | 0.111 | cost of restraining per year, group B |

cA = c / (pA + (1 − pA) m), cB = m cA, so pA cA + (1 − pA) cB = c.

## 2. What changed

Three parameter lines (m, cA, cB). In the act step and the pay step each agent uses its own group's cost instead of c.

## 3. Why

The cost of clean energy is not the same everywhere. The cost of capital for clean energy projects in emerging and developing economies is well over twice that in advanced economies (IEA 2024; Ameli et al. 2021; Calcaterra et al. 2024). m = 2 follows that. The mean is held at c so that only the split between groups changes, not the overall cost.

## 4. Baseline result

Almost no change from model 07. Restraint falls from 47% in year 1 to 1% in year 3, as before. Poor first out in year 15, last in year 81 (model 07: 80). 95% of the rich still active at year 100. D peaks at 361.

As expected: nobody restrains after year 3, so the cost of restraining is hardly ever paid. The cost gap only matters once something makes restraining pay.

## 5. Limitations

m = 2 is the gap in the cost of capital, not in the total cost of restraining. Financing is only part of a project's cost, so the real gap is likely smaller. To be swept from 0.5 to 3. One cost per group, no spread inside a group yet.

## 6. Files

model_08.R, README_model_08.md
