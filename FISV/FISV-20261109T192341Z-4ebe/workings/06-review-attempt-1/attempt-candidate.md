# Review

No Review-stage correction is required. The Refute values, applied effects, probabilities, partition, weighted value and final JSON all reproduce. No schedules are reprinted because none changed in this review.

`F` denotes a sourced fact, `D` a derived figure and `J` a judgment. USD amounts are millions except per-share values.

## Recalculation basis

The independent review used:

- Valuation date: **November 9, 2026**.
- Equity hurdle: **9.27% D = 4.86% Treasury yield + 4.41% implied ERP**. Sources: [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 6, 2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) and [Damodaran Online, November 1, 2026 implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Diluted shares: **533.847720 million D**.
- Excess assets: **$0 J**.
- Financing share: **55.6182377% D**, from $26,422 debt divided by $47,506 operating invested capital.
- Terminal growth: E1 3.5%, E2 3.0%, E3 2.5%, E4 0%; E5 is valued on restructuring rather than a perpetuity.
- Period 1 was rebuilt from the same November 9 anniversary-date timing components; explicit-period cash flows and discount timing were unchanged.

The reproducible calculation is [06-review-fisv.ps1](C:/Users/Dylan/projects/company-reports/FISV/FISV-20261109T192341Z-4ebe/workings/06-review-fisv.ps1), SHA-256 `24F84905D9B7004934F7D6B94FE4D8E01BEA25ABA368708A0AC73C705C450ADB`. It uses PowerShell decimal arithmetic and passed the required known calculation, `2 + 3 = 5`.

## TTM and normalization check

The filing inputs and TTM arithmetic reproduce:

| Line | FY2025 F | 9M2026 F | 9M2025 F | TTM D |
|---|---:|---:|---:|---:|
| Revenue | 21,193 | 15,515 | 15,909 | **20,799** |
| Net income attributable to common | 3,480 | (4,743) | 2,669 | **(3,932)** |
| D&A | 3,207 | 2,554 | 2,392 | **3,369** |
| Capex | 1,763 | 1,438 | 1,321 | **1,880** |
| Working-capital investment | — | — | — | **270** |
| Net borrowing | 2,179 | (2,066) | 3,570 | **(3,457)** |
| Unadjusted owner cash | — | — | — | **(6,170)** |

`Owner cash = (3,932) + 3,369 − 1,880 − 270 − 3,457 = (6,170) D`.

R3 also reproduces:

| Normalization item | Amount D |
|---|---:|
| Previously normalized NI common | 2,228.26 |
| Equity-security and equity-method investment gains, after disclosed tax: $74 + $51 − $30 | (95.00) |
| Missing disposition adjustment: ($194 − $191) × (1 − 21%) | (2.37) |
| **Corrected normalized NI common** | **2,130.89** |
| D&A | +3,369.00 |
| Capex | (1,880.00) |
| Working-capital investment | (270.00) |
| **Corrected normalized owner cash before financing** | **3,349.89** |

The historical owner-cash margin effect remains **−46.8 basis points D** and has no DCF effect because the forward schedules do not reference the normalized anchor.

Sources: [Fiserv 2025 Form 10-K, consolidated statements pp. 47–52](https://www.sec.gov/Archives/edgar/data/798354/000079835426000009/fi-20251231.htm), [Fiserv Q4 2025 earnings release, reconciliations pp. 6–8 and footnotes 4, 7 and 8](https://www.sec.gov/Archives/edgar/data/798354/000079835426000006/fisv4q25earningsrelease.htm), [Fiserv Q3 2026 Form 10-Q, statements pp. 3–5](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm), and [Fiserv Q3 2026 earnings release, income statement and cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/798354/000079835426000039/fisvq326earningsrelease.htm). Sources were re-retrieved November 9, 2026, approximately 15:09–15:15 CST.

## Outcome recomputation

The terminal cash-flow sequence was valued independently as an analytical infinite series. Revenue-dependent cash flows grow at each outcome’s `g`; the level components arising from accumulated advance and debt balances are valued separately. This independently reproduces Refute’s 500-period roll-forward.

| Outcome | Explicit-period PV D | Analytical terminal PV D | Equity value D | Per-share value D | Difference from Refute |
|---|---:|---:|---:|---:|---:|
| E1 | 34,050.74 | 61,129.06 | 95,179.80 | **178.290171844** | < $0.000000001 |
| E2 | 28,858.44 | 41,038.41 | 69,896.85 | **130.930307504** | < $0.000000001 |
| E3 | 21,416.34 | 22,697.65 | 44,113.98 | **82.634023338** | < $0.000000001 |
| E4 | 6,367.75 | (2,514.38) | 3,853.37 | **7.218111006** | < $0.000000001 |
| E5 | (2,693.82) | — | 0 after floor | **0.000000000** | $0.000000000 |

E5’s common-equity floor binds. Its unfloored value remains negative.

### Applied Refute effects

| Finding | Outcome | Before D | After D | Reproduced effect D |
|---|---|---:|---:|---:|
| R1 | E1 | 179.212373 | 178.290172 | **−0.92** |
| R1 | E2 | 132.433203 | 130.930308 | **−1.50** |
| R1 | E3 | 82.817363 | 82.634023 | **−0.18** |
| R1 | E4 | 7.620746 | 7.218111 | **−0.40** |
| R1 | E5 | 0.000000 | 0.000000 | **0.00** |
| R1 | Probability weighted | 90.237435 | 89.607286 | **−0.63** |

R2’s corrected zero-borrow sensitivities also reproduce:

| Outcome | Prior sensitivity D | Corrected D | Effect D |
|---|---:|---:|---:|
| E1 | 169.37538 | 173.04021 | **+3.66** |
| E2 | 126.95398 | 128.00931 | **+1.06** |
| E3 | 81.65758 | 82.01855 | **+0.36** |
| E4 | 11.90248 | 8.65983 | **−3.24** |
| E5 | 0.00000 | 0.00000 | **0.00** |

These sensitivity corrections do not affect central values.

## Applied-finding source check

- **R1 confirmed:** the former Gordon formula imposed growth at `g` on aggregate owner cash even though debt-interest and advance-funding costs followed accumulated balances. The independent analytical series confirms the corrected values and signed effects.
- **R2 confirmed:** the former zero-borrow sensitivity removed borrowing cash but retained its debt roll. Holding debt constant while setting borrowing to zero reproduces Refute’s corrected sensitivity.
- **R3 confirmed:** the filings support the $74 million and $51 million investment gains, $30 million associated tax provision and $194 million TTM disposition gain described above.
- **C4 confirmed:** management reported reducing approximately 3,000 employee and contractor positions, including more than 10% of senior management. The 10-Q continued to disclose personnel, client-support and transformation costs. Adding this as a two-sided E2/E3/E4 condition without changing margins or probabilities remains supported because no realized incremental saving or service impairment was quantified. [Fiserv Q3 2026 earnings-call transcript, prepared remarks](https://www.benzinga.com/news/26/11/62820705/fiserv-q3-2026-earnings-call-transcript); [Fiserv Q3 2026 Form 10-Q, MD&A pp. 35–47](https://www.sec.gov/Archives/edgar/data/798354/000079835426000042/fisv-20260930.htm).
- **C5 confirmed:** management described nearly 200 banks in the agentOS pipeline and pilots approaching production, but did not disclose material contracted revenue or repeat usage. Retaining the existing E1 materiality tests and leaving values and probabilities unchanged remains supported. [Fiserv Q3 2026 earnings-call transcript, agentOS prepared remarks and Q&A](https://www.benzinga.com/news/26/11/62820705/fiserv-q3-2026-earnings-call-transcript).

## Change-log and partition checks

Every Refute or Compare change remains represented:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | E1 | 8% → 8% | $179.21 → **$178.29** |
| R1 | E2 | 27% → 27% | $132.43 → **$130.93** |
| R1 | E3 | 47% → 47% | $82.82 → **$82.63** |
| R1 | E4 | 16% → 16% | $7.62 → **$7.22** |
| R1 | E5 | 2% → 2% | $0.00 → **$0.00** |
| R2 | E1–E5 | Unchanged | Central values unchanged; sensitivity corrected |
| R3 | E1–E5 | Unchanged | Central values unchanged; normalization corrected |
| C4 | E2/E3/E4 | Unchanged | Topic map changed; values unchanged |
| C5 | E1/E2/E3 | Unchanged | Topic map changed; values unchanged |

The ordered partition remains **E5 → E1 → E2 → E4 → residual E3**. The order makes the tests mutually exclusive, and residual E3 makes the set jointly exhaustive. Each representative schedule assigns to its own outcome: E1→E1, E2→E2, E3→E3, E4→E4 and E5→E5.

The probabilities sum to exactly **1.00 D**. The JSON parses, contains five unique IDs, uses numeric probabilities and values, and matches the table.

Unresolved limitations remain those already disclosed: product-level revenue and repeat-usage disclosure, gross advance originations, post-September 30 transactions, book invested capital containing acquisition goodwill and the absence of a detailed E5 restructuring balance sheet. None creates a Review-stage arithmetic or transcription correction.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| E1 | Ecosystem breakout | 8% | **$178.29** |
| E2 | Integrated renewal | 27% | **$130.93** |
| E3 | Processing utility | 47% | **$82.63** |
| E4 | Client erosion | 16% | **$7.22** |
| E5 | Financial restructuring | 2% | **$0.00** |

**Weighted fair value: $89.61 per share**

`0.08×178.29 + 0.27×130.93 + 0.47×82.63 + 0.16×7.22 + 0.02×0.00 = 89.6056`, rounded to **$89.61 D**. The unrounded-schedule calculation is $89.607285504, also $89.61.

## Ledger

No Review-stage errors or unsupported larger problems were found; therefore, no ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "E1",
    "name": "Ecosystem breakout",
    "description": "At least two emerging product families become repeat, material revenue businesses and use Fiserv's installed distribution and integration to establish retained demand.",
    "probability": 0.08,
    "fair_value": 178.29
  },
  {
    "id": "E2",
    "name": "Integrated renewal",
    "description": "Core service repair, named client wins, Clover monetization and platform modernization restore broad-based growth without emerging products becoming a separate material business.",
    "probability": 0.27,
    "fair_value": 130.93
  },
  {
    "id": "E3",
    "name": "Processing utility",
    "description": "Switching costs, networks and scale retain the installed base, but service repair, cross-selling and new products achieve only partial success.",
    "probability": 0.47,
    "fair_value": 82.63
  },
  {
    "id": "E4",
    "name": "Client erosion",
    "description": "Service failures, legacy-platform exits, pricing conflict, alliance losses or competitor substitution progressively overcome part of customer captivity without causing a financing restructuring.",
    "probability": 0.16,
    "fair_value": 7.22
  },
  {
    "id": "E5",
    "name": "Financial restructuring",
    "description": "Operating deterioration or an external shock causes default, covenant-driven distress, a distressed exchange, court restructuring or an equivalent permanent financing failure.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```