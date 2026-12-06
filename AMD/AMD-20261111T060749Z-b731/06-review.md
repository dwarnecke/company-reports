# AMD — Review stage

The final model remains unchanged at a probability-weighted fair value of **$157.19 per share [D]**. The independent reconstruction reproduced every outcome, discount factor, corrected terminal value, equity floor and per-share value. No small arithmetic, transcription or formula error required correction.

One larger issue remains: the 1,668-million-share denominator is AMD’s forecasted Q4 weighted-average share count—not an observed valuation-date diluted count—and includes potential acquisition shares. Review rules require leaving that assumption unchanged because the correct valuation-date diluted count cannot be established from the recorded sources.

Notation: **[F] sourced fact; [D] derived amount; [J] judgment.** USD amounts are millions except per-share figures.

## Recalculation

Constants and timing:

- Valuation date: **November 11, 2026**.
- P1 ends November 10, 2027; P10 ends November 10, 2036. Cash is discounted at each period end.
- Equity hurdle: `r = 0.0498 + 0.0441 = 0.0939` or **9.39% [D]**.
- Debt financing share: **11.0482% [D]**.
- Diluted shares: **1,668 million [J]**, unchanged.
- Latest-balance-sheet excess assets: $11,024.0.
- Reproduced pre-valuation stub owner cash: $698.9863.
- Corrected valuation-date excess assets: **$11,722.9863 [D/J]**.

The stub bridge independently reproduced:

\[
1{,}532.4851\ NI+485.8\ D\&A-407.2\ capex-770.4\ WC-245.2\ other+103.5244\ borrowing
=698.9863
\]

No other baseline was touched by Refute or Compare.

## Changed valuation schedules

The annual operating schedules were not edited by Refute or Compare, so they are not reprinted. The affected terminal, excess-asset and share-denominator schedules are:

| Outcome | P1 revenue | P1 owner cash | P10 revenue | P10 owner cash | PV of P1–P10 cash | Terminal NOPAT | Corrected terminal investment | Terminal owner cash | PV terminal | Excess assets | Unfloored equity | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 92,000.0 | 7,606.3 | 238,427.1 | 53,244.9 | 200,199.9 | 59,060.3 | 18,869.1 | 41,677.5 | 265,842.9 | 11,723.0 | 477,765.8 | **286.4303** |
| O2 | 87,500.0 | 5,000.4 | 168,740.4 | 23,414.2 | 102,768.9 | 30,735.0 | 9,819.5 | 21,306.5 | 135,905.0 | 11,723.0 | 250,396.9 | **150.1180** |
| O3 | 69,500.0 | 4,224.6 | 98,712.8 | 7,134.5 | 45,963.8 | 13,606.2 | 3,622.5 | 9,795.8 | 57,949.0 | 11,723.0 | 115,635.7 | **69.3260** |
| O4 | 49,000.0 | (1,657.2) | 45,659.0 | 2,538.4 | (247.1) | 2,988.3 | 1,259.7 | 1,411.3 | 7,783.7 | 11,723.0 | 19,259.6 | **11.5465** |
| O5 | 45,000.0 | (9,417.3) | — | — | (21,123.9) | — | — | — | — | 11,723.0 | **(9,400.9)** | **0.0000** |

O1–O3’s original terminal RONICs were respectively 45.26%, 22.07% and 11.53%. The reproduced correction increases terminal reinvestment until marginal RONIC equals the 9.39% hurdle. O4’s 4.74% terminal RONIC remains below the hurdle and was not raised. O5’s common-equity floor binds.

| Outcome | Earlier Compare value | Review recomputation | Rounded difference |
|---|---:|---:|---:|
| O1 | $286.43 | $286.4303 | $0.00 |
| O2 | $150.12 | $150.1180 | $0.00 |
| O3 | $69.33 | $69.3260 | $0.00 |
| O4 | $11.55 | $11.5465 | $0.00 |
| O5 | $0.00 | $0.0000 | $0.00 |

The maximum owner-cash bridge and operating-balance-sheet discrepancies were below $0.0000000000000000000001 million.

Calculations are reproduced in [06-review-recompute.ps1](C:/Users/Dylan/projects/company-reports/AMD/AMD-20261111T060749Z-b731/workings/06-review-recompute.ps1).

## Applied-finding verification

