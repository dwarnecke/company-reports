# CoreWeave, Inc. (Nasdaq: CRWV) — model stage

**Constants:** `r = 0.0488 + 0.0441 = 0.0929` (9.29%): 4.88% nominal 10-year Treasury par yield observed November 9, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 2026 table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) plus 4.41% Damodaran monthly U.S. implied ERP, trailing-12-month adjusted payout, observed November 1, 2026 ([Damodaran, Implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 10, 2026; diluted shares 616.370916 million; excess assets $3,539 million; `L = $35,068m debt / $36,553m invested capital = 95.9374059585%`; schedules are USD millions except per-share amounts, percentages, GW, and revenue per MW.

All external sources were retrieved November 10, 2026 by 3:59 p.m. CST. The Q3 materials were available, but a September 2026 10-Q was not yet on EDGAR. Consequently, June 30, 2026 remains the latest filed balance-sheet date. No market quotation, analyst estimate, rating, price target, consensus figure, or reverse DCF entered the model.

The probability-weighted scenario value is **$43.65 per diluted share**:

`14% × $208.2139 + 29% × $49.9898 + 33% × $0 + 14% × $0 + 10% × $0 = $43.65`.

Probabilities and outcome definitions are unchanged from the weigh stage.

Notation:

- **S:** sourced fact.
- **D:** amount derived with decimal arithmetic.
- **J:** judgment used to represent the central path within an outcome.

Calculations reproduce from [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261110T211344Z-0b6b/workings/03-model-dcf.ps1) and the P1 composition from [03-model-period1-components.ps1](C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261110T211344Z-0b6b/workings/03-model-period1-components.ps1). Discount factors use repeated decimal multiplication.

## Valuation summary

| ID | Outcome | Probability | Explicit-period PV | Terminal-value PV | Excess assets | Unfloored equity value | Reported per share | Per share with net borrowing set to zero |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | Platform compounding | 14% | 43,310.3 | 81,487.6 | 3,539.0 | 128,337.0 | **$208.21** | $130.81 |
| O2 | Contracted utility | 29% | 7,621.5 | 19,651.7 | 3,539.0 | 30,812.2 | **$49.99** | $11.07 |
| O3 | Capital treadmill | 33% | (18,668.9) | (10,568.6) | 3,539.0 | (25,698.5) | **$0.00** | $0.00; unfloored $(90,164.2)m |
| O4 | Recontracting squeeze | 14% | (19,875.0) | 537.8 | 3,539.0 | (15,798.2) | **$0.00** | $0.00; unfloored $(17,385.5)m |
| O5 | Balance-sheet break | 10% | (5,475.2) | — | 3,539.0 | (1,936.2) | **$0.00** | $0.00; unfloored $(2,997.1)m |

“Net borrowing set to zero” leaves opening debt at $35,068 million, charges interest on it, and treats all subsequent investment shortfalls as owner-funded at `r`; it does not assume debt forgiveness.

## Starting balance sheet and model mechanics

The June 30, 2026 filed balance sheet supplies cash of $5,524 million, marketable securities of $15 million, net PPE of $46,736 million, carrying-value debt of $35,068 million, total assets of $77,070 million, and equity of $5,024 million. Restricted cash of $1,380 million is not an excess asset. ([CoreWeave Q2 2026 10-Q, balance sheet pp. 6–7 and PPE Note 5 pp. 20–21](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

Excess assets are a judgment:

`$5,524m cash + $15m investments − $2,000m minimum operating cash = $3,539m`.

Invested capital is derived as:

`$77,070m − $3,539m excess assets − ($77,070m − $5,024m equity − $35,068m debt) = $36,553m`.

Opening operating balances are:

| Balance | USDm |
|---|---:|
| Net PPE | 46,736 |
| Operating NWC: AR + prepaids − AP − accrued liabilities − deferred revenue | (16,641) |
| Other net operating assets, balancing amount | 6,458 |
| Invested capital | **36,553** |
| Debt | 35,068 |

The annual roll-forward is:

- Ending PPE = opening PPE + capex − D&A − impairment.
- Ending NWC = opening NWC + working-capital investment.
- Ending other operating assets = opening balance + other reinvestment.
- Invested capital = PPE + NWC + other operating assets.
- Ending debt = opening debt + net borrowing.
- Net borrowing = lender share × `(capex − D&A + WC investment + other reinvestment)`.
- Owner cash = normalized common net income + D&A − capex − WC investment − other reinvestment + net borrowing.

Customer prepayments and deferred revenue are operating liabilities and therefore enter working capital, not debt. Their cost is already reflected in the operating-margin assumptions.

## Assumption register

Historical context is unusually capital-intensive. Derived cash-capex/revenue ratios were 457.38% in 2022, 1,285.53% in 2023, 454.32% in 2024, 200.92% in 2025, and 270.96% for the June 2026 TTM. D&A/revenue was 73.88%, 45.08%, 45.08%, 47.83%, and 52.58%, respectively. Working-capital investment/revenue was negative 49.94%, 747.53%, 92.17%, 17.42%, and 48.48%, respectively, reflecting customer funding. Operating margins were negative 144.54%, negative 6.31%, 16.93%, negative 0.90%, and negative 3.04%. ([2025 10-K, statements pp. 84–89](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [IPO prospectus, p. 93 and audited statements beginning F-1](https://www.sec.gov/Archives/edgar/data/1769628/000119312525067651/d899798d424b4.htm); [Q2 2026 10-Q, statements pp. 7–13](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm))

| Assumption | Definition and value | Applies to | Evidence and uncertainty |
|---|---|---|---|
| Revenue construction | Infrastructure revenue = average active GW × 1,000 × annual revenue per average active MW. Platform revenue = infrastructure revenue × platform share ÷ `(1 − platform share)`. | All | D/J. Q3 reported >1.7 GW active and >4.6 GW contracted; management’s earlier roadmap targeted 8 GW by 2030. Revenue per ending active MW was $6.87m using annualized Q2 revenue, but ending rather than average capacity understates utilization. ([Q3 infographic](https://investors.coreweave.com/files/content_files/CoreWeave-3Q-2026-Infographic.pdf); [Q2 call transcript pp. 2–9](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf)) |
| Revenue per average active MW-year | O1 $10.10m→$10.50m; O2 $9.80m→$8.50m; O3 $9.60m→$7.50m; O4 $9.50m→$7.00m; O5 $8.50m→$5.00m before failure. | Outcome-specific | J. Short contracts were disclosed at about $40m/MW for three to six months but were expressly not representative. The central paths use much lower fleet-wide rates. ([September 2026 prospectus supplement, business update](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm)) |
| Platform share | O1 4%→25%; O2/O3 4%→12%; O4 4%→8%; O5 4% before failure. | Outcome-specific | J. Managed-inference ARR exceeded $100m and storage, CPU, networking, and software ARR exceeded $400m, but segment revenue and margin are undisclosed. ([Q2 call transcript pp. 2–8](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf)) |
| EBIT margin | O1 3%→28%→22%; O2 1%→22%→15%; O3 0%→20%→19%; O4 contraction and restructuring path; O5 negative 9% and negative 30%. | Outcome-specific | J, anchored to historical GAAP operating margins and Q3’s 10% adjusted operating margin. Adjusted and GAAP margins are not identical. |
| SBC | 5% of revenue initially, fading to 2%; O4/O5 paths remain elevated during stress. SBC is included in EBIT and common net income and is never added back. | All | J. Historical SBC/revenue ranged from 1.64% to 12.28% and was 8.16% for the June TTM. Q2 reported $318m for H1 and $1.7b unrecognized over roughly three years. ([Q2 10-Q, Note 11 pp. 36–38](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm)) |
| D&A | Outcome-specific percentages shown in schedules: P1 35%–40%; mature 23% O1, 30% O2, 35% O3, 32% O4. | All | J, based on historical 45%–74% ratios and the expected seasoning of the fleet. |
| Capex | Outcome-specific percentages shown in schedules. O1/O2 fade sharply as contracted capacity is commissioned; O3 retains 43% of revenue in P10; O4 cuts capex before later maintenance; O5 stops funding. | All | J. FY2026 company-defined guidance is $37–$39b. Company-defined capex includes equipment obtained through financing arrangements and therefore does not equal cash capex. ([Q3 outlook p. 3](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf)) |
| Working capital | P1 customer-funding source of 25% revenue in O1/O2, 20% in O3/O4, versus a 5% use in O5; mature investment is generally 1% revenue. | All | J. Historical weighted-average active-contract prepayments were 15%–25% of TCV, about 70% of Q2-signed deals included prepayments, and management expects approximately $9b of deposits and prepayments over three months. Receipt remains prospective. ([Q2 10-Q, Note 2 pp. 14–15](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [Q3 infographic](https://investors.coreweave.com/files/content_files/CoreWeave-3Q-2026-Infographic.pdf)) |
| Other reinvestment | 0.5% revenue in O1–O3; 1%–2% during O4/O5 stress. | All | J. H1 reported $550m of joint-venture investments and $138m of strategic investments, but comparable full-year history and the recurring requirement are unavailable. This is a material uncertainty. |
| Lender share | `L=95.9374%` in every non-default period. O5 falls to zero in P2 when the default mechanism stops new lending. | All | Required policy calculation. It is not a claim that lenders have committed to every projected borrowing amount. |
| Interest | O1 9.0%→6.0%; O2 9.5%→6.5%; O3 10.0%→9.0%; O4 10.0%→14.0%→10.0%; O5 12%→18%. Interest is charged on opening debt. | Outcome-specific | J, bounded by filed debt effective rates of approximately 2%–15%, DDTL 5.5 at SOFR+5.50%, and the September 2.875% convertible. Existing maturities are refinanced at the applicable path rate. ([Q2 10-Q, Note 10 pp. 26–31](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [August 2026 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm); [September 2026 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm)) |
| Taxes | $4.3b opening federal NOL; use limited to 80% of positive pretax income; 21% federal plus 2% state judgment. Loss periods carry a normalized 1% of revenue provision for state, foreign, and minimum taxes. | All | S/D/J. CoreWeave disclosed $4.3b federal and $905m state NOLs and a valuation allowance. The 80% federal limit applies to post-2017 NOLs. ([2025 10-K, tax Note 12 pp. 126–128](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm); [IRS Form 1120 instructions, NOL deduction](https://www.irs.gov/instructions/i1120)) |
| Shares | 616.370916m held constant; no buyback accretion. | All | D: 458.871690m Class A + 92.664912m Class B + 23.641274m options + 14.221812m 2019 RSUs + 15.106561m 2025 RSUs + 11.864667m warrants. Undisclosed ATM issuance is excluded; convertible shares are excluded while the debt is counted. ([Q2 10-Q cover and Note 11](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm); [September prospectus pp. S-20–S-22](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm)) |
| Acquisitions and distributions | No separate acquisition, dividend, or buyback cash flows. | All | Required policy treatment. Owners fund remaining shortfalls at `r` without changing shares. |
| Terminal economics | O1 `g=1%, RONIC=9.29%`; O2 `g=0.5%, RONIC=8%`; O3 `g=0.5%, RONIC=0.8%`; O4 `g=0%`; O5 has no terminal value. | Outcome-specific | J. Research found no structural moat supporting terminal excess returns. Current contract lock-in is time-boxed, principally through approximately 2032. |

## Period 1 construction and comparisons

P1 covers November 11, 2026 through November 10, 2027. Revenue is constructed from a linear capacity ramp beginning at Q3’s reported 1.7 GW. Thus no pre-valuation revenue or cash flow is included.

### Revenue components

| Outcome | Remaining Q4 2026 | Q1 2027 | Q2 2027 | Q3 2027 | Q4 2027 through Nov. 10 | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 2,581.2 | 4,955.9 | 5,531.3 | 6,123.9 | 2,901.4 | **22,093.8** |
| O2 | 2,494.6 | 4,742.5 | 5,237.0 | 5,746.0 | 2,707.0 | **20,927.1** |
| O3 | 2,463.2 | 4,775.5 | 5,384.9 | 6,012.7 | 2,863.8 | **21,500.0** |
| O4 | 2,418.2 | 4,597.4 | 5,076.6 | 5,570.1 | 2,624.1 | **20,286.5** |
| O5 | 2,146.4 | 3,998.6 | 4,316.7 | 4,643.8 | 2,160.1 | **17,265.6** |

### Required P1 comparison

| Outcome | Line | Model P1 | Company guidance | Latest disclosed run rate | P1 management target or contract evidence |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 22,093.8 | FY2026 midpoint 13,150 | Q3 annualized 14,800 | FY2026 exit ARR midpoint 20,500; $132.5b backlog; 4.6 GW contracted |
| O1 | EBIT margin | 3.0% GAAP | 10.08% adjusted FY2026 midpoint | 10.24% Q3 adjusted | No GAAP P1 target |
| O1 | Capex | 35,350.0 | 38,000 company-defined | Q2 company-defined annualized 37,600 | No P1 target |
| O1 | D&A | 7,732.8 | None | Q2 annualized 5,600 | No target |
| O1 | Tax | 220.9 expense; −8.9% of pretax loss | None | Q2 book ETR −11% | No target |
| O2 | Revenue | 20,927.1 | 13,150 | 14,800 | Same backlog, ARR, and power evidence |
| O2 | EBIT margin | 1.0% GAAP | 10.08% adjusted | 10.24% adjusted | No GAAP P1 target |
| O2 | Capex | 31,390.6 | 38,000 company-defined | 37,600 | No P1 target |
| O2 | D&A | 7,533.7 | None | 5,600 | No target |
| O2 | Tax | 209.3; −6.7% of pretax loss | None | −11% book ETR | No target |
| O3 | Revenue | 21,500.0 | 13,150 | 14,800 | Same backlog, ARR, and power evidence |
| O3 | EBIT margin | 0.0% GAAP | 10.08% adjusted | 10.24% adjusted | No GAAP P1 target |
| O3 | Capex | 38,700.0 | 38,000 company-defined | 37,600 | No P1 target |
| O3 | D&A | 7,740.0 | None | 5,600 | No target |
| O3 | Tax | 215.0; −6.1% of pretax loss | None | −11% book ETR | No target |
| O4 | Revenue | 20,286.5 | 13,150 | 14,800 | Contracts support early deployment before later nonrenewal |
| O4 | EBIT margin | 0.0% GAAP | 10.08% adjusted | 10.24% adjusted | No GAAP P1 target |
| O4 | Capex | 18,257.8 | 38,000 company-defined | 37,600 | Capex cut is intrinsic to the outcome |
| O4 | D&A | 7,708.9 | None | 5,600 | No target |
| O4 | Tax | 202.9; −5.8% of pretax loss | None | −11% book ETR | No target |
| O5 | Revenue | 17,265.6 | 13,150 | 14,800 | Partial delivery before the modeled P2 break |
| O5 | EBIT margin | (9.0%) GAAP | 10.08% adjusted | 10.24% adjusted | No GAAP P1 target |
| O5 | Capex | 6,906.3 | 38,000 company-defined | 37,600 | Funding shuts before the P2 event |
| O5 | D&A | 6,906.3 | None | 5,600 | No target |
| O5 | Tax | 172.7; −3.0% of pretax loss | None | −11% book ETR | No target |

All P1 revenues exceed FY2026 guidance by more than 2% and the Q3 annualized run rate by more than 10%. The comparison periods differ: FY2026 guidance ends December 31, 2026, while P1 contains almost eleven months of 2027. The modeled values are also consistent with management’s $20–$21 billion FY2026 exit ARR target and continued commissioning from 1.7 GW active toward 4.6 GW contracted.

A Q2 call question framed more than 3 GW at calendar year-end 2027; management said it was comfortable with the then-current numbers but did not issue a formal >3 GW guide. P1 ends seven weeks earlier and uses 2.2–2.6 GW outcome-specific ending capacity, a deliberate 13%–27% haircut to that analyst framing.

P1 D&A exceeds the latest annualized filing run rate because June construction in progress was $11.9 billion and each outcome commissions part of that fleet. Margin comparisons are not like-for-like because guidance and Q3 figures are adjusted while the model uses a normalized GAAP-like EBIT margin including SBC.

After June 30, known Q3 operations are historical and excluded from future receipts. Because no September balance sheet was filed, the model does not gross up June debt for the subsequently announced $1.2 billion DDTL draw, $1.2 billion revolver draw, or $4.2 billion convertible: intervening repayments and other draws are unknown. This is a significant opening-balance limitation.

---

## O1 — Platform compounding

The representative path reaches 9.6 GW active, 25% platform revenue, 33% top-two concentration, and a 12.1% P10 owner-cash margin. Platform workflow and data advantages become outcome-dependent moats during the explicit period; no structural terminal moat is assumed.

### Income and segment schedule

| P / end | Active GW | $m/avg MW | Infrastructure | Platform | Revenue | EBIT margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 2.50 | 10.10 | 21,210.0 | 883.8 | 22,093.8 | 3% | 662.8 | 3,156.1 | 220.9 | (2,714.2) |
| 2 / 2028-11-10 | 3.50 | 10.20 | 30,600.0 | 2,303.2 | 32,903.2 | 9% | 2,961.3 | 4,791.5 | 329.0 | (2,159.2) |
| 3 / 2029-11-10 | 4.80 | 10.30 | 42,745.0 | 4,749.4 | 47,494.4 | 15% | 7,124.2 | 6,315.2 | 50.2 | 758.8 |
| 4 / 2030-11-10 | 6.20 | 10.35 | 56,925.0 | 8,506.0 | 65,431.0 | 21% | 13,740.5 | 7,407.1 | 689.6 | 5,643.8 |
| 5 / 2031-11-10 | 7.40 | 10.40 | 70,720.0 | 13,470.5 | 84,190.5 | 26% | 21,889.5 | 8,165.6 | 3,156.5 | 10,567.4 |
| 6 / 2032-11-10 | 8.20 | 10.45 | 81,510.0 | 17,892.4 | 99,402.4 | 28% | 27,832.7 | 8,501.1 | 4,446.3 | 14,885.3 |
| 7 / 2033-11-10 | 8.80 | 10.50 | 89,250.0 | 22,312.5 | 111,562.5 | 27% | 30,121.9 | 8,362.1 | 5,004.7 | 16,755.0 |
| 8 / 2034-11-10 | 9.30 | 10.50 | 95,025.0 | 26,801.9 | 121,826.9 | 24% | 29,238.5 | 8,554.8 | 4,757.2 | 15,926.4 |
| 9 / 2035-11-10 | 9.65 | 10.50 | 99,487.5 | 31,417.1 | 130,904.6 | 23% | 30,108.1 | 8,519.7 | 4,965.3 | 16,623.0 |
| 10 / 2036-11-10 | 9.60 | 10.50 | 101,062.5 | 33,687.5 | 134,750.0 | 22% | 29,645.0 | 8,482.0 | 4,867.5 | 16,295.5 |

### Owner-cash bridge and operating balance sheet

P1 example:

`−2,714.2 + 7,732.8 − 35,350.0 − (−5,523.4) − 110.5 + 21,302.2 = −3,616.3`.

| P | Common NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | End PPE | End NWC | End other assets | End debt | End IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (2,714.2) | 7,732.8 | 35,350.0 | (5,523.4) | 110.5 | 21,302.2 | **(3,616.3)** | 74,353.2 | (22,164.4) | 6,568.5 | 56,370.2 | 58,757.2 |
| 2 | (2,159.2) | 11,187.1 | 37,838.7 | (3,290.3) | 164.5 | 22,570.0 | **(3,115.0)** | 101,004.8 | (25,454.8) | 6,733.0 | 78,940.2 | 82,283.0 |
| 3 | 758.8 | 15,198.2 | 37,045.7 | (1,424.8) | 237.5 | 19,820.7 | **(80.5)** | 122,852.2 | (26,879.6) | 6,970.5 | 98,760.9 | 102,943.1 |
| 4 | 5,643.8 | 19,629.3 | 37,950.0 | 0.0 | 327.2 | 17,890.3 | **4,886.3** | 141,172.9 | (26,879.6) | 7,297.6 | 116,651.2 | 121,591.0 |
| 5 | 10,567.4 | 23,573.3 | 37,043.8 | 841.9 | 421.0 | 14,134.8 | **9,968.9** | 154,643.4 | (26,037.7) | 7,718.6 | 130,786.0 | 136,324.3 |
| 6 | 14,885.3 | 26,838.7 | 33,796.8 | 1,491.0 | 497.0 | 8,582.8 | **14,521.9** | 161,601.6 | (24,546.7) | 8,215.6 | 139,368.8 | 145,270.5 |
| 7 | 16,755.0 | 29,006.3 | 30,121.9 | 1,673.4 | 557.8 | 3,210.9 | **16,619.0** | 162,717.2 | (22,873.2) | 8,773.4 | 142,579.7 | 148,617.4 |
| 8 | 15,926.4 | 30,456.7 | 28,020.2 | 1,218.3 | 609.1 | (584.4) | **15,951.2** | 160,280.7 | (21,654.9) | 9,382.5 | 141,995.3 | 148,008.2 |
| 9 | 16,623.0 | 31,417.1 | 28,799.0 | 1,309.0 | 654.5 | (627.9) | **16,649.6** | 157,662.6 | (20,345.9) | 10,037.0 | 141,367.3 | 147,353.7 |
| 10 | 16,295.5 | 30,992.5 | 28,971.3 | 1,347.5 | 673.8 | 0.0 | **16,295.5** | 155,641.3 | (18,998.4) | 10,710.8 | 141,367.3 | 147,353.7 |

### Partition-rule tests

Default, qualifying impairment, active-power contraction, and revenue contraction are zero throughout.

| P | Platform share | Top-two share | Owner-cash margin | Net borrowing | Rule pass |
|---|---:|---:|---:|---:|---:|
| 1 | 4% | 58% | (16.4%) | 21,302.2 | 0 |
| 2 | 7% | 53% | (9.5%) | 22,570.0 | 0 |
| 3 | 10% | 48% | (0.2%) | 19,820.7 | 0 |
| 4 | 13% | 44% | 7.5% | 17,890.3 | 0 |
| 5 | 16% | 41% | 11.8% | 14,134.8 | 0 |
| 6 | 18% | 39% | 14.6% | 8,582.8 | 0 |
| 7 | 20% | 37% | 14.9% | 3,210.9 | 0 |
| 8 | 22% | 35% | 13.1% | (584.4) | 0 |
| 9 | 24% | 34% | 12.7% | (627.9) | 0 |
| 10 | 25% | 33% | 12.1% | 0.0 | **1 — O1** |

O1 also satisfies O2’s mature cash tests: P8–P10 owner-cash margins exceed 3% and cumulative net borrowing is negative $1,212.3 million. O1 nevertheless applies because it has priority and passes the platform and diversification tests.

### Terminal and valuation

Terminal revenue is $136,097.5 million, EBIT margin 22%, D&A $31,302.4 million, capex $31,742.7 million, WC investment $1,361.0 million, other reinvestment $680.5 million, and net investment $2,481.7 million. Terminal reinvestment is 10.8% of NOPAT; `g / reinvestment = 9.29%`, and the balance-sheet incremental return is 9.20%, neither above `r`. Terminal owner cash is $16,422.9 million and terminal value is $198,105.2 million.

O1 value is **$208.21 per share**, versus **$130.81 with net borrowing set to zero**.

---

## O2 — Contracted utility

The representative path converts contracted capacity, then operates as a capital-heavy infrastructure utility. Active power reaches 8.4 GW, platform revenue remains 12%, and P8–P10 cumulative net borrowing is negative $1,515.9 million.

### Income and segment schedule

| P / end | Active GW | $m/avg MW | Infrastructure | Platform | Revenue | EBIT margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 2.40 | 9.80 | 20,090.0 | 837.1 | 20,927.1 | 1% | 209.3 | 3,331.5 | 209.3 | (3,331.5) |
| 2 / 2028-11-10 | 3.30 | 9.70 | 27,645.0 | 1,455.0 | 29,100.0 | 7% | 2,037.0 | 4,773.3 | 291.0 | (3,027.3) |
| 3 / 2029-11-10 | 4.30 | 9.60 | 36,480.0 | 2,328.5 | 38,808.5 | 13% | 5,045.1 | 5,991.3 | 388.1 | (1,334.2) |
| 4 / 2030-11-10 | 5.30 | 9.40 | 45,120.0 | 3,396.1 | 48,516.1 | 18% | 8,732.9 | 6,666.4 | 128.1 | 1,938.3 |
| 5 / 2031-11-10 | 6.20 | 9.20 | 52,900.0 | 4,600.0 | 57,500.0 | 22% | 12,650.0 | 6,930.5 | 759.7 | 4,959.8 |
| 6 / 2032-11-10 | 7.00 | 9.00 | 59,400.0 | 5,874.7 | 65,274.7 | 22% | 14,360.4 | 6,893.2 | 1,717.5 | 5,749.7 |
| 7 / 2033-11-10 | 7.60 | 8.80 | 64,240.0 | 7,137.8 | 71,377.8 | 18% | 12,848.0 | 6,879.5 | 1,372.7 | 4,595.7 |
| 8 / 2034-11-10 | 8.00 | 8.70 | 67,860.0 | 8,387.2 | 76,247.2 | 17% | 12,962.0 | 6,736.0 | 1,432.0 | 4,794.0 |
| 9 / 2035-11-10 | 8.25 | 8.60 | 69,875.0 | 9,079.8 | 78,954.8 | 16% | 12,632.8 | 6,712.2 | 1,361.7 | 4,558.8 |
| 10 / 2036-11-10 | 8.40 | 8.50 | 70,762.5 | 9,649.4 | 80,411.9 | 15% | 12,061.8 | 6,687.6 | 1,236.1 | 4,138.1 |

### Owner-cash bridge and operating balance sheet

P1:

`−3,331.5 + 7,533.7 − 31,390.6 − (−5,231.8) − 104.6 + 17,968.8 = −4,092.4`.

| P | Common NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | End PPE | End NWC | End other assets | End debt | End IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,331.5) | 7,533.7 | 31,390.6 | (5,231.8) | 104.6 | 17,968.8 | **(4,092.4)** | 70,592.9 | (21,872.8) | 6,562.6 | 53,036.8 | 55,282.7 |
| 2 | (3,027.3) | 10,185.0 | 30,555.0 | (2,328.0) | 145.5 | 17,448.6 | **(3,766.2)** | 90,962.9 | (24,200.8) | 6,708.1 | 70,485.4 | 73,470.2 |
| 3 | (1,334.2) | 13,194.9 | 27,166.0 | (776.2) | 194.0 | 12,845.0 | **(1,878.2)** | 104,933.9 | (24,976.9) | 6,902.2 | 83,330.4 | 86,859.2 |
| 4 | 1,938.3 | 16,010.3 | 25,228.4 | 0.0 | 242.6 | 9,076.3 | **1,554.0** | 114,152.0 | (24,976.9) | 7,144.8 | 92,406.7 | 96,319.8 |
| 5 | 4,959.8 | 18,400.0 | 24,150.0 | 287.5 | 287.5 | 6,068.0 | **4,702.9** | 119,902.0 | (24,689.4) | 7,432.3 | 98,474.8 | 102,644.8 |
| 6 | 5,749.7 | 20,235.2 | 22,846.2 | 652.7 | 326.4 | 3,444.3 | **5,603.9** | 122,513.0 | (24,036.7) | 7,758.6 | 101,919.0 | 106,234.9 |
| 7 | 4,595.7 | 22,127.1 | 22,840.9 | 713.8 | 356.9 | 1,711.9 | **4,523.2** | 123,226.8 | (23,322.9) | 8,115.5 | 103,631.0 | 108,019.4 |
| 8 | 4,794.0 | 23,636.6 | 22,111.7 | 762.5 | 381.2 | (365.7) | **4,809.5** | 121,701.8 | (22,560.4) | 8,496.8 | 103,265.2 | 107,638.1 |
| 9 | 4,558.8 | 23,686.4 | 22,107.3 | 789.5 | 394.8 | (378.7) | **4,574.8** | 120,122.7 | (21,770.9) | 8,891.5 | 102,886.5 | 107,243.4 |
| 10 | 4,138.1 | 24,123.6 | 22,113.3 | 804.1 | 402.1 | (771.5) | **4,170.8** | 118,112.4 | (20,966.8) | 9,293.6 | 102,115.1 | 106,439.2 |

### Partition-rule tests

No default, impairment, or qualifying contraction occurs.

| P | Platform share | Top-two share | Owner-cash margin | Net borrowing | Rule pass |
|---|---:|---:|---:|---:|---:|
| 1 | 4% | 60% | (19.6%) | 17,968.8 | 0 |
| 2 | 5% | 57% | (12.9%) | 17,448.6 | 0 |
| 3 | 6% | 54% | (4.8%) | 12,845.0 | 0 |
| 4 | 7% | 51% | 3.2% | 9,076.3 | 0 |
| 5 | 8% | 49% | 8.2% | 6,068.0 | 0 |
| 6 | 9% | 47% | 8.6% | 3,444.3 | 0 |
| 7 | 10% | 45% | 6.3% | 1,711.9 | 0 |
| 8 | 11% | 44% | 6.3% | (365.7) | 0 |
| 9 | 11.5% | 43% | 5.8% | (378.7) | 0 |
| 10 | 12% | 42% | 5.2% | (771.5) | **1 — O2** |

### Terminal and valuation

Terminal revenue is $80,814.0 million, EBIT margin 15%, D&A $24,244.2 million, capex $23,615.4 million, WC investment $808.1 million, other reinvestment $404.1 million, and net investment $583.4 million. Terminal reinvestment is 6.25% of NOPAT. Implied RONIC is 8.0%, balance-sheet RONIC 7.96%, both below `r`. Terminal owner cash is $4,199.5 million and terminal value is $47,775.4 million.

O2 value is **$49.99 per share**, versus **$11.07 without net borrowing**.

---

## O3 — Capital treadmill

Demand remains strong and active power reaches 12.59 GW, but falling revenue per MW, refresh capex, and interest prevent self-funding. P8–P10 cumulative net borrowing is $31,776.3 million.

### Income and segment schedule

| P / end | Active GW | $m/avg MW | Infrastructure | Platform | Revenue | EBIT margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 2.60 | 9.60 | 20,640.0 | 860.0 | 21,500.0 | 0% | 0.0 | 3,506.8 | 215.0 | (3,721.8) |
| 2 / 2028-11-10 | 3.80 | 9.50 | 30,400.0 | 1,600.0 | 32,000.0 | 6% | 1,920.0 | 6,074.8 | 320.0 | (4,474.8) |
| 3 / 2029-11-10 | 5.20 | 9.30 | 41,850.0 | 2,671.3 | 44,521.3 | 12% | 5,342.6 | 9,200.5 | 445.2 | (4,303.2) |
| 4 / 2030-11-10 | 6.80 | 9.00 | 54,000.0 | 4,064.5 | 58,064.5 | 18% | 10,451.6 | 11,947.0 | 580.6 | (2,076.1) |
| 5 / 2031-11-10 | 8.20 | 8.70 | 65,250.0 | 5,673.9 | 70,923.9 | 18% | 12,766.3 | 14,566.6 | 709.2 | (2,509.5) |
| 6 / 2032-11-10 | 9.50 | 8.40 | 74,340.0 | 7,352.3 | 81,692.3 | 20% | 16,338.5 | 16,040.0 | 18.5 | 280.0 |
| 7 / 2033-11-10 | 10.60 | 8.10 | 81,405.0 | 9,045.0 | 90,450.0 | 20% | 18,090.0 | 16,981.9 | 68.7 | 1,039.4 |
| 8 / 2034-11-10 | 11.50 | 7.90 | 87,295.0 | 10,789.3 | 98,084.3 | 19% | 18,636.0 | 18,114.3 | 32.3 | 489.3 |
| 9 / 2035-11-10 | 12.20 | 7.70 | 91,245.0 | 11,856.7 | 103,101.7 | 19% | 19,589.3 | 19,172.9 | 25.8 | 390.6 |
| 10 / 2036-11-10 | 12.59 | 7.50 | 92,962.5 | 12,676.7 | 105,639.2 | 19% | 20,071.4 | 20,107.7 | 1,056.4 | (1,092.6) |

### Owner-cash bridge and operating balance sheet

P1:

`−3,721.8 + 7,740.0 − 38,700.0 − (−4,300.0) − 107.5 + 25,680.0 = −4,809.3`.

| P | Common NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | End PPE | End NWC | End other assets | End debt | End IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,721.8) | 7,740.0 | 38,700.0 | (4,300.0) | 107.5 | 25,680.0 | **(4,809.3)** | 77,696.0 | (20,941.0) | 6,565.5 | 60,748.0 | 63,320.5 |
| 2 | (4,474.8) | 11,520.0 | 48,000.0 | (1,600.0) | 160.0 | 33,616.5 | **(5,898.3)** | 114,176.0 | (22,541.0) | 6,725.5 | 94,364.5 | 98,360.5 |
| 3 | (4,303.2) | 16,472.9 | 48,973.4 | 0.0 | 222.6 | 31,393.7 | **(5,632.6)** | 146,676.5 | (22,541.0) | 6,948.1 | 125,758.2 | 131,083.6 |
| 4 | (2,076.1) | 21,483.9 | 49,354.8 | 580.6 | 290.3 | 27,574.3 | **(3,243.7)** | 174,547.5 | (21,960.4) | 7,238.4 | 153,332.5 | 159,825.6 |
| 5 | (2,509.5) | 26,241.8 | 46,100.5 | 709.2 | 354.6 | 20,072.6 | **(3,359.5)** | 194,406.2 | (21,251.1) | 7,593.0 | 173,405.1 | 180,748.1 |
| 6 | 280.0 | 30,226.2 | 44,930.8 | 816.9 | 408.5 | 15,282.8 | **(367.2)** | 209,110.8 | (20,434.2) | 8,001.5 | 188,687.9 | 196,678.1 |
| 7 | 1,039.4 | 33,466.5 | 45,225.0 | 904.5 | 452.3 | 12,582.4 | **506.6** | 220,869.3 | (19,529.7) | 8,453.8 | 201,270.3 | 209,793.4 |
| 8 | 489.3 | 35,310.3 | 46,099.6 | 980.8 | 490.4 | 11,762.4 | **(8.8)** | 231,658.6 | (18,548.8) | 8,944.2 | 213,032.8 | 222,053.9 |
| 9 | 390.6 | 37,116.6 | 46,395.8 | 1,031.0 | 515.5 | 10,385.9 | **(49.2)** | 240,937.7 | (17,517.8) | 9,459.7 | 223,418.6 | 232,879.6 |
| 10 | (1,092.6) | 36,973.7 | 45,424.9 | 1,056.4 | 528.2 | 9,628.0 | **(1,500.3)** | 249,388.9 | (16,461.4) | 9,987.9 | 233,046.7 | 242,915.3 |

### Partition-rule tests

No default, impairment, or contraction occurs, but neither the O1 nor O2 self-funding condition is met.

| P | Platform share | Top-two share | Owner-cash margin | Net borrowing | Rule pass |
|---|---:|---:|---:|---:|---:|
| 1 | 4% | 60% | (22.4%) | 25,680.0 | 0 |
| 2 | 5% | 56% | (18.4%) | 33,616.5 | 0 |
| 3 | 6% | 52% | (12.7%) | 31,393.7 | 0 |
| 4 | 7% | 49% | (5.6%) | 27,574.3 | 0 |
| 5 | 8% | 47% | (4.7%) | 20,072.6 | 0 |
| 6 | 9% | 45% | (0.4%) | 15,282.8 | 0 |
| 7 | 10% | 44% | 0.6% | 12,582.4 | 0 |
| 8 | 11% | 43% | approximately 0% | 11,762.4 | 0 |
| 9 | 11.5% | 42% | approximately 0% | 10,385.9 | 0 |
| 10 | 12% | 41% | (1.4%) | 9,628.0 | **1 — O3 residual** |

### Terminal and valuation

Terminal revenue is $106,167.4 million, EBIT margin 19%, D&A $37,158.6 million, capex $45,273.8 million, WC investment $1,061.7 million, other reinvestment $530.8 million, and net investment $9,707.7 million. Reinvestment is 62.5% of NOPAT, implying only 0.8% RONIC; the balance-sheet calculation is 0.796%. Terminal owner cash is negative $2,258.5 million, producing a negative $25,693.4 million terminal value.

Unfloored equity value is **negative $25,698.5 million**, so the common-equity floor binds and reported value is **$0.00 per share**. With no net borrowing, unfloored value falls to negative $90,164.2 million.

---

## O4 — Recontracting squeeze

Revenue peaks in P3. Customer substitution and nonrenewal cause a modeled qualifying 12% impairment in P5, while active power and revenue also fall more than 20% below peak. Capex is cut, but the fleet remains overleveraged.

### Income and segment schedule

| P / end | Active GW | $m/avg MW | Infrastructure | Platform | Revenue | EBIT margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 2.40 | 9.50 | 19,475.0 | 811.5 | 20,286.5 | 0% | 0.0 | 3,506.8 | 202.9 | (3,709.7) |
| 2 / 2028-11-10 | 3.20 | 9.50 | 26,600.0 | 1,400.0 | 28,000.0 | 4% | 1,120.0 | 4,564.0 | 280.0 | (3,724.0) |
| 3 / 2029-11-10 | 3.80 | 9.20 | 32,200.0 | 2,055.3 | 34,255.3 | 5% | 1,712.8 | 5,333.5 | 342.6 | (3,963.2) |
| 4 / 2030-11-10 | 3.40 | 8.50 | 30,600.0 | 2,303.2 | 32,903.2 | 0% | 0.0 | 5,607.0 | 329.0 | (5,936.0) |
| 5 / 2031-11-10 | 2.60 | 7.50 | 22,500.0 | 1,956.5 | 24,456.5 | 5% | 1,222.8 | 5,154.5 | 244.6 | (4,176.2) |
| 6 / 2032-11-10 | 2.50 | 7.00 | 17,850.0 | 1,552.2 | 19,402.2 | 3% | 582.1 | 4,234.7 | 194.0 | (3,846.7) |
| 7 / 2033-11-10 | 2.55 | 7.00 | 17,675.0 | 1,537.0 | 19,212.0 | (2%) | (384.2) | 2,915.0 | 192.1 | (3,491.3) |
| 8 / 2034-11-10 | 2.60 | 7.00 | 18,025.0 | 1,567.4 | 19,592.4 | 12% | 2,351.1 | 2,124.7 | 14.0 | 212.4 |
| 9 / 2035-11-10 | 2.65 | 7.00 | 18,375.0 | 1,597.8 | 19,972.8 | 9.5% | 1,897.4 | 1,687.1 | 13.0 | 197.2 |
| 10 / 2036-11-10 | 2.67 | 7.00 | 18,620.0 | 1,619.1 | 20,239.1 | 8.5% | 1,720.3 | 1,562.6 | 9.8 | 147.9 |

### Owner-cash bridge and operating balance sheet

P1:

`−3,709.7 + 7,708.9 − 18,257.8 − (−4,057.3) − 202.9 + 6,422.6 = −3,981.6`.

| P | Common NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | End PPE | End NWC | End other assets | End debt | End IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (3,709.7) | 7,708.9 | 18,257.8 | (4,057.3) | 202.9 | 6,422.6 | **(3,981.6)** | 57,285.0 | (20,698.3) | 6,660.9 | 41,490.6 | 43,247.5 |
| 2 | (3,724.0) | 11,200.0 | 15,400.0 | (1,400.0) | 280.0 | 2,954.9 | **(3,849.1)** | 61,485.0 | (22,098.3) | 6,940.9 | 44,445.4 | 46,327.5 |
| 3 | (3,963.2) | 14,387.2 | 11,989.4 | 685.1 | 342.6 | (1,314.5) | **(3,907.6)** | 59,087.1 | (21,413.2) | 7,283.4 | 43,130.9 | 44,957.3 |
| 4 | (5,936.0) | 14,806.5 | 4,935.5 | 2,632.3 | 658.1 | (6,313.3) | **(5,668.7)** | 49,216.1 | (18,780.9) | 7,941.5 | 36,817.6 | 38,376.7 |
| 5 | (4,176.2) | 12,228.3 | 2,445.7 | 2,445.7 | 489.1 | (6,569.6) | **(3,898.0)** | 33,527.6 | (16,335.3) | 8,430.6 | 30,248.0 | 25,622.9 |
| 6 | (3,846.7) | 9,701.1 | 1,940.2 | 1,164.1 | 388.0 | (5,956.5) | **(3,594.4)** | 25,766.7 | (15,171.1) | 8,818.7 | 24,291.5 | 19,414.2 |
| 7 | (3,491.3) | 8,645.4 | 2,881.8 | 384.2 | 192.1 | (4,976.5) | **(3,280.6)** | 20,003.1 | (14,786.9) | 9,010.8 | 19,315.0 | 14,227.0 |
| 8 | 212.4 | 7,837.0 | 4,898.1 | 195.9 | 195.9 | (2,443.5) | **315.9** | 17,064.3 | (14,591.0) | 9,206.7 | 16,871.5 | 11,680.0 |
| 9 | 197.2 | 7,190.2 | 5,492.5 | 199.7 | 199.7 | (1,245.5) | **250.0** | 15,366.6 | (14,391.3) | 9,406.4 | 15,626.0 | 10,381.7 |
| 10 | 147.9 | 6,476.5 | 6,071.7 | 202.4 | 202.4 | 0.0 | **147.9** | 14,961.8 | (14,188.9) | 9,608.8 | 15,626.0 | 10,381.7 |

### Partition-rule tests

The impairment percentage is the modeled qualifying percentage of the affected cohort. The PPE roll-forward applies the same percentage to opening net PPE as a simplified carrying-value proxy.

| P | Default | Impairment | Active drop from peak | Revenue drop from peak | Platform / top two | Owner-cash margin | Net borrowing | Rule pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0% | 0% | 0% | 4% / 62% | (19.6%) | 6,422.6 | 0 |
| 2 | 0 | 0% | 0% | 0% | 5% / 60% | (13.7%) | 2,954.9 | 0 |
| 3 | 0 | 0% | 0% | 0% | 6% / 58% | (11.4%) | (1,314.5) | 0 |
| 4 | 0 | 0% | 10.5% | 3.9% | 7% / 56% | (17.2%) | (6,313.3) | 0 |
| 5 | 0 | **12%** | 31.6% | 28.6% | 8% / 54% | (15.9%) | (6,569.6) | **1 — O4** |
| 6 | 0 | 0% | 34.2% | 43.4% | 8% / 52% | (18.5%) | (5,956.5) | 1 |
| 7 | 0 | 0% | 32.9% | 43.9% | 8% / 50% | (17.1%) | (4,976.5) | 1 |
| 8 | 0 | 0% | 31.6% | 42.8% | 8% / 48% | 1.6% | (2,443.5) | 1 |
| 9 | 0 | 0% | 30.3% | 41.7% | 8% / 47% | 1.3% | (1,245.5) | 1 |
| 10 | 0 | 0% | 29.7% | 40.9% | 8% / 46% | 0.7% | 0.0 | 1 |

### Terminal and valuation

Terminal revenue is held at $20,239.1 million with zero growth. EBIT margin is 8.5%, D&A $6,476.5 million, capex $6,071.7 million, WC investment $202.4 million, and other reinvestment $202.4 million. Net investment and terminal RONIC are zero. Terminal owner cash is $121.5 million and terminal value is $1,307.3 million.

Despite the positive terminal value, explicit-period losses produce an unfloored equity value of **negative $15,798.2 million**. Reported common value is therefore **$0.00 per share**, both with modeled borrowing and with subsequent net borrowing set to zero.

---

## O5 — Balance-sheet break

The representative path assumes a P2 default or restructuring after funding and deployment deteriorate. Only P1 owner cash is a pre-event receipt. P2 results illustrate the event conditions but are not valued as receipts to the pre-event common shareholders. Common recovery is zero, a judgment reflecting debt exceeding modeled operating assets at the event.

### Income and segment schedule

| P / end | Active GW | $m/avg MW | Infrastructure | Platform | Revenue | EBIT margin | EBIT | Interest | Tax | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-10 | 2.20 | 8.50 | 16,575.0 | 690.6 | 17,265.6 | (9%) | (1,553.9) | 4,208.2 | 172.7 | (5,934.7) |
| 2 / 2028-11-10 | 1.00 | 5.00 | 8,000.0 | 333.3 | 8,333.3 | (30%) | (2,500.0) | 6,520.9 | 83.3 | (9,104.3) |
| 3 / 2029-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 4 / 2030-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 5 / 2031-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 6 / 2032-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 7 / 2033-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 8 / 2034-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 9 / 2035-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |
| 10 / 2036-11-10 | 0 | — | 0 | 0 | 0 | — | 0 | 0 | 0 | 0 |

### Owner-cash bridge and operating balance sheet

P1:

`−5,934.7 + 6,906.3 − 6,906.3 − 863.3 − 345.3 + 1,159.5 = −5,983.8`.

| P | Common NI | D&A | Capex | WC investment | Other reinvest. | Net borrowing | Owner cash | End PPE | End NWC | End other assets | End debt | End IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (5,934.7) | 6,906.3 | 6,906.3 | 863.3 | 345.3 | 1,159.5 | **(5,983.8)** | 46,736.0 | (15,777.7) | 6,803.3 | 36,227.5 | 37,761.6 |
| 2 | (9,104.3) | 3,750.0 | 833.3 | 833.3 | 166.7 | 0.0 | **(7,187.6), not valued** | 20,451.3 | (14,944.4) | 6,970.0 | 36,227.5 | 12,476.9 |
| 3–10 | 0 | 0 | 0 | 0 | 0 | 0 | **0** | 20,451.3* | (14,944.4)* | 6,970.0* | 36,227.5* | 12,476.9* |

\*Frozen only to display the last modeled pre-resolution balances; these are not a going-concern balance sheet or a recovery estimate.

### Partition-rule tests

| P | Default event | Qualifying impairment | Active drop | Revenue drop | Owner-cash margin | Rule pass |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0% | 0% | 0% | (34.7%) | 0 |
| 2 | **1** | 50% | 54.5% | 51.7% | (86.3%) | **1 — O5** |
| 3–10 | Post-event | — | 100% | 100% | — | O5 remains assigned |

P2 would also display O4-type impairment and contraction symptoms. The partition order assigns O5 because the qualifying default/restructuring event overrides O4.

### Valuation

P1 owner cash has a present value of negative $5,475.2 million. Adding $3,539 million of excess assets gives an unfloored value of negative $1,936.2 million. No P2 receipt or terminal value is included, and common recovery is zero.

Reported value is **$0.00 per share**. With no P1 net borrowing, unfloored value is negative $2,997.1 million.

## Terminal and valuation sensitivities

| ID | Terminal revenue | `g` | Terminal EBIT margin | Terminal net investment | Reinvestment / NOPAT | Implied RONIC | BS incremental return | Terminal owner cash | Terminal value | Per share at `r−1%` | Central | Per share at `r+1%` | P6-ratio terminal sensitivity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 136,097.5 | 1.0% | 22% | 2,481.7 | 10.8% | 9.29% | 9.20% | 16,422.9 | 198,105.2 | $246.20 | **$208.21** | $178.75 | $251.25 |
| O2 | 80,814.0 | 0.5% | 15% | 583.4 | 6.25% | 8.00% | 7.96% | 4,199.5 | 47,775.4 | $59.04 | **$49.99** | $42.87 | $78.88 |
| O3 | 106,167.4 | 0.5% | 19% | 9,707.7 | 62.5% | 0.80% | 0.80% | (2,258.5) | (25,693.4) | $0.00 | **$0.00** | $0.00 | $0.00 |
| O4 | 20,239.1 | 0% | 8.5% | 0 | 0% | 0% | 0% | 121.5 | 1,307.3 | $0.00 | **$0.00** | $0.00 | $0.00 |
| O5 | — | — | — | — | — | — | — | — | — | $0.00 | **$0.00** | $0.00 | — |

The P6-ratio sensitivity applies the P6 EBIT, D&A, capex, working-capital, other-reinvestment, interest, and lender-share ratios to terminal revenue instead of the faded P10/terminal ratios. O3 and O4 remain below the common-equity floor.

O1’s time-boxed contract lock-in and site access support explicit-period economics only. Excess returns are ended by the late-explicit-period fade; no terminal return on new capital exceeds `r`. O2’s terminal return is below `r`, while O3’s low return reflects the continuing capital treadmill.

## Material limitations

- No September 30, 2026 balance sheet was filed by the evidence cutoff. June debt, excess assets, and invested capital therefore remain the opening balances despite known subsequent financing.
- Q3’s rounded results do not provide a complete GAAP income statement, cash-flow statement, balance sheet, tax provision, D&A, or capex reconciliation.
- Contract-level revenue, power costs, capex, interest, prepayments, useful lives, and lifetime returns are undisclosed. Revenue per MW, margin, and reinvestment schedules are therefore judgments bounded by company-level history.
- “Company-defined capex” includes assets acquired through financing arrangements and is not identical to cash capex. The DCF treats forecast capex as the investment entering PPE and separately calculates borrowing.
- The 95.94% lender share follows the required latest-balance-sheet rule. It produces very large debt balances in O1–O3 and should not be read as evidence of committed financing availability.
- The $616.370916 million denominator excludes any undisclosed ATM sales and excludes convertible underlying shares while the convertible debt remains in debt. Full ATM issuance would increase the denominator by as much as 35 million shares.
- O5’s zero recovery is a judgment, not a sourced liquidation appraisal. A reliable recovery would require secured-claim priority, asset-level collateral, contract assignment, lease rejection, and fleet resale information not currently disclosed.
- The five per-share values are representative paths within causal outcomes. Their weighted total is a scenario value, not a statistical expectation.

## Source register

All sources retrieved November 10, 2026 by 3:59 p.m. CST.

- **U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve):** November 9, 2026 row, 10-year column. Source for 4.88% nominal par yield.
- **Aswath Damodaran, [Implied Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm):** November 2026 current monthly implied ERP, trailing-12-month adjusted payout. Source for 4.41%.
- **SEC, [CoreWeave Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000366/crwv-20260630.htm):** cover; balance sheet pp. 6–7; cash-flow statement pp. 11–13; Revenue Note 2 pp. 14–15; PPE Note 5 pp. 20–21; Debt Note 10 pp. 26–31; Equity Note 11 pp. 36–38; tax disclosure and liquidity discussion. Source for balance-sheet inputs, debt, RPO, customer concentration, D&A, capex, SBC, taxes, and financing risks.
- **SEC, [CoreWeave 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm):** Business pp. 5–6; NOL discussion p. 49; statements pp. 84–89; tax Note 12 pp. 126–128. Source for historical financials, capacity, and NOLs.
- **SEC, [CoreWeave IPO prospectus](https://www.sec.gov/Archives/edgar/data/1769628/000119312525067651/d899798d424b4.htm):** p. 93 and audited statements beginning F-1. Source for 2022–2024 history.
- **CoreWeave IR, [Q3 2026 results infographic](https://investors.coreweave.com/files/content_files/CoreWeave-3Q-2026-Infographic.pdf):** single page, financial results, backlog, active and contracted power, and CEO funding statement. Source for Q3 operating observations and prospective customer funding.
- **CoreWeave IR, [Q3 2026 outlook presentation](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf):** p. 3. Source for FY2026 revenue, adjusted operating income, capex, exit ARR, and Q4 interest guidance.
- **CoreWeave IR/FactSet, [Q2 2026 corrected call transcript](https://s205.q4cdn.com/133937190/files/doc_financials/2026/q2/CRWV-US-CORRECTED-TRANSCRIPT-CoreWeave-Q2-2026-Earnings-Call-11August2026.pdf):** management discussion pp. 2–9 and capacity Q&A pp. 12–13. Source for platform ARR, 8 GW roadmap, pricing, recontracting, financing, and the nonbinding >3 GW analyst framing.
- **SEC, [September 2026 prospectus supplement](https://www.sec.gov/Archives/edgar/data/1769628/000162828026062362/coreweave-424b5.htm):** business update and pp. S-20–S-22. Source for recent contract pricing, share count, dilutive securities, and ATM uncertainty.
- **SEC, [August 10, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm):** Item 1.01. Source for DDTL 5.5 pricing, maturity, collateral, and covenants.
- **SEC, [September 22, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000432/crwv-20260917.htm):** Item 1.01. Source for the $4.2 billion 2.875% 2033 convertible notes.
- **IRS, [2025 Instructions for Form 1120](https://www.irs.gov/instructions/i1120):** NOL deduction instructions. Source for the 80% post-2017 NOL limitation.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform compounding | 14% | **$208.21** |
| O2 | Contracted utility | 29% | **$49.99** |
| O3 | Capital treadmill | 33% | **$0.00** |
| O4 | Recontracting squeeze | 14% | **$0.00** |
| O5 | Balance-sheet break | 10% | **$0.00** |