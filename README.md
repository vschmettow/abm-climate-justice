# abm-climate-justice

Agent-based modelling and game theory to explore whether distributive justice mechanisms, such as polluter-pays and needs-based transfers, can move unequal groups towards lasting climate cooperation, and where they break down.

Master's thesis, TUM and Oxford, 2026 to 2027.

## What is where

```
models/             one folder per model version. each model = the one before plus one thing
one_by_one_models/  the bare model plus exactly one change each
data/               country data read by the models
mechanisms/         the base model with a mechanism step, and the run scripts
results/            tables written by the run scripts, one row per run
figures/            figures made from the tables in results/
docs/               methods document, meeting notes, decisions
archive/            old files, not maintained. models_before_root/ holds models 01 to 05
```

Each model folder has `model_NN.R` and `README_model_NN.md`. The README says what the model is, what changed from the one before, why, what came out, and what it cannot do. Model 00 is the root, everything equal. Each later model adds one thing.

The base model for all mechanism tests is `models/model_20_lasting_warming/model_20.R`. Run scripts (`run_*.R`) sit in `mechanisms/` and write their tables to `results/`.

## Run

Open the .Rproj in RStudio, open a script, run the whole file.
