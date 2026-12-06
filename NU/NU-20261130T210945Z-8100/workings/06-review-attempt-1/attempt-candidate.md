# Nu Holdings Ltd. — Review

The probability-weighted fair value is **$14.74 per NYSE Class A share** as of November 30, 2026. The independent rerun reproduced all five going-concern values after Refute and Compare, all 25 numerical change-log entries, and all 20 final sensitivity values to the precision reported. Distressed Resolution reproduced a discounted shortfall of $0.999303 per share before the common-equity floor, yielding $0.00. The review found no errors requiring a fix. [Review calculation script](C:/Users/Dylan/projects/company-reports/NU/NU-20261130T210945Z-8100/workings/06-review-recompute.ps1)

The rerun rebuilt the affected trailing inputs, the December 2026 and January–November 2027 forecast splice, annual owner cash flows and balance sheets, and terminal reinvestment from \((g/R)\times NOPAT_{11}\). The balance sheets balanced at full precision. The sourced November 30 Treasury yield of 4.93% plus Damodaran’s November 1 adjusted-payout equity risk premium of 4.41% gives \(r=9.34\%\). Ten annual multiplications give a discount divisor of 2.442253. Sources were retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, Equity Risk Premiums, November 1 trailing-12-month adjusted-payout entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

- **Refute.** The filings support the $41.588377 billion September gross credit book, the distinct card settlement terms, the legacy loss adjustment, and the revised interest accrual and historical ROIC inputs. The 1/27 foreign settlement weighting and the $110.177 million quarterly legacy loss adjustment are modeling estimates derived from those disclosures. The independently reproduced weighted effects of R1 through R4 were −$0.003316, +$0.003965, −$0.222126 and +$0.000026 per share. R5 and R6 affected historical diagnostics. The September Nu Global announcement and the October 15 live date support R7’s existing fourth-quarter forecast timing. [Nu Holdings, June 2026 Form 6-K, Notes 7, 13–14 and 24](https://www.sec.gov/Archives/edgar/data/1691493/000129281426004225/nufs2q26_6k.htm), [Nu Holdings, September 2026 Form 6-K, Notes 7, 13–16, 23–24 and 27](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm), [Nu Holdings, Q3 2025 earnings presentation, slide 23](https://www.sec.gov/Archives/edgar/data/1691493/000129281425003946/nu20251113_6k.htm), [Nu Holdings, September 10 Form 6-K, Notice to the Market](https://www.sec.gov/Archives/edgar/data/1691493/000129281426004518/nu20260909_6k.htm), [Nu Holdings, Q3 2026 results, Efficiency and Outlook and Nu US and Nu Global](https://nu.com/en/newsroom/company/nu-holdings-ltd-reports-third-quarter-2026-financial-results)
- **Compare.** The CFO’s low-to-mid-20s effective tax outlook covers calendar 2027. Applying the modeled 23% rate, or 25% in Capital Retrenchment, to the covered months reproduced C1’s **+$0.055703** weighted effect. Nu’s business-credit launch and Banco Central do Brasil’s revolving-credit rule support C2 and C3 as operating conditions. Both interim filings report the same $500.393 million repurchase of 40,659,600 shares, which confirms C7’s June timing and zero valuation effect. The XP and BTG PDFs were unavailable on reopening. The issuer and regulatory disclosures independently support the findings for which those reports supplied leads. [Nu Holdings, Q3 2026 earnings call, Rob Livingston’s prepared remarks](https://www.fool.com/earnings/call-transcripts/2026/11/13/nu-holdings-nu-q3-2026-earnings-call-transcript/), [Nubank, May business-credit launch, product descriptions](https://nu.com/pt/sala-de-imprensa/companhia/nubank-amplia-portfolio-de-credito-com-solucoes-voltadas-para-clientes-pj), [Banco Central do Brasil, Resolution 610, Arts. 1–2, Diário Oficial da União, p. 281, reproduced text](https://atlaspublico.com.br/regulacao/dou/resolucao-bcb-n-610-de-25-de-novembro-de-2026-948284), [Nu Holdings, June interim statements, Note 31](https://www.sec.gov/Archives/edgar/data/1691493/000129281426004225/nufs2q26_6k.htm), [Nu Holdings, September interim statements, Note 31](https://www.sec.gov/Archives/edgar/data/1691493/000129281426005272/nufs3q26_6k.htm)

All six probabilities follow Weigh’s permitted increments and sum to exactly **1.00**. Multiplying the probabilities by the printed per-share values gives **$14.7421**, which rounds to **$14.74**. The JSON parses and matches all six outcome rows.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| B | Brazil Deepening | 0.40 | $17.15 |
| R | Regional Replication | 0.25 | $18.79 |
| G | Cross-Border Scale | 0.05 | $19.62 |
| C | Competitive Convergence | 0.20 | $9.07 |
| T | Capital Retrenchment | 0.08 | $4.87 |
| D | Distressed Resolution | 0.02 | $0.00 |

**Weighted fair value** **$14.74 per share**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Brazil Deepening", "probability": 0.40, "fair_value": 17.15},
  {"name": "Regional Replication", "probability": 0.25, "fair_value": 18.79},
  {"name": "Cross-Border Scale", "probability": 0.05, "fair_value": 19.62},
  {"name": "Competitive Convergence", "probability": 0.20, "fair_value": 9.07},
  {"name": "Capital Retrenchment", "probability": 0.08, "fair_value": 4.87},
  {"name": "Distressed Resolution", "probability": 0.02, "fair_value": 0.00}
]
```