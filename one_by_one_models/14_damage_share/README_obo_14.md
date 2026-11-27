# One by one 14: damage as a share of wellbeing

**Adds to bare:** damage as a share of wellbeing instead of one absolute amount; group B loses 2.5 times the share of group A; an agent is out below 10% of its start wellbeing. Two types: growth (losses stay, the base) and level (like DICE, not carried over).

**Setting:** v = 1 / 2.5, sd = 0.006 (level) or 0.0035 (growth), fl = 0.1, dtype = 2 (base) or 1

**Result (seed 100):** Level: nobody out; at year 100 group A has 8.7, group B 6.7 (start 10); D 1,247 (no sink in bare). Growth: group B all out in year 57, group A in year 90.

**What it shows:** With losses that are not carried over, damage alone does not remove anyone even at very high D. With losses that pile up, the group with the higher factor goes first.

**Files:** obo_14.R, README_obo_14.md
