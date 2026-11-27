# Model 05: sink

## 1. What it is

Model 04 plus a sink. Every year the atmosphere takes part of the excess back out. The share it takes falls as D grows, so the sink saturates when the atmosphere is full and recovers when D falls.

| Parameter | Value | Meaning |
|---|---|---|
| s0 | 0.045 | sink rate at low D |
| D_half | 200 | D at which the sink works at half strength |

sink = s0 · D / (1 + D / D_half). At D = 267 it takes about 2% of the excess per year; its ceiling is s0 · D_half = 9 units a year. s0 = 0 gives model 04 back.

## 2. What changed

Two parameters and one term in the commons line: D = D + alpha · nem − s0 · D / (1 + D/D_half).

## 3. Why

Without a sink D can only grow, so collapse is certain and the only question is when. 
The real ocean and land sinks take about half of what is emitted today, but the share per unit of excess has fallen by a third since 1959: the sinks are filling up. 
The form and the two numbers are a fit to five sourced points (sink_report.md): today's uptake, the 1959 and 2013 rates, and the 2100 value under high emissions. Nobody publishes the sink in this form; it is stated as a fit.

## 4. Baseline result

D no longer climbs in a straight line. It peaks around 360 in year 30 and then falls, because once the poor are out, 39 emitters add less than the sink removes. 
Poor out between years 15 and 65 (was 14 to 36 without the sink). Rich: 90% still active in year 100 (all gone by year 93 without the sink). The rich survive because the poor collapsed and the sink recovered.

## 5. Limitations

One rate on the stock, no memory: the real sink responds on several timescales and remembers past uptake. No income, no mechanism. Restraining still dies out in 3 years.

## 6. Files

model_05.R, README_model_05.md
