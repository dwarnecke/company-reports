# FIS refute stage

## Conclusion

Two calculation errors are confirmed and applied. The probability-weighted value falls from **$56.53 to $56.17 per share** `[D]`.

- Opening invested capital excluded all cash even though the model classified $500 million as required operating cash. Correct invested capital is **$36.760 billion**, making `L = 56.4989%`, not 57.2780%.
- Terminal reinvestment did not preserve the modeled capital efficiency. Correcting terminal net investment to `g × period-10 invested capital` lowers O1–O3 but raises O4–O5.

Before those corrections, an independent reconstruction reproduced every reported outcome value and every zero-borrowing sensitivity to the cent. The TTM baseline, hurdle rate, period-one timing, cash-flow bridges, discount factors, probabilities, and common-equity floor also reproduced.

No probability or outcome definition changes. No post-valuation filing was available as of November 15, 2026 at 02:50 CT.

`[S]` means sourced fact, `[D]` a reproduced calculation, and `[J]` a judgment.

## Findings

### R1 — Operating cash was incorrectly removed from invested capital

The model stated that only cash above a judged $500 million operating minimum was an excess asset, giving excess cash of `740 − 500 = 240`. It nevertheless calculated invested capital as:

`20,769 debt + 16,231 equity − 740 total cash = 36,260`.

That removes the operating cash as if it were non-operating while also adding the $240 million excess asset to equity value. Consistent treatment is:

`20,769 debt + 16,231 equity − 240 excess cash = 36,760 invested capital`

and:

`L = 20,769 / 36,760 = 56.4989118607%`.

This is a confirmed calculation error. Applying it reduces the weighted value by **$0.0362 per share**. The $3 million noncontrolling interest included in total equity is immaterial and was retained consistently.

### R2 — Terminal reinvestment did not support terminal growth at a stable return

The original terminal schedules grew revenue and NOPAT at `g` while deriving investment from independent capex, D&A, working-capital and “other reinvestment” ratios. That allowed invested capital to grow at a different rate and caused `g / reinvestment rate` not to reconcile with balance-sheet ROIC.

The correction holds the operating ratios except for other identified reinvestment and sets:

`terminal net investment = g × period-10 invested capital`.

Other reinvestment becomes the residual required to satisfy that identity. The reinvestment rate uses period-10 NOPAT because the terminal investment finances the move from period 10 to period 11:

`reinvestment rate = terminal net investment / period-10 NOPAT`

`RONC = g / reinvestment rate = period-10 NOPAT / period-10 invested capital`.

After correction, terminal RONC equals terminal balance-sheet ROIC:

| Outcome | Original terminal net investment | Corrected net investment | Corrected RONC | Corrected terminal ROIC |
|---|---:|---:|---:|---:|
| O1 | 636.4 | **713.7** | **11.81%** | **11.81%** |
| O2 | 739.9 | **928.6** | **12.97%** | **12.97%** |
| O3 | 597.8 | **735.8** | **11.22%** | **11.22%** |
| O4 | 428.1 | **359.2** | **8.97%** | **8.97%** |
| O5 | 218.2 | **0.0** | 0% growth | **6.23%** |

This correction reduces the weighted value by a further **$0.3237 per share**. O4 and O5 rise because the original schedules required more investment than their 1% and 0% terminal growth rates could support at the modeled balance-sheet returns.

### R3 — The cost-adjustment fade is not adequately evidenced

Acquisition, integration and other costs were $624 million in 2024, $689 million in 2025 and $718 million TTM September 2026. FIS also guided to approximately $680–$700 million of 2026 non-GAAP cash expenses. O1–O3 nevertheless fade forecast integration/transformation cash costs to zero.

The evidence supports declining Issuer integration and separation expenses, but it does not establish that FIS’s recurring transformation, severance and acquisition-related programs permanently reach zero. The finding is unresolved because FIS does not disclose a completion date or the permanent portion of these costs. No correction is applied: inventing a permanent rate would replace one unsupported judgment with another.

### R4 — The prepaid-sale proceeds were described incorrectly

FIS disclosed **gross proceeds above $100 million** from the October 20 prepaid-business disposition. Therefore, `$100 million / 516.470244 million = $0.19 per share` is not a maximum; it is the per-share equivalent of the disclosed gross floor.

