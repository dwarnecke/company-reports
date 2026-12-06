# BA — Review

The corrected values pass the final check. Independent recomputation from the recorded drivers reproduced every post-refute value to less than one cent. No numerical valuation or probability required another correction.

Calculations are reproducible in [review_calc.ps1](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BA-20261029T235003Z-cc79/review_calc.ps1) and its [output](/C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/BA-20261029T235003Z-cc79/review_calc_output.txt).

## Touched baseline and timing

The excess-asset correction reproduces as:

\[
9.498+11.216-0.043-8.000-0.087=\$12.584\text{B}.
\]

The TTM operating baseline was unchanged. Shares remain 830.550M, the hurdle 9.18%, and terminal growth 3.00%. P1–P10 end on October 29, 2027–2036. The P10 discount factor is:

\[
(1.0918)^{10}=2.406749552.
\]

## Changed schedules

Only P8–P10 changed operationally: terminal reinvestment now uses NOPAT, and the unsupported R-path owner-cash override was removed. Amounts are $ billions.

| Outcome | Period/end | Revenue | NOPAT | Common NI | D&A | Capex | WC investment | Owner cash | PV |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| I | P8 / 2034-10-29 | 161.245 | 11.242 | 9.346 | 3.870 | 4.837 | 2.245 | 6.134 | 3.038 |
| I | P9 / 2035-10-29 | 166.728 | 11.618 | 9.722 | 4.001 | 5.002 | 2.319 | 6.403 | 2.905 |
| I | P10 / 2036-10-29 | 172.386 | 12.006 | 10.110 | 4.137 | 5.172 | 2.396 | 6.680 | 2.776 |
| C | P8 / 2034-10-29 | 150.930 | 8.372 | 6.476 | 3.622 | 4.528 | 1.830 | 3.740 | 1.852 |
| C | P9 / 2035-10-29 | 156.126 | 8.658 | 6.762 | 3.747 | 4.684 | 1.893 | 3.932 | 1.784 |
| C | P10 / 2036-10-29 | 161.490 | 8.952 | 7.056 | 3.876 | 4.845 | 1.957 | 4.131 | 1.716 |
| D | P8 / 2034-10-29 | 138.387 | 6.620 | 4.724 | 3.460 | 4.152 | 1.791 | 2.242 | 1.110 |
| D | P9 / 2035-10-29 | 143.847 | 7.328 | 5.432 | 3.596 | 4.315 | 2.029 | 2.684 | 1.218 |
| D | P10 / 2036-10-29 | 149.496 | 8.094 | 6.198 | 3.737 | 4.485 | 2.288 | 3.163 | 1.314 |
| R | P8 / 2034-10-29 | 103.665 | 2.836 | 0.366 | 2.488 | 3.110 | 0.796 | (1.052) | (0.521) |
| R | P9 / 2035-10-29 | 106.510 | 3.270 | 0.878 | 2.556 | 3.195 | 0.996 | (0.757) | (0.343) |
| R | P10 / 2036-10-29 | 109.433 | 3.481 | 1.141 | 2.626 | 3.283 | 1.084 | (0.599) | (0.249) |

Every operating-balance-sheet roll reconciles exactly: change in invested capital equals capex minus D&A plus working-capital investment, with maximum reproduced error of $0.000000B.

## Valuation recomputation

Terminal value equals `P10 owner cash × 1.03 / (0.0918 − 0.03)`. Amounts other than per-share values are $ billions.

| Outcome | PV explicit | Terminal value | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Final/share |
|---|---:|---:|---:|---:|---:|---:|---:|
| I | 36.665 | 111.334 | 46.259 | 12.584 | 95.508 | $114.993947 | $114.99 |
| C | 22.025 | 68.847 | 28.606 | 12.584 | 63.214 | $76.111425 | $76.11 |
| D | 6.302 | 52.714 | 21.903 | 12.584 | 40.789 | $49.111100 | $49.11 |
| R | (23.184) | (9.991) | (4.151) | 12.584 | (14.751) | $(17.760453) | $0.00 |
| B | (10.910) | — | — | — | (10.910) | $(13.135755) | $0.00 |

