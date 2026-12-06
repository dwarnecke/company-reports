Constants — `r = 5.10% + 4.41% = 9.5100%` without intermediate rounding: U.S. Treasury nominal 10-year par yield, November 12, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/12/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); Damodaran implied U.S. ERP, November 1, 2026, trailing-12-month adjusted payout ([Damodaran, Equity Risk Premiums homepage banner](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 12, 2026; security Klarna Group plc ordinary shares, NYSE: KLAR; diluted shares 449.226682m; excess assets $0; `L = $735m general debt / $3,176m invested capital = 23.142317%`; schedules are USD millions except per-share values and percentages.

# KLAR — Model stage

## Result

The probability-weighted scenario value is **$10.79 per share**. This is a scenario value, not a statistical expectation or a market-price comparison.

| ID | Outcome | Probability | Per-share value | Weighted contribution |
|---|---|---:|---:|---:|
| O1 | Capital-light network | 23% | $20.63 | $4.74 |
| O2 | Deposit-bank expansion | 39% | $14.23 | $5.55 |
| O3 | Checkout commoditization | 24% | $2.07 | $0.50 |
| O4 | Credit retrenchment | 11% | $0.00 | $0.00 |
| O5 | Resolution event | 3% | $0.00 | $0.00 |
| **Total** |  | **100%** |  | **$10.79** |

No new evidence contradicted the weigh-stage outcomes or probabilities. The DCF refines their financial paths. O4 produces an unfloored value of **$(1,451.9)m, or $(3.23) per share**, so the common-equity floor binds.

`S` means sourced fact, `D` derived amount, and `J` judgment. Displayed figures are rounded; calculations use unrounded decimals in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/KLAR/KLAR-20261113T000653Z-96f4/workings/03-model-dcf.ps1), SHA-256 `AD7DCACB2706FE6AA6BA3979FCF43972FC276FF475C0F6F4B7B5EBE0D3C3A97A`.

Sources were retrieved November 12, 2026, 18:08–18:50 Central Time. Principal filing locators are:

- [Klarna 2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm): MD&A pp. 129–146; financial statements pp. F-4–F-8; Notes 3, 14, 21, 22 and 24.
- [Klarna H1 2026 interim statements](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm): statements pp. 2–7; Notes 3–12 and 16–18, pp. 10–22 and 27–30.
- [Klarna Q2 2026 earnings release](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/q22026earningsrelease.htm): pp. 2, 5–10 and 12–20.
- [CBO, *The Budget and Economic Outlook: 2026 to 2036*, Chapter 2](https://www.cbo.gov/publication/62105): real GDP and inflation outlook.
- [Federal Reserve, July 2026 Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm): 2% long-run PCE inflation objective.

## Common construction

### Period 1

Period 1 runs from November 13, 2026 through November 12, 2027. It is built rather than copied from the TTM:

- FY2026 guide midpoint: $150.0bn GMV and $4.120bn revenue.
- Implied Q4 2026: $44.184bn GMV and $1.106bn revenue after H1 actuals and Q3 guidance.
- Remaining Q4 after the valuation date: `49/92`, producing $23.533bn GMV and $589.1m revenue.
- The first 316 days of FY2027 use FY2026 quarterly seasonality: 84.311478% of FY2027 GMV and 85.702301% of FY2027 revenue.
- FY2027 GMV growth and take rate then vary by outcome.

Klarna’s guide, seasonality, reported/fair-value take-rate distinction, and Q3 investment timing are from the Q2 release, pp. 8–10. The company expected several PSP launches in H2 but disclosed no signed-partner revenue or volume amount.

### June-to-valuation-date treatment

The latest filed balance sheet is June 30, 2026. Cash generated or spent from July 1 through November 12 is already historical and is not counted as a future receipt.

I roll the balance sheet forward using the Q3 revenue midpoint plus 43/92 of implied Q4 revenue: $1,476.9m. Applying the H1 D&A, capex and normalized investment ratios gives D&A $31.6m, capex $11.5m, working-capital investment $7.4m, other reinvestment $39.9m, and net investment $27.2m. The lack of a filed Q3 balance sheet makes this a judgment-based roll-forward.

| Valuation-date operating-capital estimate | Amount |
|---|---:|
| Gross credit/partner assets | $10,364.3 |
| Allocated operating funding/derecognition offset | (9,120.6) |
| Net credit/partner assets | 1,243.7 |
| Fixed assets | 358.9 |
| Goodwill | 664.0 |
| Other operating assets net of operating liabilities, including required liquidity | 936.5 |
| **Operating invested capital** | **3,203.2** |
| General debt | (741.3) |
| **Common invested capital** | **2,461.9** |

Because research found no distributable excess liquidity, pre-valuation cash remains inside the operating-liquidity balance rather than becoming a second additive asset.

### Financing classification

At June 30:

- General debt is $399m senior unsecured bonds + $179m subordinated notes + $92m commercial paper + $65m leases = **$735m**.
- Common invested capital is the $2,441m equity excluding NCI.
- Therefore `L = 735 / (735 + 2,441) = 23.142317%`.

The $573m warehouse facility, $372m financial-institution liabilities, $11.673bn deposits, derivatives, and SPV-related funding are tied to the loan book or funding operation. They are netted against credit assets and their costs remain in operating margin. The classifications and amounts come from the H1 balance sheet and Notes 8–10, pp. 4 and 15–18. Forward flows had one-to-three-year commitments, eligibility conditions, and asset-specific funding; the German arrangement ran for 24 months beginning July 1, 2026. [H1 report, Note 10](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm).

Every operating outcome uses the same general-debt share:

\[
\text{net borrowing}_t=L(\text{capex}-D\&A+\Delta WC+\text{other reinvestment})
\]

General-debt interest is charged on opening debt. Because Klarna includes debt interest inside IFRS funding costs, the calculation first determines pre-general-debt adjusted contribution and then subtracts the modeled interest to obtain displayed adjusted operating income. The interest memorandum column is therefore already included in adjusted operating income and is not deducted twice.

The company’s outstanding senior notes carried STIBOR plus roughly 1.55%–2.50%, while subordinated notes and lease obligations are more expensive; modeled general-debt rates consequently range from 6.5% in successful paths to 10% during retrenchment. The current-note terms and maturities are in the Form 20-F, “Indebtedness—Notes currently outstanding,” pp. 145–147.

### Common discount factors

| Period | End date | Accumulated factor | PV multiplier |
|---:|---|---:|---:|
| 1 | 2027-11-12 | 1.095100000 | 0.913158616 |
| 2 | 2028-11-12 | 1.199244010 | 0.833858657 |
| 3 | 2029-11-12 | 1.313292115 | 0.761445217 |
| 4 | 2030-11-12 | 1.438186196 | 0.695320260 |
| 5 | 2031-11-12 | 1.574957703 | 0.634937686 |
| 6 | 2032-11-12 | 1.724736180 | 0.579798819 |
| 7 | 2033-11-12 | 1.888758591 | 0.529448287 |
| 8 | 2034-11-12 | 2.068379533 | 0.483470265 |
| 9 | 2035-11-12 | 2.265082427 | 0.441485037 |
| 10 | 2036-11-12 | 2.480491765 | 0.403145866 |

## Assumption register

| Assumption | Definition and units | Values/outcomes | Evidence and uncertainty |
|---|---|---|---|
| Revenue driver | Single reportable segment revenue = GMV × take rate | FY2027 GMV growth/take: O1 18%/2.82%; O2 15%/2.90%; O3 6%/2.70%; O4 −10%/2.65% | J. Q2 GMV/revenue grew 18%/27%, but FY2026 GMV guidance was reduced to about 17% growth. Q2 release pp. 2 and 8–10. Partner-specific economics remain undisclosed. |
| Adjusted margin | Adjusted operating income after general-debt interest / revenue | P1: 11.93%, 10.44%, 5.70%, −4.83%; P10: 20.21%, 17.65%, 10.00%, 6.63% for O1–O4 | J. FY2026 guidance was 6.9%–7.2%; Q2 reported 8.7%. Company’s undated 25% aspiration is not used as an input. |
| SBC | Expense retained in net income; never added back | Starts at 3.3%–3.5% of revenue; ends at 1.5%, 1.8%, 2.5%, 2.5% | J from 2025 ratio 4.47%, H1 2026 3.26%, Q2 3.55%. H1 Note 14, pp. 24–26. |
| D&A | Full cash-flow D&A and impairment | P1 2.1%–2.3%; terminal 1.5%, 1.5%, 2.0%, 2.2% | J from five-year history and H1 annualized run rate. |
| Capex | Intangible and tangible purchases | P1 0.7%–1.0%; converges to D&A by P10 | J. H1 capex was $16m, or 0.78% of revenue. Terminal equality avoids assuming a permanently shrinking asset base. |
| Working capital | Non-credit operating investment | O1/O2 fade 1.0% to 0.5%; O3 0.5%; O4 initially releases 1.0%, then invests 0.2% | J from volatile history: releases in 2023–2024, 4.9% investment in 2025, and a small H1 2026 release. |
| Operating credit funding | Share of gross incremental credit/partner assets funded, sold, or risk-transferred without general-equity funding | O1 90%; O2 88%; O3 80%; O4 75% | O2 closely follows the sourced 88% June funding share. O1 assumes successful renewals and derecognition; O3/O4 haircut access and eligibility. Q2 release pp. 7–8; H1 Note 10. |
| General leverage | General debt / common invested capital plus general debt | 23.142317% in O1–O4 and terminal | D from June balances. No evidence supports a different general-debt share, so it is common. |
| General-debt rates | Interest on opening general debt | O1/O2 7.0%→6.5%; O3 7.5%→7.0%; O4 9%–10%→8% | J anchored to filed floating-rate spreads, maturities and current Treasury rates. |
| Tax | Expense on positive pre-tax income; no benefit on losses | O1–O3 30%→25%; O4 no benefit until profitable, then 25% | J. Q2/H1 effective rates were 66.7%/76.2% because taxes arose in profitable jurisdictions while losses elsewhere did not produce recognized DTAs. H1 Note 16, pp. 27–28. |
| NCI/AT1 claim | Deduction from consolidated net income to common | 0.50% of revenue initially, fading to 0.30%–0.40% | J. June NCI was $225m and included $52m of newly issued AT1. H1 statement of changes in equity, pp. 5–6. |
| Terminal growth | Perpetual nominal growth | O1/O2 3.0%; O3 2.5%; O4 1.5% | J. These sit below CBO’s roughly 1.8% long-run real-growth plus 2% inflation anchor; weaker outcomes receive lower rates. |
| Shares | Constant gross potential ordinary equivalents | 449.226682m, all outcomes | D from research. No buyback accretion; SBC remains an expense. |
| PriceRunner | Separately considered contingent asset | $0 | J. The first-instance award is appealed, third-party funded and subject to former-holder, funder, insurance and tax sharing; Klarna recognized no asset. [H1 Note 18, pp. 29–30](https://www.sec.gov/Archives/edgar/data/2003292/000162828026057573/h126exno994klarnagrouppl.htm). Net entitlement and timing cannot be established. |

## Period-1 comparison

The “latest-quarter normalized run rate” removes the estimated one-off TMD contribution implied by Q2’s 1.22% reported versus 1.14% one-off-adjusted TMD/GMV. The derived adjustment is `0.08% × $36.648bn = $29.3m`. The filing does not split the $69m gain-on-sale line between recurring forward flow and the one-off back-book effect, so this normalization is approximate.

| Metric | Outcome period 1 | Company guidance | Latest-quarter annualized run rate excluding identified one-off | Management target or signed contract |
|---|---|---|---|---|
| Revenue | O1 $4,866.8m; O2 $4,876.3m; O3 $4,268.3m; O4/O5 pre-event proxy $3,655.1m | FY2026 $4.08–$4.16bn; Q3 $940–$980m | Approx. $4,050.7m | PSP and Apple arrangements have no disclosed revenue, GMV, pricing or minimum |
| Adjusted operating margin | O1 11.93%; O2 10.44%; O3 5.70%; O4/O5 −4.83% | FY2026 6.9%–7.2% | Approx. 6.09%; reported 8.7% | Management discussed 25% long-term, with no date; not used |
| Capex | O1 $38.9m; O2 $39.0m; O3 $42.7m; O4/O5 $25.6m | None | Q2 not isolated; nearest H1 annualized amount $32m | None |
| D&A | O1 $102.2m; O2 $102.4m; O3 $93.9m; O4/O5 $84.1m | None | $92m | None |
| Tax rate | O1–O3 30%; O4/O5 no benefit | None | Normalized PBT becomes negative, so n/m; reported Q2 rate 66.7% | None |

The period-1 deviations requiring explicit justification are:

- O1 and O2 revenue are about 18%–20% above the FY2026 guide and normalized Q2 run rate because the period contains most of FY2027. O1 assumes FY2027 GMV growth matching Q2’s 18%; O2 assumes 15% GMV growth but a higher take rate from retained Fair Financing and interest revenue.
- O3 revenue is 3.6% above the guide midpoint because FY2027 GMV still grows 6%; its 2.70% take rate is below both Q2’s 2.84% and the comparable FY2026 guide.
- O4 is 11.3% below the guide midpoint because the mechanism is a 10% FY2027 GMV contraction, tighter approvals, and a lower take rate.
- O1/O2 margins exceed guidance and the normalized run rate because successful network adoption and cost drop-through are their defining mechanisms. Their P1 margins remain well below the undated 25% aspiration.
- O3 margin is 19% below the guidance midpoint because pricing pressure and incentives absorb scale benefits.
- O4 margin is negative because declining volume coincides with restructuring and higher general funding cost.
- O1/O2 D&A is about 11% above Q2’s annualized run rate because their revenue bases are materially larger; the D&A ratio itself is about the H1 level.
- Capex deviations are driven by scale in O1/O2, competitive investment in O3, and retrenchment in O4.
- The 30% normalized tax assumption is far below the reported 66.7% rate because the reported rate was distorted by losses without recognized DTAs. O4 receives no tax benefit.
- No signed agreement discloses a financial target, so a target-deviation calculation is not possible.

## O1 — Capital-light network

P1 assumes FY2027 GMV growth of 18% and a 2.82% take rate. Growth fades to about 3%, while adjusted margin reaches 20.21%. Ninety percent of gross credit/partner investment is assumed to be funded, sold or risk-transferred.

Valuation: explicit-period PV **$3,158.1m**; terminal PV **$6,109.4m**; equity **$9,267.5m**; **$20.63 per share**. With general net borrowing set to zero, value is **$19.28**.

### Income and owner cash

| P | End | GMV | Revenue | Take | Adj. OI | D&A | SBC | Restruct. | General interest¹ | Op. profit | Tax | NCI | Common NI | Capex | WC | Other reinvest. | Net borrow | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 172,764 | 4,866.8 | 2.82% | 580.8 | 102.2 | 160.6 | 9.7 | 51.9 | 308.3 | 92.5 | 24.3 | 191.4 | 38.9 | 48.7 | 219.0 | 47.3 | 34.3 | 31.4 |
| 2 | 2028-11-12 | 198,679 | 5,642.5 | 2.84% | 792.0 | 112.8 | 169.3 | — | 54.4 | 509.8 | 142.8 | 26.5 | 340.6 | 50.8 | 45.1 | 242.6 | 52.2 | 167.1 | 139.3 |
| 3 | 2029-11-12 | 222,520 | 6,364.1 | 2.86% | 1,024.7 | 120.9 | 171.8 | — | 57.2 | 732.0 | 197.6 | 27.4 | 507.0 | 63.6 | 44.5 | 254.6 | 56.0 | 321.1 | 244.5 |
| 4 | 2030-11-12 | 244,772 | 7,025.0 | 2.87% | 1,239.5 | 126.4 | 175.6 | — | 60.1 | 937.5 | 243.7 | 28.1 | 665.6 | 77.3 | 42.1 | 266.9 | 60.2 | 465.8 | 323.9 |
| 5 | 2031-11-12 | 264,354 | 7,587.0 | 2.87% | 1,416.3 | 129.0 | 174.5 | — | 63.2 | 1,112.8 | 278.2 | 28.1 | 806.5 | 91.0 | 37.9 | 273.1 | 63.2 | 596.6 | 378.8 |
| 6 | 2032-11-12 | 282,859 | 8,089.8 | 2.86% | 1,567.8 | 129.4 | 169.9 | — | 66.3 | 1,268.5 | 317.1 | 28.3 | 923.1 | 105.2 | 40.4 | 275.1 | 67.4 | 699.2 | 405.4 |
| 7 | 2033-11-12 | 299,830 | 8,545.2 | 2.85% | 1,698.2 | 128.2 | 162.4 | — | 70.7 | 1,407.6 | 351.9 | 28.2 | 1,027.5 | 119.6 | 42.7 | 273.4 | 71.2 | 791.1 | 418.8 |
| 8 | 2034-11-12 | 314,822 | 8,909.5 | 2.83% | 1,795.7 | 133.6 | 151.5 | — | 75.3 | 1,510.6 | 377.6 | 27.6 | 1,105.3 | 133.6 | 44.5 | 267.3 | 72.2 | 865.6 | 418.5 |
| 9 | 2035-11-12 | 327,415 | 9,233.1 | 2.82% | 1,868.2 | 138.5 | 138.5 | — | 80.0 | 1,591.2 | 397.8 | 27.7 | 1,165.7 | 138.5 | 46.2 | 258.5 | 70.5 | 931.5 | 411.2 |
| 10 | 2036-11-12 | 337,237 | 9,510.1 | 2.82% | 1,922.0 | 142.7 | 142.7 | — | 84.6 | 1,636.7 | 409.2 | 28.5 | 1,199.0 | 142.7 | 47.6 | 266.3 | 72.6 | 957.8 | 386.1 |

¹ General interest is already included in adjusted operating income.

### Operating balance sheet

| P | Gross credit/partner assets | Operating funding/offset | Net credit/partner assets | Fixed assets | Goodwill | Other operating net | Invested capital | General debt | Common invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,554.4 | 11,091.7 | 1,462.7 | 295.6 | 664.0 | 985.2 | 3,407.6 | 788.6 | 2,619.0 |
| 2 | 14,980.6 | 13,275.3 | 1,705.4 | 233.6 | 664.0 | 1,030.4 | 3,633.3 | 840.8 | 2,792.5 |
| 3 | 17,526.3 | 15,566.4 | 1,959.9 | 176.3 | 664.0 | 1,074.9 | 3,875.1 | 896.8 | 2,978.3 |
| 4 | 20,195.8 | 17,968.9 | 2,226.9 | 127.1 | 664.0 | 1,117.1 | 4,135.0 | 956.9 | 3,178.1 |
| 5 | 22,927.1 | 20,427.1 | 2,500.0 | 89.2 | 664.0 | 1,155.0 | 4,408.2 | 1,020.2 | 3,388.0 |
| 6 | 25,677.6 | 22,902.5 | 2,775.0 | 64.9 | 664.0 | 1,195.4 | 4,699.4 | 1,087.6 | 3,611.9 |
| 7 | 28,412.0 | 25,363.5 | 3,048.5 | 56.4 | 664.0 | 1,238.2 | 5,007.0 | 1,158.7 | 3,848.3 |
| 8 | 31,084.9 | 27,769.1 | 3,315.8 | 56.4 | 664.0 | 1,282.7 | 5,318.9 | 1,230.9 | 4,088.0 |
| 9 | 33,670.1 | 30,095.8 | 3,574.3 | 56.4 | 664.0 | 1,328.9 | 5,623.5 | 1,301.4 | 4,322.1 |
| 10 | 36,333.0 | 32,492.4 | 3,840.6 | 56.4 | 664.0 | 1,376.4 | 5,937.4 | 1,374.0 | 4,563.3 |

Terminal owner-cash bridge:

\[
1{,}199.0 + 142.7 - 142.7 - 47.6 - 266.3 + 72.6
= \$957.8m
\]

The terminal owner-cash margin is 10.07%. Equity reinvestment is $241.2m, or 20.12% of common net income; `3.0% / 20.12% = 14.91%` implied return on new common capital. The P9-to-P10 balance-sheet marginal return is 13.82%, versus `r = 9.51%`.

The excess return is supported only inside O1 by research’s outcome-dependent **two-sided network effect and proprietary transaction/repayment evidence base**. Its barrier is sustained consumer preference and data accumulated across merchants and repeated credit decisions. Its end condition is merchant/consumer multihoming, partner non-renewal, imitation, or loss of approval/loss-performance differentiation. If those conditions fail, the path belongs in O3 rather than O1.

## O2 — Deposit-bank expansion

P1 assumes FY2027 GMV growth of 15% and a 2.90% take rate. Klarna retains more Fair Financing and card-related assets; 88% of gross credit investment is funded through operating funding. Adjusted margin reaches 17.65%.

Valuation: explicit-period PV **$2,020.8m**; terminal PV **$4,373.8m**; equity **$6,394.6m**; **$14.23 per share**. With general net borrowing set to zero, value is **$12.54**.

### Income and owner cash

| P | End | GMV | Revenue | Take | Adj. OI | D&A | SBC | Restruct. | General interest¹ | Op. profit | Tax | NCI | Common NI | Capex | WC | Other reinvest. | Net borrow | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 168,970 | 4,876.3 | 2.89% | 508.9 | 102.4 | 160.9 | 9.8 | 51.9 | 235.8 | 70.7 | 24.4 | 140.7 | 39.0 | 48.8 | 219.4 | 47.4 | (16.7) | (15.3) |
| 2 | 2028-11-12 | 190,936 | 5,632.6 | 2.95% | 677.8 | 112.7 | 174.6 | — | 54.4 | 390.6 | 109.4 | 27.0 | 254.2 | 50.7 | 45.1 | 259.1 | 56.1 | 68.0 | 56.7 |
| 3 | 2029-11-12 | 211,939 | 6,358.2 | 3.00% | 864.5 | 120.8 | 184.4 | — | 57.4 | 559.3 | 151.0 | 29.2 | 379.0 | 63.6 | 44.5 | 292.5 | 64.7 | 164.0 | 124.9 |
| 4 | 2030-11-12 | 231,014 | 6,999.7 | 3.03% | 1,038.0 | 126.0 | 189.0 | — | 60.9 | 723.0 | 188.0 | 30.8 | 504.2 | 77.0 | 42.0 | 315.0 | 71.3 | 267.5 | 186.0 |
| 5 | 2031-11-12 | 249,495 | 7,559.7 | 3.03% | 1,197.7 | 128.5 | 189.0 | — | 64.7 | 880.2 | 220.1 | 31.8 | 628.4 | 90.7 | 37.8 | 325.1 | 75.2 | 378.6 | 240.4 |
| 6 | 2032-11-12 | 266,959 | 8,062.2 | 3.02% | 1,342.2 | 129.0 | 185.4 | — | 68.6 | 1,027.8 | 257.0 | 32.2 | 738.6 | 104.8 | 40.3 | 330.5 | 80.2 | 472.2 | 273.8 |
| 7 | 2033-11-12 | 282,977 | 8,517.6 | 3.01% | 1,459.3 | 127.8 | 178.9 | — | 73.9 | 1,152.7 | 288.2 | 32.4 | 832.1 | 119.2 | 42.6 | 340.7 | 86.7 | 544.1 | 288.1 |
| 8 | 2034-11-12 | 297,126 | 8,913.8 | 3.00% | 1,551.7 | 133.7 | 169.4 | — | 79.5 | 1,248.7 | 312.2 | 32.1 | 904.4 | 133.7 | 44.6 | 338.7 | 88.7 | 609.8 | 294.8 |
| 9 | 2035-11-12 | 309,011 | 9,270.3 | 3.00% | 1,639.0 | 139.1 | 166.9 | — | 85.3 | 1,333.1 | 333.3 | 32.4 | 967.4 | 139.1 | 46.4 | 343.0 | 90.1 | 668.1 | 295.0 |
| 10 | 2036-11-12 | 318,281 | 9,548.4 | 3.00% | 1,684.9 | 143.2 | 171.9 | — | 91.1 | 1,369.8 | 342.4 | 33.4 | 993.9 | 143.2 | 47.7 | 353.3 | 92.8 | 685.7 | 276.4 |

¹ Already included in adjusted operating income.

### Operating balance sheet

| P | Gross credit/partner assets | Operating funding/offset | Net credit/partner assets | Fixed assets | Goodwill | Other operating net | Invested capital | General debt | Common invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,192.9 | 10,729.8 | 1,463.2 | 295.5 | 664.0 | 985.3 | 3,408.0 | 788.7 | 2,619.3 |
| 2 | 14,352.1 | 12,629.8 | 1,722.3 | 233.6 | 664.0 | 1,030.4 | 3,650.2 | 844.7 | 2,805.4 |
| 3 | 16,789.4 | 14,774.7 | 2,014.7 | 176.3 | 664.0 | 1,074.9 | 3,929.9 | 909.5 | 3,020.5 |
| 4 | 19,414.3 | 17,084.6 | 2,329.7 | 127.3 | 664.0 | 1,116.9 | 4,237.9 | 980.8 | 3,257.2 |
| 5 | 22,123.2 | 19,468.4 | 2,654.8 | 89.5 | 664.0 | 1,154.7 | 4,563.0 | 1,056.0 | 3,507.0 |
| 6 | 24,877.8 | 21,892.4 | 2,985.3 | 65.4 | 664.0 | 1,195.0 | 4,909.7 | 1,136.2 | 3,773.5 |
| 7 | 27,717.0 | 24,390.9 | 3,326.0 | 56.8 | 664.0 | 1,237.6 | 5,284.4 | 1,222.9 | 4,061.5 |
| 8 | 30,539.7 | 26,874.9 | 3,664.8 | 56.8 | 664.0 | 1,282.1 | 5,667.7 | 1,311.6 | 4,356.1 |
| 9 | 33,398.0 | 29,390.2 | 4,007.8 | 56.8 | 664.0 | 1,328.5 | 6,057.1 | 1,401.8 | 4,655.3 |
| 10 | 36,342.1 | 31,981.1 | 4,361.1 | 56.8 | 664.0 | 1,376.2 | 6,458.1 | 1,494.6 | 4,963.6 |

Terminal bridge:

\[
993.9 + 143.2 - 143.2 - 47.7 - 353.3 + 92.8
= \$685.7m
\]

Owner-cash margin is 7.18%. Equity reinvestment is $308.2m, or 31.01% of common net income; `3.0% / 31.01% = 9.67%`, only 16 basis points above `r`. The balance-sheet marginal return is 8.61%.

The slight formulaic excess is supported by research’s structural **bank-licence and deposit-funding advantage**: the current Swedish licence has no fixed expiration and enabled deposits to provide 88% of June funding. It ends with licence revocation, deposit-price competition, capital/liquidity restrictions, or regulation that eliminates the funding-cost advantage. [Form 20-F, “Banking license requirements,” pp. 117–118](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

## O3 — Checkout commoditization

P1 assumes 6% FY2027 GMV growth and a 2.70% take rate. Take rate declines to 2.55%; adjusted margin reaches only 10%. Operating funding covers 80% of gross credit investment.

Valuation: explicit-period PV **$110.7m**; terminal PV **$821.0m**; equity **$931.8m**; **$2.07 per share**. With general net borrowing set to zero, value is **$1.69**.

### Income and owner cash

| P | End | GMV | Revenue | Take | Adj. OI | D&A | SBC | Restruct. | General interest¹ | Op. profit | Tax | NCI | Common NI | Capex | WC | Other reinvest. | Net borrow | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 157,588 | 4,268.3 | 2.71% | 243.2 | 93.9 | 149.4 | 12.8 | 55.6 | (12.9) | — | 22.2 | (35.1) | 42.7 | 21.3 | 128.0 | 22.7 | (110.6) | (101.0) |
| 2 | 2028-11-12 | 167,043 | 4,476.8 | 2.68% | 300.8 | 98.5 | 152.2 | 9.0 | 57.3 | 41.2 | 11.5 | 22.4 | 7.3 | 53.7 | 22.4 | 125.3 | 23.8 | (71.9) | (59.9) |
| 3 | 2029-11-12 | 175,395 | 4,648.0 | 2.65% | 360.0 | 97.6 | 148.7 | 4.6 | 58.3 | 109.0 | 29.4 | 22.3 | 57.3 | 65.1 | 23.2 | 116.2 | 24.7 | (24.9) | (18.9) |
| 4 | 2030-11-12 | 182,411 | 4,779.2 | 2.62% | 394.7 | 100.4 | 143.4 | — | 59.3 | 151.0 | 39.3 | 22.0 | 89.7 | 76.5 | 23.9 | 105.1 | 24.3 | 8.9 | 6.2 |
| 5 | 2031-11-12 | 188,796 | 4,908.7 | 2.60% | 430.6 | 98.2 | 142.4 | — | 60.3 | 190.1 | 47.5 | 21.6 | 121.0 | 88.4 | 24.5 | 93.3 | 25.0 | 38.0 | 24.1 |
| 6 | 2032-11-12 | 194,460 | 5,017.1 | 2.58% | 465.6 | 100.3 | 140.5 | — | 61.2 | 224.8 | 56.2 | 21.1 | 147.5 | 100.3 | 25.1 | 80.3 | 24.4 | 66.5 | 38.6 |
| 7 | 2033-11-12 | 200,293 | 5,147.5 | 2.57% | 493.9 | 103.0 | 139.0 | — | 62.0 | 252.0 | 63.0 | 20.6 | 168.4 | 103.0 | 25.7 | 72.1 | 22.6 | 93.2 | 49.4 |
| 8 | 2034-11-12 | 205,902 | 5,271.1 | 2.56% | 516.2 | 105.4 | 137.0 | — | 63.6 | 273.7 | 68.4 | 20.0 | 185.3 | 105.4 | 26.4 | 63.3 | 20.7 | 116.4 | 56.3 |
| 9 | 2035-11-12 | 211,255 | 5,387.0 | 2.55% | 538.3 | 107.7 | 134.7 | — | 65.1 | 295.9 | 74.0 | 19.9 | 202.0 | 107.7 | 26.9 | 59.3 | 19.9 | 135.7 | 59.9 |
| 10 | 2036-11-12 | 216,536 | 5,521.7 | 2.55% | 552.0 | 110.4 | 138.0 | — | 66.5 | 303.5 | 75.9 | 20.4 | 207.2 | 110.4 | 27.6 | 60.7 | 20.4 | 139.3 | 56.1 |

¹ Already included in adjusted operating income.

### Operating balance sheet

| P | Gross credit/partner assets | Operating funding/offset | Net credit/partner assets | Fixed assets | Goodwill | Other operating net | Invested capital | General debt | Common invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11,004.6 | 9,632.8 | 1,371.8 | 307.7 | 664.0 | 957.9 | 3,301.3 | 764.0 | 2,537.3 |
| 2 | 11,631.3 | 10,134.2 | 1,497.1 | 262.9 | 664.0 | 980.3 | 3,404.3 | 787.8 | 2,616.5 |
| 3 | 12,212.3 | 10,599.0 | 1,613.3 | 230.4 | 664.0 | 1,003.5 | 3,511.2 | 812.6 | 2,698.6 |
| 4 | 12,738.0 | 11,019.5 | 1,718.5 | 206.5 | 664.0 | 1,027.4 | 3,616.4 | 836.9 | 2,779.4 |
| 5 | 13,204.3 | 11,392.6 | 1,811.7 | 196.7 | 664.0 | 1,051.9 | 3,724.3 | 861.9 | 2,862.4 |
| 6 | 13,605.7 | 11,713.7 | 1,892.0 | 196.7 | 664.0 | 1,077.0 | 3,829.7 | 886.3 | 2,943.4 |
| 7 | 13,966.0 | 12,002.0 | 1,964.1 | 196.7 | 664.0 | 1,102.8 | 3,927.5 | 908.9 | 3,018.6 |
| 8 | 14,282.3 | 12,255.0 | 2,027.3 | 196.7 | 664.0 | 1,129.1 | 4,017.1 | 929.7 | 3,087.5 |
| 9 | 14,578.6 | 12,492.0 | 2,086.6 | 196.7 | 664.0 | 1,156.1 | 4,103.3 | 949.6 | 3,153.7 |
| 10 | 14,882.3 | 12,735.0 | 2,147.3 | 196.7 | 664.0 | 1,183.7 | 4,191.7 | 970.0 | 3,221.6 |

Terminal bridge:

\[
207.2 + 110.4 - 110.4 - 27.6 - 60.7 + 20.4
= \$139.3m
\]

Owner-cash margin is 2.52%. Equity reinvestment is $67.8m, or 32.77% of common net income; `2.5% / 32.77% = 7.63%`. The balance-sheet marginal return is 7.69%, both below `r`; no terminal moat is assumed.

## O4 — Credit retrenchment

FY2027 GMV contracts 10%; take rate falls to 2.65%, operating funding availability drops to 75%, restructuring rises, and general-debt rates reach 10%. The loan book initially releases cash, but associated funding also runs off.

Explicit-period PV is **$(1,349.4)m** and terminal PV is **$(102.5)m**. Unfloored equity is **$(1,451.9)m, or $(3.23) per share**. Reported value, zero-borrowing value, and both rate sensitivities are **$0** after the common-equity floor.

### Income and owner cash

| P | End | GMV | Revenue | Take | Adj. OI | D&A | SBC | Restruct. | General interest¹ | Op. profit | Tax | NCI | Common NI | Capex | WC | Other reinvest. | Net borrow | Owner cash | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 137,353 | 3,655.1 | 2.66% | (176.4) | 84.1 | 127.9 | 36.6 | 66.7 | (424.9) | — | 21.9 | (446.8) | 25.6 | (36.6) | (182.8) | (64.3) | (233.3) | (213.1) |
| 2 | 2028-11-12 | 126,365 | 3,285.5 | 2.60% | (232.0) | 78.9 | 131.4 | 65.7 | 67.7 | (508.0) | — | 19.7 | (527.7) | 26.3 | (26.3) | (131.4) | (48.7) | (366.1) | (305.2) |
| 3 | 2029-11-12 | 120,047 | 3,061.2 | 2.55% | (185.3) | 73.5 | 122.4 | 61.2 | 62.8 | (442.4) | — | 18.4 | (460.8) | 30.6 | (15.3) | (91.8) | (34.7) | (345.5) | (263.1) |
| 4 | 2030-11-12 | 117,646 | 2,941.1 | 2.50% | (115.2) | 67.6 | 111.8 | 29.4 | 56.4 | (324.0) | — | 17.6 | (341.7) | 38.2 | (5.9) | (29.4) | (15.0) | (292.0) | (203.0) |
| 5 | 2031-11-12 | 117,646 | 2,905.9 | 2.47% | (52.1) | 66.8 | 101.7 | 14.5 | 52.1 | (235.1) | — | 17.4 | (252.6) | 46.5 | — | — | (4.7) | (236.9) | (150.4) |
| 6 | 2032-11-12 | 118,822 | 2,911.1 | 2.45% | 9.4 | 64.0 | 93.2 | — | 48.8 | (147.8) | — | 16.0 | (163.8) | 55.3 | 2.9 | 14.6 | 2.0 | (170.5) | (98.8) |
| 7 | 2033-11-12 | 120,605 | 2,954.8 | 2.45% | 72.1 | 65.0 | 88.6 | — | 46.1 | (81.5) | — | 14.8 | (96.3) | 65.0 | 5.9 | 29.5 | 8.2 | (123.6) | (65.4) |
| 8 | 2034-11-12 | 123,017 | 3,013.9 | 2.45% | 134.1 | 66.3 | 84.4 | — | 46.7 | (16.6) | — | 13.6 | (30.2) | 66.3 | 6.0 | 45.2 | 11.9 | (69.5) | (33.6) |
| 9 | 2035-11-12 | 125,231 | 3,068.2 | 2.45% | 203.9 | 67.5 | 76.7 | — | 47.7 | 59.7 | 14.9 | 12.3 | 32.5 | 67.5 | 6.1 | 61.4 | 15.6 | (19.4) | (8.6) |
| 10 | 2036-11-12 | 127,109 | 3,114.2 | 2.45% | 206.4 | 68.5 | 77.9 | — | 48.9 | 60.1 | 15.0 | 12.5 | 32.6 | 68.5 | 6.2 | 62.3 | 15.9 | (20.1) | (8.1) |

¹ Already included in adjusted operating income.

### Operating balance sheet

| P | Gross credit/partner assets | Operating funding/offset | Net credit/partner assets | Fixed assets | Goodwill | Other operating net | Invested capital | General debt | Common invested capital |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 9,633.3 | 8,572.3 | 1,061.0 | 300.4 | 664.0 | 900.0 | 2,925.4 | 677.0 | 2,248.4 |
| 2 | 9,107.6 | 8,178.1 | 929.5 | 247.9 | 664.0 | 873.7 | 2,715.1 | 628.3 | 2,086.8 |
| 3 | 8,740.3 | 7,902.6 | 837.7 | 205.0 | 664.0 | 858.4 | 2,565.1 | 593.6 | 1,971.5 |
| 4 | 8,622.6 | 7,814.3 | 808.3 | 175.6 | 664.0 | 852.5 | 2,500.4 | 578.7 | 1,921.8 |
| 5 | 8,622.6 | 7,814.3 | 808.3 | 155.3 | 664.0 | 852.5 | 2,480.1 | 573.9 | 1,906.1 |
| 6 | 8,680.9 | 7,858.0 | 822.9 | 146.5 | 664.0 | 855.4 | 2,488.8 | 576.0 | 1,912.8 |
| 7 | 8,799.0 | 7,946.6 | 852.4 | 146.5 | 664.0 | 861.3 | 2,524.3 | 584.2 | 1,940.1 |
| 8 | 8,979.9 | 8,082.3 | 897.6 | 146.5 | 664.0 | 867.4 | 2,575.5 | 596.0 | 1,979.5 |
| 9 | 9,225.3 | 8,266.4 | 959.0 | 146.5 | 664.0 | 873.5 | 2,643.0 | 611.7 | 2,031.3 |
| 10 | 9,474.5 | 8,453.2 | 1,021.3 | 146.5 | 664.0 | 879.7 | 2,711.5 | 627.5 | 2,084.0 |

Terminal bridge:

\[
32.6 + 68.5 - 68.5 - 6.2 - 62.3 + 15.9
= -\$20.1m
\]

The terminal cash margin is −0.64%. The formulaic return on reinvestment is only 0.93%, and the balance-sheet marginal return is 0.16%. No terminal moat or economic excess return is assumed.

## O5 — Resolution event

O5 is not valued as a going concern. For comparison only, its pre-event P1 operating proxy is the O4 path: $3,655.1m revenue, −4.83% adjusted margin, $25.6m capex, $84.1m D&A, and no tax benefit.

| Date/period | Mechanism | Common receipt |
|---|---|---:|
| P1, ending 2027-11-12 | Operating deterioration; no dividend or distributable excess cash | $0 |
| By P2, ending 2028-11-12 | Recapitalization, restructuring, or BRRD bank resolution | $0 |
| Later periods | Existing ordinary equity no longer participates | $0 |
| **Unfloored and floored value** |  | **$0** |

Zero recovery is a judgment. Klarna’s Form 20-F states that BRRD losses are borne principally by shareholders and creditors and that ordinary shareholders may lose some or all of their investment. Depositors, secured claims, senior debt, Tier 2 and AT1 all rank ahead of ordinary equity. [Form 20-F, “Bank recovery and resolution regime,” pp. 45–46 and 116–147](https://www.sec.gov/Archives/edgar/data/2003292/000200329226000007/klar-20251231.htm).

## Valuation sensitivities

The ±100 bp columns change only the discount rate. The pre-fade sensitivity applies period-5 margins, SBC, capex, D&A, working-capital and credit-investment ratios to period-10 revenue, while retaining the outcome’s terminal growth and the 9.51% hurdle.

| ID | r − 100 bp | Base | r + 100 bp | Net borrowing = 0 | P5 ratios held into terminal |
|---|---:|---:|---:|---:|---:|
| O1 | $25.08 | $20.63 | $17.39 | $19.28 | $17.53 |
| O2 | $17.40 | $14.23 | $11.93 | $12.54 | $11.11 |
| O3 | $2.63 | $2.07 | $1.67 | $1.69 | $0.79 |
| O4 | $0.00 | $0.00 | $0.00 | $0.00 | $0.00 |
| O5 | $0.00 | $0.00 | $0.00 | n/a | n/a |

## Limitations and unresolved inputs

- Q3 results were scheduled for November 17, after the valuation date. The June-to-November balance sheet and period-1 seasonality are consequently estimates.
- Partner-specific GMV, default placement, contract duration, price, loss sharing, Apple residual economics, and renewal terms remain undisclosed.
- Operating funding shares beyond existing one-to-three-year arrangements are judgments, especially in O1, O3 and O4.
- Updated June regulatory capital, LCR, NSFR and distributability figures were unavailable.
- The 449.227m share count is a conservative gross-potential count rather than outcome-specific treasury-stock dilution.
- PriceRunner has a first-instance judgment but no supportable net entitlement, collection date or appeal probability; assigning a positive value would be false precision.
- No acquisitions, dividends or buybacks are modeled separately. Owner shortfalls are discounted at `r`, with the share count unchanged, as required.
- Terminal values grow every period-10 bridge component—including net borrowing—at the stated terminal rate.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital-light network | 23% | $20.63 |
| O2 | Deposit-bank expansion | 39% | $14.23 |
| O3 | Checkout commoditization | 24% | $2.07 |
| O4 | Credit retrenchment | 11% | $0.00 |
| O5 | Resolution event | 3% | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 | O1 | 23% → 23% | n/a → $20.63 |
| M2 | O2 | 39% → 39% | n/a → $14.23 |
| M3 | O3 | 24% → 24% | n/a → $2.07 |
| M4 | O4 | 11% → 11% | n/a → $0.00; unfloored $(3.23) |
| M5 | O5 | 3% → 3% | n/a → $0.00 |