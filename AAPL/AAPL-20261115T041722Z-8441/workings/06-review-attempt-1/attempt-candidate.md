# AAPL — Review

The corrected probability-weighted fair value remains **$149.62 per share**. All five outcomes were independently rebuilt from their drivers. Refute’s values reproduced within $0.000001 per share, probabilities sum to exactly 1.0000000000, and Compare made no model changes.

One small timing error was fixed: the November 9 note issuance had accrued five days of interest by the November 14 valuation date. The resulting **$5.226 million estimated liability** reduces every exact outcome value by **$0.000358 per share**, too little to change any cent-rounded value.

“Fact” denotes a primary-source amount, “derived” denotes reproduced decimal arithmetic, and “judgment” denotes an assumption. Recorded primary sources were rechecked November 14, 2026, approximately 23:36–23:45 CST. Calculations are in [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261115T041722Z-8441/workings/06-review-final.ps1).

## Applied-finding verification

| Finding | Review |
|---|---|
| R1 — note proceeds | Confirmed. The offering table reports proceeds before expenses by tranche; their sum less $9.08m of offering expenses gives $7,471.0675m, not $7,500m. Reproduced effect: **–$0.0019827 per share**. [Apple SEC prospectus, pricing table pp. S-1–S-2, Use of Proceeds p. S-4, Underwriting pp. S-27–S-28](https://www.sec.gov/Archives/edgar/data/320193/000114036126042505/ny20084621x2_424b2.htm). |
| R2 — euro maturity | Confirmed. The €1.4bn notes paid 1.625% interest and matured November 10. At the recorded ECB rate of $1.1214 per euro, the estimated cash payment is $1,595.47185m and principal debt reduction is $1,569.960m. Reproduced weighted effect: **–$0.1102779 per share**. Note-specific hedging remains undisclosed, as R2 already acknowledged. [Apple FY2026 10-K Exhibit 4.1, “The 2026 Notes,” p. 3](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/a10-kexhibit4109262026.htm); [ECB, Euro Foreign Exchange Reference Rates, November 10, 2026, p. 1, USD row](https://www.ecb.europa.eu/stats/exchange/eurofxref/shared/pdf/2026/11/20261110.pdf). |
| R3 — dividend obligation | Confirmed. Apple declared $0.27 per share payable November 16 to November 12 holders. Applying the October 23 share count produces the recorded $3,923.68914m estimated liability and **–$0.2688875 per share** effect. [Apple Q4 earnings release, dividend paragraph](https://www.sec.gov/Archives/edgar/data/320193/000032019326000024/a8-kex991q4202609262026.htm); [Apple FY2026 10-K, cover page](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm). |
| R4 — zero-borrow formula | Confirmed. A full rerun with both net borrowing and borrowing-generated debt growth set to zero reproduced formula effects of **+$0.166727 / +$0.067189 / +$0.062118 / +$0.005664 / –$0.008893** for O1–O5 and **+$0.069892 weighted**. Primary values remain unaffected. |
| R5 — outcome overlap | Confirmed. The dominant-mechanism definitions make O1–O5 mutually exclusive without changing their drivers or probabilities. Effect remains **$0.00**. |
| R6 — IP classification | Confirmed. Apple identifies existing issued and registered rights but also says no individual right protects its products. Future applications are capability or contingent evidence, not an existing structural barrier. Effect remains **$0.00** because no forecast cash flow was assigned specifically to IP. [Apple FY2026 10-K, Item 1, “Intellectual Property,” pp. 3–4](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm). |

The previously disclosed R7 licensed-intangible classification and R8 terminal-return limitations remain unresolved. The review found no new evidence that permits either to be corrected without imposing a new assumption.

## V1 correction: accrued note interest

The prospectus states that the notes were delivered and began accruing interest on November 9, 2026. Fixed interest uses a 360-day year; floating interest uses actual days over 360. The initial floating rate was not yet determinable on the valuation date, so the model’s existing 5% debt rate is retained as a judgment for the $1.25bn floating portion. [Apple SEC prospectus, cover pp. S-1–S-2 and Description of Notes pp. S-13–S-14](https://www.sec.gov/Archives/edgar/data/320193/000114036126042505/ny20084621x2_424b2.htm).

USD millions:

\[
\text{Fixed annual interest}
=1{,}000(4.65\%)+1{,}000(4.75\%)+1{,}000(4.90\%)
+1{,}250(5.10\%)+2{,}000(5.35\%)
=313.750
\]

\[
\text{Floating annual interest estimate}=1{,}250(5.00\%)=62.500
\]

\[
\text{Five-day accrued interest}
=(313.750+62.500)\frac{5}{360}
=5.225694
\]

\[
\text{Per-share effect}
=-\frac{5.225694}{14{,}592.305}
=-\$0.000358113
\]

| Changed balance-sheet line | Refute | Review | Change |
|---|---:|---:|---:|
| Excess assets | $108,886.906510m | **$108,881.680816m** | **–$5.225694m** |
| Opening principal debt | 86,605.040000m | 86,605.040000m | — |

No operating schedule is reprinted because V1 changes only the valuation-date excess-asset balance. Revenue, margins, owner cash, debt roll, discount factors and terminal values are unchanged.

## Valuation reconciliation

| ID | Refute exact value | Review exact value | Signed change | Final rounded value |
|---|---:|---:|---:|---:|
| O1 | $229.624328339 | $229.623970226 | –$0.000358113 | **$229.62** |
| O2 | 165.827143110 | 165.826784997 | –0.000358113 | **165.83** |
| O3 | 122.102559599 | 122.102201486 | –0.000358113 | **122.10** |
| O4 | 84.453813406 | 84.453455293 | –0.000358113 | **84.45** |
| O5 | 47.673817505 | 47.673459392 | –0.000358113 | **47.67** |
| Weighted | $149.616652201 | **$149.616294088** | **–$0.000358113** | **$149.62** |

All 50 forecast rows were regenerated using repeated decimal discount-factor multiplication. The owner-cash bridge, operating statements, invested-capital rolls and debt rolls balanced within $0.000001m. The displayed outcome values independently weight to $149.6157, which rounds to $149.62.

The JSON was parsed successfully with five rows, exactly the fields `name`, `probability` and `fair_value`, and values matching the outcome table.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| V1 | O1–O5 | 20% / 42% / 13% / 17% / 8% → unchanged | Exact values $229.624328 / $165.827143 / $122.102560 / $84.453813 / $47.673818 → $229.623970 / $165.826785 / $122.102201 / $84.453455 / $47.673459; cent-rounded values unchanged |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic expansion | 20% | $229.62 |
| O2 | Ecosystem renewal | 42% | $165.83 |
| O3 | Supplier capture | 13% | $122.10 |
| O4 | Platform dilution | 17% | $84.45 |
| O5 | Franchise fracture | 8% | $47.67 |

Weighted fair value: **$149.62 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute added the November 9 note proceeds but omitted interest accrued through the November 14 valuation date. The prospectus establishes the accrual date, coupons and 360-day bases. Subtract $5.225694m: $4.357639m derived from stated fixed coupons plus $0.868056m estimated on floating notes using the model’s existing 5% rate. | Confirmed | Yes | O1–O5 **–$0.000358 each**; weighted **–$0.000358**, estimate. Cent-rounded values remain unchanged. |

```json
[
  {"name": "Agentic expansion", "probability": 0.2, "fair_value": 229.62},
  {"name": "Ecosystem renewal", "probability": 0.42, "fair_value": 165.83},
  {"name": "Supplier capture", "probability": 0.13, "fair_value": 122.10},
  {"name": "Platform dilution", "probability": 0.17, "fair_value": 84.45},
  {"name": "Franchise fracture", "probability": 0.08, "fair_value": 47.67}
]
```