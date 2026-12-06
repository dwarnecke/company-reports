# Review — HONA

No additional error requires correction. The Refute-stage O4 adjustment, the corrected supporting disclosures, the final outcome table, and the Compare-stage result all reproduce.

Valuation date: **November 10, 2026**. Security: Honeywell Aerospace Inc. common stock, Nasdaq ticker **HONA**. Figures are USD millions except per-share amounts.

## Changed schedule: O4 Restructuring

O4 was the only outcome whose value changed after the Model stage.

| Event | Date | Days after valuation | Common receipt/recovery | Discount factor at 9.39% | Present value per diluted share |
|---|---|---:|---:|---:|---:|
| Declared dividend | 2026-12-04 | 24 | $126.800M `[D/J]` | 1.005918770 | **$0.396770 `[D]`** |
| Qualifying restructuring | P1–P10 | — | $0 common recovery `[J]` | — | **$0.000000** |
| **O4 total** |  |  |  |  | **$0.396770** |

Inputs and calculation:

- The board declared a **$0.40-per-share dividend**, payable December 4 to holders of record November 13 `[F]`. [SEC, Honeywell Aerospace Inc. Form 8-K dated October 28, 2026, Item 8.01](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000031/hona-20261028.htm).
- Estimated dividend-eligible shares: 317.0M `[J]`, based on the latest quarterly basic weighted average. The exact November 13 record-date count was unavailable.
- Valuation denominator: 317.7M diluted shares `[F]`. The filing reports 317.0M quarterly basic shares, 0.7M dilutive securities, and 317.7M diluted shares. [SEC, Honeywell Aerospace Inc. Q3 2026 Form 10-Q, cover and Note 13, pp. 1 and 23](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm).
- Dividend total: \(0.40\times317.0=\$126.800M\) `[D/J]`.
- Gross amount per diluted share: \(126.800/317.7=\$0.399118665\) `[D]`.
- Discount factor: \(1.0939^{24/365}=1.005918770\) `[D]`.
- O4 value: \(0.399118665/1.005918770=\mathbf{\$0.396770273}\) `[D]`.

The estimate differs from Refute’s stored $0.396770 by only $0.000000273 and therefore does not change the displayed $0.40 value.

## Applied-finding checks

- **R1 passed.** Removing post-default corporate principal contributions from common holders and valuing only the pre-event dividend plus zero recovery raises O4 by $0.396770 and weighted value by \(2\%\times0.396770=\mathbf{\$0.007935}\). The SEC filing supports the dividend amount and timing. This remains a valid calculation-error correction.
- **R2 passed.** The O3 schedule independently sums to $7,567.563229 of explicit-period PV, $5,467.118030 of terminal PV and $558.000 of excess assets. Equity value is $13,592.681259, or **$42.784644 per share**. The corrected supporting totals have no headline-value effect.
- **R3 passed.** The 10-Q states that the $1.125B trademark consideration consists of 60 monthly payments of $18.75M over five years. Continuing the payment beyond that period in the original pre-fade sensitivity was erroneous. [SEC, Honeywell Aerospace Inc. Q3 2026 Form 10-Q, Note 3, p. 13](https://www.sec.gov/Archives/edgar/data/2089271/000208927126000032/hona-20260926.htm). Recalculated sensitivity values remain O1 $210.697750, O2 $145.949426 and O3 $37.394766; the weighted sensitivity correction is +$1.7117. Base outcome values are unaffected.

Sources were reopened on **November 10, 2026 at approximately 19:42 CST**.

## Final checks

- Probability total: \(0.30+0.53+0.15+0.02=\mathbf{1.000000000000}\).
- Exact weighted value:

\[
0.30(210.525566)+0.53(143.146512)+0.15(42.784644)+0.02(0.396770273)
=\mathbf{145.450953165}
\]

- Weighting the displayed two-decimal values produces $145.4535, which also rounds to **$145.45**.
- The Refute change log correctly records O4 as $0.00 → $0.40 with probability unchanged at 0.02. Compare adopted no subsequent discrepancy.
- The partition remains exclusive and exhaustive: O4 is tested first, O3 second, O1 third, and O2 receives every residual solvent, non-eroded future. Cross-cutting shocks are assigned by their resulting business condition.
- The JSON parses successfully, contains four unique IDs, uses numeric probabilities and values, sums to 1, and matches the table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Installed-base unlock | 0.30 | **$210.53** |
| O2 | Costly capacity | 0.53 | **$143.15** |
| O3 | Franchise erosion | 0.15 | **$42.78** |
| O4 | Restructuring | 0.02 | **$0.40** |

**Weighted fair value: $145.45 per share**

Nothing needs fixing. The Review-stage ledger therefore has no rows.

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

```json
[
  {
    "id": "O1",
    "name": "Installed-base unlock",
    "description": "Specific supplier remedies become productive in P2-P3, output recouples to orders, aftermarket and defense demand convert, and the 2030 target architecture is achieved.",
    "probability": 0.30,
    "fair_value": 210.53
  },
  {
    "id": "O2",
    "name": "Costly capacity",
    "description": "Supply improves, but allocation constraints, redundancy, vertical integration, stand-alone costs, working capital and capex prevent full target conversion.",
    "probability": 0.53,
    "fair_value": 143.15
  },
  {
    "id": "O3",
    "name": "Franchise erosion",
    "description": "Repeated delivery or quality failure causes penalties, dual-sourcing, design-outs or customer termination across material programs, while installed-base cash delays but does not prevent impairment.",
    "probability": 0.15,
    "fair_value": 42.78
  },
  {
    "id": "O4",
    "name": "Restructuring",
    "description": "Operating or contingent-liability stress combines with leverage and refinancing needs to cause default, coercive exchange, rescue recapitalization, bankruptcy or insolvency-driven liquidation.",
    "probability": 0.02,
    "fair_value": 0.40
  }
]
```