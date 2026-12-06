# NTLA — Review stage

The corrected model withstands the final review with two small fixes:

- O6’s debt settlement belonged in P5, when the loan matures, rather than P10. This reduces O6’s unfloored value by $0.13 per share, but the common-equity floor keeps its reported value at $0.00.
- The cents-only outcome table and JSON imply a weighted value of $10.05. The previously reported $10.04 used unreported, full-precision outcome values. The final table, weighted value and JSON are now mutually reproducible.

No probabilities, outcome definitions or reported outcome values changed. Sources were re-opened November 9, 2026, at approximately 15:00 CST. Figures below are sourced facts or identified derived amounts.

## Recalculation

The review script tested decimal arithmetic, reconstructed the refute-stage adjustments, reran every outcome from its drivers, checked discount factors and terminal values, and validated the final JSON. It is preserved at [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261109T192344Z-a3d9/workings/06-review-final.ps1) with SHA-256 `9FD9B0B6FBE76286AFE498136E5494DB9B0FA22358A27098E3EA474DB01DF2C9`.

### Corrected baseline inputs rederived

Amounts are $ millions except shares and ratios.

| Input | Calculation | Result |
|---|---|---:|
| Q3 operating cash use | $285.889 nine-month use − $200.459 six-month use | $85.430 |
| Q3 capex | $2.776 nine-month capex − $1.888 six-month capex | $0.888 |
| Valuation-date cash depletion | ($85.430 + $0.888) × 4 × 40 / 365 | $37.838027 |
| Excess assets | $426.304 − $37.838027 | $388.465973 |
| Diluted shares | 146.656668 + 0.044450 + 0.199822 + 0.012900 | 146.913840 |
| Debt maturity cash | $75.000 × 1.0475 | $78.562500 |
| Carrying-to-cash factor | $78.562500 / $73.731 | 1.0655287464 |

The cash-flow inputs reproduce the statements in Intellia’s [Q3 2026 Form 10-Q, cash-flow statement, p. 6](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) and [Q2 2026 Form 10-Q, cash-flow statement, p. 6](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm).

### Outcome recomputation

Values are per diluted share before display rounding. “Earlier value” is the corrected Refute/Compare-stage value.

| Outcome | Earlier value | Review recomputation before new timing fix | Final value |
|---|---:|---:|---:|
| O1 | $24.2554996373 | $24.2554996373 | $24.2554996373 |
| O2 | $15.4089513271 | $15.4089513271 | $15.4089513271 |
| O3 | $0.0000000000 | $0.0000000000 | $0.0000000000 |
| O4 | $0.0000000000 | $0.0000000000 | $0.0000000000 |
| O5 | $0.0000000000 | $0.0000000000 | $0.0000000000 |
| O6 | $0.0000000000 | $0.0000000000 | $0.0000000000 |
| O7 | $0.0000000000 | $0.0000000000 | $0.0000000000 |

For every outcome, the owner-cash bridge, invested-capital roll, period-end dates, discounting, terminal formula and equity floor recomputed without a difference from the corrected model, except for O6’s settlement timing.

## Changed valuation schedule

No operating schedule changed. Only O6’s debt-settlement timing required correction.

The loan matures September 4, 2031, and therefore falls inside P5, the twelve months ending November 9, 2031—not P10 ending November 9, 2036. The filed principal, carrying amount, exit fee and maturity are in Intellia’s [Q3 2026 Form 10-Q, Debt Note 10, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm).

| O6 valuation item | Earlier P10 treatment | Corrected P5 treatment | Change |
|---|---:|---:|---:|
| Settlement cash | $78.562500m | $78.562500m | — |
| Settlement PV | $34.011115m | $52.981663m | −$18.970548m to equity value |
| Unfloored per-share value | −$2.941182 | −$3.070309 | **−$0.129127** |
| Reported per-share value | $0.00 | $0.00 | $0.00 |

The equity floor therefore prevents this correction from changing either O6’s reported value or the weighted value.

## Applied-finding source check

| Earlier finding | Source and review result | Effect check |
|---|---|---|
| R1: valuation-date cash depletion | The Q3 and Q2 cash-flow statements support the operating-cash-use and capex differences above. | Reproduced: O1/O2/O3 approximately +$0.11 each; weighted +$0.07. |
| R2: unsupported terminal excess returns | The filing continues to describe co-owned or licensed IP, adverse U.S. priority proceedings, possible non-issuance, invalidation, design-around and expiry risks. It does not establish a structural moat supporting perpetual returns above the hurdle. [Q3 2026 Form 10-Q, Risk Factors, pp. 44–50](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm). | Reproduced: O1 −$32.72; O2 −$8.05; O3 −$7.39 reported; O5 $0 reported; weighted −$9.05. |
| R3: omitted post-quarter RSUs | The company reported 44,450 RSUs on October 1, 199,822 on October 26 and 12,900 on November 1. [October 2 release, paragraphs 1–3](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-reports-inducement-grants-under-nasdaq-23), [October 28 release, paragraphs 1–4](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-reports-inducement-grants-under-nasdaq-24), [November 6 release, paragraphs 1–3](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-reports-inducement-grants-under-nasdaq-25). | Reproduced: 146.913840m shares; O1 −$0.04, O2 −$0.03 and weighted −$0.02 sequential effects. |
| R4: debt exit-fee factor | Debt Note 10 supports $75m principal, $73.731m carrying value and a maximum 4.75% maturity fee. | Reproduced factor 1.0655287464; O6 remains at $0.00. |

