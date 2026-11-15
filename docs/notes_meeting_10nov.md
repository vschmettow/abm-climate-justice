# Notes for the meeting, 10 Nov

## How far I've come

- **Started over from zero**, as agreed. One bare model, then one addition per version. Every version is the previous file plus two or three lines, with a README (what it is, what changed, why, result, limits). All on GitHub.
- **00 bare**: 196 agents, two identical groups, everyone emits, no sink. Everyone out in year 29. (the control, nothing happens by design)
- **01 wealth gap**: dial k, rich have k times the poor (k = 4). Poor out year 17, rich year 41. (same total wealth, only split differently)
- **02 group share**: dial pA, 20% rich / 80% poor. Poor out 22, rich 57. (fewer rich means each holds more, so both last longer)
- **03 wealth spread**: dial sigma, wealth scatters inside each group. Poor out between 14 and 36, rich between 37 and 93. (collapse becomes a slope instead of a step, groups overlap)
- **04 choice**: half start as restrainers, 1% restrain by accident. Restraining dies out in 3 years. (first time anyone decides; the tragedy appears on its own)
- **Everything else from the old models is archived**: sink, clustering, copying weight, mechanisms. They come back one at a time.

## Next steps

- **05 sink**: saturating uptake, D can fall again (the one piece of real-world structure)
- **06 clustering**: rich together on the map or spread out
- **07 copying across groups**: how much an agent copies a neighbour from the other group
- **08 onward**: mechanisms, carbon tax first (E1 on the old model already showed a switch at theta = c)
- **Then** baseline with 10 seeds, then the mechanism set

## Open questions

- **Order**: choice before sink felt right (test the game engine first). Fine, or sink first?
- **Fixed total wealth**: when I turn k or pA the mean stays at 10, so the rich gain exactly what the poor lose. Keep it, or let the total grow with the gap?
- **Spread**: lognormal, sigma = 0.3, no source. Free choice to sweep later, or ground it (Gini)?
- **Rich never collapse** within 100 years once the sink is in (old result). Leave it as the finding?
- **No income**: wealth only falls, restraining is a yearly fee. Still the plan, or restraining as a one-off investment later?
- **Timesteps**: 100 years, 2026 to 2126. Still fine?
