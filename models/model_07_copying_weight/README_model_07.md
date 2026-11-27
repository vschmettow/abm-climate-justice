# Model 07: copying across groups

## 1. What it is

Model 06 plus one dial, w: how much an agent counts a neighbour from the other group when deciding whom to copy. 
A same-group neighbour counts fully. 
For an other-group neighbour the agent only sees a share w of the neighbour's advantage: 
eff = my payoff + w · (their payoff − my payoff). 
w = 1 means everyone counts fully, w = 0 means the agent copies only its own group.

| Parameter | Value | Meaning |
|---|---|---|
| w | 1 | weight on an other-group neighbour's advantage. 
1 = full (as in model 06), 0 = ignore |

## 2. What changed

One parameter and one line in the copying step: the neighbour's payoff is replaced by eff before the comparison.

## 3. Why

Agents may learn more from their own kind than from the other group (homophily). 
A hard rule (own group only) would leave agents with no one to copy where the other group surrounds them,
and a cap on how many other-group neighbours count would be arbitrary. 
A weight keeps everyone in view, needs one number, and nests both extremes. 
The weight is on the advantage, not on the payoff, because payoffs are negative and scaling them would turn a worse neighbour into a better one. 
Base value 1 because there is no number to ground it; swept later with h.

## 4. Baseline result

No change at any w, for the same reason as h: nobody restrains, so all neighbours earn the same and eff never beats the agent's own payoff. w, like h, only starts to matter once a mechanism makes the two groups act differently. The earlier model 05 (archive) showed that h and w then interact: with a flat fee on the poor, the poor died out at h = 0, w = 1 but survived at h = 0, w = 0 or h = 1, w = 1.

## 5. Limitations

Same w for both directions (poor copying rich, rich copying poor). No mechanism, so no effect yet.

## 6. Files

model_07.R, README_model_07.md
