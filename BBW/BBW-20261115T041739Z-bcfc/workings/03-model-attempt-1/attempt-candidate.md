**Constants —** \(r=\mathbf{9.5600\%}=5.15\%\) U.S. Treasury nominal 10-year par yield observed November 13, 2026, plus 4.41% Damodaran implied U.S. ERP observed November 1, 2026; valuation date **November 14, 2026**; diluted shares **12.330489 million**; excess assets **$0**; \(L=\$0\text{ debt}/\$158.594\text{ million invested capital}=\mathbf{0\%}\); schedules are **USD millions except per-share amounts**, with period \(t\) ending November 14 of 2026+\(t\). [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, “Equity Risk Premiums,” November 1, 2026 trailing-12-month adjusted-payout ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Both retrieved November 14, 2026, 22:54 CST.

# Build-A-Bear Workshop, Inc. — Model stage

BBW is Build-A-Bear Workshop, Inc. common stock, listed on the New York Stock Exchange. The four Weigh-stage outcomes and probabilities remain unchanged.

The resulting representative-path values are:

- O1 Destination revival: **$57.55 per share**
- O2 Partner platform: **$53.51**
- O3 Mature plateau: **$31.68**
- O4 Brand erosion: **$7.36**
- Probability-weighted scenario value: **$41.25 per share**

This is a scenario value, not a statistical expectation. No market quote, analyst target, consensus estimate or reverse DCF entered the assumptions.

## Evidence notation and primary sources

- **F:** sourced fact.
- **D:** amount derived from cited facts by the calculation script.
- **J:** disclosed modeling judgment.

Primary sources:

- **M1 — U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).** Locator: November 13, 2026 row, 10-year column, 5.15%. Retrieved 2026-11-14 22:54 CST.
- **M2 — Aswath Damodaran, [Damodaran Online Home Page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).** Locator: “Equity Risk Premiums,” November 1, 2026, 4.41% trailing-12-month adjusted payout. Retrieved 2026-11-14 22:54 CST.
- **M3 — SEC, Build-A-Bear Workshop, Inc., [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm), filed April 16, 2026.** Locators: consolidated statements; segment, PP&E, leases, credit-facility and income-tax notes; MD&A. Retrieved/rechecked 2026-11-14 22:31 CST.
- **M4 — SEC, Build-A-Bear Workshop, Inc., [Form 10-Q for the 26 weeks ended August 1, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm).** Locators: balance sheet p. 4; operations p. 5; cash flows p. 6; leases pp. 8–9; stock compensation p. 10; tax and stockholders’ equity pp. 11–12; segment information pp. 13–15; MD&A pp. 19–24. Retrieved/rechecked 2026-11-14 22:54 CST.
- **M5 — SEC, Build-A-Bear Workshop, Inc., [Form 10-Q for the 13 weeks ended May 2, 2026](https://www.sec.gov/Archives/edgar/data/1113809/000143774926020239/bbw20260417_10q.htm).** Locators: cash-flow statement p. 6 and segment capex/D&A table p. 14. Retrieved 2026-11-14 22:54 CST.
- **M6 — SEC, Build-A-Bear Workshop, Inc., [August 27, 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1113809/000143774926029054/ex_1009466.htm).** Locators: Q2 results, Fiscal 2026 Outlook and tariff-refund reconciliation. Retrieved/rechecked 2026-11-14 22:31 CST.
- **M7 — Build-A-Bear Workshop, [August 2026 Investor Overview](https://ir.buildabear.com/static-files/90ea7a19-ae7f-412d-bc57-07589d81e268).** Locators: pp. 4–16 for segment and unit economics; p. 22 for guidance; pp. 25–28 for non-GAAP reconciliations and ROIC. Retrieved/rechecked 2026-11-14 22:54 CST.
- **M8 — Congressional Budget Office, [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105).** Locators: “Potential Output and Productivity” and nominal-GDP uncertainty. Real potential GDP growth averages 1.8% in 2031–2036. Retrieved 2026-11-14 22:54 CST.
- **M9 — Federal Reserve, [Statement on Longer-Run Goals and Monetary Policy Strategy](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf).** Locator: p. 2, 2% longer-run PCE inflation objective, reaffirmed January 27, 2026. Retrieved 2026-11-14 22:54 CST.

The complete decimal calculations and bridge checks are in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/BBW/BBW-20261115T041739Z-bcfc/workings/03-model-dcf.ps1).

## Rate

\[
r=0.0515+0.0441=\mathbf{0.0956}
\]

This addition uses the two required terms without intermediate rounding. The same 9.56% rate discounts every outcome. Sensitivities change only this rate by ±100 basis points.

## Balance sheet, financing and shares

### Important correction

**The research-stage $3.601 million excess-cash judgment is not used.** The later investor presentation defines excess cash for management’s ROIC calculation as cash above $20 million. August 1 unrestricted cash was only $13.601 million, so this model carries **$0 excess assets**. This does not prove that $20 million is a required minimum balance; it does show that the earlier $10 million minimum was insufficiently supported. **[F/J; M4, M7 pp. 26–27]**

Latest operating invested capital is:

\[
\begin{aligned}
\text{Operating WC}={}&81.130+16.383+11.378+7.180+5.208\\
&-16.017-14.731-13.789-3.925-1.131\\
={}&71.686
\end{aligned}
\]

\[
\text{Net lease position}=119.760-28.138-97.373=-5.751
\]

\[
\text{Invested capital}=13.601+71.686+79.058-5.751=\mathbf{158.594}
\]

These figures respectively represent operating cash, broad noncash operating working capital, net PP&E and the net operating-lease asset/liability position. Operating leases are operating obligations, not funded debt. **[D from M4, balance sheet and lease note]**

Funded debt was zero. Thus:

\[
L=\frac{0}{158.594}=\mathbf{0\%}
\]

The $40 million revolver had $39.5 million available, but an undrawn facility is liquidity, not evidence that lenders provide a positive long-run share of reinvestment. Net borrowing is therefore zero in every outcome. The Weigh-stage statement that O4 *might* use the revolver remains a possible condition, but the representative O4 path stays owner-cash-positive and does not require it. **[F/J; M3–M4]**

The valuation-date diluted count is **12.330489 million [D/J]**: September 8 cover-page shares of 12,319,335 plus the latest quarter’s 11,154 incremental diluted shares. It is constant in every outcome; no buyback accretion or funding dilution is modeled. **[M4, cover and EPS note]**

### Valuation-date operating opening balance

No balance sheet was filed between August 1 and the valuation date. The model therefore:

- holds operating cash, working capital and the net lease position at their August 1 values;
- rolls PP&E through the 105-day stub using the remaining FY2026 capex and D&A guidance pro rata;
- excludes stub-period cash from future P1 receipts.

\[
\text{Stub capex}=(25.000-15.421)\times105/182=5.526
\]

\[
\text{Stub D\&A}=(17.000-8.114)\times105/182=5.127
\]

Estimated November 14 opening net PP&E is therefore **$79.458 million**, and opening operating invested capital is **$158.994 million [D/J]**.

The known $4.2 million August 2–September 8 repurchase occurred before the valuation date and is reflected in the September share count; it is not deducted from future owner cash. The November dividend is a distribution of owner cash rather than a separate forecast expense. Unknown operating cash generated or spent between August 1 and November 14 is not treated as an excess asset. **[M4, stockholders’ equity note]**

## Period 1

P1 runs from November 14, 2026 through November 14, 2027. Management’s guidance is for the fiscal year ending in January 2027, so it is a comparator rather than a coextensive forecast.

P1 revenue starts with scenario-specific FY2026 revenue—$525 million for O1, $512.5 million for O2, $505 million for O3 and $500 million for O4—and FY2025 third-party revenue of $43.876 million, consistent with management’s approximately flat FY2026 commercial guidance. FY2027 applies each outcome’s first-phase segment growth. P1 then substitutes the remaining 78/91 of FY2026 Q4 for the same portion of FY2027 Q4, using 30% Q4 seasonality for DTC and 20% for third-party revenue. Those seasonality shares are judgments; the filing establishes only that Q4 is normally the highest quarter. **[J; M3–M7]**

The latest-quarter normalized pretax comparator is:

\[
11.631-0.552\text{ interest income}-0.800\text{ unusual SBC credit}
=10.279
\]

Annualized normalized pretax is $41.116 million, or **8.92%** of annualized revenue. Removing the unusual SBC credit does not add SBC back to owner cash; normal SBC remains an expense in every forecast margin. **[D/J; M4, operations and stock-compensation note]**

| Outcome | Line | P1 model | Company guidance | Latest quarter annualized, excluding identified one-offs | P1 target or announced contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | $545.779 | $500–$525 | $461.164 | At least 50 FY2026 net locations; ICON Park and announced specialty formats, but no financial guarantee |
| O1 | Pretax margin | 12.14% | 10.10%–12.20%; 11.12% midpoint | 8.92% | No margin target |
| O1 | Capex | $27.289 | ≈$25.000 | $34.208 | Location target requires investment, but no signed capex commitment |
| O1 | D&A | $17.000 | ≈$17.000 | $16.448 | None |
| O1 | Tax rate | 24.0% | ≈24.0% | 24.7% | None |
| O2 | Revenue | $520.344 | $500–$525 | $461.164 | Commercial approximately flat in FY2026; Hard Rock is one announced site, not a rollout commitment |
| O2 | Pretax margin | 11.41% | 10.10%–12.20%; 11.12% midpoint | 8.92% | No margin target |
| O2 | Capex | $20.814 | ≈$25.000 | $34.208 | Partner-funded locations reduce BBW capex; no quantitative contract |
| O2 | D&A | $17.000 | ≈$17.000 | $16.448 | None |
| O2 | Tax rate | 24.0% | ≈24.0% | 24.7% | None |
| O3 | Revenue | $506.454 | $500–$525 | $461.164 | At least 50 FY2026 net locations; commercial approximately flat |
| O3 | Pretax margin | 10.69% | 10.10%–12.20%; 11.12% midpoint | 8.92% | No margin target |
| O3 | Capex | $20.258 | ≈$25.000 | $34.208 | No post-FY2026 quantitative target |
| O3 | D&A | $17.000 | ≈$17.000 | $16.448 | None |
| O3 | Tax rate | 24.0% | ≈24.0% | 24.7% | None |
| O4 | Revenue | $485.720 | $500–$525 | $461.164 | No signed downside contract |
| O4 | Pretax margin | 2.49% | 10.10%–12.20%; 11.12% midpoint | 8.92% | No margin target |
| O4 | Capex | $25.000 | ≈$25.000 | $34.208 | Guided amount retained during initial rationalization |
| O4 | D&A | $17.000 | ≈$17.000 | $16.448 | None |
| O4 | Tax rate | 24.0% | ≈24.0% | 24.7% | None |

### Required P1 variance explanations

- **O1:** revenue is 6.49% above the guidance midpoint and 18.35% above the normalized quarterly run rate; margin is 9.18% above the guidance midpoint and 36.20% above the run rate. P1 is mostly FY2027, and this outcome assumes the customizable-core recovery and destination formats restore 5% DTC and 8% third-party growth. Capex is 20.23% below the Q2 annualized rate because the quarterly rate reflects the front-loaded FY2026 opening program; O1 still spends 5% of P1 revenue.
- **O2:** revenue is 12.83% above the run rate and margin 27.98% above it because third-party revenue resumes 12% growth and carries a much higher contribution margin. Capex is 16.74% below guidance and 39.15% below the run rate because venue partners fund real estate, labor and much of their store investment.
- **O3:** margin is 19.93% above the normalized Q2 run rate because the representative annual period is not assumed to remain indefinitely at the weak promotional quarter. Capex is 18.97% below guidance and 40.78% below the annualized Q2 rate as the at-least-50-unit FY2026 program gives way to selective maintenance and refresh spending.
- **O4:** pretax margin is 72.10% below the run rate, reflecting repeated traffic and product failures, promotion and occupancy deleverage. Capex remains at the guided $25 million during the initial contraction, then falls; working-capital releases prevent the representative path from requiring revolver borrowing.

## Assumption register

| Assumption | Definition and period | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Equity hurdle | Nominal Treasury 10-year plus implied ERP | 5.15% + 4.41% = **9.56%** | All | **[F/D; M1–M2]** Required policy formula |
| Shares | Constant diluted shares, millions | **12.330489** | All | **[D/J; M4]** September cover count plus latest incremental diluted shares; unvested performance dilution remains uncertain |
| Excess assets | Cash/investments added separately | **$0** | All | **[J; M4, M7 pp. 26–27]** Management uses cash above $20m in ROIC; unrestricted cash was $13.601m |
| Financing share | Debt/latest operating invested capital | **0%** | All | **[F/D; M3–M4]** No funded debt; undrawn revolver is not assumed borrowing |
| Interest | Interest on opening debt | **$0** | All periods | Debt is zero; excess-cash interest income is removed |
| P1 timing | Seasonal bridge into FY2027 | 78/91 of current Q4; DTC Q4 share 30%, third-party 20% | All | **[J]** Filing establishes holiday seasonality but not segment Q4 shares |
| DTC/third-party growth | P2–P5; P6–P10; terminal | O1 5%/8%; 3%/5%; g 3%. O2 1%/12%; 0.5% and third-party fades 8%→4.5%; g 2.5%. O3 0%/4%; 1%/3%; g 2%. O4 −4%/−2%; −1%/0%; g 1% | By outcome | **[J based on M3–M7]** Preserves Weigh mechanisms; O2 third-party growth fades because double-digit growth cannot be terminal |
| DTC contribution margin | P1/P5/P10 | O1 25.0%/25.5%/25.5%; O2 24.0%/24.0%/24.0%; O3 23.5%/23.5%/22.5%; O4 16.0%/16.5%/16.5% | By outcome | FY2025 reported DTC contribution margin was 25.93%; Q2 promotion and occupancy deleverage support lower paths. **[F/J; M3–M4, M7]** |
| Third-party contribution margin | P1/P5/P10 | O1 50%/50%/49%; O2 50%/52%/51%; O3 48%/48%/47%; O4 35%/36%/35% | By outcome | FY2025 combined commercial/franchise contribution was 50.0%; commercial alone was 53.1%. Customer mix and contract terms are undisclosed. **[F/D/J; M3, M7]** |
| Unallocated overhead | Percent of consolidated revenue, P1/P5/P10 | O1 15.0%/15.2%/15.3%; O2 15.0%/14.5%/14.3%; O3 15.0%/15.3%/16.2%; O4 15.2%/15.3%/15.2% | By outcome | FY2025 unallocated overhead was 15.38% of revenue. Scale benefits are limited except in O2. **[D/J; M3]** |
| Tax | Tax on positive pretax income | **24%** | All | Current guidance; Q2 actual 24.7%. **[F/J; M4, M6]** |
| D&A | P1 dollars; P5/P10 revenue ratio | P1 $17m. O1 3.0%/3.0%; O2 2.8%/2.6%; O3 3.0%/3.0%; O4 3.0%/2.7% | By outcome | Five-year D&A/revenue range 2.67%–2.98%; FY2026 guide ≈$17m. **[F/J; M3–M7]** |
| Capex | P1/P5/P10 revenue ratio | O1 5.0%/4.5%/4.0%; O2 4.0%/3.4%/3.1%; O3 4.0% throughout; O4 $25m P1, then 3.5%/3.0% | By outcome | Five-year capex/revenue rose from 1.98% to 4.82%; partner stores require less BBW capital. **[F/J; M3–M7]** |
| Operating WC | Broad noncash operating-WC balance/revenue, P1/P5/P10 | O1 14.0%/14.0%/13.5%; O2 14.5%/15.0%/15.5%; O3 14.0%/14.0%/13.8%; O4 14.5%/12.5%/11.5% | By outcome | Opening broad OWC is $71.686m, 13.85% of TTM revenue. Historical annual WC investment was volatile, −0.90% to 4.40% of revenue. **[D/J; M3–M4]** |
| Other reinvestment | Additional owner-funded reinvestment outside capex/WC | **$0** | All | No separately quantifiable recurring item was established; entertainment and other operating assets are included in broad OWC |
| Operating cash | Operating balance-sheet cash | **$13.601m constant** | All | **[F/J; M4]** No later balance sheet; no excess cash is added separately |
| Net lease position | ROU asset less lease liabilities | **$(5.751)m constant** | All | **[D/J; M4]** Lease expense remains in operating margins; holding the net position constant avoids treating leases as funded debt |
| Terminal growth | Nominal P11 onward | O1 3.0%; O2 2.5%; O3 2.0%; O4 1.0% | By outcome | Below the high-3% nominal economic backdrop implied by 1.8% real potential growth and the Fed’s 2% inflation objective. **[J; M8–M9]** |
| SBC | Compensation treatment | Included in net income; no add-back | All | Required owner-cash policy; historical SBC/revenue was 0.43%–0.64%. **[F; M3–M4]** |

## Forecast schedules

Interest, other identified reinvestment and net borrowing are zero in every displayed period. Owner cash is:

\[
\text{Net income}+\text{D\&A}-\text{capex}-\Delta\text{WC}
\]

The script independently checks this bridge and verifies that each period’s invested-capital change equals capex minus D&A plus working-capital investment.

### O1 — Destination revival

Customizable assortments, destination locations and specialty licensed formats restore DTC as the principal growth engine. High investment fades gradually; P10 segment growth is already within two points of terminal growth.

| End date | DTC rev. | Third-party rev. | Revenue | Pretax | Tax | Net income | D&A | Capex | WC invest. | Net borrow. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 498.994 | 46.784 | 545.779 | 66.274 | 15.906 | 50.368 | 17.000 | 27.289 | 4.723 | 0 | 35.356 |
| 2028-11-14 | 523.944 | 50.527 | 574.471 | 70.447 | 16.907 | 53.539 | 17.729 | 28.005 | 4.017 | 0 | 39.246 |
| 2029-11-14 | 550.141 | 54.569 | 604.711 | 74.884 | 17.972 | 56.912 | 18.488 | 28.724 | 4.234 | 0 | 42.443 |
| 2030-11-14 | 577.648 | 58.935 | 636.583 | 79.603 | 19.105 | 60.499 | 19.280 | 29.442 | 4.462 | 0 | 45.875 |
| 2031-11-14 | 606.531 | 63.650 | 670.180 | 84.623 | 20.309 | 64.313 | 20.105 | 30.158 | 4.704 | 0 | 49.557 |
| 2032-11-14 | 624.727 | 66.832 | 691.559 | 87.332 | 20.960 | 66.373 | 20.747 | 30.429 | 2.301 | 0 | 54.389 |
| 2033-11-14 | 643.468 | 70.174 | 713.642 | 90.132 | 21.632 | 68.500 | 21.409 | 30.687 | 2.356 | 0 | 56.867 |
| 2034-11-14 | 662.772 | 73.682 | 736.455 | 93.023 | 22.326 | 70.698 | 22.094 | 30.931 | 2.412 | 0 | 59.448 |
| 2035-11-14 | 682.656 | 77.366 | 760.022 | 96.010 | 23.042 | 72.968 | 22.801 | 31.161 | 2.469 | 0 | 62.139 |
| 2036-11-14 | 703.135 | 81.235 | 784.370 | 99.096 | 23.783 | 75.313 | 23.531 | 31.375 | 2.527 | 0 | 64.942 |

| End date | Operating cash | Operating WC | Net PP&E | Net lease | Debt | Invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 13.601 | 76.409 | 89.747 | (5.751) | 0 | 174.006 | 32.271 |
| 2028-11-14 | 13.601 | 80.426 | 100.023 | (5.751) | 0 | 188.299 | 32.696 |
| 2029-11-14 | 13.601 | 84.659 | 110.259 | (5.751) | 0 | 202.768 | 32.274 |
| 2030-11-14 | 13.601 | 89.122 | 120.420 | (5.751) | 0 | 217.392 | 31.839 |
| 2031-11-14 | 13.601 | 93.825 | 130.473 | (5.751) | 0 | 232.148 | 31.394 |
| 2032-11-14 | 13.601 | 96.127 | 140.155 | (5.751) | 0 | 244.132 | 31.449 |
| 2033-11-14 | 13.601 | 98.483 | 149.432 | (5.751) | 0 | 255.765 | 30.012 |
| 2034-11-14 | 13.601 | 100.894 | 158.270 | (5.751) | 0 | 267.014 | 28.637 |
| 2035-11-14 | 13.601 | 103.363 | 166.630 | (5.751) | 0 | 277.843 | 27.321 |
| 2036-11-14 | 13.601 | 105.890 | 174.474 | (5.751) | 0 | 288.214 | 26.062 |

### O2 — Partner platform

DTC remains mature while partner-operated, wholesale and franchise revenue supplies most incremental profit. Third-party growth fades from 12% in P2–P5 to 4.5% by P10.

| End date | DTC rev. | Third-party rev. | Revenue | Pretax | Tax | Net income | D&A | Capex | WC invest. | Net borrow. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 472.105 | 48.239 | 520.344 | 59.373 | 14.250 | 45.123 | 17.000 | 20.814 | 3.764 | 0 | 37.546 |
| 2028-11-14 | 476.826 | 54.027 | 530.853 | 62.758 | 15.062 | 47.696 | 16.723 | 20.438 | 2.187 | 0 | 41.794 |
| 2029-11-14 | 481.595 | 60.510 | 542.105 | 66.483 | 15.956 | 50.527 | 16.445 | 20.058 | 2.323 | 0 | 44.591 |
| 2030-11-14 | 486.410 | 67.772 | 554.182 | 70.592 | 16.942 | 53.650 | 16.164 | 19.673 | 2.474 | 0 | 47.666 |
| 2031-11-14 | 491.275 | 75.904 | 567.179 | 75.135 | 18.032 | 57.103 | 15.881 | 19.284 | 2.642 | 0 | 51.057 |
| 2032-11-14 | 493.731 | 81.977 | 575.708 | 77.712 | 18.651 | 59.061 | 15.890 | 19.229 | 1.855 | 0 | 53.867 |
| 2033-11-14 | 496.200 | 87.817 | 584.017 | 80.186 | 19.245 | 60.942 | 15.885 | 19.156 | 1.839 | 0 | 55.832 |
| 2034-11-14 | 498.681 | 93.306 | 591.987 | 82.515 | 19.804 | 62.711 | 15.865 | 19.062 | 1.803 | 0 | 57.711 |
| 2035-11-14 | 501.174 | 98.321 | 599.495 | 84.655 | 20.317 | 64.338 | 15.827 | 18.944 | 1.748 | 0 | 59.472 |
| 2036-11-14 | 503.680 | 102.746 | 606.426 | 86.565 | 20.776 | 65.789 | 15.767 | 18.799 | 1.674 | 0 | 61.083 |

| End date | Operating cash | Operating WC | Net PP&E | Net lease | Debt | Invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 13.601 | 75.450 | 83.272 | (5.751) | 0 | 166.571 | 34.270 |
| 2028-11-14 | 13.601 | 77.637 | 86.986 | (5.751) | 0 | 172.473 | 34.818 |
| 2029-11-14 | 13.601 | 79.960 | 90.599 | (5.751) | 0 | 178.409 | 33.907 |
| 2030-11-14 | 13.601 | 82.435 | 94.108 | (5.751) | 0 | 184.393 | 33.083 |
| 2031-11-14 | 13.601 | 85.077 | 97.511 | (5.751) | 0 | 190.438 | 32.344 |
| 2032-11-14 | 13.601 | 86.932 | 100.850 | (5.751) | 0 | 195.632 | 31.147 |
| 2033-11-14 | 13.601 | 88.771 | 104.121 | (5.751) | 0 | 200.741 | 29.466 |
| 2034-11-14 | 13.601 | 90.574 | 107.318 | (5.751) | 0 | 205.741 | 27.800 |
| 2035-11-14 | 13.601 | 92.322 | 110.435 | (5.751) | 0 | 210.607 | 26.148 |
| 2036-11-14 | 13.601 | 93.996 | 113.467 | (5.751) | 0 | 215.313 | 24.513 |

### O3 — Mature plateau

New locations and modest third-party growth offset weak mature-channel demand. Margin and owner cash remain positive, but P6–P10 overhead pressure removes most of the benefit of modest revenue growth.

| End date | DTC rev. | Third-party rev. | Revenue | Pretax | Tax | Net income | D&A | Capex | WC invest. | Net borrow. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 461.124 | 45.330 | 506.454 | 54.154 | 12.997 | 41.157 | 17.000 | 20.258 | (0.782) | 0 | 38.682 |
| 2028-11-14 | 461.124 | 47.143 | 508.267 | 54.372 | 13.049 | 41.322 | 16.608 | 20.331 | 0.254 | 0 | 37.346 |
| 2029-11-14 | 461.124 | 49.029 | 510.153 | 54.610 | 13.106 | 41.504 | 16.214 | 20.406 | 0.264 | 0 | 37.048 |
| 2030-11-14 | 461.124 | 50.990 | 512.114 | 54.870 | 13.169 | 41.701 | 15.820 | 20.485 | 0.275 | 0 | 36.762 |
| 2031-11-14 | 461.124 | 53.030 | 514.154 | 55.153 | 13.237 | 41.916 | 15.425 | 20.566 | 0.286 | 0 | 36.489 |
| 2032-11-14 | 465.735 | 54.621 | 520.356 | 54.074 | 12.978 | 41.096 | 15.611 | 20.814 | 0.660 | 0 | 35.232 |
| 2033-11-14 | 470.393 | 56.259 | 526.652 | 52.966 | 12.712 | 40.255 | 15.800 | 21.066 | 0.668 | 0 | 34.320 |
| 2034-11-14 | 475.097 | 57.947 | 533.044 | 51.830 | 12.439 | 39.391 | 15.991 | 21.322 | 0.677 | 0 | 33.384 |
| 2035-11-14 | 479.847 | 59.686 | 539.533 | 50.664 | 12.159 | 38.504 | 16.186 | 21.581 | 0.685 | 0 | 32.424 |
| 2036-11-14 | 484.646 | 61.476 | 546.122 | 49.467 | 11.872 | 37.595 | 16.384 | 21.845 | 0.693 | 0 | 31.440 |

| End date | Operating cash | Operating WC | Net PP&E | Net lease | Debt | Invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 13.601 | 70.904 | 82.716 | (5.751) | 0 | 161.470 | 35.306 |
| 2028-11-14 | 13.601 | 71.157 | 86.439 | (5.751) | 0 | 165.446 | 31.113 |
| 2029-11-14 | 13.601 | 71.421 | 90.631 | (5.751) | 0 | 169.902 | 28.171 |
| 2030-11-14 | 13.601 | 71.696 | 95.295 | (5.751) | 0 | 174.841 | 25.515 |
| 2031-11-14 | 13.601 | 71.982 | 100.437 | (5.751) | 0 | 180.268 | 23.116 |
| 2032-11-14 | 13.601 | 72.642 | 105.640 | (5.751) | 0 | 186.132 | 20.372 |
| 2033-11-14 | 13.601 | 73.310 | 110.907 | (5.751) | 0 | 192.067 | 18.113 |
| 2034-11-14 | 13.601 | 73.986 | 116.237 | (5.751) | 0 | 198.074 | 16.081 |
| 2035-11-14 | 13.601 | 74.671 | 121.633 | (5.751) | 0 | 204.154 | 14.256 |
| 2036-11-14 | 13.601 | 75.365 | 127.094 | (5.751) | 0 | 210.309 | 12.617 |

### O4 — Brand erosion

Customization loses relevance, promotion increases and partners reduce exposure. Working-capital releases cushion the decline, but they are not treated as permanent terminal cash generation.

| End date | DTC rev. | Third-party rev. | Revenue | Pretax | Tax | Net income | D&A | Capex | WC invest. | Net borrow. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 442.571 | 43.149 | 485.720 | 12.084 | 2.900 | 9.184 | 17.000 | 25.000 | (1.257) | 0 | 2.441 |
| 2028-11-14 | 424.868 | 42.286 | 467.154 | 12.292 | 2.950 | 9.342 | 15.766 | 22.121 | (5.028) | 0 | 8.015 |
| 2029-11-14 | 407.873 | 41.440 | 449.313 | 12.470 | 2.993 | 9.477 | 14.603 | 19.426 | (4.744) | 0 | 9.398 |
| 2030-11-14 | 391.558 | 40.611 | 432.170 | 12.622 | 3.029 | 9.593 | 13.505 | 16.905 | (4.475) | 0 | 10.668 |
| 2031-11-14 | 375.896 | 39.799 | 415.695 | 12.749 | 3.060 | 9.689 | 12.471 | 14.549 | (4.220) | 0 | 11.831 |
| 2032-11-14 | 372.137 | 39.799 | 411.936 | 12.707 | 3.050 | 9.657 | 12.111 | 14.006 | (1.294) | 0 | 9.056 |
| 2033-11-14 | 368.415 | 39.799 | 408.215 | 12.664 | 3.039 | 9.624 | 11.757 | 13.471 | (1.274) | 0 | 9.184 |
| 2034-11-14 | 364.731 | 39.799 | 404.531 | 12.619 | 3.029 | 9.591 | 11.408 | 12.945 | (1.255) | 0 | 9.308 |
| 2035-11-14 | 361.084 | 39.799 | 400.883 | 12.574 | 3.018 | 9.556 | 11.064 | 12.427 | (1.236) | 0 | 9.429 |
| 2036-11-14 | 357.473 | 39.799 | 397.272 | 12.527 | 3.007 | 9.521 | 10.726 | 11.918 | (1.217) | 0 | 9.546 |

| End date | Operating cash | Operating WC | Net PP&E | Net lease | Debt | Invested capital | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-14 | 13.601 | 70.429 | 87.458 | (5.751) | 0 | 165.737 | 2.228 |
| 2028-11-14 | 13.601 | 65.402 | 93.812 | (5.751) | 0 | 167.064 | 6.677 |
| 2029-11-14 | 13.601 | 60.657 | 98.636 | (5.751) | 0 | 167.143 | 7.146 |
| 2030-11-14 | 13.601 | 56.182 | 102.036 | (5.751) | 0 | 166.068 | 7.404 |
| 2031-11-14 | 13.601 | 51.962 | 104.114 | (5.751) | 0 | 163.926 | 7.495 |
| 2032-11-14 | 13.601 | 50.668 | 106.009 | (5.751) | 0 | 164.528 | 5.236 |
| 2033-11-14 | 13.601 | 49.394 | 107.724 | (5.751) | 0 | 164.968 | 4.847 |
| 2034-11-14 | 13.601 | 48.139 | 109.261 | (5.751) | 0 | 165.250 | 4.484 |
| 2035-11-14 | 13.601 | 46.903 | 110.624 | (5.751) | 0 | 165.377 | 4.146 |
| 2036-11-14 | 13.601 | 45.686 | 111.816 | (5.751) | 0 | 165.352 | 3.831 |

## Terminal economics

Terminal value is computed from the P11 owner-cash receipt:

\[
TV_{10}=\frac{\text{Owner cash}_{11}}{r-g}
\]

P11 ends November 14, 2037.

| Outcome | g | P11 revenue | Pretax margin | Net income | D&A | Capex | Operating WC | WC investment | Net reinvestment | Owner cash | Owner-cash margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.0% | 807.901 | 12.63% | 77.572 | 24.237 | 32.316 | 109.067 | 3.177 | 11.256 | 66.317 | 8.21% |
| O2 | 2.5% | 621.586 | 14.27% | 67.434 | 16.161 | 19.269 | 96.346 | 2.350 | 5.458 | 61.976 | 9.97% |
| O3 | 2.0% | 557.045 | 9.06% | 38.347 | 16.711 | 22.282 | 76.872 | 1.507 | 7.078 | 31.269 | 5.61% |
| O4 | 1.0% | 401.245 | 3.15% | 9.616 | 10.834 | 12.037 | 46.143 | 0.457 | 1.661 | 7.955 | 1.98% |

| Outcome | Terminal reinvestment rate | \(g/\)reinvestment rate | Balance-sheet incremental return | Hurdle | Terminal-return support |
|---|---:|---:|---:|---:|---|
| O1 | 14.51% | 20.68% | 20.07% | 9.56% | Research-classified **Build-A-Bear brand trust and emotional creation ritual** moat, whole company; return is below management’s FY2021–FY2025 reported ROIC range |
| O2 | 8.09% | 30.89% | 30.14% | 9.56% | Same whole-company brand moat enables partner demand; partner funding itself is not a moat. FY2025 commercial ROIC was management-reported at 106%, but contract durability is uncertain |
| O3 | 18.46% | 10.84% | 10.62% | 9.56% | Only a modest spread is retained, supported by the same low-confidence structural brand moat |
| O4 | 17.27% | 5.79% | 5.73% | 9.56% | No excess return is assumed; the erosion mechanism has impaired the brand benefit |

Management reported consolidated ROIC of 27.2% in FY2025 and 27.2%–37.4% over FY2021–FY2025. That measure is non-GAAP and lease-adjusted, but it is a useful reasonableness check rather than an input. **[F; M7 pp. 9 and 26]**

O1–O3 returns above the hurdle depend on the one moat classified in Research: the brand’s trust and emotional creation ritual. The moat ends economically if awareness, planned demand or safety trust erodes, or competing collectible experiences displace it. O4 explicitly models that erosion and therefore earns below the hurdle.

## Valuation and sensitivities

\[
V_0=\sum_{t=1}^{10}\frac{OCF_t}{(1+r)^t}
+\frac{OCF_{11}}{(r-g)(1+r)^{10}}
+\text{excess assets}
\]

| Outcome | PV explicit owner cash | Terminal value at P10 | PV terminal value | Equity value | Unfloored/share | Reported/share | Value with net borrowing zero |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | $303.954 | $1,010.924 | $405.694 | $709.647 | $57.55 | **$57.55** | $57.55 |
| O2 | 307.497 | 877.847 | 352.289 | 659.785 | 53.51 | **53.51** | 53.51 |
| O3 | 224.660 | 413.616 | 165.988 | 390.648 | 31.68 | **31.68** | 31.68 |
| O4 | 53.494 | 92.937 | 37.297 | 90.790 | 7.36 | **7.36** | 7.36 |

The common-equity floor does not bind in any outcome. Because policy \(L\) is already zero, the explicit zero-net-borrowing values are identical to the central values.

| Outcome | \(r-100\) bp, 8.56% | Base, 9.56% | \(r+100\) bp, 10.56% | P6–P10 held at P5 growth and operating ratios |
|---|---:|---:|---:|---:|
| O1 | $68.44 | **$57.55** | $49.57 | $59.69 |
| O2 | 62.64 | **53.51** | 46.65 | 58.24 |
| O3 | 36.01 | **31.68** | 28.34 | 35.81 |
| O4 | 8.31 | **7.36** | 6.61 | 6.70 |

The pre-fade sensitivity holds P5 segment growth, contribution margins, overhead, D&A, capex and operating-WC ratios through P10 and retains each outcome’s terminal \(g\). It is higher for O1–O3 because the base schedules deliberately fade favorable growth or economics. It is lower for O4 because holding its P5 contraction rate extends the revenue decline.

## Limitations and unresolved model questions

- No valuation-date balance sheet exists. The operating-capital stub therefore uses guided capex and D&A and holds cash, working capital and net leases at August 1 values. **[J]**
- Current store-cohort capex, closures, four-wall returns and paybacks remain undisclosed. The destination schedule cannot be tied to a complete marginal-store return series.
- Commercial customer concentration, contract duration, replenishment commitments and cancellation rights are not disclosed. O2 therefore uses a representative margin and working-capital path, not contracted backlog.
- The latest quarterly comparator requires a judgment that the $0.8 million SBC credit is unusual. Normal SBC remains fully expensed.
- DTC and third-party Q4 seasonality are judgments because segment quarterly seasonality is not separately disclosed.
- The operating cash and net lease positions are held constant. Future cash-buffer or lease-capital requirements could change invested capital and balance-sheet returns, although they do not create excess assets here.
- The structural brand moat was classified with low confidence because current independent awareness, preference and price-premium evidence is missing. O1–O3 terminal returns are conditional on that moat continuing.
- No new primary evidence contradicted the outcome definitions or probabilities. This is the first valuation of the Weigh-stage outcomes, so there is no before-to-after value change log.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Destination revival | 28% | **$57.55** |
| O2 | Partner platform | 24% | **$53.51** |
| O3 | Mature plateau | 36% | **$31.68** |
| O4 | Brand erosion | 12% | **$7.36** |
|  | **Probability-weighted scenario value** | **100%** | **$41.25** |