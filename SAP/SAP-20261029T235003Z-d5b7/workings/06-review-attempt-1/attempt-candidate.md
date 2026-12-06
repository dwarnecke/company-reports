# SAP SE — Review stage

The corrected model independently recomputes to **€140.97 per ADS**. No Review-stage arithmetic, transcription, probability, formula, or partition error required correction.

The complete deliverable is saved in [review.md](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SAP-20261029T235003Z-d5b7/review.md>), with the reproducible decimal calculation in [review_calc.ps1](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/SAP-20261029T235003Z-d5b7/review_calc.ps1>).

## Recomputed inputs

All amounts are €m except per-share values.

| Input | Recalculation | Result |
|---|---:|---:|
| FY2026 constant-currency revenue | 36,800 × 1.106 | 40,700.8000 |
| Remaining Q4 constant-currency revenue | 40,700.8 − 30,300 | 10,400.8000 |
| October FCF stub | (10,000 − 7,968) × 29/92 | 640.5217 |
| Liquid excess assets | 5,763 + 640.5217 | 6,403.5217 |
| Equity investments and associates | 6,574 + 142 | 6,716.0000 |
| Total excess assets | 6,403.5217 + 6,716 | 13,119.5217 |

Period 1 covers 2026-10-30 through 2027-10-29 and equals `63/92 × corrected FY2026 Q4 revenue + 302/365 × outcome FY2027 revenue`.

The owner-cash bridge remains:

`NI attributable to common + D&A − capex − working-capital investment − lease principal − other reinvestment`

SBC remains expensed. Cash flows use `r = 9.18%`, 1,157m diluted ADSs, and repeated-multiplication discount denominators.

The applied corrections match the recorded evidence:

- SAP SE, [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm), Note D.6, records €6.574bn of equity investments and €142m of associates.
- SAP SE, [Quarterly Statement Q3 2026](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf), p. 13, records €29.703bn reported and €30.300bn constant-currency nine-month revenue.
- No recorded source supported O5’s former €5bn rescue payment. Removing it corrects an unsupported assumption.

Sources were retrieved on 2026-10-29 between 19:16 and 19:29 CDT.

## Changed schedules

“Discount denominator” is `(1.0918)^t`.

### O1 — Autonomous Expansion

| Period end | Revenue | NI common | Owner cash | Discount denominator | PV owner cash |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 44,805.43 | 9,052.39 | 7,878.07 | 1.0918 | 7,215.67 |
| 2028-10-29 | 50,294.65 | 10,752.20 | 9,389.65 | 1.1920 | 7,877.04 |
| 2029-10-29 | 56,204.50 | 12,665.33 | 11,144.92 | 1.3015 | 8,563.43 |
| 2030-10-29 | 62,204.70 | 14,718.99 | 13,041.66 | 1.4209 | 9,178.27 |
| 2031-10-29 | 68,245.30 | 16,909.39 | 15,074.61 | 1.5514 | 9,716.96 |
| 2032-10-29 | 74,080.11 | 18,906.56 | 17,070.29 | 1.6938 | 10,078.19 |
| 2033-10-29 | 79,387.90 | 20,565.98 | 18,726.68 | 1.8493 | 10,126.49 |
| 2034-10-29 | 84,564.69 | 22,227.72 | 20,273.25 | 2.0190 | 10,041.04 |
| 2035-10-29 | 89,411.22 | 23,522.24 | 21,596.14 | 2.2044 | 9,796.89 |
| 2036-10-29 | 93,764.93 | 24,685.13 | 22,672.53 | 2.4067 | 9,420.39 |

P11 revenue is €96,109.05m and owner cash is €23,269.52m. Terminal value is €348,346.04m; PV terminal is €144,737.14m. PV of P1–P10 cash is €92,014.37m. Equity value is €249,871.03m, or **€215.9646 per ADS**.

### O2 — Cloud Conversion

| Period end | Revenue | NI common | Owner cash | Discount denominator | PV owner cash |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 44,435.00 | 8,818.11 | 8,189.97 | 1.0918 | 7,501.35 |
| 2028-10-29 | 48,093.28 | 9,926.74 | 9,216.85 | 1.1920 | 7,732.08 |
| 2029-10-29 | 51,708.78 | 11,077.33 | 10,317.25 | 1.3015 | 7,927.47 |
| 2030-10-29 | 55,343.42 | 12,277.10 | 11,465.95 | 1.4209 | 8,069.33 |
| 2031-10-29 | 58,797.40 | 13,278.80 | 12,421.09 | 1.5514 | 8,006.53 |
| 2032-10-29 | 61,916.12 | 14,219.81 | 13,321.80 | 1.6938 | 7,865.10 |
| 2033-10-29 | 64,966.11 | 15,166.32 | 14,258.77 | 1.8493 | 7,710.46 |
| 2034-10-29 | 67,820.44 | 16,086.82 | 15,074.88 | 2.0190 | 7,466.36 |
| 2035-10-29 | 70,456.01 | 16,973.56 | 15,819.91 | 2.2044 | 7,176.56 |
| 2036-10-29 | 72,707.31 | 17,782.94 | 16,451.70 | 2.4067 | 6,835.65 |

