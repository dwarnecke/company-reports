# KLAR review

The corrected model passes the final review without further changes. O1 and O2—the only outcomes whose values changed in Refute or Compare—reproduce exactly. No arithmetic, transcription, formula, source-support, partition, table, or JSON error requires a V-stage ledger row.

Figures are USD millions except per-share values. **F** denotes sourced facts, **D** derived amounts, and **J** judgments. The calculation is reproducible from [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261109T192342Z-4b0f/workings/06-review-final.ps1:1).

## Constants and baseline

- Valuation date: **November 9, 2026 F**, read from PowerShell at 14:48:44 CST.
- Equity hurdle: **9.2700% D** = 4.86% nominal ten-year Treasury **F** + 4.41% implied ERP **F**.
- Diluted-share proxy: **379.360221 million D**.
- Excess assets: **$0 J**.
- Debt share `L`: **21.6049383% D**.
- Refute and Compare did not change the trailing baseline, share count, excess assets, `L`, or explicit-period operating drivers.

The Treasury observation remains 4.86% in the November 6, 2026 row and 10-year column of [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” table header and 11/06/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), retrieved November 9, 2026, 14:48 CST. Damodaran reports a 4.41% trailing-12-month adjusted-payout ERP as of November 1, 2026 in [NYU Stern, “Equity Risk Premiums,” November 1 update, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), retrieved November 9, 2026, 14:48 CST.

## Applied-change verification

| Finding | Source and reproduction | Review result |
|---|---|---|
| R1 | Recalculation confirms terminal return must use NOPAT and total reinvestment. The earlier display error did not enter the DCF. | Supported; $0 value effect |
| R2 | Klarna reports 2.4% funding cost versus approximately 2.5% xIBOR, $5.324 billion of $13.003 billion deposits sourced through third-party platforms, and substantial competition from banks, wallets, BNPL providers and commerce platforms. Its claimed proprietary data covers approximately 3.4 million daily transactions but does not quantify an enduring return advantage. [Klarna 2025 Form 20-F, “Competition,” pp. 9–10; “Low Cost of Funding,” p. 157; deposit tables, pp. 199–200; underwriting discussion, p. 80](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), retrieved November 9, 2026, 14:48 CST. | The terminal RONC cap at `r` remains supported as a judgment. O1 and O2 effects reproduce |
| R3 | FY2026 midpoint $4,120 F − H1 revenue $2,054 F − Q3 midpoint $960 F = implied Q4 midpoint $1,106 D; 52/92 of Q4 is $625.130 D. [Klarna Q2 2026 earnings release, outlook, slides 9–10/HTML lines 88–105](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm), retrieved November 9, 2026, 14:48 CST. | Unsupported quarterly weights remain withdrawn; annual cash and values are unchanged |
| R4 | Consumer receivables, financial assets, notes and consumer deposits appear in operating cash-flow changes, supporting the policy recast of asset-linked funding. [Klarna Q2 Interim Report 2026, statement of cash flows, p. 7](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm), retrieved November 9, 2026, 14:48 CST. | Classification correction remains algebraically value-neutral |
| R5 | Senior debt ranks ahead of subordinated debt; Tier 2 ranks behind depositors and unsubordinated creditors; ordinary shares receive only assets remaining after liabilities. [Klarna 2025 Form 20-F, Note 16, pp. F-40–F-41, and “Rights upon liquidation,” p. 220](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm), retrieved November 9, 2026, 14:48 CST. | O5’s P3 impairment and zero common recovery remain supported; value stays $0 |
| Compare | Compare applied no outside discrepancy. | No outcome, probability, or value change to retest |

## Recomputed changed schedules

Only O1 and O2 are reprinted. Their explicit-period drivers were unchanged by R2; the correction increases terminal reinvestment so terminal RONC equals `r`.

### O1 — Commerce Network

