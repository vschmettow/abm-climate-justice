# Model 06: clustering

## 1. What it is

Model 05 plus one dial, h: how strongly the two groups sit together on the grid. 
The rich are first placed in one block, then a share 1 − h of all positions is shuffled. 
h = 0 is a fully random map, h = 1 two separate regions, values between give a block with a frayed edge.

| Parameter | Value | Meaning |
|---|---|---|
| h | 0 | clustering. 0 = random (as in model 05), 1 = fully separated |

## 2. What changed

One parameter and two lines in the setup: 
the group vector is built in order (A first, then B) and a random share 1 − h of positions is shuffled instead of all of them. 
Same random draws as before at h = 0, so the map only differs by the draw.

## 3. Why

Countries are not scattered at random; rich countries border rich countries. 
Clustering decides who sees whom: at h = 1 a poor agent never has a rich neighbour to copy, at h = 0 most do. The block-and-shuffle form was chosen because it needs one number and nests the random map at h = 0. Segregation as an outcome (Schelling) is the reason it exists, not the way it is built. Base value 0 because there is no number to ground it; swept later.

## 4. Baseline result

With h = 0 nothing changes compared to model 05. 
With h = 1 nothing changes either: nobody restrains, every agent earns the same from emitting, so it makes no difference who the neighbours are. 
h only matters once neighbours differ in what they do, which needs a mechanism. 
The grid panel shows the map, that is all h changes for now.

## 5. Limitations

A block in a corner of a torus is one shape of clustering; real geography has several regions. No mechanism, so h has no effect yet.

## 6. Files

model_06.R, README_model_06.md
