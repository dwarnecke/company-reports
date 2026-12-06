# Walmart Inc. — Review

Valuation date: November 9, 2026. USD millions except percentages and per-share amounts. **S** denotes sourced fact, **D** a reproduced calculation and **J** a judgment.

## Review conclusion

The post-Refute and post-Compare values reproduce from the forecast drivers. No arithmetic, formula, transcription, schedule, probability, outcome-table or JSON error required correction.

One larger problem remains unapplied under the Review rules: the model treats Walmart’s entire $4.867 billion investment portfolio as an excess asset attributable to common shareholders. The filing supports the gross fair value, but not the after-tax, unrestricted amount realizable by common holders. Consequently, the final $35.89 weighted value retains a possible overstatement of as much as $0.61 per share.

No Review change log is required because no outcome, probability or value was changed. No schedule is reprinted because this stage made no schedule correction.

## Recalculation

The review used:

- `r = 0.0488 + 0.0441 = 0.0929`.
- Diluted shares: 7,957.746241 million.
- Net borrowing: `36.816% × net investment`.
- Owner cash: net income attributable to common + D&A − capex − working-capital investment − other reinvestment + net borrowing.
- Discount factor: `1 / (1 + 0.0929)^t`, built by repeated decimal multiplication.
- Terminal value: terminal owner cash divided by `r − g`.
- Equity value: PV of P1–P10 owner cash + PV of terminal value + $4,867 million of modeled excess assets.

The complete calculation and validation are reproducible in [06-review-wmt.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261109T234034Z-20e0/workings/06-review-wmt.ps1:39).

### Period-one timing

The corrected component formula is:

`P1 net sales = $173,773.883750 + $564,427.701250 × outcome growth factor`