The model was still right not to add an amount to equity value: FIS did not disclose the actual proceeds, tax basis, transaction costs, or division between debt reduction and cash. Because the forward guidance already excludes the sold business, the undisclosed net proceeds remain a missing positive asset in O1–O5, but their value cannot be established or bounded from the filing.

### R5 — The terminal moat challenge is rejected

The terminal excess returns in O1–O3 no longer rely on the model’s internally inconsistent 13.5%–16.7% figures. They are now 11.22%–12.97%, only 1.66–3.41 percentage points above the 9.56% hurdle.

The Banking and Capital Markets switching-cost classification remains supported:

- **Benefit:** retained recurring demand and some renewal pricing power.
- **Existing barrier:** record-of-account conversion, historical-data migration, integrations, testing, retraining, regulatory validation and operational implementation risk.
- **End condition:** completed migration or insourcing, regulatory intervention, displacement by cloud/API alternatives, service failure, consolidation or customer bargaining pressure.

The Federal Reserve evidence shows long tenure and renewal intent, while simultaneously showing dissatisfaction and credible erosion channels. Regulatory scrutiny attacks contractual restrictions but has not removed the installed migration barrier. O4 and O5 receive no terminal return above the hurdle. No reclassification or value change is warranted.

## Corrections and verification

**Corrected constants —** `r = 0.0515 + 0.0441 = 0.0956`; valuation date **November 15, 2026**; diluted shares **516.470244 million**; excess assets **$240 million**; corrected `L = $20,769 million / $36,760 million = 56.4989118607%`; schedules are USD millions except per-share figures and percentages.

### Hurdle rate

The newest available nominal 10-year Treasury par yield remained **5.15% on November 13, 2026**, and Damodaran’s newest monthly implied U.S. ERP, TTM adjusted payout, remained **4.41% on November 1, 2026** `[S]`.

`0.0515 + 0.0441 = 0.0956` exactly `[D]`. No rate correction is needed.

### TTM baseline recomputation

| Line | FY2025 | YTD Sep. 2026 | YTD Sep. 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 10,677 | 10,126 | 7,865 | **12,938** |
| Net income attributable to FIS | 382 | 2,954 | (128) | **3,464** |
| D&A | 1,883 | 1,969 | 1,415 | **2,437** |
| Capex, including financed additions | 1,174 | 1,086 | 806 | **1,454** |
| Working-capital investment | 55 | 532 | 30 | **557** |
| Deferred-contract investment | 469 | 292 | 304 | **457** |
| SBC, already expensed | 181 | 146 | 136 | **191** |
| Net borrowing | 1,080 | 7,677 | 1,004 | **7,753** |

The owner-cash bridge reproduces:

`3,464 NI + 2,437 D&A − 1,454 capex − 557 WC − 457 other = 3,433 before borrowing`

`3,433 + 7,753 net borrowing = 11,186 reported owner cash`.

This is not normalized owner cash: it includes the Worldpay gain and Issuer acquisition financing.

### Period-one test

The Q3 annualized run rate was $13,816 million of revenue, 42.9% adjusted EBITDA margin, $1,444 million of capex and $2,700 million of total D&A. FY2026 guidance was $13,445–$13,505 million of revenue and a 41.4%–41.5% adjusted EBITDA margin. Total GAAP D&A and consolidated capex guidance were not supplied.

| Outcome | Revenue; difference from guide midpoint / run rate | EBITDA margin; difference from guide / run rate | Capex; difference from run rate | D&A; difference from run rate |
|---|---:|---:|---:|---:|
| O1 | 13,480.7; +0.04% / −2.43% | 40.95%; −0.50pp / −1.96pp | 1,455.9; +0.83% | 2,561.3; −5.14% |
| O2 | 13,569.0; +0.70% / −1.79% | 41.45%; 0.00pp / −1.46pp | 1,424.8; −1.33% | 2,578.1; −4.51% |
| O3 | 13,480.7; +0.04% / −2.43% | 40.95%; −0.50pp / −1.96pp | 1,455.9; +0.83% | 2,561.3; −5.14% |
| O4 | 13,392.4; −0.61% / −3.07% | 40.45%; −1.00pp / −2.46pp | 1,473.2; +2.02% | 2,544.6; −5.76% |
| O5 | 13,215.7; −1.92% / −4.34% | 39.00%; −2.45pp / −3.91pp | 1,585.9; +9.83% | 2,511.0; −7.00% |
| O6 | 13,392.4; −0.61% / −3.07% | 36.00%; −5.45pp / −6.91pp | 1,339.2; −7.25% | 2,544.6; −5.76% |

