# Review

No errors required correction. I independently recomputed all five outcomes from the final drivers using decimal arithmetic and repeated-multiplication discount factors. The outcome values, probabilities, historical change logs, weighted value, and JSON all pass.

The rerunnable audit is [06-review-final.ps1](</C:/Users/Dylan/projects/company-reports/QNT/QNT-20261127T021714Z-69f5/workings/06-review-final.ps1>).

## Recalculation

USD millions except per-share amounts.

| ID | Earlier value | Recomputed value | PV periods 1–10 | Terminal value | PV terminal | Excess assets | Unfloored equity | Unfloored/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $4.636876 | $4.636876 | $(3,051.186) | $6,190.930 | $2,553.547 | $1,756.969 | $1,259.330 | $4.636876 |
| O2 | $0.000000 | $0.000000 | $(3,232.501) | $670.674 | $276.630 | $1,756.969 | $(1,198.902) | $(4.414379) |
| O3 | $0.000000 | $0.000000 | $(2,037.186) | $27.709 | $11.429 | $1,756.969 | $(268.788) | $(0.989684) |
| O4 | $1.921019 | $1.921019 | $(1,231.345) | $(9.439) | $(3.893) | $1,756.969 | $521.730 | $1.921019 |
| O5 | $0.000000 | $0.000000 | — | — | $(246.247) liquidation recovery | — | $(246.247) | $(0.906685) |

O2, O3 and O5 remain at zero after the required equity floor. O5’s period-four recovery is derived from $55.000 million of recoverable assets less $405.926 million of claims and wind-down costs.

No schedules are reprinted because this review changed none.

## Applied-finding audit

- **R1:** Reproduced. TTM warrant loss is derived as `$2.900m + $111.815m − $9.900m = $104.815m`; excess-cash interest is `$12.682m + $23.807m − $5.415m = $31.074m`. The September filing also records the remaining `$8.2m` service-provider settlement accrual. Sources: SEC, Quantinuum, [Final IPO Prospectus, Form 424B4](https://www.sec.gov/Archives/edgar/data/2110105/000162828026041003/quantinuum-424b4.htm), financial statements F-7–F-8; and [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/2110105/000162828026072454/qnt-20260930.htm), statements of operations pp. 4–6 and Note 10 p. 20. Retrieved November 26, 2026. Effect remains $0.00 because the correction concerns the historical normalization, not the forecast.

- **R2:** Reproduced. The filing identifies customer usage, churn and broad-deployment uncertainty, while the Nexus and Oracle disclosures establish present functionality and planned distribution but do not disclose paid retention, pricing power or switching costs. Sources: SEC 10-Q, Risk Factors pp. 50–51; Quantinuum, [“Quantinuum Unveils Nexus Roadmap…”](https://www.quantinuum.com/press-releases/quantinuum-unveils-nexus-roadmap-to-deliver-the-first-developer-platform-designed-for-the-fault-tolerant-quantum-era), “Building a Developer Platform,” “Building the Foundation Today” and “Connecting Quantum Applications”; Oracle, [“Quantinuum and Oracle Partner…”](https://www.oracle.com/news/announcement/quantinuum-and-oracle-partner-to-accelerate-hybrid-quantum-compute-adoption-on-oracle-cloud-infrastructure-2026-08-11/), partnership and planned-service paragraphs. Retrieved November 26, 2026. Setting O1’s `R` to `r` still reduces weighted value by $0.410208.

- **R3:** Reproduced. The `$54.546m` deferred tax asset is primarily attributable to U.K. NOLs, while carried-forward losses can shelter the £5 million allowance plus only 50% of profit above it. At the recorded `$1.3062/£` rate, the allowance is `$6.531m`. Sources: SEC 424B4, Note 15, F-31–F-32; HMRC, [CTM05010—restriction on relief for carried-forward losses](https://www.gov.uk/hmrc-internal-manuals/company-taxation-manual/ctm05010), £5 million and 50% restriction paragraphs; Bank of England, [Daily spot exchange rates against Sterling](https://www.bankofengland.co.uk/boeapps/database/Rates.asp), November 25, 2026 U.S. dollar row. Retrieved November 26, 2026. The Bank describes its rate as a market reference rather than an official rate. Weighted effect remains −$0.060145.

- **R4:** Reproduced. Diluted shares are derived as `45.555575m Class A + 220.260482m Class B + 0.189452m 2023-plan RSUs + 5.584728m 2026-plan RSUs = 271.590237m`. The 122,791 options have a `$60` exercise price and remain excluded because all outcomes are below that price. Source: SEC 10-Q, cover and Notes 15–16, pp. 26–30. Retrieved November 26, 2026. Weighted effect remains +$0.000593.

- **R5:** Reproduced as a calculation check. In each no-moat rate sensitivity, `R` now equals the sensitized discount rate. The base value is unaffected.

- **C1:** Reproduced. Management guided to FY2026 revenue of `$31–34m` and FY2027 growth greater than 100% over that updated outlook. The `$66m` O2/O3 FY2027 input is a judgment—one whole million above twice the model’s `$32.5m` FY2026 midpoint—not a consensus input. Quantinuum, [Q3 2026 Investor Update](https://quantinuum.gcs-web.com/static-files/8811fab6-01a9-4edc-bc1d-d0b5c2985767), slide 23, “Guidance”; retrieved November 26, 2026. The discrepancy was identified using MarketScreener’s `$66.89m` FY2027 aggregate, [Projected Income Statement: Quantinuum](https://www.marketscreener.com/quote/stock/QUANTINUUM-INC-209670296/finances/), annual table; retrieved November 26, 2026. O2 and O3 remain floored at zero, so the effect is exactly $0.00.

## Integrity checks

- Probability sum: `1.0000000000`; every probability is a multiple of 0.05.
- O1 and O4 have refute change-log entries; O2 and O3 have compare change-log entries. No unlogged probability or table-value change was found.
- Raw weighted value: `$1.311579`.
- Weighted value from the displayed cent-rounded outcomes: `0.20×$4.64 + 0.20×$1.92 = $1.312`, which rounds to `$1.31`.
- The final JSON parses as a bare five-element array, contains exactly `name`, `probability`, and `fair_value`, and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Standard | 0.20 | $4.64 |
| O2 | Compute Leader | 0.25 | $0.00 |
| O3 | Research Franchise | 0.30 | $0.00 |
| O4 | Modality Eclipse | 0.20 | $1.92 |
| O5 | Capital Failure | 0.05 | $0.00 |

**Weighted fair value: $1.31 per share**

## Findings

No errors were fixed; therefore no findings rows are added.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name":"Platform Standard","probability":0.20,"fair_value":4.64},
  {"name":"Compute Leader","probability":0.25,"fair_value":0.00},
  {"name":"Research Franchise","probability":0.30,"fair_value":0.00},
  {"name":"Modality Eclipse","probability":0.20,"fair_value":1.92},
  {"name":"Capital Failure","probability":0.05,"fair_value":0.00}
]
```