# One by one 04: choice

**Adds to bare:** Agents start as emitter or restrainer at random (pinit = 0.5) and restrain for one year by chance (prand = 0.01). Copy the best of self and 4 neighbours.

**Setting:** pinit = 0.5, prand = 0.01

**Result (seed 100):** Restraint falls from 50% to 5% in year 2 and 1% in year 3. All out in year 29, D peaks at 543.

**What it shows:** Restraining only costs, so emitting always pays more and gets copied. Choice alone changes almost nothing.

**Files:** obo_04.R, README_obo_04.md