P11 revenue is €74,343.22m and owner cash is €16,836.62m. Terminal value is €242,952.60m; PV terminal is €100,946.36m. PV of P1–P10 cash is €76,290.90m. Equity value is €190,356.78m, or **€164.5262 per ADS**.

### O3 — Deferred Estate

| Period end | Revenue | NI common | Owner cash | Discount denominator | PV owner cash |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 42,481.80 | 7,965.20 | 8,019.21 | 1.0918 | 7,344.95 |
| 2028-10-29 | 43,871.79 | 8,084.57 | 7,946.01 | 1.1920 | 6,665.96 |
| 2029-10-29 | 44,881.19 | 8,115.94 | 7,886.49 | 1.3015 | 6,059.75 |
| 2030-10-29 | 45,752.25 | 8,114.45 | 7,835.58 | 1.4209 | 5,514.41 |
| 2031-10-29 | 46,280.06 | 8,044.10 | 7,671.22 | 1.5514 | 4,944.81 |
| 2032-10-29 | 46,557.61 | 7,925.19 | 7,458.23 | 1.6938 | 4,403.29 |
| 2033-10-29 | 46,867.27 | 7,974.68 | 7,410.73 | 1.8493 | 4,007.37 |
| 2034-10-29 | 47,283.93 | 7,883.19 | 7,266.41 | 2.0190 | 3,598.95 |
| 2035-10-29 | 47,724.98 | 7,960.69 | 7,290.33 | 2.2044 | 3,307.19 |
| 2036-10-29 | 48,261.58 | 8,054.98 | 7,328.38 | 2.4067 | 3,044.93 |

P11 revenue is €48,985.51m and owner cash is €7,443.79m. Terminal value is €96,924.40m; PV terminal is €40,271.91m. PV of P1–P10 cash is €48,891.59m. Equity value is €102,283.03m, or **€88.4037 per ADS**.

### O4 — Core Displacement

| Period end | Revenue | NI common | Owner cash | Discount denominator | PV owner cash |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 39,787.75 | 5,696.87 | 5,414.35 | 1.0918 | 4,959.10 |
| 2028-10-29 | 38,107.61 | 4,353.60 | 3,752.28 | 1.1920 | 3,147.81 |
| 2029-10-29 | 36,108.06 | 2,559.76 | 1,775.38 | 1.3015 | 1,364.15 |
| 2030-10-29 | 33,783.31 | 920.87 | 324.39 | 1.4209 | 228.30 |
| 2031-10-29 | 31,568.79 | -102.62 | -565.08 | 1.5514 | -364.25 |
| 2032-10-29 | 29,663.24 | -1,344.36 | -1,690.80 | 1.6938 | -998.23 |
| 2033-10-29 | 28,179.34 | -1,058.54 | -1,276.56 | 1.8493 | -690.30 |
| 2034-10-29 | 27,029.19 | -523.56 | -679.98 | 2.0190 | -336.79 |
| 2035-10-29 | 26,508.56 | -15.69 | -92.62 | 2.2044 | -42.01 |
| 2036-10-29 | 26,141.40 | 342.71 | 318.41 | 2.4067 | 132.30 |

P11 revenue is €26,141.40m and owner cash is €316.57m. Terminal value is €3,448.49m; PV terminal is €1,432.84m. PV of P1–P10 cash is €7,400.08m. Equity value is €21,952.44m, or **€18.9736 per ADS**.

### O5 — Capital Failure

| Period end | Revenue | NI common | Owner cash | Discount denominator | PV owner cash |
|---|---:|---:|---:|---:|---:|
| 2027-10-29 | 39,500.00 | 3,893.25 | 3,220.62 | 1.0918 | 2,949.83 |
| 2028-10-29 | 33,575.00 | -819.50 | -2,032.15 | 1.1920 | -1,704.78 |
| 2029-10-29 | 25,181.25 | -7,200.31 | -8,467.77 | 1.3015 | -6,506.38 |

PV of pre-event owner cash is −€5,261.34m. There is no rescue outflow, terminal value, or common recovery. Adding excess assets produces unfloored and reported equity of **€6.7919 per ADS**.

## Reconciliation

| Outcome | Original Model | After omitted-assets correction | Review recomputation | Refute/Compare | Difference |
|---|---:|---:|---:|---:|---:|
| O1 | €212.0604 | €217.8650 | €215.9646 | €215.9646 | €0.0000 |
| O2 | €160.1639 | €165.9686 | €164.5262 | €164.5262 | €0.0000 |
| O3 | €83.3785 | €89.1832 | €88.4037 | €88.4037 | €0.0000 |
| O4 | €13.3017 | €19.1064 | €18.9736 | €18.9736 | €0.0000 |
| O5 | €0.0000 | €3.7505 | €6.7919 | €6.7919 | €0.0000 |
| **Weighted** | **€136.3911** | **€142.1855** | **€140.9664** | **€140.9664** | **€0.0000** |

