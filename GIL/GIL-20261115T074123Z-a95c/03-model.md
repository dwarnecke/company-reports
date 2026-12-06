Constants — `r = 9.56% D = 5.15%` U.S. Treasury nominal 10-year par yield observed November 13, 2026, from the [Daily Treasury Par Yield Curve Rates, November 13 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) `+ 4.41%` Damodaran monthly implied U.S. ERP, trailing 12 months with adjusted payout, dated November 1, 2026, from [Damodaran’s current ERP page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444); valuation date November 15, 2026; diluted shares `186.837581m`; excess assets `$49.908m`; `L = $3,480.813m debt / $6,987.047m invested capital = 49.8180848%`; schedules are USD millions except per-share amounts.

`F` means sourced fact, `D` derived calculation, and `J` analytical judgment. Displayed schedules are rounded, but valuation calculations use unrounded `[decimal]` arithmetic. The reproducible script, including its decimal self-test, is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/GIL/GIL-20261115T074123Z-a95c/workings/03-model-dcf.ps1).

# Model result

The probability-weighted scenario value is **$39.21 per share D**. With net borrowing set to zero in every operating outcome, it is **$37.41 per share D**.

| ID | Outcome | Probability | Per-share value | Value with net borrowing zero | Explicit-period PV | Terminal-value PV |
|---|---|---:|---:|---:|---:|---:|
| O1 | Platform conversion | 22% | **$64.55** | $61.77 | $5,953.4m | $6,056.4m |
| O2 | Cost-led plateau | 39% | **$44.36** | $42.42 | $4,368.5m | $3,869.4m |
| O3 | Channel contraction | 18% | **$26.66** | $25.65 | $2,598.3m | $2,333.1m |
| O4 | Integration fracture | 11% | **$19.86** | $18.41 | $1,472.4m | $2,188.3m |
| O5 | Control remediation | 7% | **$10.34** | $9.08 | $204.8m | $1,676.8m |
| O6 | Creditor restructuring | 3% | **$0.00** | $0.00 | $(641.9)m pre-event | $0 recovery |

No outcome or probability changed. No prior stage contained per-share values, so there is no value change log.

## Important correction to the weigh-stage economics

The weigh-stage descriptions used illustrative deleveraging and borrowing amounts. Those are replaced here by the policy’s required rule:

`net borrowing = L × (capex − D&A + working-capital investment + other reinvestment)`.

O1–O5 therefore use the common 49.8180848% financing share. O6 uses zero new borrowing because its defining mechanism is loss of ordinary financing access. This changes the financing arithmetic, not the outcome mechanisms or probabilities.

Management’s stated intention to return leverage to its target range by year-end 2027 is not modeled as discretionary debt repayment because the policy ties borrowing to net investment and excludes dividends and acquisitions as separate forecast items. The zero-borrowing values show the result if owners instead fund all net investment.

# Opening operating balance sheet and method

Opening operating invested capital is:

| Component | Amount | Classification |
|---|---:|---|
| Minimum operating cash | $200.000 | J, from research |
| Receivables, tax receivable, inventory and prepaid assets less accounts payable | 2,135.656 | D |
| PP&E, right-of-use assets, intangibles, goodwill, deferred-tax and other non-current assets | 5,495.736 | D |
| Less leases, deferred taxes, employee benefits and other operating non-current liabilities | (844.345) | D |
| Net long-lived operating assets | 4,651.391 | D |
| **Invested capital** | **6,987.047** | D |
| Pro-forma bank and note debt | 3,480.813 | D |
| **L** | **49.8180848%** | D |

The underlying balances come from Gildan’s [Q3 2026 financial statements, statement of financial position and Notes 5, 7 and 9](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm). The $500 million term loan repaid October 30 is removed from September debt; the HAA proceeds are not added as cash because they funded that repayment. Corporate lease obligations of $309.027 million are treated as operating liabilities against right-of-use assets. Lease cash principal is included in other reinvestment rather than treated as bank debt; Q3 Note 9 reports $53.6 million of nine-month cash lease outflow and $309.0 million of obligations.

Because owner cash begins with net income after interest, debt is not subtracted again from the DCF. Excess cash is added once. SBC is included in operating expense and net income and is never added back.

# Assumption register

| Assumption | Definition and units | Value/path | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Equity hurdle | Treasury 10-year plus implied ERP | 5.15% + 4.41% = **9.56%** | All | Newest published values before valuation date; F/D. No beta or company spread added under the policy. |
| Terminal growth | Nominal perpetual revenue and cash growth | **2.0%** | O1–O5 | J anchored to the FOMC’s reaffirmed 2% longer-run inflation objective in its [January 27, 2026 Longer-Run Goals statement](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf). It assumes no perpetual real unit growth. |
| Period-one revenue | Twelve months ending November 15, 2027 | $5.60bn / $5.40bn / $5.05bn / $4.90bn / $4.65bn / $4.40bn | O1–O6 | J built from remaining FY2026 guidance and outcome-specific FY2027 paths. |
| Channel drivers | Wholesale and Retail price and unit changes | Detailed in schedules | O1–O5 | J from Q3 channel declines, price resistance, customer replenishment, service constraints, product resets and synergies. |
| Operating margins | Normalized margin after ordinary SBC, before separately identified repair cash | O1 20.0%→21.5%; O2 18.5%→18.2%; O3 15.0%→15.3%; O4 10.0%→15.0%; O5 5.0%→14.5% | O1–O5 | J bounded by five-year adjusted operating margins of 17.3%–21.5%, Q3 normalized run rate and each outcome mechanism. |
| D&A | Percentage of revenue | 4.1%–4.4% initially, fading to 3.7%–3.8% | O1–O5 | J; filed 2021–2025 range was 3.806%–4.633%. Acquisition amortization supports the higher early ratios. |
| Capex | PP&E plus purchased intangibles | 1.5%–4.5% by outcome and year | All | J; filed 2021–2025 range was 3.145%–7.547%, Q3 annualized ratio 1.84%, and current FY guidance approximately 3%. |
| Operating NWC | Receivables plus inventory and other current operating assets less accounts payable | Opening $2,135.656m; terminal ratios 32%–38% of revenue | O1–O5 | D/J. Opening ratio is 39.19% of FY2026 guidance midpoint; outcome paths reflect integration efficiency, weak utilization or receivables reabsorption. |
| Other reinvestment | Cash lease principal plus integration, repair and remediation cash excluded from normalized NI | 1.0% terminal; up to 5.0% during remediation | O1–O5 | J informed by lease cash flows and filed restructuring costs. It is not an acquisition forecast. |
| SBC | Expense retained inside operating income; memo disclosure only | 1.0%–1.5% of revenue | O1–O5 | J bounded by 2025 total share-payment expense of 1.872% of sales and the lower non-cash cash-flow ratios. |
| Tax | Cash/earnings tax on positive pretax income; no benefit recognized on losses | 16% fading to 18%; 19% O3/O4; 22% O5 | O1–O5 | J. Current guidance is approximately 16%; Q3 adjusted rate was 14.9%; higher impaired-outcome rates reflect geographic mix and loss-benefit uncertainty. |
| Debt interest | Applied to opening debt each year | 5.15% rising to 6.0% O1/O2; 6.5%–7.0% O3; up to 8.5% O4; up to 9.0% O5/O6 | All | J. Q3 debt effective rates were 4.3%–5.8%; facility margins vary with rating and leverage. Refinancing becomes more expensive in impaired outcomes. |
| Financing share | Debt-funded share of net investment | **49.8180848%** | O1–O5 | D from opening debt/invested capital. Gildan reported covenant compliance and a $1.6bn committed revolver; therefore no evidence supports denying this share before O6. |
| Shares | Diluted shares held constant | **186.837581m** | All | D from November 2 shares, options and Treasury RSUs. No buyback accretion. |
| Excess assets | Cash above minimum operating balance | **$49.908m** | O1–O5 | D. Added once; not separately reserved to fund deficits. In O6 it is consumed by distress and not added to common recovery. |
| O6 recovery | Common recovery following creditor event | **$0 J** | O6 | No primary appraisal or recovery analysis is available. Bank debt, leases and operating liabilities are senior, while $3.841bn of goodwill/intangibles has uncertain distress realization. |