| Period | End date | Revenue D | Common NI D | Net investment D | Net borrowing D | Owner cash D | Discount factor D | PV D |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 5,102.160 | 129.058 | 414.011 | 89.447 | (195.507) | 1.092700000 | (178.921) |
| 2 | 2028-11-09 | 6,013.809 | 272.443 | 357.046 | 77.140 | (7.464) | 1.193993290 | (6.251) |
| 3 | 2029-11-09 | 6,978.781 | 479.510 | 361.080 | 78.011 | 196.442 | 1.304676468 | 150.567 |
| 4 | 2030-11-09 | 7,903.080 | 691.504 | 318.215 | 68.750 | 442.039 | 1.425619977 | 310.068 |
| 5 | 2031-11-09 | 8,786.989 | 894.827 | 336.976 | 72.804 | 630.654 | 1.557774948 | 404.843 |
| 6 | 2032-11-09 | 9,594.606 | 1,073.741 | 179.073 | 38.689 | 933.356 | 1.702180686 | 548.330 |
| 7 | 2033-11-09 | 10,325.147 | 1,235.884 | 133.428 | 28.827 | 1,131.283 | 1.859972836 | 608.226 |
| 8 | 2034-11-09 | 10,914.400 | 1,308.943 | 48.601 | 10.500 | 1,270.842 | 2.032392318 | 625.294 |
| 9 | 2035-11-09 | 11,327.702 | 1,376.957 | 3.389 | 0.732 | 1,374.301 | 2.220795085 | 618.833 |
| 10 | 2036-11-09 | 11,683.183 | 1,421.718 | 153.248 | 33.109 | 1,301.579 | 2.426662790 | 536.366 |

### O2 — Funded Compounder

| Period | End date | Revenue D | Common NI D | Net investment D | Net borrowing D | Owner cash D | Discount factor D | PV D |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 4,839.175 | 84.070 | 210.313 | 45.438 | (80.804) | 1.092700000 | (73.949) |
| 2 | 2028-11-09 | 5,427.694 | 182.141 | 116.687 | 25.210 | 90.664 | 1.193993290 | 75.934 |
| 3 | 2029-11-09 | 6,024.014 | 299.013 | 52.776 | 11.402 | 257.640 | 1.304676468 | 197.474 |
| 4 | 2030-11-09 | 6,567.816 | 402.789 | 18.571 | 4.012 | 388.230 | 1.425619977 | 272.324 |
| 5 | 2031-11-09 | 7,090.310 | 514.373 | 49.527 | 10.700 | 475.546 | 1.557774948 | 305.273 |
| 6 | 2032-11-09 | 7,545.576 | 599.904 | (35.751) | (7.724) | 627.931 | 1.702180686 | 368.898 |
| 7 | 2033-11-09 | 7,979.190 | 658.697 | (65.931) | (14.244) | 710.383 | 1.859972836 | 381.932 |
| 8 | 2034-11-09 | 8,328.018 | 721.496 | (25.251) | (5.455) | 741.291 | 2.032392318 | 364.738 |
| 9 | 2035-11-09 | 8,647.458 | 750.710 | (36.720) | (7.933) | 779.497 | 2.220795085 | 350.999 |
| 10 | 2036-11-09 | 8,841.714 | 768.666 | 70.688 | 15.272 | 713.251 | 2.426662790 | 293.922 |

### Terminal recomputation

`required net investment = terminal NOPAT × g / r`

The additional investment is owner-funded in the proportion `1 − L`; terminal net borrowing remains `L × net investment`.

