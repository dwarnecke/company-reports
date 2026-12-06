# Aurora Innovation, Inc. — Review

## Conclusion

No correction is required. The independent recomputation matches the refute-stage values to decimal precision. Compare made no subsequent model changes.

- Probabilities sum to exactly **1.00**.
- Exact weighted value is **$2.2485943 per share**, or **$2.25**.
- The rounded outcome values independently produce $2.2508, also **$2.25**.
- Every refute-stage change appears in its change log.
- The final JSON parses, contains exactly the required fields, and matches the outcome table.

Calculations are reproducible in [06-review-final.ps1](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261113T000704Z-2ea7/workings/06-review-final.ps1).

## Applied findings rechecked

### R1 — Finite NOL shield

Aurora reported $2.688 billion of federal NOLs at December 31, 2025 and states that post-2017 federal NOLs generally offset no more than 80% of taxable income. The filing also supports the previously disclosed Section 382, expiration and valuation-allowance limitations. [SEC, *2025 Form 10-K*, “Our ability to utilize our net operating loss carryforwards may be limited,” p. 26, and Note 11, pp. 74–75; reopened November 12, 2026, 19:17 CST](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm).

The independently rebuilt O2 post-period-10 shield is:

| Period | Operating income | Beginning NOL | NOL used | Tax shield | PV of shield | Ending NOL |
|---:|---:|---:|---:|---:|---:|---:|
| 11 | 681.502 | 4,475.134 | 545.201 | 136.300 | 50.177 | 3,929.933 |
| 12 | 705.354 | 3,929.933 | 564.283 | 141.071 | 47.423 | 3,365.649 |
| 13 | 730.042 | 3,365.649 | 584.033 | 146.008 | 44.821 | 2,781.616 |
| 14 | 755.593 | 2,781.616 | 604.474 | 151.119 | 42.361 | 2,177.141 |
| 15 | 782.039 | 2,177.141 | 625.631 | 156.408 | 40.036 | 1,551.510 |
| 16 | 809.410 | 1,551.510 | 647.528 | 161.882 | 37.839 | 903.982 |
| 17 | 837.740 | 903.982 | 670.192 | 167.548 | 35.762 | 233.790 |
| 18 | 867.060 | 233.790 | 233.790 | 58.448 | 11.392 | — |
|  |  |  |  | **Total** | **309.811** |  |

This reproduces R1’s O2 effect of **+$0.140094 per share**.

O3’s shield runs from periods 11–93 and has PV of **$20.552 million**, or **+$0.009294 per share before the equity floor**. Its reported value remains zero.

### R2 — Valuation-date excess assets

The filing confirms $141 million cash and $893 million short-term investments at September 30, excluding $17 million restricted cash. [SEC, *Q3 2026 Form 10-Q*, “Liquidity and Capital Resources,” p. 20; reopened November 12, 2026, 19:17 CST](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

Management guided to approximately $250 million of Q4 cash use. [SEC, *Q3 2026 Shareholder Letter*, CFO discussion, slide 12; reopened November 12, 2026, 19:17 CST](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm).

The timing bridge reproduces:

| Line | Amount |
|---|---:|
| Unrestricted September liquidity | 1,034.000 |
| Minimum operating balance `[J]` | (800.000) |
| September excess assets | **234.000** |
| Estimated use through November 12: $250 × 43/92 `[D/J]` | (116.848) |
| Valuation-date excess assets | **117.152** |

The reproduced effect is **−$0.052838 per share** for O1 and O2. O3 and O4 remain at zero after the equity floor.

### R3 — Funding and probabilities

The filing confirms that Aurora expects continued operating losses, will need additional capital, had at least twelve months of liquidity and may lack favorable future capital-market access. Its amended ATM authorization permits up to $1 billion of Class A issuance. [SEC, *Q3 2026 Form 10-Q*, Risks and Uncertainties p. 10, Liquidity pp. 20–21, and ATM Offering pp. 23–24; reopened November 12, 2026, 19:17 CST](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm).

The driver schedules independently reproduce cumulative funding of:

| Outcome | Recomputed funding | Refute-stage funding | Difference |
|---|---:|---:|---:|
| O1 | 2,302.989 | 2,302.989 | — |
| O2 | 3,799.180 | 3,799.180 | — |
| O3 | 3,203.892 | 3,203.892 | — |
| O4 | 1,290.000 | 1,290.000 | — |

Changing probabilities from 22%/36%/27%/15% to 20%/33%/25%/22% reproduces R3’s weighted effect of **−$0.223191 per share**.

## Changed valuation schedules

Only the refute-stage corrections are reprinted.

| Outcome | PV periods 1–10 | PV terminal/recovery | Added NOL shield | Excess assets | Unfloored value/share | Final value | Difference from refute |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 6,242.037 | 16,475.347 | — | 117.152 | 10.325605 | **10.325605** | < $0.000000001 |
| O2 | (2,339.532) | 3,142.089 | 309.811 | 117.152 | 0.555980 | **0.555980** | < $0.000000001 |
| O3 | (2,490.012) | 15.538 | 20.552 | 117.152 | (1.056669) | **0.000000** | — |
| O4 | (1,139.911) | 54.951 | N/A | 117.152 | (0.437635) | **0.000000** | — |

## Final checks

| Check | Result |
|---|---|
| Outcome IDs unique and populated | Pass |
| Names, probabilities and values populated | Pass |
| Probability total within `1e-9` | **1.000000000 — Pass** |
| Required R1–R3 change-log entries present | Pass |
| Compare-stage applied changes | None |
| Exact weighted calculation | **$2.2485942766** |
| Weighted value to cents | **$2.25** |
| Rounded-table weighted calculation | $2.2508 → **$2.25** |
| JSON parses | Pass |
| JSON is a bare four-object array | Pass |
| JSON fields exactly `name`, `probability`, `fair_value` | Pass |
| JSON matches table | Pass |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | DaaS Standard | **0.20** | **$10.33** |
| O2 | Hybrid Network | **0.33** | **$0.56** |
| O3 | Route-Limited Niche | **0.25** | **$0.00** |
| O4 | Funding Exit | **0.22** | **$0.00** |

**Weighted fair value: $2.25 per share**

## Ledger

No review-stage errors or unsupported applied changes were found; no ledger rows are added.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {"name": "DaaS Standard", "probability": 0.20, "fair_value": 10.33},
  {"name": "Hybrid Network", "probability": 0.33, "fair_value": 0.56},
  {"name": "Route-Limited Niche", "probability": 0.25, "fair_value": 0.00},
  {"name": "Funding Exit", "probability": 0.22, "fair_value": 0.00}
]
```