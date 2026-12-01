# Model 17: copying on shares

## 1. What it is

Model 16 with two changes to how countries choose.

- **Copying compares shares.** Each year a country looks at itself and its four neighbours and copies the one that lost the smallest share of its own income. Before, it copied the one that lost the smallest absolute amount.
- **20% start as restrainers** (before: 50%).

| Setting | Value | Meaning |
|---|---|---|
| pinit | 0.2 | share that starts as restrainer |
| sh | computed | share of own income lost this year, used for copying |

## 2. What changed

A new array sh (payoff divided by income before the loss). The copying step compares sh where it compared payoff; the weight w now acts on differences in shares. pinit from 0.5 to 0.2. T = 275 (2026 to 2300).

## 3. Why

Since models 14 and 15, damage and restraining cost are shares of income. Copying still compared absolute amounts. A poorer country always loses less in absolute terms, so it looked best and was copied whatever it did. That kept restraint at about 30% in models 15 and 16 without restraining paying off. Comparing shares compares like with like: a country judges a policy by what it costs relative to its own size.

Start share: about 18% of countries (35 of 194) have falling CO2 emissions while their economies grow (Global Carbon Budget 2025). 50% had no source.

## 4. Baseline result

Seed 100, T = 100. Restraint: 17% in year 1, 1% in year 2, then around 1% (accidental restraint only). Emitting is free and restraining costs most in its first year, so restraint is not copied. Nobody drops out. D rises to 403 in year 64 and is 371 at year 100.

| Group | Income at year 100 / start | Wellbeing over the run |
|---|---|---|
| High | 52% | 0.89 |
| Upper middle | 50% | 0.66 |
| Lower middle | 18% | 0.36 |
| Low | 17% | 0.19 |

Fairness measures: utilitarian 0.60, maximin 0.19, egalitarian gap 0.71 (model 16: 0.61, 0.21, 0.69).

Run to 2300 (w = 1 or 0.25, same result): the lower two groups drop out between years 139 and 143; high and upper middle keep about 30% of their income; D falls back to 98; utilitarian 0.49, maximin 0.06, gap 0.76. Years beyond 100 rest on inputs frozen at today's values.

This is the base to compare mechanisms against: without a mechanism nobody restrains, and the lower-income groups lose most.

## 5. Limitations

Across groups the comparison is not fully like with like: the lower two groups lose 2.5 times the share to damage, so a high-income neighbour looks better to them whatever it does. With w = 0 (own group only) 6% keep restraining. Copying switches on any difference, however small, so a country that has paid the start-up cost can still switch back. The 20% are drawn at random across all groups and emit nothing in year 1, so year-1 emissions are below today's real value. Damage is still about twice too strong (next model).

## 6. Files

model_17.R, README_model_17.md, data/countries.csv at the top of the repo