| Line | O1 Commerce Network | O2 Funded Compounder |
|---|---:|---:|
| Terminal revenue D | 12,033.678 | 9,106.966 |
| EBIT D | 2,069.793 | 1,138.371 |
| NOPAT D | 1,552.344 | 853.778 |
| Common NI D | 1,464.514 | 792.108 |
| Originally modeled net investment D | 166.582 | 93.737 |
| Required net investment at `RONC = r` D | **502.377** | **276.304** |
| Original terminal owner cash D | 1,333.922 | 718.623 |
| Corrected terminal owner cash D | **1,070.676** | **575.500** |
| Terminal value at P10 D | 17,076.167 | 9,178.622 |
| Discounted terminal value D | 7,036.893 | 3,782.405 |
| Explicit-period PV D | 3,617.354 | 2,537.545 |
| Equity PV D | **10,654.247** | **6,319.950** |
| Recomputed per share D | **$28.084777** | **$16.659495** |
| Refute-stage per share | $28.084777 | $16.659495 |
| Difference | **$0.000000** | **$0.000000** |
| Maximum balance residual | 0.000000000 | 0.000000000 |
| Maximum owner-cash bridge residual | 0.000000000 | 0.000000000 |

## Outcome and partition checks

The partition remains exclusive and exhaustive because conditions are tested in priority order:

1. O5 absorbs default, resolution, coercive recapitalization, distressed sale, liquidation, uncured capital breach, or qualifying restoration dilution.
2. O4 applies only if O5 does not and a binding regulatory, credit, funding, or partner constraint forces contraction or sustained owner-cash impairment.
3. O1 applies only if neither prior outcome applies and its direct-contribution, owner-cash-margin, and issuance tests pass.
4. O2 applies only if O1 fails and O2’s owner-cash-margin, capital-buffer, and issuance tests pass.
5. O3 receives every residual future.

R2 changed only terminal reinvestment and value, not any partition-test variable. O1 continues to pass O1, O2 fails O1 and passes O2, O4 and O5 remain assigned by higher-priority conditions, and O3 remains the residual. Cross-cutting shocks therefore have exactly one assignment.

Final controls:

- Probability sum: **1.000000000 D**.
- Precise weighted value: **$10.625947050 D**.
- Weighted value using displayed two-decimal outcome values: **$10.626800000 D**.
- Both round to **$10.63**.
- IDs are present and unique.
- R2’s O1 and O2 changes both appear in the change log.
- The final JSON parses; probabilities and fair values are numeric and match the table.

## Change log coverage

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R2 | O1 | 15% → 15% | $32.65 → **$28.08** |
| R2 | O2 | 38% → 38% | $19.14 → **$16.66** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Commerce Network | 15% | **$28.08** |
| O2 | Funded Compounder | 38% | **$16.66** |
| O3 | Checkout Utility | 30% | **$0.28** |
| O4 | Regulated Retrenchment | 14% | **$0.00** |
| O5 | Capital Break | 3% | **$0.00** |

**Weighted fair value: $10.63 per share**

**Ledger:** No V-stage rows. No small error required correction, and no larger unsupported problem was identified and left unapplied.

```json
[
  {
    "id": "O1",
    "name": "Commerce Network",
    "description": "Card, memberships, shopping, advertising and other direct consumer services become a material second profit pool while current data and regulatory advantages extend into repeat direct use.",
    "probability": 0.15,
    "fair_value": 28.08
  },
  {
    "id": "O2",
    "name": "Funded Compounder",
    "description": "Core checkout and consumer credit remain dominant while deposits, licences, data, short duration and renewable risk-transfer funding enable profitable growth without material common-equity financing.",
    "probability": 0.38,
    "fair_value": 16.66
  },
  {
    "id": "O3",
    "name": "Checkout Utility",
    "description": "Klarna remains a scaled payment and credit option, but customer multi-homing and partner distribution power constrain growth and owner returns.",
    "probability": 0.30,
    "fair_value": 0.28
  },
  {
    "id": "O4",
    "name": "Regulated Retrenchment",
    "description": "Binding regulation, remediation, credit or funding pressure, or a material partner loss forces product or geographic contraction without formal restructuring.",
    "probability": 0.14,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Capital Break",
    "description": "Default, resolution, coercive recapitalization, distressed sale or liquidation interrupts the operating path and leaves common equity with no recovery.",
    "probability": 0.03,
    "fair_value": 0.00
  }
]
```