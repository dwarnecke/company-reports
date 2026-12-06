# BBW model

**Company/security:** Build-A-Bear Workshop, Inc. common stock (NYSE: BBW)  
**Valuation date:** 2026-10-29  
**Forecast periods:** P1 ends 2027-10-29; P10 ends 2036-10-29  
**Evidence retrieval:** 2026-10-29, 19:22-19:37 CDT  
**Units:** USD millions except per-share amounts, DTC productivity and store counts  
**Labels:** **[F]** sourced fact; **[D]** reproduced calculation; **[J]** judgment.

## Result

The central probability-weighted scenario value is **$35.35 per share**. This is not a statistical expectation or a market-price inference; it is `sum(outcome probability × representative-path value)`. Every path uses the research-stage **9.18%** hurdle, **12.330489 million** diluted shares, zero funded debt, and zero excess assets. [D]

| ID | Outcome | Probability | Per-share value | Intended partition result |
|---|---|---:|---:|---|
| O1 | Brand flywheel | 18% | **$56.44** | `R=0, E=1, C=1, K=1` |
| O2 | Channel migration | 12% | **$40.69** | `R=0, E=1, C=0, K=1` |
| O3 | Core endurance | 40% | **$42.48** | `R=0, E=0, C=1, K=1` |
| O4 | Expansion overreach | 8% | **$13.51** | `R=0, K=0`, with `C=1` |
| O5 | Relevance fade | 21% | **$10.63** | `R=0, E=0, C=0` |
| O6 | Capital crisis | 1% | **$0.00** | `R=1` in P2; zero common recovery [J] |

PowerShell `[decimal]` reproduction from the displayed rounded values:  
`0.18×56.44 + 0.12×40.69 + 0.40×42.48 + 0.08×13.51 + 0.21×10.63 + 0.01×0 = 35.3471`, rounded to **$35.35**. The calculator uses unrounded schedule values. [D]

No new evidence contradicts a retained outcome or probability. The model therefore keeps every weigh-stage ID and probability. The model does, however, make the retained causal mechanisms numerical; those are judgments, not new facts.

## Primary-source register