O5’s 12% capex ratio is 14.8% above the Q3 10.45% ratio, but the model identifies remediation and platform spending as the cause. O6’s margin is 16.1% below the run rate in relative terms; the severe operating shock is the outcome’s defining mechanism. No unexplained threshold breach remains.

### Corrected period-one bridges and balance sheets

| ID | NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Ending debt | Ending IC | Ending owner capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,317.0 | 2,561.3 | 1,455.9 | (134.8) | 471.8 | (434.1) | **1,651.3** | 20,334.9 | 35,991.6 | 15,656.7 |
| O2 | 1,413.9 | 2,578.1 | 1,424.8 | (135.7) | 474.9 | (460.0) | **1,768.0** | 20,309.0 | 35,945.9 | 15,636.8 |
| O3 | 1,317.0 | 2,561.3 | 1,455.9 | (134.8) | 471.8 | (434.1) | **1,651.3** | 20,334.9 | 35,991.6 | 15,656.7 |
| O4 | 1,209.5 | 2,544.6 | 1,473.2 | (133.9) | 468.7 | (416.2) | **1,529.9** | 20,352.8 | 36,023.4 | 15,670.6 |
| O5 | 958.3 | 2,511.0 | 1,585.9 | (66.1) | 462.6 | (298.7) | **1,188.2** | 20,470.3 | 36,231.4 | 15,761.0 |
| O6 | 270.7 | 2,544.6 | 1,339.2 | (133.9) | 334.8 | (1,071.4) | **203.7** | 19,697.6 | 35,755.6 | 16,058.0 |

For all periods and outcomes, the reconstruction verified:

- segment revenue equals total revenue;
- the owner-cash bridge adds exactly;
- ending debt equals opening debt plus net borrowing;
- ending invested capital equals opening invested capital plus net investment; and
- ending owner capital equals invested capital less debt.

No balance-sheet imbalance was found.

### Corrected terminal schedules

| ID | Revenue | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | Reinvestment rate | RONC / terminal ROIC | Terminal IC | PV terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 17,678.1 | 1,767.8 | 1,767.8 | 70.7 | 643.0 | **713.7** | 403.2 | 3,253.3 | 16.93% | **11.81%** | 36,399.5 | 17,269.7 |
| O2 | 19,997.2 | 2,099.7 | 2,039.7 | 100.0 | 888.6 | **928.6** | 524.6 | 3,769.8 | 19.27% | **12.97%** | 38,071.4 | 21,428.7 |
| O3 | 17,582.4 | 1,846.1 | 1,758.2 | 70.3 | 753.4 | **735.8** | 415.7 | 3,130.9 | 17.83% | **11.22%** | 37,525.2 | 16,619.8 |
| O4 | 14,760.8 | 1,549.9 | 1,549.9 | 14.8 | 344.4 | **359.2** | 202.9 | 2,356.8 | 11.15% | **8.97%** | 36,276.4 | 11,049.0 |
| O5 | 12,832.6 | 1,411.6 | 1,308.9 | — | 102.7 | **0.0** | — | 1,468.4 | 0% | **6.23% terminal ROIC** | 35,222.6 | 6,164.1 |
| O6 | No terminal | — | — | — | — | — | — | Zero recovery | — | — | — | — |

### Corrected valuation

| ID | PV explicit cash | PV terminal value | Excess assets | Equity value | Unfloored per share | Reported per share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 14,926.8 | 17,269.7 | 240 | 32,436.5 | 62.8042 | **$62.80** |
| O2 | 17,695.4 | 21,428.7 | 240 | 39,364.1 | 76.2176 | **$76.22** |
| O3 | 14,587.5 | 16,619.8 | 240 | 31,447.2 | 60.8888 | **$60.89** |
| O4 | 11,136.8 | 11,049.0 | 240 | 22,425.7 | 43.4212 | **$43.42** |
| O5 | 6,294.5 | 6,164.1 | 240 | 12,698.6 | 24.5873 | **$24.59** |
| O6 | (1,788.0) | — | Unavailable | (1,788.0) | (3.4620) | **$0.00 floor** |

The independent zero-net-borrowing reconstruction also reproduced the published sensitivities—O1 $60.26, O2 $72.86, O3 $58.44, O4 $41.66, O5 $23.72 and O6 $1.18—to the cent. No separate financing-formula error was found beyond R1.