The omitted-assets correction adds €5.7944 weighted, the constant-currency correction subtracts €1.2343, and removing O5’s rescue adds €0.0152. Net effect: **+€4.5753**.

### Verified change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| Add equity investments and associates | O1 | 0.180 -> 0.180 | €212.0604 -> €217.8650 |
| Add equity investments and associates | O2 | 0.490 -> 0.490 | €160.1639 -> €165.9686 |
| Add equity investments and associates | O3 | 0.220 -> 0.220 | €83.3785 -> €89.1832 |
| Add equity investments and associates | O4 | 0.105 -> 0.105 | €13.3017 -> €19.1064 |
| Add assets; equity-floor interaction | O5 | 0.005 -> 0.005 | €0.0000 -> €3.7505 |
| Correct period-one currency mismatch | O1 | 0.180 -> 0.180 | €217.8650 -> €215.9646 |
| Correct period-one currency mismatch | O2 | 0.490 -> 0.490 | €165.9686 -> €164.5262 |
| Correct period-one currency mismatch | O3 | 0.220 -> 0.220 | €89.1832 -> €88.4037 |
| Correct period-one currency mismatch | O4 | 0.105 -> 0.105 | €19.1064 -> €18.9736 |
| Remove unsupported rescue outflow | O5 | 0.005 -> 0.005 | €3.7505 -> €6.7919 |

## Partition check

The probability sum is exactly:

`0.180 + 0.490 + 0.220 + 0.105 + 0.005 = 1.000`

The ordered partition remains O5, O4, O1, O3, then residual O2.

- O1 reaches 15.0% paid AI/data revenue at P7 and 18.0% at P10, with positive owner cash through P10.
- O2 reaches only 9.0% paid AI/data revenue and a 3.0% unconverted estate at P10; core recurring revenue remains growing.
- O3 retains a 35.0% unconverted estate at P7 and 20.0% at P10, passing its test.
- O4 core recurring revenue declines from €32,163.72m at P3 to €30,093.03m at P4 and €28,068.57m at P5, below the €34,419m checkpoint.
- O5 retains formal capital-failure precedence.

The order makes the outcomes mutually exclusive, while O2’s residual rule makes them jointly exhaustive.

## Final outcome table

Outcome table: ID | Name | Probability | Per-share value

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Autonomous Expansion | 0.180 | €215.96 |
| O2 | Cloud Conversion | 0.490 | €164.53 |
| O3 | Deferred Estate | 0.220 | €88.40 |
| O4 | Core Displacement | 0.105 | €18.97 |
| O5 | Capital Failure | 0.005 | €6.79 |

**Weighted fair value:** `0.180×€215.96 + 0.490×€164.53 + 0.220×€88.40 + 0.105×€18.97 + 0.005×€6.79 = €140.9663`, or **€140.97 per ADS**. Full-precision schedules give €140.9664.

Fixed: Where | Error | Before -> after

| Where | Error | Before -> after |
|---|---|---|
| — | No Review-stage error required correction. | — |

Left as is: Problem | Signed per-share effect (estimate or bound)

| Problem | Signed per-share effect |
|---|---|
| The €6.716bn investment carrying amount comes from FY2025 rather than a valuation-date detailed table. No recorded evidence supports another amount. | **−€5.80 in every outcome and weighted (downside bound)** if the entire amount were unavailable; this is not an estimate. |
| Refute’s joint unapplied downside uses lower terminal margins, revenue-linked operating cash, and no October FCF stub. | **−€14.46 weighted (estimate)**, from €140.97 to €126.51; overlapping components must not be added separately. |

```json
[
  {
    "id": "O1",
    "name": "Autonomous Expansion",
    "description": "SAP converts its installed base and separately monetizes paid, recurring AI, Business Data Cloud, and Business Network usage.",
    "probability": 0.180,
    "fair_value": 215.96
  },
  {
    "id": "O2",
    "name": "Cloud Conversion",
    "description": "SAP replaces support and license revenue with Cloud ERP and adjacent subscriptions while AI mainly accelerates adoption.",
    "probability": 0.490,
    "fair_value": 164.53
  },
  {
    "id": "O3",
    "name": "Deferred Estate",
    "description": "Customers retain material on-premise, private, or transition estates while SAP remains their system of record.",
    "probability": 0.220,
    "fair_value": 88.40
  },
  {
    "id": "O4",
    "name": "Core Displacement",
    "description": "Rival ERP, third-party support, agents, or interoperability remedies erode SAP's core franchise while SAP remains solvent.",
    "probability": 0.105,
    "fair_value": 18.97
  },
  {
    "id": "O5",
    "name": "Capital Failure",
    "description": "A compound shock causes missed debt service, creditor-loss restructuring, insolvency, or liquidation.",
    "probability": 0.005,
    "fair_value": 6.79
  }
]
```