The first term is 83/92 of implied FY2027 Q4 sales. The second contains FY2028 Q1 and Q2 starting amounts, the Q3 guidance midpoint and the final nine-day Q4 stub. The underlying release reports Q2 net sales of $186.100 billion and provides the Q3 and FY2027 growth guidance used in the bridge. [Walmart, “Second Quarter Results,” Guidance and Condensed Consolidated Statements of Income, pp. 5 and 8](https://www.sec.gov/Archives/edgar/data/104169/000010416926000145/earningsreleasefy27q2.htm), retrieved November 9, 2026, 19:00 CST.

| Outcome | Corrected P1 net sales D | R2 per-share effect D |
|---|---:|---:|
| O1 | $765,515.916 | +$0.116452 |
| O2 | 761,941.441 | +0.153499 |
| O3 | 756,826.404 | +0.185692 |
| O4 | 747,235.310 | +0.120926 |

R2’s weighted effect independently recomputes to $0.146650 per share, or $0.15 rounded.

### Terminal values and DCF

| ID | Terminal sales D | Terminal owner cash D | Terminal value at P10 D | PV explicit D | PV terminal D | Excess assets | Equity value D | Per share D |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $1,137,318.761 | $33,904.314 | $539,019.294 | $146,195.057 | $221,717.540 | $4,867 | $372,779.597 | $46.844871 |
| O2 | 1,068,022.003 | 27,844.284 | 429,033.650 | 125,323.442 | 176,476.587 | 4,867 | 306,667.029 | 38.536920 |
| O3 | 999,420.845 | 21,202.441 | 312,259.814 | 104,502.425 | 128,443.413 | 4,867 | 237,812.838 | 29.884446 |
| O4 | 842,085.035 | 5,351.775 | 64,556.992 | 50,980.423 | 26,554.555 | 4,867 | 82,401.977 | 10.354939 |
| O5 | — | — | — | — | — | — | $0 | 0.000000 |

The exact residual between these calculations and the values retained by Compare is below $0.000000001 per share for every outcome.

For O5, the earlier unsupported contributions of $5.0 billion, $10.0 billion and $15.0 billion produced an unfloored value of negative $3.070966 per share. Their removal reproduces a zero unfloored and reported value.

### Investment addition

Walmart reports $860 million of Level 1 equity investments, $2.781 billion of Level 2 equity investments and $1.226 billion of Level 3 debt investments:

`$860 + $2,781 + $1,226 = $4,867 million S`

Dividing by 7,957.746241 million shares gives $0.611605 per share D, exactly reproducing R3’s increase for O1–O4. The weighted increase is $0.608547 D.

However, Note 4 only establishes gross recurring fair value and where fair-value gains and losses are recorded. It does not allocate the portfolio to common shareholders or quantify tax basis, disposal limitations, strategic-use discounts or noncontrolling interests. [Walmart Form 10-Q for July 31, 2026, Note 4, “Fair Value Measurements,” investment table](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm), retrieved November 9, 2026, 19:00 CST. This limitation had already been identified in [Research](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261109T234034Z-20e0/01-research.md:179) and [Model assumption A12](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261109T234034Z-20e0/03-model.md:66).

## Applied-finding verification

| Finding | Review result |
|---|---|
| R1 | Confirmed: November 10 through January 31 is 83 days, and `83 + 89 + 92 + 92 + 9 = 365`. It was a display defect with no valuation effect. |
| R2 | Confirmed: the P1 component build and all four value changes reproduce independently, including the $0.146650 weighted increase. |
| R3 | Gross fair value and its $0.611605 per-share arithmetic reproduce, but its treatment as an exact common-holder excess asset does not; recorded below as V1 and left unapplied. |
| R4 | Confirmed qualitatively. The October 29 agreement states an approximately $6 billion initial additional commitment, including $125 million of development funding, plus maintenance, licensing and related fees. It does not disclose Walmart’s investment returns. [Symbotic Form 8-K, Item 1.01, paragraphs 1–10](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210d8k.htm); [Enterprise Master Automation Agreement, Exhibit 10.1](https://www.sec.gov/Archives/edgar/data/1837240/000119312526437874/d182210dex101.htm), retrieved November 9, 2026, 19:00 CST. |
| R5 | Confirmed: removing the unsupported O5 contributions changes unfloored value from negative $3.070966 to zero without changing reported common value. |
| C6 | Confirmed qualitatively. Walmart announced the combined memberships at $120 annually and said the associated costs were not expected to materially affect Q3 or full-year guidance. No disclosed member, churn or margin data support a numerical DCF change. [Walmart, “Meet Your $120 Life Hack,” October 20, 2026, offer and guidance-effect sections](https://corporate.walmart.com/news/2026/10/meet-your-120-life-hack), retrieved November 9, 2026, 19:00 CST. |

Every earlier changed outcome is present in a change log: R2 and R3 cover O1–O4, R5 covers O5, and C6 records its qualitative O1/O3 change.

## Partition and integrity checks

The representative schedules pass their intended ordered tests:

| Schedule | O1 pass periods / P10 | O2 pass periods / P10 | O4 pass periods / P10 | Assigned outcome |
|---|---:|---:|---:|---|
| O1 | 5 / 1 | 0 / 0 | 0 / 0 | O1 |
| O2 | 0 / 0 | 4 / 1 | 0 / 0 | O2 |
| O3 | 0 / 0 | 0 / 0 | 0 / 0 | O3 residual |
| O4 | 0 / 0 | 0 / 0 | 5 / 1 | O4 |

O5 remains the overriding first test. Exhausting all 16 Boolean combinations of funding failure, platform success, automation success and impairment assigns every combination exactly once under the ordered rule. The partition therefore remains mutually exclusive and jointly exhaustive.

Other integrity results:

- Probability sum: exactly `1.000000000000`.
- Exact weighted value: `$35.892463142006`.
- Weighted value using displayed per-share amounts: `$35.889650000000`.
- Both round to `$35.89`.
- Five unique outcome IDs.
- JSON parses successfully; probabilities and values are numeric and agree with the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 35.0% J | $46.84 D |
| O2 | Automation payoff | 24.0% J | $38.54 D |
| O3 | Retail resilience | 31.0% J | $29.88 D |
| O4 | Price-cost squeeze | 9.5% J | $10.35 D |
| O5 | Funding failure | 0.5% J | $0.00 D |

**Weighted fair value: $35.89 per share D**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | R3 adds the full $4.867 billion gross investment fair value to common equity. Note 4 supports the gross amount but not its after-tax, unrestricted common-holder value; Research and Model had expressly treated it as a reference rather than a valuation addition. The correct amount cannot be established without investment identity, tax basis, restrictions and NCI attribution. Under the Review rule this larger problem remains in the model. | Confirmed | No | O1–O4: −$0.61 to $0.00 each; O5: $0.00; weighted: −$0.61 to $0.00, bound. Full removal would be −$0.611605 per operating outcome and −$0.608547 weighted. |

```json
[
  {
    "id": "O1",
    "name": "Platform compounding",
    "description": "Advertising, marketplace, fulfillment, data and membership scale with delivery density until fully loaded digital transactions are at least as profitable as store shopping.",
    "probability": 0.35,
    "fair_value": 46.84
  },
  {
    "id": "O2",
    "name": "Automation payoff",
    "description": "Platform economics do not pass O1, but automation savings in freight, inventory placement and fulfillment exceed depreciation, maintenance and implementation costs.",
    "probability": 0.24,
    "fair_value": 38.54
  },
  {
    "id": "O3",
    "name": "Retail resilience",
    "description": "Neither transformation earns a decisive return, but procurement and distribution advantages preserve a large, low-margin omnichannel retailer.",
    "probability": 0.31,
    "fair_value": 29.88
  },
  {
    "id": "O4",
    "name": "Price-cost squeeze",
    "description": "Low-price traffic persists while fulfillment, labor, claims, depreciation, regulation and competition prevent adequate returns on elevated reinvestment.",
    "probability": 0.095,
    "fair_value": 10.35
  },
  {
    "id": "O5",
    "name": "Funding failure",
    "description": "A compound operational, legal, regulatory, cyber or financing shock causes default, coercive exchange, restructuring or liquidation.",
    "probability": 0.005,
    "fair_value": 0.00
  }
]
```