- **R1:** AMD reports approximately 12,600 issued patents but says no individual patent or expiry is material and that cross-licensing is customary. Its risk factors identify aggressive pricing, NVIDIA’s proprietary ecosystem and customer-developed accelerators as erosion channels. The evidence continues to support removing unsupported perpetual excess RONIC. [AMD 2025 Form 10-K, “Intellectual Property and Licensing,” pp. 10–11](https://www.sec.gov/Archives/edgar/data/2488/000000248826000018/amd-20251227.htm); [AMD Q3 2026 Form 10-Q, Item 1A, pp. 35–61](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). [F/J] Reproduced effects using the Refute-stage denominator: O1 −$50.9573, O2 −$19.2253 and O3 −$2.1233; weighted −$22.85 [D].

- **R2:** The $698.9863 stub owner cash is reproduced from the disclosed inputs. AMD’s October $1 billion public-equity investment changes asset composition but does not establish destruction of the modeled owner cash. [AMD Q3 2026 Form 10-Q, Note 11, p. 20](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). [F/D/J] The effect reproduces at +$0.4198 for O1–O4 and zero for floor-bound O5; weighted +$0.41.

- **R3:** The corrected priority—O5 before O4—removes the drafting conflict without changing a value. The $0.00 effect reproduces.

- **C1:** AMD’s slide 24 does report 1,668 million estimated Q4 diluted weighted-average shares, and the denominator change reproduces effects of O1 −$0.5011, O2 −$0.2626, O3 −$0.1213, O4 −$0.0202 and weighted −$0.2750. However, the same slide says the count includes potential Taalas and World Labs shares, with closings subject to approvals and conditions. [AMD, “Q3 2026 Financial Results,” filed Exhibit 99.2, slide 24](https://www.sec.gov/Archives/edgar/data/2488/000000248826000188/amdq32026earningsslidesf.htm). [F/D] AMD separately reported 1,640,087,251 common shares outstanding on October 28; that cover-page count is not itself diluted. [AMD Q3 2026 Form 10-Q, cover page](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm). [F]

All sources above were re-opened November 11, 2026 at 01:36 CST.

## Partition and integrity checks

The corrected partition remains exclusive and exhaustive:

1. Test O5 first for default, restructuring, liquidation or a claim-changing recapitalization.
2. Absent O5, test O4 for the commitment-damage and negative cumulative pre-financing owner-cash conditions.
3. Absent O4, test O1 for broad independent adoption.
4. Test O2 only after O1 fails.
5. Assign every remaining solvent future to O3.

All 16 logical combinations of the four preceding conditions produce exactly one assignment under this priority. Each representative schedule assigns to its own outcome. Cross-cutting shocks continue to be assigned according to their operating or financing consequence.

Probabilities total exactly **1.00** without rescaling. IDs are unique. Every prior applied change appears in its stage change log. The final JSON parses successfully, contains numeric probabilities and values, and matches the rounded outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Broad platform | 30% | **$286.43** |
| O2 | Concentrated scale | 37% | **$150.12** |
| O3 | Core fallback | 21% | **$69.33** |
| O4 | Operating retrenchment | 10% | **$11.55** |
| O5 | Balance-sheet break | 2% | **$0.00** |

**Weighted fair value: $157.19 per share.** The unrounded calculation is $157.185877; weighting the displayed rounded outcome values gives $157.1877, also $157.19.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | Compare described AMD’s 1,668-million Q4 weighted-average forecast as stronger valuation-date evidence. Slide 24 explicitly includes potential acquisition shares whose closings remained conditional, so it does not establish the diluted count on November 11. The correct date-specific count is unavailable; retain the prior result under Review’s restriction on larger changes. | Partly confirmed | No | If reverted to the preceding 1,665.087251-million estimate: O1 **+$0.50**, O2 **+$0.26**, O3 **+$0.12**, O4 **+$0.02**, O5 **$0.00**; weighted **+$0.27** — estimate. The actual effect is not computable without a valuation-date diluted count. |

```json
[
  {
    "id": "O1",
    "name": "Broad platform",
    "description": "Initial AI deployments lead to broad, independently funded repeat adoption across customers and product generations.",
    "probability": 0.30,
    "fair_value": 286.43
  },
  {
    "id": "O2",
    "name": "Concentrated scale",
    "description": "Large anchor deployments scale, but demand remains concentrated, customized, or dependent on warrants and vendor support.",
    "probability": 0.37,
    "fair_value": 150.12
  },
  {
    "id": "O3",
    "name": "Core fallback",
    "description": "AI accelerators remain limited, late, or transitory while EPYC, Embedded, semi-custom, and Client/Gaming preserve a profitable business.",
    "probability": 0.21,
    "fair_value": 69.33
  },
  {
    "id": "O4",
    "name": "Operating retrenchment",
    "description": "Product, funding, infrastructure, or supply failures cause material commitment losses and retrenchment while AMD remains legally solvent.",
    "probability": 0.10,
    "fair_value": 11.55
  },
  {
    "id": "O5",
    "name": "Balance-sheet break",
    "description": "Default, coercive restructuring, liquidation, or forced recapitalization changes the claims of current common shareholders.",
    "probability": 0.02,
    "fair_value": 0.00
  }
]
```