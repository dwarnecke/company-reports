# CAT final model review

No Review-stage correction was required. The Refute-stage changes reproduce from the drivers, the Compare stage adopted no changes, all operating balance sheets balance, probabilities sum to 1.000000000, and the final JSON parses and matches the outcome table exactly.

All figures are USD millions except per-share amounts. Valuation date: November 14, 2026.

## Applied-finding verification

- **R1—asset-linked funding:** Caterpillar reported that Financial Products made $1,207 million of the $1,214 million of leased-equipment purchases and generated $725 million of the $773 million of disposal proceeds during the first nine months of 2026. These are sourced facts and support applying asset-linked funding to modeled leased-equipment growth. Financial Products’ funded share remains the derived `34,551 / (45,029 − 827) = 78.1661463%`. [Caterpillar, “Third-Quarter 2026 Results,” Exhibit 99.1, supplemental financial position and cash flow, pp. 22–25](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm), retrieved November 14, 2026, 23:33 CST.
- The apparent difference between the segment debt columns and the $45,201 million consolidated debt total is not an error. The supplemental table identifies a $1,299 million intercompany-debt elimination; the recorded external allocations—$10,650 million MP&E and $34,551 million Financial Products—sum to $45,201 million.
- **R2—terminal return disclosure:** Terminal returns were recomputed on NOPAT and total operating invested capital. The resulting `g/reinvestment` returns range from 15.9983% to 28.2849%, while balance-sheet incremental NOPAT returns range from 15.6081% to 32.0696%. R2 changed disclosure, not value.
- **R3—period-one timing:** The sourced 2025 revenue was $67,589 million, while nine-month 2026 revenue was $58,640 million. Management retained mid-to-high-teens 2026 growth guidance, and the call’s Q&A explicitly illustrated 17%. The derived midpoint is `67,589 × 1.17 = 79,079.130`; implied fourth-quarter revenue is $20,439.130 million, of which `47/92 = $10,441.729 million` fell after the valuation date. [Caterpillar 2025 Form 10-K, Item 7, “Overview”](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm) and [Caterpillar Q3 2026 call transcript, pp. 6, 15 and 19](https://s25.q4cdn.com/358376879/files/content_files/3Q2026-Transcript-FINAL_PM.pdf), retrieved November 14, 2026, 23:33 CST.

## Independent value reconciliation

Common inputs retained: `r = 9.56%`, diluted shares `459.394174 million`, excess assets `$3,529 million`, and period-10 discount factor `2.491840475`. Every operating schedule contains ten annual periods ending November 14, 2027 through November 14, 2036.

| ID | Before R1 | Recomputed final | R1 effect | Period-10 revenue | Period-10 owner cash | Terminal g | PV explicit | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $469.097102 | $484.323195 | +$15.226093 | $139,006.102 | $18,641.459 | 3.50% | $91,196.695 | $127,769.559 |
| O2 | $558.990830 | $578.954488 | +$19.963658 | $157,597.361 | $22,830.464 | 3.50% | $105,958.099 | $156,481.220 |
| O3 | $382.962269 | $391.930560 | +$8.968291 | $118,819.455 | $15,810.108 | 3.30% | $71,823.087 | $104,698.529 |
| O4 | $213.678994 | $218.436608 | +$4.757614 | $88,575.993 | $9,937.557 | 3.00% | $34,202.430 | $62,617.075 |
| O5 | $270.444148 | $279.511889 | +$9.067742 | $123,645.945 | $10,341.134 | 2.50% | $64,625.743 | $60,251.391 |

Each value is derived as `(PV explicit + PV terminal + $3,529 excess assets) / 459.394174 shares`. Maximum operating-versus-financing invested-capital imbalance was below $0.000001 million in every outcome.

O6 also reproduces: owner contributions of $1,800 million and $2,500 million in periods one and two have a derived PV of negative $3,725.679711 million, or negative $8.109985 per share before the policy’s zero common-equity floor.

No schedule changed in this Review stage, so no schedule is reprinted. Full reproducible calculations and JSON assertions are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/CAT/CAT-20261115T041726Z-3fca/workings/06-review-final.ps1).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power-led expansion | 36.00% | $484.32 |
| O2 | Synchronized buildout | 20.00% | $578.95 |
| O3 | Machine-cycle reset | 25.00% | $391.93 |
| O4 | Capacity overhang | 13.00% | $218.44 |
| O5 | Aftermarket erosion | 5.00% | $279.51 |
| O6 | Funding break | 1.00% | $0.00 |

**Weighted fair value: $430.50 per share.**

The exact-driver calculation is $430.502241191; weighting the displayed cent-rounded outcome values gives $430.500400000. Both round to $430.50.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|

No Review-stage errors or larger unsupported applied changes were found; therefore, no ledger rows were added.

```json
[
  {"name": "Power-led expansion", "probability": 0.36, "fair_value": 484.32},
  {"name": "Synchronized buildout", "probability": 0.20, "fair_value": 578.95},
  {"name": "Machine-cycle reset", "probability": 0.25, "fair_value": 391.93},
  {"name": "Capacity overhang", "probability": 0.13, "fair_value": 218.44},
  {"name": "Aftermarket erosion", "probability": 0.05, "fair_value": 279.51},
  {"name": "Funding break", "probability": 0.01, "fair_value": 0.00}
]
```