| ID | Publisher, title, filing and URL | Precise locator | Model use |
|---|---|---|---|
| M1 | SEC, [Build-A-Bear Workshop Form 10-K for fiscal year ended January 31, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), filed 2026-04-16 | Intellectual property pp. 8 and 17-18; risks pp. 9-20; MD&A pp. 26-36; statements pp. 44-47; cash flows p. 47; segment note pp. 65-66 | Five-year anchors, segment drivers, margins, reinvestment, moat end conditions |
| M2 | SEC, [Form 10-Q for quarter ended August 1, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm), filed 2026-09-10 | Balance sheet p. 4/lines 178-219; operations p. 5/lines 236-275; cash flow p. 6/lines 292-340; segments pp. 14-15/lines 729-816; MD&A pp. 21-25/lines 1103-1269 | Latest run rate, segment contribution, operating balance sheet, liquidity |
| M3 | SEC-filed company release, [Fiscal Second Quarter 2026 Results](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm), 2026-08-27 | Q2 results lines 36-77; store activity and balance sheet lines 91-102; Outlook lines 112-147 | FY2026 guidance and one-off adjustment |
| M4 | SEC, [Form 10-Q for quarter ended November 1, 2025](https://www.sec.gov/Archives/edgar/data/1113809/000143774925037492/bbw20251101_10q.htm), filed 2025-12-11 | Balance sheet p. 4/lines 178-219; operations p. 5/lines 236-275; cash flow p. 6/lines 292-323 | Q3 seasonality and valuation-date operating-balance estimate |
| M5 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) | 2026-10-29 row, 10-year column: 4.98% | Research-stage risk-free rate |
| M6 | Aswath Damodaran, NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) | “Implied ERP on October 1, 2026”; trailing-12-month adjusted-payout ERP: 4.20% | Research-stage implied ERP |
| M7 | Federal Reserve, [October 28, 2026 FOMC statement](https://www.federalreserve.gov/newsevents/pressreleases/monetary20261028a.htm) | Paragraph stating the Committee's 2% inflation goal | Long-run nominal/real translation convention, not a company forecast |
| M8 | U.S. Bureau of Labor Statistics, [CPI databases](https://www.bls.gov/cpi/data.htm) | CPI-U current series | Partition rule's required real DTC/store deflator |

Outside-topic announcements for Walmart, ICON Park, Hard Rock, McDonald's and the anniversary disclosed no binding revenue, margin, capex or return target. They therefore affect the outcome mechanisms and probabilities already set in `weigh.md`, but no undisclosed contract amount is inserted into P1. [F/J]

## Calculation and valuation conventions

- **Owner cash:** `normalized NI attributable to common + D&A - capex - working-capital investment - other identified reinvestment`. SBC stays inside SG&A and net income; it is never added back.
- **Income statement:** gross profit less SG&A, including SBC, equals pre-tax income because forecast net interest is zero. Tax is applied to positive pre-tax income; O6 receives no tax benefit because realization is unsupported.
- **Segments:** DTC revenue equals ending corporate locations multiplied by nominal DTC revenue per ending location. This is a disclosed-data proxy, not an average-store cohort model. Commercial and international-franchise revenue roll separately from their P0 amounts.
- **Operating balance sheet:** operating NWC is inventory + receivables + prepaids − accounts payable − accrued expenses − gift cards/deposits − deferred revenue. Net PPE and other operating assets roll from capex, other reinvestment and D&A; 95% of D&A is assigned to PPE and 5% to other operating assets as a labeled allocation judgment. ROU assets and lease liabilities are excluded from invested capital because rent is already in net income and the research stage did not classify lease liabilities as funded debt.
- **Cash and financing:** operating cash stays at the $15 million research floor. Positive owner cash is the owners' distribution; negative owner cash is their contribution at the hurdle rate. No debt issuance, repayment, acquisition, dividend or buyback is a separate forecast item. Share count never changes.
- **Discounting:** each period's owner cash is received at period end. `r=4.98%+4.20%=9.18%`. Terminal value is at P10 from P11 owner cash: `OCF11/(r-g)`. Discount factors are formed by repeated multiplication, not a power method.
- **Excess assets:** zero. Interest income on the operating balance is removed, and cash is not both reserved and separately added to equity.
- **Terminal sensitivity:** “P5 ratios held” keeps P5 growth, pre-tax margin, D&A/revenue, capex/revenue, NWC/revenue and other-reinvestment/revenue through P10 and in perpetuity. It is deliberately not the central path.

## Assumption register

| Assumption | Definition, units and period | Value and outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| P0 segment revenue | TTM USDm at 2026-08-01 | DTC 471.742; commercial 41.533; franchise 4.476; total 517.751; all IDs | M1 statements/segment note; M2 operations/segment note; TTM arithmetic from research [F/D] | TTM ends before valuation date; P1 is constructed separately. |
| P0 stores/productivity | Corporate ending locations and USDm DTC revenue/end store | 379 and `471.742/379=1.244702`; all IDs | M2 MD&A and M3 store activity [F/D] | Ending-store proxy overstates or understates average productive capacity when openings are back-loaded. |
| DTC price/volume productivity | Annual nominal DTC revenue/end-store growth | O1 +1.5% to +3.0%, fading to +2.0%; O2 −0.5% to +0.5%; O3 +0.5% to +2.0%; O4 −0.5% to +2.0%; O5 −2.0% to +1.5%; O6 −8% then −12% [J] | FY2025 existing-store/new-store bridge in M1 lines 1325-1350; H1/Q2 decline and new-store offset in M2 lines 1103-1133 | No comparable-store, transaction, ticket or e-commerce revenue series is disclosed. |
| Corporate locations | Ending corporate store count | P10: O1 446, O2 344, O3 416, O4 494, O5 270; O6 340 then 300 [J] | 379 at P0; M3 guided at least 50 total global openings across all models, not 50 corporate openings [F] | Openings, closures and format mix are not guided beyond FY2026. |
| Commercial growth | Annual segment growth | O1 15%-18% early, fading to 6%; O2 22% early, fading to 9%; O3 2%-3%; O4 3%-5%; O5 −8% fading to +0.5%; O6 −30%, −40% [J] | FY2024/FY2025 +23.5%; H1 FY2026 +17.1%; FY2026 guide approximately flat and wholesale not replenishment-based [F; M1, M2, M3] | Licensing, wholesale and entertainment are not separately disclosed. |
| Franchise growth | Annual segment growth | O1 3%-6%; O2 4%-8%; O3 about 2%; O4 about 3%; O5 follows contraction; O6 severe contraction [J] | FY2025 +8.5%; H1 FY2026 −30%; timing of shipments is volatile [F; M1 pp. 30, 65; M2 pp. 14, 22] | Agreement maturity and unit-economics schedules are unavailable. |
| Gross/pre-tax margin | Percent of consolidated revenue | O1 pre-tax 12.0%-13.6%, fading to 12.7%; O2 11.5%-12.7%, fading to 12.1%; O3 11.2%-11.9%, fading to 11.5%; O4 10.0% to 7.8%; O5 7.0% to 2.5%; O6 −10%, −20% [J] | FY2021-FY2025 pre-tax margin 12.32%-13.64%; adjusted TTM 11.74%; Q2 10.1%; commercial contribution 53.28% H1 [F/D; M1-M3] | Tariffs, promotion, traffic, occupancy leverage and mix can move margins nonlinearly. |
| Tax | Percent of positive pre-tax income | 24% O1-O5; 0 benefit O6 | FY2026 guidance approximately 24%; Q2 actual 24.7% [F; M2 p. 22; M3 Outlook] | Jurisdiction mix and discrete equity/tax items. |
| SBC | Percent of revenue, embedded in SG&A | 0.55% O1-O5; 0.20% O6 [J] | FY2025 0.553%; five-year 0.43%-0.64%; H1 negative due forfeiture/remeasurement [F/D; M1 cash flow; M2 p. 11] | Award forfeiture and performance remeasurement make quarterly expense volatile. |
| D&A | Percent of revenue | Approximately 2.5%-4.0%, outcome-specific | Five-year 2.67%-2.98%; TTM 3.03%; FY2026 guidance $17m [F/D; M1-M3] | Expansion and impairment timing. |
| Capex | Percent of revenue | O1 5.0% fading to 4.5%; O2 4.8% to 4.5%; O3 4.8% to 4.4%; O4 6.5%-8.0%; O5 3.5% to 2.5%; O6 3.0%, 1.0% [J] | FY2021-FY2025 1.98%-4.82%; TTM 6.69%; Q2 annualized $34.208m; FY2026 guide about $25m [F/D; M1-M3] | Store/IT timing is lumpy and partner locations are capital-light. |
| Working capital | Ending operating NWC/revenue; investment is annual change | O1 10.8% to 9.8%; O2 11.0% to 12.0%; O3 about 10.6% to 10.2%; O4 12.0% to 15.5%; O5 10.0% to 6.0%; O6 14%, 22% [J] | Five-year cash-flow investment ranged 0.17%-6.39% of revenue; 2025 Q3 operating NWC was $54.159m and 2026 Q2 was $60.429m [F/D; M1, M2, M4] | Seasonal inventory and payables make a single balance date noisy. |
| Other reinvestment | Cash spent on entertainment/content and other operating assets beyond capex | O1/O5 0.2% of revenue; O2/O3 0.1%; O4 0.4%; O6 1%, 2% [J] | Entertainment asset was $3.726m; the company is investing in content and longer-term initiatives [F; M2 other-assets note; M3 Outlook] | Filings do not separately report recurring cash additions to all such assets. |
| P0 operating balance sheet | USDm at valuation-date estimate | NWC 55.0; net PPE 81.5; other operating assets 12.4; operating cash 15.0; debt 0; all IDs [D/J] | August balances from M2; P0 NWC is near M4's Q3 seasonal $54.159m; PPE adds estimated Q3 capex less D&A | No October 29 balance sheet exists; pre-valuation Q3 cash is excluded from future receipts. |
| Inflation for `C` test | Annual CPI-U convention | 2.0% in every ID [J] | M7 2% longer-run goal; M8 supplies the required historical deflator | CPI-U can diverge from PCE and actual inflation can vary materially. |
| Terminal growth | P11 perpetuity nominal growth | O1/O2 2.0%; O3/O4 1.5%; O5 0.5%; O6 none [J] | Long-run 2% inflation anchor (M7); company has no ten-year target | No external-channel or unit-growth rate is extended indefinitely. |
| Common recovery | O6 restructuring mechanism | Zero at end of P2 [J] | At P0 funded debt is zero, but O6 assumes $124.4m cumulative owner funding need before filing, exceeding $39.5m revolver availability; M2 lines 1234-1254 | A real proceeding could produce a positive recovery, but no evidence supports one under this representative insolvency path. |
| Shares and rate | Million shares; annual discount rate | 12.330489 and 9.18%, all IDs | Research count from M2 cover/EPS note; M5-M6 [F/D] | Anti-dilutive awards are not mechanically added; count is held constant by policy. |

## Period 1 construction

P1 begins on 2026-10-29, two days before the assumed October 31 fiscal-quarter end. It therefore includes only `2/91` of the current quarter, the full guided fiscal Q4, and approximately the first three quarters of FY2027. The current quarter and Q4 amounts are scenario allocations around company guidance; the FY2027 three-quarter amount is the residual required by each segment schedule. No pre-valuation August 2-October 29 cash flow is counted as a future receipt. [D/J]

| ID | Future current-quarter portion | FY2026 Q4 | First three FY2027 quarters | P1 revenue |
|---|---:|---:|---:|---:|
| O1 | 2.747 | 159.439 | 375.414 | **537.600** |
| O2 | 2.703 | 151.439 | 370.758 | **524.900** |
| O3 | 2.681 | 149.939 | 370.780 | **523.400** |
| O4 | 2.747 | 159.439 | 369.014 | **531.200** |
| O5 | 2.418 | 149.439 | 335.743 | **487.600** |
| O6 | 1.978 | 110.000 | 309.522 | **421.500** |

The latest Q2 annualized run rate excluding the Q1 refund is: revenue `115.291×4=461.164`; pre-tax income `11.631×4=46.524`, or **10.0884%**; capex `8.552×4=34.208`; D&A `4.112×4=16.448`; tax **24.7%**. Company FY2026 guidance is revenue **$500-$525m**, adjusted pre-tax **$53-$61m** excluding the prior-year refund, capex about **$25m**, D&A about **$17m**, and tax about **24%**. [F/D; M2-M3]

### O1 P1 comparison

| Line | Outcome P1 | Company FY2026 guidance | Q2 annualized, ex-one-off | Quantified outside-topic contract/target |
|---|---:|---:|---:|---|
| Revenue | 537.6 | 500-525 | 461.2 | None |
| Pre-tax margin | 12.0% | 10.10%-12.20% cross-corner range | 10.09% | None |
| Capex | 26.9 | About 25 | 34.2 | None |
| D&A | 17.2 | About 17 | 16.4 | None |
| Tax | 24.0% | About 24% | 24.7% | None |

### O2 P1 comparison

| Line | Outcome P1 | Company FY2026 guidance | Q2 annualized, ex-one-off | Quantified outside-topic contract/target |
|---|---:|---:|---:|---|
| Revenue | 524.9 | 500-525 | 461.2 | None |
| Pre-tax margin | 11.5% | 10.10%-12.20% | 10.09% | None |
| Capex | 25.2 | About 25 | 34.2 | None |
| D&A | 16.3 | About 17 | 16.4 | None |
| Tax | 24.0% | About 24% | 24.7% | None |

### O3 P1 comparison

| Line | Outcome P1 | Company FY2026 guidance | Q2 annualized, ex-one-off | Quantified outside-topic contract/target |
|---|---:|---:|---:|---|
| Revenue | 523.4 | 500-525 | 461.2 | None |
| Pre-tax margin | 11.2% | 10.10%-12.20% | 10.09% | None |
| Capex | 25.1 | About 25 | 34.2 | None |
| D&A | 16.8 | About 17 | 16.4 | None |
| Tax | 24.0% | About 24% | 24.7% | None |

### O4 P1 comparison

| Line | Outcome P1 | Company FY2026 guidance | Q2 annualized, ex-one-off | Quantified outside-topic contract/target |
|---|---:|---:|---:|---|
| Revenue | 531.2 | 500-525 | 461.2 | None |
| Pre-tax margin | 10.0% | 10.10%-12.20% | 10.09% | None |
| Capex | 34.5 | About 25 | 34.2 | None |
| D&A | 17.5 | About 17 | 16.4 | None |
| Tax | 24.0% | About 24% | 24.7% | None |

### O5 P1 comparison

| Line | Outcome P1 | Company FY2026 guidance | Q2 annualized, ex-one-off | Quantified outside-topic contract/target |
|---|---:|---:|---:|---|
| Revenue | 487.6 | 500-525 | 461.2 | None |
| Pre-tax margin | 7.0% | 10.10%-12.20% | 10.09% | None |
| Capex | 17.1 | About 25 | 34.2 | None |
| D&A | 15.6 | About 17 | 16.4 | None |
| Tax | 24.0% | About 24% | 24.7% | None |

### O6 P1 comparison

| Line | Outcome P1 | Company FY2026 guidance | Q2 annualized, ex-one-off | Quantified outside-topic contract/target |
|---|---:|---:|---:|---|
| Revenue | 421.5 | 500-525 | 461.2 | None |
| Pre-tax margin | −10.0% | 10.10%-12.20% | 10.09% | None |
| Capex | 12.6 | About 25 | 34.2 | None |
| D&A | 14.8 | About 17 | 16.4 | None |
| Tax | 0.0% | About 24% | 24.7% | None |

## Owner-cash bridge check

The P1 bridge is shown once for each outcome; full annual bridges follow in the schedules. Rounded components can differ by 0.1 from the displayed result.

| ID | P1 policy bridge |
|---|---|
| O1 | `49.0 NI + 17.2 D&A − 26.9 capex − 3.1 WC − 1.1 other = about 35.2` |
| O2 | `45.9 + 16.3 − 25.2 − 2.7 − 0.5 = about 33.7` |
| O3 | `44.6 + 16.8 − 25.1 − 0.5 − 0.5 = about 35.2` |
| O4 | `40.4 + 17.5 − 34.5 − 8.7 − 2.1 = about 12.5` |
| O5 | `25.9 + 15.6 − 17.1 − (−6.2 WC release) − 1.0 = about 29.7` |
| O6 | `−42.2 + 14.8 − 12.6 − 4.0 − 4.2 = about −48.3` |

## Detailed annual schedules

“DTC prod.” is nominal USD millions per ending corporate location. `E` requires at least 12% external revenue, demonstrated recurrence/replenishment and positive contribution. `C` requires real DTC/end-store of at least $1.120232m and DTC contribution margin of at least 20%. `K` is the P6-P10 cumulative owner-cash margin, with a 4% pass threshold. `R` is the capital-crisis event. All pass flags use 1 for pass and 0 for fail. [D]

