# Refute reconciliation

A P1 cash capex before/after 27.51/38.85 USD, 184.37/260.40 RMB. Total P1 corrected capex 40.68, P1 margin 29.49%, P2 margin 22.08%. A P1 cash ex incremental borrowing 1.21.
Weighted printed inputs 68.25370 -> 67.25810. Weighted cents 68.25 -> 67.26. Difference -0.99560 per ADS. Recomputed raw 67.25754. No new borrowing weighted 55.30. Terminal-only R premium weighted 0.24. Max unrounded independent variance 0. Largest size variance 20.58%.
Morningstar HKD780 is $99.60 per ADS and DBS HKD580 is $74.06 at the run FX. Full nominal cash-exclusion upper bound $2.70 per ADS before tax or delay.

| Outcome | Modeled value | Independent rebuild | Corrected value |
|---|---:|---:|---:|
|A|74.76|74.76|73.70|
|B|73.68|73.68|72.82|
|C|61.75|61.75|60.71|
|D|67.81|67.81|66.81|
|E|58.74|58.74|57.70|
|F|65.44|65.44|64.38|
|G|15.14|15.14|14.36|
|H|0.00|0.00|0.00|
|I|60.37|60.37|59.31|

| ID | Last P | Terminal common NI | Terminal net investment | Terminal borrowing | Terminal owner cash | PV annual and sale | PV terminal | Net excess |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|A|10|52.87|11.15|10.34|52.07|223.37|315.44|133.67|
|B|20|72.25|16.43|15.24|71.06|358.60|172.14|133.67|
|C|10|39.78|14.30|13.27|38.75|185.48|234.75|133.67|
|D|10|46.37|9.93|9.22|45.65|208.35|276.58|124.67|
|E|10|36.81|13.35|12.39|35.85|175.67|217.18|133.67|
|F|10|44.00|9.41|8.73|43.32|191.27|262.45|133.67|
|G|10|5.86|2.80|2.59|5.65|55.07|34.25|41.67|
|I|10|38.76|8.33|7.72|38.15|176.33|231.14|133.67|

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
|1|Consensus, reported basis|132.21|32.93|3.61|
|1|Weighted model, normalized|135.32|29.18|3.20|
|1|A, normalized|135.13|29.83|3.27|
|2|Consensus, reported basis|144.64|36.01|3.95|
|2|Weighted model, normalized|131.34|19.56|2.14|
|2|A, normalized|131.02|20.40|2.24|

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
|A|85.06|65.36|62.22|68.39|
|B|84.29|64.41|56.61|67.57|
|C|69.12|54.49|48.01|59.42|
|D|76.80|59.47|56.79|61.28|
|E|65.50|51.95|45.40|59.05|
|F|73.83|57.43|54.68|63.29|
|G|15.61|13.42|10.71|16.97|
|H|0.00|0.00|0.00|0.00|
|I|67.65|53.17|50.49|60.06|

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
|F1|A|40% -> 40%|74.76 -> 73.70|
|F1|B|20% -> 20%|73.68 -> 72.82|
|F1|C|10% -> 10%|61.75 -> 60.71|
|F1|D|8% -> 8%|67.81 -> 66.81|
|F1|E|7% -> 7%|58.74 -> 57.70|
|F1|F|7% -> 7%|65.44 -> 64.38|
|F1|G|2% -> 2%|15.14 -> 14.36|
|F1|I|5% -> 5%|60.37 -> 59.31|

| ID | Name | Probability | Per-ADS value |
|---|---|---:|---:|
|A|Core Platforms Compound|40%|73.70|
|B|Enterprise AI Scales|20%|72.82|
|C|Rival Agents Intercept|10%|60.71|
|D|External Market Separation|8%|66.81|
|E|Platform Access Mandated|7%|57.70|
|F|Game Spending Curbed|7%|64.38|
|G|Contractual Control Breaks|2%|14.36|
|H|Parent Debt Restructuring|1%|0.00|
|I|Game Communities Migrate|5%|59.31|

[
  {"name": "Core Platforms Compound", "probability": 0.4, "fair_value": 73.70},
  {"name": "Enterprise AI Scales", "probability": 0.2, "fair_value": 72.82},
  {"name": "Rival Agents Intercept", "probability": 0.1, "fair_value": 60.71},
  {"name": "External Market Separation", "probability": 0.08, "fair_value": 66.81},
  {"name": "Platform Access Mandated", "probability": 0.07, "fair_value": 57.70},
  {"name": "Game Spending Curbed", "probability": 0.07, "fair_value": 64.38},
  {"name": "Contractual Control Breaks", "probability": 0.02, "fair_value": 14.36},
  {"name": "Parent Debt Restructuring", "probability": 0.01, "fair_value": 0.00},
  {"name": "Game Communities Migrate", "probability": 0.05, "fair_value": 59.31}
]