Compare adopted no outside discrepancies, so it introduced no additional model change requiring source verification.

## Remaining limitations

The review found no unsupported applied assumption requiring reversal. The earlier unresolved, unapplied limitations remain:

- O1 and O2’s 5,145 cumulative HAE treatments exceed the roughly 2,160 patients implied by the company-sponsored physician survey, although that survey is not a market cap. The previously reported standalone weighted sensitivity remains −$8.45 and is not incorporated. [Intellia 2025 Form 10-K, Business, p. 8](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm).
- Refinancing after September 2031 remains uncontracted. Its effect cannot be calculated without inventing replacement terms or a repayment path. [Q3 2026 Form 10-Q, Debt Note 10, pp. 14–15](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm).
- The 275,061 options granted October 26 remain excluded because gross inclusion would ignore exercise proceeds and be inconsistent with the treatment of the existing option pool. The previously reported maximum weighted dilution estimate is −$0.02 and remains unapplied. [October 28 inducement-grant release, paragraphs 1–4](https://ir.intelliatx.com/news-releases/news-release-details/intellia-therapeutics-reports-inducement-grants-under-nasdaq-24).

These are existing R5–R7 findings and therefore are not duplicated as new Review-ledger rows.

## Partition and integrity checks

The partition remains exhaustive and mutually exclusive:

1. Capital break `D` is tested first and assigns O7.
2. The four possible `H`/`N` combinations assign O1, O2, O3 or the remaining neither-franchise branch.
3. `A` assigns O4 within that remaining branch.
4. `R` then assigns O5.
5. The residual assigns O6.

The ordered rule prevents all 21 outcome pairs from overlapping and assigns every future to exactly one outcome. The new O6 timing correction changes no partition variable or observable test.

Other integrity results:

- Probability total: `0.16 + 0.40 + 0.08 + 0.18 + 0.05 + 0.07 + 0.06 = 1.00`.
- IDs are present and unique.
- JSON probabilities and values parse as numbers.
- JSON and outcome-table values agree.
- Weighting full-precision outcome values gives $10.0444604728, or $10.04.
- Weighting the required cents-only table and JSON gives `0.16 × $24.26 + 0.40 × $15.41 = $10.0456`, or **$10.05**. The final reported figure uses this reproducible cents-only calculation.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O6 | 0.07 → 0.07 | $0.00 → $0.00; unfloored −$2.94 → −$3.07 |
| V2 | Weighted | 1.00 → 1.00 | $10.04 → $10.05 reported; no underlying outcome economics changed |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Dual franchise | 0.16 | $24.26 |
| O2 | HAE franchise | 0.40 | $15.41 |
| O3 | ATTR rescue | 0.08 | $0.00 |
| O4 | Niche HAE | 0.18 | $0.00 |
| O5 | Platform renewal | 0.05 | $0.00 |
| O6 | Asset runoff | 0.07 | $0.00 |
| O7 | Capital break | 0.06 | $0.00 |

Weighted fair value: **$10.05 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | O6 discounted its $78.5625m settlement at P10 even though the filed September 4, 2031 maturity falls inside P5. Settlement PV changes from $34.011m to $52.982m. | Confirmed | Yes | O6 **−$0.13 unfloored**, $0.00 reported; weighted $0.00 |
| V2 | Calculation error | The earlier $10.04 weighted presentation used hidden full-precision outcome values and cannot be reproduced from the required cents-only table or JSON. Weighting the displayed values produces $10.0456. | Confirmed | Yes | O1–O7 $0.00; reported weighted value **+$0.01** |

```json
[
  {
    "id": "O1",
    "name": "Dual franchise",
    "description": "Lonvo-z forms a broad positive-cash HAE franchise and nex-z also becomes a positive-cash ATTR franchise without a capital break.",
    "probability": 0.16,
    "fair_value": 24.26
  },
  {
    "id": "O2",
    "name": "HAE franchise",
    "description": "Lonvo-z forms a broad positive-cash HAE franchise while nex-z does not become a qualifying ATTR franchise and no capital break occurs.",
    "probability": 0.40,
    "fair_value": 15.41
  },
  {
    "id": "O3",
    "name": "ATTR rescue",
    "description": "Lonvo-z does not form a broad HAE franchise, but nex-z becomes the positive-cash ATTR franchise without a capital break.",
    "probability": 0.08,
    "fair_value": 0.00
  },
  {
    "id": "O4",
    "name": "Niche HAE",
    "description": "Lonvo-z launches but remains a niche or uneconomic HAE product, nex-z does not qualify, and no replacement platform or capital break supersedes it.",
    "probability": 0.18,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Platform renewal",
    "description": "Neither lead asset becomes a franchise, but another owned or partnered program reaches the partition rule's qualifying validation event without a capital break.",
    "probability": 0.05,
    "fair_value": 0.00
  },
  {
    "id": "O6",
    "name": "Asset runoff",
    "description": "No capital break occurs, neither lead asset qualifies, lonvo-z does not otherwise launch, and no replacement program validates before P10.",
    "probability": 0.07,
    "fair_value": 0.00
  },
  {
    "id": "O7",
    "name": "Capital break",
    "description": "Bankruptcy, liquidation, accelerated default, creditor restructuring or another insolvency event materially impairs common equity by P10.",
    "probability": 0.06,
    "fair_value": 0.00
  }
]
```