# One by one models

Each model here is the bare model plus exactly one change. Nothing else from the other models.
The main lineage in models/ stacks the changes. This folder shows what each change does on its own.

| Model | Adds to bare | Result (seed 100) |
|---|---|---|
| 00 bare | nothing | all out year 29 |
| 01 wealth gap | k = 4 | poor out 17, rich 41 |
| 02 group share | pA = 0.2 | no effect, all out 29 |
| 03 wealth spread | sigma = 0.3 | out between year 16 and 49 |
| 04 choice | pinit 0.5, prand 0.01 | restraint gone by year 3, all out 29 |
| 05 sink | s0 0.045, D_half 200 | all out 40 |
| 06 clustering | h = 1 | no effect, all out 29 |
| 07 copying weight | w = 0 | no effect, all out 29 |

Changes with no effect alone (02, 06, 07) only act once groups differ or agents can choose.
