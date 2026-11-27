# Model 14: damage as a share of wellbeing

## 1. What it is

Model 13 with a new damage rule. Each country loses a share of its wellbeing each year. The share grows with the square of D, and the two lower income groups lose 2.5 times the share of the two upper groups. A country is out when its wellbeing falls below 10% of its own start level.

share lost this year = sd · v[group] · (D / D0)²

| Setting | Value | Meaning |
|---|---|---|
| v | 1 / 1 / 2.5 / 2.5 | damage factor: high, upper middle, lower middle, low income |
| sd | 0.006 (level) or 0.0035 (growth) | share lost per year at today's D with factor 1 |
| dtype | 2 = growth (base), 1 = level | how damage works (below) |
| fl | 0.1 | floor: out below 10% of own start wellbeing |

Two damage types, switched with dtype:
- **Growth (2), the base.** Income per person is held flat (no economic growth), and each year's damage lowers it for good, so the next year starts lower. This follows the finding that warming has lasting effects on income (Burke, Hsiang and Miguel 2015; Diffenbaugh and Burke 2019).
- **Level (1), like DICE, a variant.** The loss is a share of this year's wellbeing only and is not carried over. If D falls, wellbeing comes back. Restraining costs still add up.

Whether damage is lasting or one-year is not settled by the data (Newell, Prest and Sexton 2021), so the level type is kept as a sensitivity check.

## 2. What changed

The damage line (was the same absolute amount dg · D² for everyone), the elimination check (was wellbeing at zero), new settings v, sd, dtype, fl. Plot colours are now four colours from the magma colour map, brightest for high income, darkest for low income.

## 3. Why

With the same absolute damage for all, low-income countries lost over a third of their wellbeing a year and were gone by year 4. Climate-economy models give damage as a share of output (DICE-2023). Poorer countries lose a bigger share in every empirical study, mainly because they tend to be hotter (Burke, Hsiang and Miguel 2015). The model has no temperature, so the income group carries this. In the regional version of DICE (RICE), Africa and India lose about 2.5 times the share of rich regions, while China and Latin America lose about the same as rich regions; hence 1 for the upper two groups and 2.5 for the lower two.

Size of sd. Level: DICE-2023 gives 3.1% of output at 3 °C, rising with the square of warming, so about 0.6% at today's warming. Growth: sized so that a yearly loss at today's D removes about 23% of world income by year 75, the order of Burke et al. (2015) for 2100.

Floor: a country that has lost most of its wellbeing has lost its capacity to act (debt and vulnerability spiral). The value 10% has no source and is swept.

## 4. Baseline result

Seed 100, T = 100. Share of each group's start wellbeing left at year 100 (countries that dropped out count as 0).

| | Level (DICE, variant) | Growth (base) |
|---|---|---|
| High income | 97%, none out | 51%, none out |
| Upper middle | 93%, none out | 49%, none out |
| Lower middle | 77%, none out | 12%, 32% out from year 57 |
| Low income | 52%, 16% out from year 33 | 11%, 28% out from year 11 |
| D | rises all run, 576 at year 100 | peaks 396 in year 65 |

Level: damage is small (a few %), nobody drops out from damage, so emissions never fall and D keeps rising. The losses of the lower groups come mostly from the restraining fee, not from damage: low income paid 43% of its start wellbeing in fees, lower middle 17%. Growth: damage drives the losses; the lower groups fall to about a tenth of their start.

## 5. Limitations

The factor 2.5 is mapped by hand from RICE regions to income classes; the RICE table is from a preprint and still to check against the model files. No temperature, so rich countries cannot gain from warming. Damage is smooth, not in shocks; small island states are not treated separately. The restraining cost is still a fixed amount, which is now the main thing that hurts the poorest. The floor value has no source. Copying compares absolute payoffs, and a richer neighbour now loses more in absolute terms.

## 6. Files

model_14.R, README_model_14.md, data/countries.csv at the top of the repo
