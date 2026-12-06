# AUR · Stage 05 Refute

**Corrected probability-weighted fair value is $1.28747 per Class A share, down from $1.37862.** Factory Standard falls from $6.89310 to $6.43733 per share. Aurora’s current factory integrations support an advantage during rollout, but the disclosed supplier term and competing fitments do not support a return premium beyond 2036. I also corrected the pre-fade sensitivity and the federal research-credit calculation. The probability weights still sum to 100%.

The valuation date is December 1, 2026. Financial figures are in USD millions except per-share values, per-mile rates and vehicle counts. Primary sources were retrieved December 1, 2026, local time. Financial statement figures are reported, arithmetic and schedules are derived, and commercial forecasts, probabilities and liquidation proceeds are judgments. The independent PowerShell rebuild uses the filed baseline and the stated operating inputs. It imports no prior forecast schedules or valuation functions. The decimal check returned exactly $100 for $121 discounted two years at 10%. [Independent DCF and annual balance-sheet checks](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/05-refute-independent-dcf.ps1)

## Findings and evidence

### R1 · Factory Standard’s terminal return

Aurora’s AUMOVIO agreement covers hardware integration, manufacturing and lifecycle support, with payments per mile. The filed term ends **March 31, 2031**, and the exclusivity periods are limited, with exceptions and early termination triggers. The third amendment preserves the terms it does not expressly modify. Aurora has real lineside integration and co-engineering with Volvo and PACCAR. Volvo also has a live competing fitment on the VNL Autonomous with Waabi, carrying Warp freight with an observer in the driver’s seat. Charger is an example of a carrier working with both Aurora and Kodiak. These facts support an early qualification and deployment advantage. They also show that an OEM or carrier can qualify an alternative while the existing relationship continues. A deployed truck may be costly to switch, but a repeat procurement or replacement cycle gives the customer another opportunity to choose. [Aurora, FY2025 Form 10-K, Item 1A, third-party vehicle and component supply risk](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [Aurora–AUMOVIO, Amendment No. 3, §§1–2](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/a25q4ex1028-strategicpartn.htm) · [Aurora, Q3 2026 shareholder letter, pp. 8–10](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Volvo Group, October 5 Warp deployment, platform and customer operations](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html) · [Kodiak, Charger deployment, Dallas–Laredo service](https://kodiak.ai/news/kodiak-charger-usa-autonomous-trucking-dallas-laredo)

The cited U.S. Auto Parts benchmark is correctly transcribed at **12.41%** after tax and **11.79%** after lease adjustment. The same row shows **8.98%** after both lease and R&D adjustments. These are returns on sector capital already deployed. They do not establish that Aurora can reinvest at a premium after P10. Co-engineering and workflow integration protect some existing deployments. The support for protection at the scale of the future DaaS business ends before the terminal period. The warning-beacon exemption is also available to eligible competitors. I set **`R = r = 9.68%`** for A; the operating margin continues to come from its forecast pricing, costs and scale. B and C already use `R = r`. [Damodaran, *Return on Capital by Sector (US)*, January 2026, Auto Parts row](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html) · [FMCSA, 91 FR 64736–64741, exemption eligibility and conditions](https://www.govinfo.gov/content/pkg/FR-2026-10-09/html/2026-20734.htm)

### R2 and R3 · Fade and federal credit calculations

**R2.** I reproduced the old fade code. It held recurring cash costs and tangible D&A relative to revenue while continuing the scheduled decline in acquired-technology amortization. That let both total D&A and the reported operating margin change after P8. Aurora’s acquisition accounting does support letting the old asset amortize to zero in the base forecast. In the sensitivity alone, I preserved that finite roll-off on the balance sheet and used equivalent recurring D&A to hold **total D&A relative to sales** and the **reported operating margin** at P8. Capex and working capital also stay at their P8 ratios. With the other corrections already applied, the exact freeze moves A’s sensitivity from **$8.05783 to $7.86045**. B and C remain at zero after their floors. [Stage 03 DCF, `Get-Forecast` freeze block](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/03-model-owner-dcf.ps1) · [Aurora, FY2025 Form 10-K, Note 2, Acquired Intangible Assets and Long-Lived Assets](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

**R3.** The model capped the federal research credit at 75% of the remaining regular federal tax. Under the regular-tax branch used in the model, the statutory floor is 25% of liability **above $25,000**. I changed the ceiling to federal tax less `25% × max(federal tax − $0.025m, 0)`, limited by remaining credits. This changes the timing of A’s cash taxes and raises its value by about $0.00000092 per share. It improves the unfloored values of B and C by about $0.00000519 each. Aurora discloses when its historical credits and NOLs **begin** to expire, along with limitations on acquired attributes. The public amounts do not establish the usable remaining vintages beyond P10, so the base model still values only forecast-generated federal losses in the finite post-P10 shield. [26 U.S.C. §38(c)(1), general business credit limit](https://uscode.house.gov/us/usc/119-149/t26/s38/) · [Aurora, FY2025 Form 10-K, Note 11, carryforwards and valuation allowance](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

### Outcomes, scale and funding

**A and B remain distinct.** A depends on repeat series factory programs distributing Aurora’s system across large carrier fleets. B depends on winning business carrier by carrier in a multivendor market, with carriers and OEMs capturing more of the savings. Shared platforms weaken A’s claim to lasting protection, but they can still carry large Aurora factory programs. C is a different business: Aurora earns the haul rate and retains fleet risk. A national owned-fleet expansion would need evidence of a change in strategy or funding beyond the operator-led path already represented by C. D applies where funding fails and common holders claim a residual. I found no company-specific evidence requiring a separate takeover or passenger-autonomy outcome. Aurora’s announced manufacturing work and paid freight support the going concerns, while its nonbinding fleet memoranda and cumulative funding needs support material distress risk. These observations do not justify moving the existing weights. The issuer’s filing and press-release indexes and the dated news check yielded no verified post-valuation-date development affecting those judgments by the research cutoff. [Aurora, Q3 2026 shareholder letter, pp. 3, 8–12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Kodiak, Q3 2026 Form 10-Q, MD&A, business model](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) · [Aurora, filing index](https://ir.aurora.tech/sec-filings) · [Aurora, press-release index](https://ir.aurora.tech/news-events/press-releases)

**A’s revised operating path.** Repeat series factory fitments and firm carrier orders support broad paid DaaS deployment, reaching 64,000 average active trucks in P10. The forecast retains the unit economics conditional on this path, with competitive returns on new capital after P10. **Resolved by** series deliveries and signed fleet orders in 2027–2029, followed by repeat awards, renewals and realized rates through 2031.

**Economics and reinvestment.** A’s incremental EBIT is $0.53 per added revenue dollar from P4 to P5 as revenue rises over a largely fixed development base and direct DaaS cost falls. From P8 to P10, EBIT falls by $0.45 per added revenue dollar as direct cost per paid mile rises from $0.337 to $0.36 and engineering and commercial spending catch up. P10 margins of **25.26% A, 7.89% B and 5.69% C** reconcile to the expense drivers. C’s reported margin rises from P8 partly because legacy amortization ends, while its underlying freight economics fade. Rival deployments and contract credits put pressure on A’s illustrative $0.85 fee. The executed comparable contract redacts prices and minimums, leaving no observed highway rate that better fits the repeat-factory path. The mature other-investment line is the residual needed to reconcile total reinvestment to `g / R × NOPAT`. Its cash amount is included and its asset mix remains a judgment. [Aurora, September Investor Day, slides 22 and 41–44](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Kodiak–Atlas amended master agreement, §16 and service-level agreement §8](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm) · [ATRI, 2026 *Analysis of the Operational Costs of Trucking*, release and 2025 cost results](https://truckingresearch.org/2026/07/new-atri-report-details-accelerating-costs-and-low-profitability-despite-cuts/)

**Financing and working capital.** The filed September balance sheet supports zero funded debt and $17 million of restricted cash, which stays outside excess assets. I reconstructed $850.021739 million of unrestricted liquidity at the valuation date from $1,034 million at September 30, less `62/92 × ($250m guided cash use + $23m estimated award withholding)`. After the $100 million operating reserve, excess assets are **$750.021739 million**. The reserve and the December bridge are estimates. The October ATM prospectus provides up to $1 billion of gross capacity, with actual execution unverified. Peak cumulative owner funding above opening excess is **$2,905 million A, $4,158 million B and $765 million C**. Those are conditional funding requirements under the constant-share convention, with no implied financing commitment. The 30-day filed invoice term supports the working-capital order of magnitude. The mature net ratios of 5.0%, 5.5% and 7.5% still depend on collection, payment and future DaaS billing terms. SBC stays in expenses throughout. The diluted denominator is the October 21 Class A and B total plus 109 million RSUs and 77 million options, or **2,206.447857 million**. No updated all-award count or post-September ATM proceeds were verified. [Aurora, Q3 2026 Form 10-Q, cover, balance sheet, Notes 3, 4, 6 and 10](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, Q3 2026 shareholder letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Aurora, October 28 Form 424B5, cover and offering terms](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001628280-26-067914/auroraoperations-424b5oct2.htm)

## Independent recomputation and corrections

The Treasury Data Center’s December 1 rendering gives **5.06%** for the nominal ten-year par yield. The static views accessible during the check showed earlier snapshots, including the Fed series’ November 30 observation of 4.93%. Damodaran’s December 1 trailing-12-month implied U.S. premium with adjusted payout is **4.62%**. His embedded Treasury input is 4.96%. Stage 03 calls for the Treasury’s separate daily input, yielding **`r = 0.0506 + 0.0462 = 0.0968`**. The P10 discount factor denominator is **2.519268276**. [U.S. Treasury, Data Center, Daily Treasury Par Yield Curve CMT Rates, December 1 rendering, 10-year column](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block) · [Federal Reserve Bank of St. Louis, DGS10, November 30 observation](https://fred.stlouisfed.org/series/DGS10) · [Damodaran, *Equity Risk Premiums*, December 1 update, adjusted-payout series](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text)

The trailing bridge is FY2025 plus the nine months to September 2026 less the comparative nine months. It applies to all four outcomes. Removing the $13 million earnout remeasurement gain and $59 million other income from the trailing net loss yields the $1,005 million operating loss. Average operating invested capital is $838 million, giving historical ROIC of **−119.93%**. The cash-flow working-capital proxy is a source of $18 million and includes broad operating asset and liability movements. It yields a normalized owner-cash-flow proxy of **−$1,056 million** using operating income, D&A, capex and that working-capital proxy. Reported operating cash flow less capex is **−$800 million**, and SBC is a noncash addback in reported operating cash flow. The forecast uses owner cash flow with SBC expensed. [Aurora, FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [Aurora, Q3 2026 Form 10-Q, consolidated statements and Note 4](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, Q3 2025 Form 10-Q, balance sheet and Note 4](https://www.sec.gov/Archives/edgar/data/1828108/000182810825000157/aur-20250930.htm)

| Trailing line | FY2025 | 9M 2026 | 9M 2025 | Recomputed LTM |
|---|---:|---:|---:|---:|
| Revenue | 3 | 6 | 2 | 7 |
| Cost of revenue | 17 | 21 | 11 | 27 |
| R&D | 745 | 609 | 551 | 803 |
| SG&A | 142 | 143 | 103 | 182 |
| Operating income | −901 | −767 | −663 | −1,005 |
| Net income | −816 | −727 | −610 | −933 |
| D&A | 30 | 18 | 17 | 31 |
| SBC | 188 | 160 | 140 | 208 |
| Cash capex | 31 | 92 | 23 | 100 |
| Working-capital investment proxy | −58 | 0 | −40 | −18 |
| Cash from operations | −581 | −554 | −435 | −700 |

**Period 1 and Weigh.** The first annual period ends December 1, 2027. It includes 30/92 of the fourth quarter of 2026 plus 335/365 of calendar 2027. The latest $9 million FY2026 guide less $6 million filed through Q3 gives $3 million of Q4 revenue, equal to the last reported quarter on rounded figures. Stage 03’s $58 million Q4 capex assumption is derived from July’s $150 million budget less $92 million spent through September. It exceeds Q3’s actual $36 million and reflects the fleet ramp. Calendar 2027 revenue is $166.22 million A, $99.73 million B and $40.95 million C, versus the September company illustration of roughly $200 million. The October update moved the 200-truck milestone to February and kept a target of more than 1,000 trucks at the end of 2027. Year-end trucks, average paying trucks and revenue recognized during the year can differ substantially. A’s faster deployment and the slower B and C paths justify retaining the separate P1 forecasts. All P5 and P10 figures stay within 25% of Weigh. B’s largest difference is +22.29% in P5, when $186.91 million of retained TaaS is included alongside $1,036 million of DaaS. [Aurora, Q3 2026 shareholder letter, p. 12](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Aurora, Q2 2026 shareholder letter, p. 15](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000075/aurora26q2shareholderlet.htm) · [Aurora, September Investor Day, slides 40–43](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Stage 02 Weigh, Size](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/02-weigh.md)

| Outcome | Recomputed P1 revenue | Weigh P5 → recomputed P5 | Weigh P10 → recomputed P10 |
|---|---:|---:|---:|
| A | 153.54 | 4,500 → 4,467.64 | 14,000 → 12,934.48 |
| B | 92.51 | 1,000 → 1,222.91 | 4,000 → 4,134.30 |
| C | 38.56 | 160 → 157.50 | 230 → 231.25 |

Owner cash flow is normalized net income to common plus D&A, less capex, working-capital investment and other investment, plus net borrowing. Recomputing this identity and discounting each flow at period end reproduces all four starting values. After the corrections, all 30 annual operating balance sheets reconcile before rounding. In A, the required return change raises P9 and P10 other operating investment from **$303.84m and $546.88m** to **$386.64m and $695.65m**. P10 closing assets are **$4,312.22m**, with **$1,008.41m** of liabilities and **$3,303.81m** of operating equity. [Independent DCF, `-FullSchedule` output](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/05-refute-independent-dcf.ps1)

| Period | A owner cash flow | A PV | B owner cash flow | B PV | C owner cash flow | C PV |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | −1,291.66 | −1,177.66 | −1,205.59 | −1,099.19 | −901.07 | −821.55 |
| 2 | −1,231.74 | −1,023.92 | −1,161.54 | −965.56 | −382.64 | −318.08 |
| 3 | −959.64 | −727.32 | −1,045.90 | −792.70 | −131.63 | −99.77 |
| 4 | −171.50 | −118.51 | −806.15 | −557.07 | −56.48 | −39.03 |
| 5 | 749.03 | 471.91 | −436.06 | −274.73 | −29.79 | −18.77 |
| 6 | 1,800.52 | 1,034.27 | −245.08 | −140.78 | −13.81 | −7.93 |
| 7 | 2,862.86 | 1,499.37 | −7.99 | −4.18 | 0.58 | 0.30 |
| 8 | 2,803.36 | 1,338.62 | 390.03 | 186.24 | 12.61 | 6.02 |
| 9 | 2,274.33 | 990.16 | 298.33 | 129.88 | 12.30 | 5.36 |
| 10 | 1,712.83 | 679.89 | 232.28 | 92.20 | 9.42 | 3.74 |
| **P1–P10 PV** | | **2,966.83** | | **−3,425.89** | | **−1,289.69** |

P10 revenue growth of 3.09% A, 4.91% B and 3.63% C is within two points of `g = 3.00%`. At `R = 9.68%`, all three terminal years reinvest **30.9917% of NOPAT**. I checked that amount against capex less D&A plus working-capital and other investment, and discounted the terminal value from the end of P10. D uses a separate December 2027 recovery. Estimated unrestricted cash of $65.02 million plus $102 million of plant, technology and other proceeds gives $167.02 million against $188 million of claims and costs. Its $20.98 million deficit discounts to $19.13 million, or **−$0.00867 per share before the common equity floor**. The filed liquidity and lease balances anchor the build, while realization and settlement remain judgments. [Aurora, Q3 2026 Form 10-Q, liquidity, other liabilities and leases](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Embark, 2023 merger proxy, Background and Management Liquidation Analysis](https://www.sec.gov/Archives/edgar/data/1827980/000110465923074808/tm2318681-3_defm14a.htm)

| Terminal and equity bridge | A | B | C |
|---|---:|---:|---:|
| Terminal revenue | 13,322.51 | 4,258.33 | 238.19 |
| Terminal EBIT | 3,364.95 | 336.19 | 13.54 |
| Terminal NOPAT and normalized net income | 2,557.36 | 255.51 | 10.29 |
| Terminal capex less D&A | 56.65 | 20.60 | 2.06 |
| Terminal working-capital investment | 19.40 | 6.82 | 0.52 |
| Terminal other investment | 716.52 | 51.76 | 0.61 |
| Terminal net investment | 792.57 | 79.19 | 3.19 |
| Terminal owner cash flow | 1,764.79 | 176.32 | 7.10 |
| Terminal value at P10 | 26,419.01 | 2,639.52 | 106.34 |
| PV of terminal value | 10,486.78 | 1,047.73 | 42.21 |
| PV of P1–P10 owner cash flow | 2,966.83 | −3,425.89 | −1,289.69 |
| PV of finite post-P10 tax shield | 0.00 | 188.08 | 12.99 |
| Excess assets | 750.02 | 750.02 | 750.02 |
| Unfloored common equity | 14,203.63 | −1,440.05 | −484.47 |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The disclosed supplier term ends in 2031 and live competing fitments limit the scope of the qualification barrier supporting A’s 12% post-2036 return. [Aurora FY2025 10-K, Item 1A](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [Volvo, Warp operations](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html) | **Partly confirmed, applied.** The rollout advantage survives and terminal `R` falls to 9.68%. | **−$0.09115364** |
| R2 | Calculation error | The pre-fade sensitivity allowed legacy amortization to change the total D&A ratio and reported margin after P8. [Stage 03 DCF, freeze block](C:/Users/Dylan/projects/company-reports/AUR/AUR-20261202T040156Z-f303/workings/03-model-owner-dcf.ps1) | **Confirmed, applied.** | +$0.00000000 |
| R3 | Calculation error | The regular federal research-credit ceiling omitted the statutory $25,000 threshold. [26 U.S.C. §38(c)(1)](https://uscode.house.gov/us/usc/119-149/t26/s38/) | **Confirmed, applied.** | +$0.00000018 |
| R4 | Assumption | Shared OEM and carrier relationships could collapse A and B into one path if serial factory distribution fails to distinguish how carriers procure the system. [Aurora Q3 2026 shareholder letter, pp. 3, 8–10](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000092/aurora26q3shareholderlet.htm) · [Kodiak Q3 2026 10-Q, business model](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071686/kdk-20260930.htm) | **Rejected.** Factory distribution and carrier-level competitive procurement remain distinct. | — |
| R5 | Assumption | Competing fitments and credits could lower A’s realized fee below $0.85, but the executed comparable agreement redacts the amounts needed to establish a replacement. [Kodiak–Atlas agreement, §16 and service-level agreement §8](https://www.sec.gov/Archives/edgar/data/1853138/000162828026054835/q226ex101xatlasamendedmsa.htm) | **Rejected.** Retain the conditional fee judgment. | — |
| R6 | Assumption | Some historical tax attributes may remain usable after P10, but the filing gives first expiration years and aggregate balances without usable vintages. [Aurora FY2025 10-K, Note 11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) | **Rejected.** Available evidence does not establish an additional realizable amount. | — |

## Workings

These are the independent reproduction of the starting values, before applying the confirmed findings. Unfloored figures are shown in parentheses where the floor binds.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $6.893095 | $6.893095 |
| B | $0.000000 (−$0.652661) | $0.000000 (−$0.652661) |
| C | $0.000000 (−$0.219574) | $0.000000 (−$0.219574) |
| D | $0.000000 (−$0.008669) | $0.000000 (−$0.008669) |
| **Weighted** | **$1.378619** | **$1.378619** |

## Sensitivities

USD per share after the equity floor. The discount-rate cases use 8.68% and 10.68%. For terminal reinvestment, `R` follows `r` in those cases.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $7.66434 | $5.46190 | $6.43733 | $7.86045 |
| B | $0.00000 | $0.00000 | $0.00000 | $0.00000 |
| C | $0.00000 | $0.00000 | $0.00000 | $0.00000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Factory Standard | 20% | $6.43733 |
| B | Competitive Licensing | 35% | $0.00000, unfloored −$0.65266 |
| C | Regional Carrier | 20% | $0.00000, unfloored −$0.21957 |
| D | Financial Distress | 25% | $0.00000, unfloored −$0.00867 |
| **Total** | **Probability-weighted value** | **100%** | **$1.28747** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---|
| R1 | A | 20% → 20% | Base $6.89 → $6.44 |
| R2 | A | 20% → 20% | Pre-fade sensitivity $8.06 → $7.86 |
| R2 | B | 35% → 35% | Pre-fade sensitivity $0.00 → $0.00, unfloored −$0.21 → −$0.44 |
| R2 | C | 20% → 20% | Pre-fade sensitivity $0.00 → $0.00, unfloored −$0.20 → −$0.24 |
| R3 | A | 20% → 20% | Base $6.44 → $6.44, sub-cent increase |
| R3 | B | 35% → 35% | Base $0.00 → $0.00, sub-cent unfloored increase |
| R3 | C | 20% → 20% | Base $0.00 → $0.00, sub-cent unfloored increase |