Historical ratios are from Gildan’s filed statements for [2021](https://www.sec.gov/Archives/edgar/data/1061894/000106189422000005/gil-20220102.htm), [2022](https://www.sec.gov/Archives/edgar/data/1061894/000106189423000007/gil-20230101.htm), [2023](https://www.sec.gov/Archives/edgar/data/1061894/000106189424000010/gil-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/1061894/000106189425000007/gil-20241229.htm), and [2025](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/gil-20251228_d2.htm).

# Period one

## Timing construction

FY2026 guidance midpoint less nine-month sales gives Q4 revenue of `$5,450.0m − $4,215.1m = $1,234.9m D`. Forty-two of the quarter’s 91 days remain after November 15, producing `$569.954m D` of guided revenue. The balance is Q1–Q3 2027 plus 50 days of Q4 2027.

| Outcome | Remaining FY2026 | Q1–Q3 2027 | Partial Q4 2027 | Period-one revenue | Implied full-FY2027 run rate |
|---|---:|---:|---:|---:|---:|
| O1 | 570.0 | 4,251.4 | 778.6 | 5,600.0 | 5,684.1 |
| O2 | 570.0 | 4,082.4 | 747.7 | 5,400.0 | 5,458.1 |
| O3 | 570.0 | 3,786.5 | 693.5 | 5,050.0 | 5,062.6 |
| O4 | 570.0 | 3,659.8 | 670.3 | 4,900.0 | 4,893.1 |
| O5 | 570.0 | 3,448.5 | 631.6 | 4,650.0 | 4,610.6 |
| O6 | 570.0 | 3,237.2 | 592.9 | 4,400.0 | 4,328.1 |

The latest-quarter benchmarks are:

- Revenue: Q3 `$1,466.649m × 4 = $5,866.596m D`.
- Normalized operating margin: management’s approximately 37% underlying adjusted gross margin less `$238.4m` adjusted SG&A gives `$304.260m / $1,466.649m = 20.75% D`.
- Capex: `($24.910m PP&E + $2.149m intangibles) / $1,466.649m = 1.84% D`.
- D&A: `$56.440m / $1,466.649m = 3.85% D`.
- Adjusted tax: `$49.9m / $335.0m = 14.90% D`.

These inputs come from the [Q3 release, outlook and non-GAAP reconciliations](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm), pp. 1–5 and 12–13, and the [Q3 call transcript](https://gildancorp.com/media/uploads/events/event/transcript/bf26q3_transcript.pdf), pp. 3–5 and 11. Management said the approximately 27% reported adjusted margin benefited by 200 basis points from shifted reinvestment, while the underlying adjusted gross margin excluding tariff effects and reinvestment was approximately 37%.

## O1 period-one comparison

| Line | O1 | FY2026 guidance | Latest-quarter annualized/normalized | Period-one management target or contract |
|---|---:|---:|---:|---|
| Revenue | $5.600bn | $5.4–$5.5bn | $5.867bn | No FY2027 guide; Comfort Colors tour program projected above one million units through 2027, with no disclosed dollar value |
| Operating margin | 20.0% | ~20.0% | 20.75% | Line of sight to another ~$100m of 2027 synergies; $250m run-rate target by end-2028 |
| Capex/revenue | 4.0% | ~3.0% | 1.84% | Bangladesh Phase 2 production expected in 2028 |
| D&A/revenue | 4.1% | — | 3.85% | None |
| Tax rate | 16.0% | ~16.0% | 14.90% | None |

## O2 period-one comparison

| Line | O2 | FY2026 guidance | Latest-quarter annualized/normalized | Period-one management target |
|---|---:|---:|---:|---|
| Revenue | $5.400bn | $5.4–$5.5bn | $5.867bn | No FY2027 guide |
| Operating margin | 18.5% | ~20.0% | 20.75% | Same synergy targets as O1, but modeled as offsetting weak demand and SG&A deleverage |
| Capex/revenue | 3.5% | ~3.0% | 1.84% | Bangladesh Phase 2 expected in 2028 |
| D&A/revenue | 4.1% | — | 3.85% | None |
| Tax rate | 16.0% | ~16.0% | 14.90% | None |

## O3 period-one comparison

| Line | O3 | FY2026 guidance | Latest-quarter annualized/normalized | Period-one management target |
|---|---:|---:|---:|---|
| Revenue | $5.050bn | $5.4–$5.5bn | $5.867bn | No FY2027 guide; management expects balanced channel inventory but disclosed no order commitment |
| Operating margin | 15.0% | ~20.0% | 20.75% | Synergies remain available but are offset by utilization and customer concessions |
| Capex/revenue | 3.0% | ~3.0% | 1.84% | None |
| D&A/revenue | 4.1% | — | 3.85% | None |
| Tax rate | 16.0% | ~16.0% | 14.90% | None |

## O4 period-one comparison

| Line | O4 | FY2026 guidance | Latest-quarter annualized/normalized | Period-one management target |
|---|---:|---:|---:|---|
| Revenue | $4.900bn | $5.4–$5.5bn | $5.867bn | Management said present service constraints were largely behind it; systems work continues through 2027 |
| Operating margin | 10.0% | ~20.0% | 20.75% | No numerical repair-margin target |
| Capex/revenue | 3.0% | ~3.0% | 1.84% | Bangladesh Phase 2 expected in 2028 |
| D&A/revenue | 4.2% | — | 3.85% | None |
| Tax rate | 16.0% | ~16.0% | 14.90% | None |

## O5 period-one comparison

| Line | O5 | FY2026 guidance | Latest-quarter annualized/normalized | Period-one management target |
|---|---:|---:|---:|---|
| Revenue | $4.650bn | $5.4–$5.5bn | $5.867bn | No restatement, reserve or enforcement quantum presently disclosed |
| Operating margin | 5.0% | ~20.0% | 20.75% | None |
| Capex/revenue | 2.5% | ~3.0% | 1.84% | None |
| D&A/revenue | 4.2% | — | 3.85% | None |
| Tax rate | 18.0% | ~16.0% | 14.90% | None |

## O6 period-one comparison

| Line | O6 | FY2026 guidance | Latest-quarter annualized/normalized | Period-one target |
|---|---:|---:|---:|---|
| Revenue | $4.400bn | $5.4–$5.5bn | $5.867bn | Management intends to remain investment grade and return leverage to its target range; O6 assumes that objective fails |
| Operating margin | 0.0% | ~20.0% | 20.75% | None |
| Capex/revenue | 1.5% | ~3.0% | 1.84% | None |
| D&A/revenue | 4.0% | — | 3.85% | None |
| Tax rate | 0.0% | ~16.0% | 14.90% | No benefit recognized on loss |

## Period-one deviations

O1 revenue is 2.75% above the FY2026 guidance midpoint. That is a J specific to the platform-conversion mechanism: modest unit recovery, 2027 product resets, premium-product growth and another approximately $100 million of synergy capture. No management FY2027 revenue target supports it directly.

O2–O6 margins and O3–O6 revenue differ materially from the Q3 run rate because the outcomes expressly represent demand contraction, integration failures, remediation or creditor distress. O4–O6 revenue is also more than 10% below the current-quarter annualized rate.

All operating-outcome capex ratios are more than 10% from the Q3 annualized ratio. Q3 was a single seasonal quarter, while management’s full-year guidance is approximately 3% and the filed five-year capex range is 3.145%–7.547%. O1’s 4% additionally funds manufacturing conversion and Bangladesh Phase 2 before its expected 2028 start.

O5’s 18% tax rate is more than 10% above the Q3 adjusted rate. It assumes that remediation reduces access to integration tax benefits and shifts income toward higher-tax jurisdictions. O6 recognizes no tax benefit because its losses may not produce realizable cash tax assets.

## Post-balance-sheet cash

The only disclosed post-September 27 balance-sheet transaction incorporated is the HAA sale and related $500 million term-loan repayment. No separate value is assigned to operating cash generated or spent between September 28 and November 15 because no valuation-date statement exists; operating balances are held at September 27 levels and period-one receipts begin November 16. This is a limitation and can slightly distort the first working-capital change. The unidentified `$46.712m` “assets held for sale—other” balance is excluded from invested capital and from excess assets because no sale proceeds are established.

# O1 — Platform conversion

The representative path combines 2% annual pricing with positive Wholesale and Retail units, successful manufacturing conversion, 2027 retail resets and continued premium-product growth. Operating margin reaches 22.5% before fading to 21.5%.

Period-one owner cash bridge:

`$790.2 NI + $229.6 D&A − $224.0 capex − (−$63.7 WC investment) − $112.0 other reinvestment + $21.3 net borrowing = $768.8m D`.

### Income and channel schedule

| End | W price/volume | Wholesale | R price/volume | Retail | Revenue | GM | Gross profit | OM | Operating income | SBC | Interest | Tax rate | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 0.0%/0.0% | 2,720.0 | 0.0%/0.0% | 2,880.0 | 5,600.0 | 35.0% | 1,960.0 | 20.0% | 1,120.0 | 84.0 | 179.3 | 16.0% | 150.5 | 790.2 |
| 2028-11-15 | 2.0%/2.0% | 2,829.9 | 2.0%/3.0% | 3,025.7 | 5,855.6 | 36.0% | 2,108.0 | 21.0% | 1,229.7 | 87.8 | 189.1 | 16.5% | 171.7 | 868.9 |
| 2029-11-15 | 2.0%/3.0% | 2,973.1 | 2.0%/4.0% | 3,209.7 | 6,182.8 | 37.0% | 2,287.6 | 22.0% | 1,360.2 | 92.7 | 199.9 | 17.0% | 197.3 | 963.1 |
| 2030-11-15 | 2.0%/2.5% | 3,108.4 | 2.0%/3.5% | 3,388.5 | 6,496.8 | 37.5% | 2,436.3 | 22.5% | 1,461.8 | 97.5 | 211.5 | 17.5% | 218.8 | 1,031.5 |
| 2031-11-15 | 2.0%/2.0% | 3,233.9 | 2.0%/3.0% | 3,559.9 | 6,793.9 | 37.5% | 2,547.7 | 22.5% | 1,528.6 | 101.9 | 222.4 | 18.0% | 235.1 | 1,071.1 |
| 2032-11-15 | 2.0%/1.5% | 3,348.1 | 2.0%/2.0% | 3,703.7 | 7,051.8 | 37.3% | 2,630.3 | 22.3% | 1,572.6 | 105.8 | 226.8 | 18.0% | 242.2 | 1,103.5 |
| 2033-11-15 | 2.0%/1.0% | 3,449.2 | 2.0%/1.5% | 3,834.5 | 7,283.7 | 37.1% | 2,702.3 | 22.0% | 1,602.4 | 109.3 | 230.6 | 18.0% | 246.9 | 1,124.9 |
| 2034-11-15 | 2.0%/0.8% | 3,546.3 | 2.0%/1.0% | 3,950.3 | 7,496.6 | 37.0% | 2,773.8 | 21.8% | 1,634.3 | 112.4 | 234.2 | 18.0% | 252.0 | 1,148.1 |
| 2035-11-15 | 2.0%/0.5% | 3,635.3 | 2.0%/0.6% | 4,053.5 | 7,688.8 | 37.0% | 2,844.9 | 21.5% | 1,653.1 | 115.3 | 238.7 | 18.0% | 254.6 | 1,159.8 |
| 2036-11-15 | 2.0%/0.2% | 3,715.5 | 2.0%/0.2% | 4,142.8 | 7,858.3 | 37.0% | 2,907.6 | 21.5% | 1,689.5 | 117.9 | 243.0 | 18.0% | 260.4 | 1,186.1 |

### Owner cash and operating balance sheet

| End | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Operating NWC | Net long assets | Invested capital | End debt | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 790.2 | 229.6 | 224.0 | -63.7 | 112.0 | 42.7 | 21.3 | 768.8 | 2,072.0 | 4,757.8 | 7,029.8 | 3,502.1 | 1.096 | 701.7 |
| 2028-11-15 | 868.9 | 240.1 | 263.5 | 6.7 | 105.4 | 135.6 | 67.5 | 800.8 | 2,078.7 | 4,886.6 | 7,165.4 | 3,569.6 | 1.200 | 667.2 |
| 2029-11-15 | 963.1 | 247.3 | 265.9 | 54.3 | 80.4 | 153.2 | 76.3 | 886.2 | 2,133.1 | 4,985.5 | 7,318.6 | 3,646.0 | 1.315 | 673.8 |
| 2030-11-15 | 1,031.5 | 253.4 | 266.4 | 43.4 | 65.0 | 121.3 | 60.5 | 970.6 | 2,176.4 | 5,063.5 | 7,439.9 | 3,706.4 | 1.441 | 673.7 |
| 2031-11-15 | 1,071.1 | 258.2 | 271.8 | 65.5 | 67.9 | 147.1 | 73.3 | 997.3 | 2,242.0 | 5,145.0 | 7,587.0 | 3,779.7 | 1.579 | 631.8 |
| 2032-11-15 | 1,103.5 | 268.0 | 275.0 | 49.9 | 70.5 | 127.4 | 63.5 | 1,039.6 | 2,291.8 | 5,222.6 | 7,714.4 | 3,843.2 | 1.729 | 601.1 |
| 2033-11-15 | 1,124.9 | 269.5 | 276.8 | 38.9 | 72.8 | 119.1 | 59.3 | 1,065.1 | 2,330.8 | 5,302.7 | 7,833.5 | 3,902.5 | 1.895 | 562.1 |
| 2034-11-15 | 1,148.1 | 277.4 | 284.9 | 68.1 | 75.0 | 150.6 | 75.0 | 1,072.5 | 2,398.9 | 5,385.2 | 7,984.1 | 3,977.5 | 2.076 | 516.6 |
| 2035-11-15 | 1,159.8 | 284.5 | 292.2 | 61.5 | 76.9 | 146.1 | 72.8 | 1,086.5 | 2,460.4 | 5,469.8 | 8,130.2 | 4,050.3 | 2.274 | 477.7 |
| 2036-11-15 | 1,186.1 | 290.8 | 298.6 | 54.2 | 78.6 | 140.7 | 70.1 | 1,115.6 | 2,514.7 | 5,556.2 | 8,270.8 | 4,120.4 | 2.492 | 447.7 |

# O2 — Cost-led plateau

Pricing approximately offsets unit stagnation; synergies preserve margins but do not restart strong demand. Period-one owner cash is:

`$688.6 + $221.4 − $189.0 − (−$29.7) − $108.0 + $22.9 = $665.5m D`.

### Income and channel schedule

| End | W price/volume | Wholesale | R price/volume | Retail | Revenue | GM | Gross profit | OM | Operating income | SBC | Interest | Tax rate | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 0.0%/0.0% | 2,610.0 | 0.0%/0.0% | 2,790.0 | 5,400.0 | 34.0% | 1,836.0 | 18.5% | 999.0 | 81.0 | 179.3 | 16.0% | 131.2 | 688.6 |
| 2028-11-15 | 2.0%/-2.0% | 2,609.0 | 2.0%/-1.0% | 2,817.3 | 5,426.3 | 34.5% | 1,872.1 | 19.0% | 1,031.0 | 81.4 | 192.7 | 16.5% | 138.3 | 700.0 |
| 2029-11-15 | 2.0%/-0.5% | 2,647.8 | 2.0%/0.0% | 2,873.7 | 5,521.5 | 35.0% | 1,932.5 | 19.5% | 1,076.7 | 82.8 | 203.8 | 17.0% | 148.4 | 724.5 |
| 2030-11-15 | 2.0%/0.0% | 2,700.8 | 2.0%/0.5% | 2,945.8 | 5,646.6 | 35.0% | 1,976.3 | 19.5% | 1,101.1 | 84.7 | 212.4 | 17.5% | 155.5 | 733.2 |
| 2031-11-15 | 2.0%/0.0% | 2,754.8 | 2.0%/0.5% | 3,019.8 | 5,774.6 | 34.8% | 2,009.5 | 19.3% | 1,114.5 | 86.6 | 213.6 | 18.0% | 162.2 | 738.7 |
| 2032-11-15 | 2.0%/0.0% | 2,809.9 | 2.0%/0.2% | 3,086.3 | 5,896.2 | 34.5% | 2,034.2 | 19.0% | 1,120.3 | 88.4 | 215.8 | 18.0% | 162.8 | 741.6 |
| 2033-11-15 | 2.0%/0.0% | 2,866.1 | 2.0%/0.0% | 3,148.0 | 6,014.1 | 34.2% | 2,056.8 | 18.8% | 1,130.7 | 90.2 | 218.0 | 18.0% | 164.3 | 748.4 |
| 2034-11-15 | 2.0%/0.0% | 2,923.4 | 2.0%/0.0% | 3,211.0 | 6,134.4 | 34.0% | 2,085.7 | 18.5% | 1,134.9 | 92.0 | 220.1 | 18.0% | 164.7 | 750.1 |
| 2035-11-15 | 2.0%/0.0% | 2,981.9 | 2.0%/0.0% | 3,275.2 | 6,257.1 | 34.0% | 2,127.4 | 18.3% | 1,145.1 | 93.9 | 223.2 | 18.0% | 165.9 | 756.0 |
| 2036-11-15 | 2.0%/0.0% | 3,041.5 | 2.0%/0.0% | 3,340.7 | 6,382.2 | 34.0% | 2,170.0 | 18.2% | 1,161.6 | 95.7 | 226.3 | 18.0% | 168.4 | 766.9 |

### Owner cash and operating balance sheet

| End | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Operating NWC | Net long assets | Invested capital | End debt | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 688.6 | 221.4 | 189.0 | -29.7 | 108.0 | 45.9 | 22.9 | 665.5 | 2,106.0 | 4,727.0 | 7,033.0 | 3,503.7 | 1.096 | 607.5 |
| 2028-11-15 | 700.0 | 222.5 | 217.1 | -71.1 | 97.7 | 21.1 | 10.5 | 689.4 | 2,034.9 | 4,819.2 | 7,054.1 | 3,514.2 | 1.200 | 574.3 |
| 2029-11-15 | 724.5 | 220.9 | 220.9 | -19.5 | 71.8 | 52.3 | 26.0 | 698.3 | 2,015.4 | 4,891.0 | 7,106.4 | 3,540.3 | 1.315 | 531.0 |
| 2030-11-15 | 733.2 | 220.2 | 214.6 | -10.8 | 56.5 | 40.0 | 19.9 | 713.1 | 2,004.5 | 4,941.8 | 7,146.4 | 3,560.2 | 1.441 | 494.9 |
| 2031-11-15 | 738.7 | 219.4 | 219.4 | 16.6 | 57.7 | 74.3 | 37.0 | 701.4 | 2,021.1 | 4,999.6 | 7,220.7 | 3,597.2 | 1.579 | 444.4 |
| 2032-11-15 | 741.6 | 224.1 | 224.1 | 13.1 | 59.0 | 72.1 | 35.9 | 705.5 | 2,034.2 | 5,058.5 | 7,292.7 | 3,633.1 | 1.729 | 407.9 |
| 2033-11-15 | 748.4 | 222.5 | 222.5 | 10.6 | 60.1 | 70.8 | 35.2 | 712.9 | 2,044.8 | 5,118.7 | 7,363.5 | 3,668.4 | 1.895 | 376.2 |
| 2034-11-15 | 750.1 | 227.0 | 227.0 | 40.9 | 61.3 | 102.2 | 50.9 | 698.8 | 2,085.7 | 5,180.0 | 7,465.7 | 3,719.3 | 2.076 | 336.6 |
| 2035-11-15 | 756.0 | 231.5 | 231.5 | 41.7 | 62.6 | 104.3 | 52.0 | 703.6 | 2,127.4 | 5,242.6 | 7,570.0 | 3,771.2 | 2.274 | 309.4 |
| 2036-11-15 | 766.9 | 236.1 | 236.1 | 42.5 | 63.8 | 106.4 | 53.0 | 713.6 | 2,170.0 | 5,306.4 | 7,676.4 | 3,824.2 | 2.492 | 286.4 |

# O3 — Channel contraction

Units contract before stabilizing; customer power, utilization and mix keep margins below the historical adjusted range. Period-one owner cash is:

`$475.5 + $207.1 − $151.5 − (−$65.2) − $75.8 − $22.4 = $498.0m D`.

### Income and channel schedule

| End | W price/volume | Wholesale | R price/volume | Retail | Revenue | GM | Gross profit | OM | Operating income | SBC | Interest | Tax rate | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 0.0%/0.0% | 2,350.0 | 0.0%/0.0% | 2,700.0 | 5,050.0 | 31.0% | 1,565.5 | 15.0% | 757.5 | 70.7 | 191.4 | 16.0% | 90.6 | 475.5 |
| 2028-11-15 | 1.0%/-6.0% | 2,231.1 | 1.0%/-4.0% | 2,617.9 | 4,849.0 | 30.0% | 1,454.7 | 14.0% | 678.9 | 67.9 | 214.4 | 17.0% | 79.0 | 385.5 |
| 2029-11-15 | 1.5%/-4.5% | 2,162.7 | 1.5%/-3.5% | 2,564.2 | 4,726.8 | 29.5% | 1,394.4 | 13.5% | 638.1 | 66.2 | 233.4 | 18.0% | 72.9 | 331.9 |
| 2030-11-15 | 2.0%/-3.0% | 2,139.7 | 2.0%/-2.0% | 2,563.2 | 4,702.9 | 30.0% | 1,410.9 | 14.0% | 658.4 | 65.8 | 237.9 | 18.5% | 77.8 | 342.7 |
| 2031-11-15 | 2.0%/-1.0% | 2,160.7 | 2.0%/-1.0% | 2,588.3 | 4,749.0 | 30.5% | 1,448.4 | 14.5% | 688.6 | 66.5 | 236.0 | 19.0% | 86.0 | 366.6 |
| 2032-11-15 | 2.0%/0.0% | 2,203.9 | 2.0%/-0.5% | 2,626.8 | 4,830.8 | 31.0% | 1,497.5 | 15.0% | 724.6 | 67.6 | 228.6 | 19.0% | 94.2 | 401.8 |
| 2033-11-15 | 2.0%/0.0% | 2,248.0 | 2.0%/0.0% | 2,679.4 | 4,927.4 | 31.2% | 1,537.3 | 15.2% | 749.0 | 69.0 | 218.8 | 19.0% | 100.7 | 429.5 |
| 2034-11-15 | 2.0%/0.0% | 2,292.9 | 2.0%/0.0% | 2,733.0 | 5,025.9 | 31.3% | 1,573.1 | 15.3% | 769.0 | 70.4 | 219.3 | 19.0% | 104.4 | 445.2 |
| 2035-11-15 | 2.0%/0.0% | 2,338.8 | 2.0%/0.0% | 2,787.6 | 5,126.4 | 31.3% | 1,604.6 | 15.3% | 784.3 | 71.8 | 220.2 | 19.0% | 107.2 | 456.9 |
| 2036-11-15 | 2.0%/0.0% | 2,385.6 | 2.0%/0.0% | 2,843.4 | 5,229.0 | 31.3% | 1,636.7 | 15.3% | 800.0 | 73.2 | 221.1 | 19.0% | 110.0 | 468.9 |

### Owner cash and operating balance sheet

| End | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Operating NWC | Net long assets | Invested capital | End debt | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 475.5 | 207.1 | 151.5 | -65.2 | 75.8 | -45.0 | -22.4 | 498.0 | 2,070.5 | 4,671.6 | 6,942.1 | 3,458.4 | 1.096 | 454.6 |
| 2028-11-15 | 385.5 | 198.8 | 121.2 | -33.9 | 58.2 | -53.3 | -26.6 | 412.2 | 2,036.6 | 4,652.2 | 6,888.8 | 3,431.9 | 1.200 | 343.4 |
| 2029-11-15 | 331.9 | 193.8 | 132.4 | -51.3 | 47.3 | -65.5 | -32.6 | 364.8 | 1,985.3 | 4,638.0 | 6,823.3 | 3,399.2 | 1.315 | 277.4 |
| 2030-11-15 | 342.7 | 188.1 | 141.1 | -57.1 | 47.0 | -57.1 | -28.4 | 371.3 | 1,928.2 | 4,638.0 | 6,766.2 | 3,370.8 | 1.441 | 257.7 |
| 2031-11-15 | 366.6 | 190.0 | 152.0 | -28.6 | 47.5 | -19.1 | -9.5 | 376.2 | 1,899.6 | 4,647.5 | 6,747.1 | 3,361.3 | 1.579 | 238.3 |
| 2032-11-15 | 401.8 | 188.4 | 164.2 | -15.6 | 48.3 | 8.6 | 4.3 | 397.5 | 1,884.0 | 4,671.7 | 6,755.7 | 3,365.5 | 1.729 | 229.8 |
| 2033-11-15 | 429.5 | 192.2 | 172.5 | -11.6 | 49.3 | 18.0 | 9.0 | 420.4 | 1,872.4 | 4,701.2 | 6,773.6 | 3,374.5 | 1.895 | 221.9 |
| 2034-11-15 | 445.2 | 191.0 | 180.9 | -12.8 | 50.3 | 27.4 | 13.6 | 431.4 | 1,859.6 | 4,741.4 | 6,801.0 | 3,388.1 | 2.076 | 207.8 |
| 2035-11-15 | 456.9 | 194.8 | 184.6 | -14.1 | 51.3 | 26.9 | 13.4 | 443.4 | 1,845.5 | 4,782.4 | 6,828.0 | 3,401.6 | 2.274 | 195.0 |
| 2036-11-15 | 468.9 | 198.7 | 188.2 | 36.9 | 52.3 | 78.7 | 39.2 | 429.4 | 1,882.4 | 4,824.3 | 6,906.7 | 3,440.8 | 2.492 | 172.3 |

# O4 — Integration fracture

Retail and Wholesale units contract as service failures persist, followed by a costly repair. Period-one owner cash is:

`$236.2 + $205.8 − $147.0 − $69.3 − $147.0 + $78.5 = $157.1m D`.

### Income and channel schedule

| End | W price/volume | Wholesale | R price/volume | Retail | Revenue | GM | Gross profit | OM | Operating income | SBC | Interest | Tax rate | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 0.0%/0.0% | 2,400.0 | 0.0%/0.0% | 2,500.0 | 4,900.0 | 28.0% | 1,372.0 | 10.0% | 490.0 | 63.7 | 208.8 | 16.0% | 45.0 | 236.2 |
| 2028-11-15 | 0.5%/-8.5% | 2,207.0 | 0.5%/-10.5% | 2,248.7 | 4,455.7 | 25.0% | 1,113.9 | 8.0% | 356.5 | 57.9 | 249.2 | 17.0% | 18.2 | 89.1 |
| 2029-11-15 | 1.0%/-3.0% | 2,162.2 | 1.0%/-4.0% | 2,180.3 | 4,342.5 | 26.0% | 1,129.1 | 9.0% | 390.8 | 56.5 | 281.6 | 18.0% | 19.7 | 89.6 |
| 2030-11-15 | 1.5%/1.5% | 2,227.5 | 1.5%/2.5% | 2,268.4 | 4,495.9 | 28.0% | 1,258.8 | 11.0% | 494.5 | 58.4 | 297.3 | 18.5% | 36.5 | 160.8 |
| 2031-11-15 | 2.0%/2.0% | 2,317.5 | 2.0%/3.0% | 2,383.1 | 4,700.7 | 30.0% | 1,410.2 | 12.5% | 587.6 | 61.1 | 282.2 | 19.0% | 58.0 | 247.3 |
| 2032-11-15 | 2.0%/1.0% | 2,387.5 | 2.0%/2.0% | 2,479.4 | 4,866.9 | 31.0% | 1,508.7 | 14.0% | 681.4 | 63.3 | 267.8 | 19.0% | 78.6 | 335.0 |
| 2033-11-15 | 2.0%/0.5% | 2,447.4 | 2.0%/1.0% | 2,554.3 | 5,001.7 | 31.2% | 1,560.5 | 14.5% | 725.3 | 65.0 | 250.7 | 19.0% | 90.2 | 384.4 |
| 2034-11-15 | 2.0%/0.0% | 2,496.4 | 2.0%/0.5% | 2,618.4 | 5,114.8 | 31.5% | 1,611.2 | 15.0% | 767.2 | 66.5 | 245.2 | 19.0% | 99.2 | 422.9 |
| 2035-11-15 | 2.0%/0.0% | 2,546.3 | 2.0%/0.0% | 2,670.8 | 5,217.1 | 31.5% | 1,643.4 | 15.0% | 782.6 | 67.8 | 246.5 | 19.0% | 101.9 | 434.2 |
| 2036-11-15 | 2.0%/0.0% | 2,597.2 | 2.0%/0.0% | 2,724.2 | 5,321.4 | 31.5% | 1,676.3 | 15.0% | 798.2 | 69.2 | 247.6 | 19.0% | 104.6 | 446.0 |

### Owner cash and operating balance sheet

| End | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Operating NWC | Net long assets | Invested capital | End debt | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 236.2 | 205.8 | 147.0 | 69.3 | 147.0 | 157.5 | 78.5 | 157.1 | 2,205.0 | 4,739.6 | 7,144.6 | 3,559.3 | 1.096 | 143.4 |
| 2028-11-15 | 89.1 | 191.6 | 89.1 | -110.8 | 133.7 | -79.6 | -39.7 | 129.0 | 2,094.2 | 4,770.8 | 7,064.9 | 3,519.6 | 1.200 | 107.5 |
| 2029-11-15 | 89.6 | 186.7 | 130.3 | -96.6 | 108.6 | -44.5 | -22.2 | 111.9 | 1,997.6 | 4,822.9 | 7,020.4 | 3,497.5 | 1.315 | 85.1 |
| 2030-11-15 | 160.8 | 188.8 | 179.8 | -19.4 | 89.9 | 61.6 | 30.7 | 129.9 | 1,978.2 | 4,903.8 | 7,082.0 | 3,528.1 | 1.441 | 90.1 |
| 2031-11-15 | 247.3 | 192.7 | 211.5 | -3.9 | 70.5 | 85.4 | 42.5 | 204.5 | 1,974.3 | 4,993.1 | 7,167.4 | 3,570.7 | 1.579 | 129.5 |
| 2032-11-15 | 335.0 | 194.7 | 194.7 | -27.5 | 48.7 | 21.2 | 10.5 | 324.4 | 1,946.8 | 5,041.8 | 7,188.6 | 3,581.2 | 1.729 | 187.6 |
| 2033-11-15 | 384.4 | 195.1 | 190.1 | 3.9 | 50.0 | 48.9 | 24.4 | 359.8 | 1,950.7 | 5,086.8 | 7,237.5 | 3,605.6 | 1.895 | 189.9 |
| 2034-11-15 | 422.9 | 194.4 | 189.2 | -7.1 | 51.1 | 39.0 | 19.4 | 403.3 | 1,943.6 | 5,132.8 | 7,276.5 | 3,625.0 | 2.076 | 194.3 |
| 2035-11-15 | 434.2 | 198.2 | 193.0 | -13.3 | 52.2 | 33.7 | 16.8 | 417.3 | 1,930.3 | 5,179.8 | 7,310.1 | 3,641.8 | 2.274 | 183.5 |
| 2036-11-15 | 446.0 | 202.2 | 196.9 | 38.6 | 53.2 | 86.5 | 43.1 | 402.6 | 1,968.9 | 5,227.7 | 7,396.6 | 3,684.9 | 2.492 | 161.6 |

# O5 — Control remediation

A material accounting or control finding produces revenue correction, receivables reabsorption, legal expense and several years of repair. Period-one owner cash is:

`$5.1 + $195.3 − $116.3 − $189.3 − $139.5 + $124.4 = −$120.2m D`.

Owners fund negative cash at `r` without share issuance.

### Income and channel schedule

| End | W price/volume | Wholesale | R price/volume | Retail | Revenue | GM | Gross profit | OM | Operating income | SBC | Interest | Tax rate | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 0.0%/0.0% | 2,150.0 | 0.0%/0.0% | 2,500.0 | 4,650.0 | 25.0% | 1,162.5 | 5.0% | 232.5 | 46.5 | 226.3 | 18.0% | 1.1 | 5.1 |
| 2028-11-15 | 0.0%/-15.0% | 1,827.5 | 0.0%/-8.0% | 2,300.0 | 4,127.5 | 20.0% | 825.5 | -2.0% | -82.6 | 41.3 | 288.4 | 19.0% | 0.0 | -371.0 |
| 2029-11-15 | 0.5%/-5.5% | 1,735.6 | 0.5%/-3.5% | 2,230.6 | 3,966.2 | 23.0% | 912.2 | 3.0% | 119.0 | 39.7 | 325.9 | 20.0% | 0.0 | -206.9 |
| 2030-11-15 | 1.0%/2.0% | 1,788.0 | 1.0%/1.0% | 2,275.4 | 4,063.5 | 26.0% | 1,056.5 | 7.0% | 284.4 | 44.7 | 301.7 | 21.0% | 0.0 | -17.2 |
| 2031-11-15 | 1.5%/3.5% | 1,878.4 | 1.5%/2.5% | 2,367.3 | 4,245.7 | 28.0% | 1,188.8 | 10.0% | 424.6 | 50.9 | 282.2 | 22.0% | 31.3 | 111.0 |
| 2032-11-15 | 2.0%/2.0% | 1,954.3 | 2.0%/1.0% | 2,438.8 | 4,393.1 | 30.0% | 1,317.9 | 12.0% | 527.2 | 52.7 | 265.2 | 22.0% | 57.6 | 204.4 |
| 2033-11-15 | 2.0%/1.0% | 2,013.3 | 2.0%/0.5% | 2,500.0 | 4,513.3 | 30.5% | 1,376.6 | 13.0% | 586.7 | 58.7 | 247.0 | 22.0% | 74.7 | 265.0 |
| 2034-11-15 | 2.0%/0.0% | 2,053.5 | 2.0%/0.0% | 2,550.0 | 4,603.6 | 31.0% | 1,427.1 | 14.0% | 644.5 | 59.8 | 246.9 | 22.0% | 87.5 | 310.1 |
| 2035-11-15 | 2.0%/0.0% | 2,094.6 | 2.0%/0.0% | 2,601.0 | 4,695.6 | 31.0% | 1,455.6 | 14.5% | 680.9 | 61.0 | 247.9 | 22.0% | 95.3 | 337.8 |
| 2036-11-15 | 2.0%/0.0% | 2,136.5 | 2.0%/0.0% | 2,653.0 | 4,789.5 | 31.0% | 1,484.8 | 14.5% | 694.5 | 62.3 | 248.9 | 22.0% | 98.0 | 347.5 |

### Owner cash and operating balance sheet

| End | NI | D&A | Capex | WC investment | Other | Net investment | Net borrowing | Owner cash | Operating NWC | Net long assets | Invested capital | End debt | DF | PV owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-15 | 5.1 | 195.3 | 116.3 | 189.3 | 139.5 | 249.8 | 124.4 | -120.2 | 2,325.0 | 4,711.8 | 7,236.8 | 3,605.3 | 1.096 | -109.7 |
| 2028-11-15 | -371.0 | 181.6 | 61.9 | -54.9 | 206.4 | 31.8 | 15.8 | -386.9 | 2,270.1 | 4,798.5 | 7,268.6 | 3,621.1 | 1.200 | -322.4 |
| 2029-11-15 | -206.9 | 174.5 | 79.3 | -207.7 | 158.6 | -144.2 | -71.9 | -134.5 | 2,062.4 | 4,862.0 | 7,124.4 | 3,549.2 | 1.315 | -102.3 |
| 2030-11-15 | -17.2 | 174.7 | 121.9 | -112.0 | 121.9 | -42.9 | -21.4 | 4.3 | 1,950.5 | 4,931.1 | 7,081.5 | 3,527.9 | 1.441 | 3.0 |
| 2031-11-15 | 111.0 | 178.3 | 148.6 | -39.9 | 84.9 | 15.3 | 7.6 | 103.4 | 1,910.6 | 4,986.3 | 7,096.8 | 3,535.5 | 1.579 | 65.5 |
| 2032-11-15 | 204.4 | 180.1 | 166.9 | -65.5 | 65.9 | -12.8 | -6.4 | 210.8 | 1,845.1 | 5,039.0 | 7,084.1 | 3,529.1 | 1.729 | 121.9 |
| 2033-11-15 | 265.0 | 180.5 | 171.5 | -39.8 | 45.1 | -3.7 | -1.8 | 266.8 | 1,805.3 | 5,075.1 | 7,080.4 | 3,527.3 | 1.895 | 140.8 |
| 2034-11-15 | 310.1 | 179.5 | 170.3 | -9.9 | 46.0 | 26.9 | 13.4 | 296.6 | 1,795.4 | 5,111.9 | 7,107.3 | 3,540.7 | 2.076 | 142.9 |
| 2035-11-15 | 337.8 | 178.4 | 173.7 | -11.0 | 47.0 | 31.2 | 15.5 | 322.1 | 1,784.3 | 5,154.2 | 7,138.5 | 3,556.3 | 2.274 | 141.6 |
| 2036-11-15 | 347.5 | 182.0 | 177.2 | 35.7 | 47.9 | 78.8 | 39.3 | 308.0 | 1,820.0 | 5,197.3 | 7,217.3 | 3,595.5 | 2.492 | 123.6 |

# O6 — Creditor restructuring

O6 is valued on the event mechanism rather than a going-concern terminal value. The representative path has `$4.4bn` revenue, no operating profit, 9% cash interest on opening debt, loss of new financing, `$300m` working-capital reabsorption and `$200m` repair/restructuring cash.

| Period ending 2027-11-15 | Amount |
|---|---:|
| Revenue | 4,400.0 |
| Operating income | 0.0 |
| Interest | (313.3) |
| Tax | 0.0 |
| Net income | (313.3) |
| D&A | 176.0 |
| Capex | (66.0) |
| Working-capital investment | (300.0) |
| Other reinvestment | (200.0) |
| Net borrowing | 0.0 |
| **Owner cash** | **(703.3)** |
| PV of pre-event owner cash | (641.9) |
| Common recovery | 0.0 J |
| Unfloored equity value | (641.9) |
| Unfloored per share | $(3.44) |
| **Reported per share after floor** | **$0.00** |

The zero recovery is a judgment, not a sourced liquidation value. A reliable recovery would require secured-claim details, receivables-facility termination economics, inventory liquidation values and brand/intangible appraisals that are not disclosed.

# Terminal economics

Terminal year is the twelve months after November 15, 2036. Revenue grows 2%; operating, D&A, capex, working-capital and other-reinvestment ratios use period-ten levels.

| Item | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| Terminal revenue | 8,015.4 | 6,509.9 | 5,333.5 | 5,427.9 | 4,885.3 |
| Operating margin | 21.5% | 18.2% | 15.3% | 15.0% | 14.5% |
| Tax rate | 18.0% | 18.0% | 19.0% | 19.0% | 22.0% |
| Net income | 1,210.4 | 783.4 | 479.8 | 456.5 | 356.2 |
| D&A | 296.6 | 240.9 | 202.7 | 206.3 | 185.6 |
| Capex | 304.6 | 240.9 | 192.0 | 200.8 | 180.8 |
| Operating NWC | 2,564.9 | 2,213.4 | 1,920.1 | 2,008.3 | 1,856.4 |
| WC investment | 50.3 | 43.4 | 37.6 | 39.4 | 36.4 |
| Other reinvestment | 80.2 | 65.1 | 53.3 | 54.3 | 48.9 |
| Total net investment | 138.5 | 108.5 | 80.3 | 88.2 | 80.4 |
| Net borrowing | 69.0 | 54.1 | 40.0 | 44.0 | 40.0 |
| **Terminal owner cash** | **1,140.9** | **728.9** | **439.5** | **412.2** | **315.9** |
| Reinvestment rate | 9.80% | 11.17% | 12.15% | 13.38% | 14.55% |
| `g / reinvestment rate` | 20.41% | 17.91% | 16.46% | 14.95% | 13.75% |
| Balance-sheet incremental return | 20.01% | 17.56% | 16.14% | 14.66% | 13.48% |
| Terminal invested capital | 8,409.3 | 7,784.9 | 6,987.0 | 7,484.9 | 7,297.7 |
| Equity hurdle | 9.56% | 9.56% | 9.56% | 9.56% | 9.56% |

All terminal returns exceed `r`. The named supporting moat is research’s structural whole-company **cost advantage**: Gildan’s installed vertically integrated yarn, textile, sewing, dyeing and distribution system, which historically produced adjusted RONA of 15.4%–23.1%. The barrier is the installed capital, process integration and time needed to reproduce the network at comparable scale; the benefit is lower manufacturing cost. The erosion channels are sustained underutilization, customer price capture, Asian/CAFTA tariff changes and rival imitation. O3–O5 assume the cost network survives their impairment mechanism; if it does not, their terminal returns and values are overstated.

The manufacturing footprint is described in Gildan’s [2025 AIF, Business Overview and Manufacturing, pp. 11–15](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000006/exhibit993-annualinformati.htm). No brand, network-effect or switching-cost moat is used to support these terminal returns.

## Sensitivities

“Pre-fade ratios” holds period-five growth, margins, D&A, capex, NWC and other-reinvestment ratios through periods six to ten, then applies 2% terminal growth.

| Outcome | `r = 8.56%` | Base `r = 9.56%` | `r = 10.56%` | Pre-fade ratios held |
|---|---:|---:|---:|---:|
| O1 | $74.61 | **$64.55** | $56.84 | $70.00 |
| O2 | 50.87 | **44.36** | 39.36 | 46.68 |
| O3 | 30.57 | **26.66** | 23.67 | 24.18 |
| O4 | 23.39 | **19.86** | 17.18 | 13.23 |
| O5 | 12.94 | **10.34** | 8.39 | 1.98 |
| O6 | $0 floor, $(3.47) unfloored | **$0 floor, $(3.44) unfloored** | $0 floor, $(3.41) unfloored | Not applicable |

# Evidence and limitations

All sources were retrieved November 15, 2026 by approximately 02:24 CST.

- **U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** [2026 table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 13, 2026 row, 10-year column.

- **Aswath Damodaran, NYU Stern, “Equity Risk Premiums.”** [Current page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), “Implied ERP on November 1, 2026,” trailing 12 months with adjusted payout.

- **Gildan Activewear, Q3 2026 news release.** [SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000025/exhibit991q32026newsrelease.htm), pp. 1–5, 12–13; current guidance, Q3 channel results and non-GAAP tax reconciliation.

- **Gildan Activewear, Q3 2026 earnings-call transcript.** [Official transcript](https://gildancorp.com/media/uploads/events/event/transcript/bf26q3_transcript.pdf), pp. 3–5 and 10–12; underlying gross margin, reinvestment timing, synergy visibility, demand, customer replenishment and 2027 commentary.

- **Gildan Activewear, Q3 2026 condensed financial statements.** [SEC Exhibit 99.2](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit992q32026fs.htm), statements of financial position and cash flows; Notes 5, 7–9 and 13–14, pp. 49–69; balance sheet, receivables programs, debt, leases, D&A and capex.

- **Gildan Activewear, Q3 2026 MD&A.** [SEC Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1061894/000106189426000027/exhibit991q32026mda.htm), §§5–9 and 15, pp. 16–34 and 40–47; margin reconciliation, debt rates, covenants, liquidity, litigation and share count.

- **Federal Reserve, “Statement on Longer-Run Goals and Monetary Policy Strategy.”** [January 27, 2026 statement](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf), p. 1; 2% longer-run inflation objective.

The largest model uncertainties are the absence of FY2027 company guidance, lack of retailer floor-set commitments, uncertain receivables-program renewal, no disclosure of post-September valuation-date operating balances, provisional Hanes purchase accounting, and no reliable common-recovery appraisal for O6.

# Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform conversion | 22% | **$64.55** |
| O2 | Cost-led plateau | 39% | **$44.36** |
| O3 | Channel contraction | 18% | **$26.66** |
| O4 | Integration fracture | 11% | **$19.86** |
| O5 | Control remediation | 7% | **$10.34** |
| O6 | Creditor restructuring | 3% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$39.21** |