### Terminal-fade test

Holding period-five segment growth and operating ratios through period ten and the terminal calculation gives:

| ID | Corrected representative value | Corrected hold-period-five sensitivity | Difference |
|---|---:|---:|---:|
| O1 | 62.80 | 57.05 | (5.75) |
| O2 | 76.22 | 74.94 | (1.28) |
| O3 | 60.89 | 54.20 | (6.69) |
| O4 | 43.42 | 35.59 | (7.83) |
| O5 | 24.59 | 16.39 | (8.20) |
| O6 | 0.00 | 0.00 | — |

The fade remains material, particularly in O3–O5. This is a disclosed sensitivity rather than a correction: holding every period-five ratio indefinitely is not independently supported by the filings.

### Outcomes and probabilities

The probabilities sum to exactly **1.00**. The outcome precedence prevents overlapping tails:

1. O6 default/restructuring supersedes every going-concern outcome.
2. O1 material separation supersedes the retained-perimeter operating outcomes.
3. O2–O5 are mutually distinguishable mechanisms—platform conversion, recurring normalization, captivity without growth, and customer displacement.

O1’s representative distribution of Capital Markets to existing owners is valued on a combined look-through basis. That is equivalent to summing both securities when no transaction premium is assumed; separation costs are included. No omitted sale proceeds are assumed.

No new filing or company release after the valuation date supplied evidence requiring a probability change.

## Primary-source register