The R and B equity floors bind. B remains the unchanged P2 reset path, using P1/P2 owner-funding flows of $(5.5)B and $(7.0)B and zero representative common recovery.

## Change and partition checks

The changes comply with the policy:

- NOPAT-based terminal reinvestment corrects a reproduced formula error because return on new capital is measured on NOPAT.
- The $17M excess-asset correction follows directly from the recorded balance-sheet inputs.
- Removing the R override eliminates an unsupported schedule adjustment. The corrected R path independently fails the offset test.
- Compare changed no outcome, probability, or value.

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| NOPAT terminal reinvestment and corrected excess assets | I | 0.30 → 0.30 | $120.42 → $114.99 |
| NOPAT terminal reinvestment and corrected excess assets | C | 0.39 → 0.39 | $82.32 → $76.11 |
| NOPAT terminal reinvestment and corrected excess assets | D | 0.09 → 0.09 | $56.23 → $49.11 |
| NOPAT terminal reinvestment, corrected excess assets, and removed override | R | 0.18 → 0.18 | $0.00 → $0.00; unfloored $(7.69) → $(17.76) |

The ordered partition remains exclusive and exhaustive:

- I passes commercial and integrated normalization.
- C passes commercial recovery but fails integrated normalization because BDS remains below the 5% threshold.
- D fails commercial recovery but passes the offset test: $28.984B of BDS+BGS earnings exceeds the $14.108B burden, while P8–P10 owner cash totals $8.089B.
- R fails commercial recovery and the offset test: P8–P10 owner cash totals $(2.409)B and is positive in zero years.
- B is tested first. Every non-B future then follows one of two complementary commercial branches and one of two complementary secondary branches.
- ULA/Vulcan remains cross-cutting and creates no sixth outcome.

Probability and weighted-value checks:

\[
0.30+0.39+0.09+0.18+0.04=1.000000.
\]

Using unrounded values:

\[
0.30(114.993947)+0.39(76.111425)+0.09(49.111100)
=68.601639.
\]

Using displayed outcome values gives $68.599800. Both round to $68.60.

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| I | Integrated recovery | 0.30 | $114.99 |
| C | Commercial-led recovery | 0.39 | $76.11 |
| D | Defense-led survival | 0.09 | $49.11 |
| R | Industrial relapse | 0.18 | $0.00 |
| B | Balance-sheet reset | 0.04 | $0.00 |

Weighted fair value: **$68.60**

Fixed:

| Where | Error | Before → after |
|---|---|---|
| Saved refute change record | Correct values were present, but its summary omitted the per-outcome before/after entries | Missing → restored above; no valuation change |

Left as is:

| Problem | Signed per-share effect |
|---|---:|
| ULA/Vulcan expected loss and support beyond Boeing’s recorded $750M guarantee remain undisclosed, so no evidence supports a cash-flow correction | Up to **−$0.83/share**, guarantee-only P1 bound; additional effect not quantifiable |

```json
[
  {
    "id": "I",
    "name": "Integrated recovery",
    "description": "Commercial normalization passes, BDS escapes legacy fixed-price economics, and BGS remains strong.",
    "probability": 0.30,
    "fair_value": 114.99
  },
  {
    "id": "C",
    "name": "Commercial-led recovery",
    "description": "Commercial production and inventory conversion recover while defense remains charge-prone and BGS cushions the drag.",
    "probability": 0.39,
    "fair_value": 76.11
  },
  {
    "id": "D",
    "name": "Defense-led survival",
    "description": "Commercial recovery fails, but the newer defense portfolio and BGS cover the operating and financing burden without a reset.",
    "probability": 0.09,
    "fair_value": 49.11
  },
  {
    "id": "R",
    "name": "Industrial relapse",
    "description": "Repeated commercial disruption and weak defense execution overwhelm services, but refinancing prevents a formal balance-sheet reset.",
    "probability": 0.18,
    "fair_value": 0.00
  },
  {
    "id": "B",
    "name": "Balance-sheet reset",
    "description": "Default, bankruptcy, distressed exchange, or a coercive recapitalization materially impairs existing common equity.",
    "probability": 0.04,
    "fair_value": 0.00
  }
]
```