- **S1 —** Fidelity National Information Services, Inc., [Form 10-Q for the quarter ended September 30, 2026](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000063/fis-20260930.htm), cover; consolidated balance sheet and earnings/cash-flow statements, pp. 2–7; Notes 2, 5 and 7; MD&A non-GAAP reconciliation and segment-capex tables. Retrieved November 15, 2026 at approximately 02:26 CT.
- **S2 —** Fidelity National Information Services, Inc., [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1136893/000113689326000013/fis-20251231.htm), Business; consolidated financial statements; Notes 6, 13 and 22; acquisition/integration-cost and non-GAAP reconciliations. Retrieved November 15, 2026 at approximately 02:26 CT.
- **S3 —** FIS, [“FIS Reports Third Quarter 2026 Results”](https://www.investor.fisglobal.com/news-releases/news-release-details/fis-reports-third-quarter-2026-results), “Full-Year 2026 Outlook” and “Strategic Portfolio Review Update.” Retrieved November 15, 2026 at approximately 02:26 CT.
- **S4 —** FIS, [Third Quarter 2026 Results presentation](https://www.investor.fisglobal.com/static-files/520eb0ff-4f88-4de8-8cbb-d92fc2351418), slides 6–9, 13, 16–19 and 25. Retrieved November 15, 2026 at approximately 02:26 CT.
- **S5 —** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column. Retrieved November 15, 2026 at approximately 02:26 CT.
- **S6 —** Aswath Damodaran, [Implied Equity Risk Premium update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 monthly U.S. ERP, trailing-12-month adjusted-payout measure. Retrieved November 15, 2026 at approximately 02:26 CT.
- **S7 —** Federal Reserve Bank of Kansas City, [“Market Structure of Core Banking Services Providers,” March 27, 2024](https://www.kansascityfed.org/research/payments-system-research-briefings/market-structure-of-core-banking-services-providers/), “Market concentration,” “Customer satisfaction,” and “Competition and switching costs.” Retrieved November 15, 2026 at approximately 02:26 CT.
- **S8 —** Federal Reserve, FDIC and OCC, [“Joint Statement on Community Banks’ Engagement with Core Service Providers,” September 11, 2026](https://occ.gov/news-issuances/news-releases/2026/nr-ia-2026-77b.pdf), pp. 1–7, especially “Transparency,” “Contract Features,” “Technology,” and “Supervisory and Enforcement Actions.” Retrieved November 15, 2026 at approximately 02:26 CT.
- **S9 —** SEC, [FIS EDGAR filing history](https://www.sec.gov/edgar/browse/?CIK=1136893&owner=exclude), filing dates through November 15, 2026. Rechecked November 15, 2026 at approximately 02:50 CT.

The decimal recomputation and assertions are preserved in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/FIS/FIS-20261115T074401Z-ce29/workings/04-refute-recompute.ps1).

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | The model subtracted all $740 million cash from invested capital while separately classifying only $240 million as excess. S1 reports $740 million cash, $20.769 billion debt and $16.231 billion total equity; the model’s stated $500 million operating minimum means IC is $36.760 billion and `L` is 56.4989%. Correct the opening operating balance sheet and every `L × net investment` flow. | **Confirmed** | **Yes** | O1 −$0.0399; O2 −$0.0587; O3 −$0.0422; O4 −$0.0205; O5 −$0.0013; O6 $0; weighted **−$0.0362**, reproduced calculation |
| R2 | Calculation error | Terminal revenue and NOPAT grew at `g`, but invested capital did not. Original terminal net investment was 636.4/739.9/597.8/428.1/218.2 for O1–O5. Set it to `g × period-10 IC`, making RONC reconcile with terminal ROIC; corrected amounts are 713.7/928.6/735.8/359.2/0. | **Confirmed** | **Yes** | O1 −$0.3456; O2 −$0.9033; O3 −$0.6170; O4 +$0.2720; O5 +$0.7713; O6 $0; weighted **−$0.3237**, reproduced calculation |
| R3 | Assumption | O1–O3 fade integration/transformation cash costs to zero despite $624 million in 2024, $689 million in 2025, $718 million TTM and $680–$700 million FY2026 guidance. FIS has not disclosed a permanent recurring component or a full completion date. Retain as an explicit uncertainty rather than inventing a rate. | **Unresolved** | No | Nonpositive for O1–O3 if costs persist; O4–O5 already retain residual costs. Per-outcome and weighted effects cannot be computed because the permanent component is undisclosed. |
| R4 | Outside discrepancy | S3 says prepaid-sale gross proceeds were **above** $100 million. The model’s statement that $0.19 per share was a “maximum” was wrong; it was the per-share equivalent of the disclosed gross floor. Continue excluding the amount until net proceeds, tax, costs and debt/cash allocation are disclosed. | **Confirmed** | No | Positive for O1–O5 if net proceeds accrue to owners, but neither magnitude nor a useful bound can be computed from gross proceeds; O6 recovery effect is indeterminate. |
| R5 | Assumption | Challenge that the structural switching-cost moat cannot support terminal returns is rejected. S2 and S7 document installed systems, long tenure and migration friction; S7 and S8 also document dissatisfaction, substitution and regulatory erosion. Corrected O1–O3 RONC is 11.22%–12.97%; O4–O5 receive no return above `r`. | **Rejected** | No | **$0** for every outcome and weighted value. |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| O1 — Portfolio separation | $63.19 | **$62.80** |
| O2 — Platform acceleration | $77.18 | **$76.22** |
| O3 — Recurring normalization | $61.55 | **$60.89** |
| O4 — Captive stagnation | $43.17 | **$43.42** |
| O5 — Core displacement | $23.82 | **$24.59** |
| O6 — Funding failure | $0.00 | **$0.00**; unfloored value $(3.46) |
| **Probability-weighted total** | **$56.53** | **$56.17** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Portfolio separation | 15% | **$62.80** |
| O2 | Platform acceleration | 17% | **$76.22** |
| O3 | Recurring normalization | 38% | **$60.89** |
| O4 | Captive stagnation | 20% | **$43.42** |
| O5 | Core displacement | 8% | **$24.59** |
| O6 | Funding failure | 2% | **$0.00** |
| **Probability-weighted total** |  | **100%** | **$56.17** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 15% → 15% | $63.1898 → $63.1499 |
| R1 | O2 | 17% → 17% | $77.1796 → $77.1209 |
| R1 | O3 | 38% → 38% | $61.5480 → $61.5057 |
| R1 | O4 | 20% → 20% | $43.1696 → $43.1491 |
| R1 | O5 | 8% → 8% | $23.8173 → $23.8159 |
| R1 | Weighted | 100% → 100% | $56.5265 → $56.4903 |
| R2 | O1 | 15% → 15% | $63.1499 → $62.8042 |
| R2 | O2 | 17% → 17% | $77.1209 → $76.2176 |
| R2 | O3 | 38% → 38% | $61.5057 → $60.8888 |
| R2 | O4 | 20% → 20% | $43.1491 → $43.4212 |
| R2 | O5 | 8% → 8% | $23.8159 → $24.5873 |
| R2 | Weighted | 100% → 100% | $56.4903 → **$56.1666** |