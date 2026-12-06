# CRWV Refute | 1 December 2026

**Corrected probability-weighted value is $18.78 per Class A share, up from Reinforce’s $15.97.** The independent rebuild reproduced all four Reinforce values before corrections. I removed A’s above-discount-rate terminal return, separated fixed rent from GPU renewal pricing, modeled federal tax depreciation, and eliminated a double count of construction interest. The four Weigh outcomes and probabilities still hold. A is worth **$93.88 per share**. B, C and D remain at the common-equity floor.

## Findings

### Outcomes and moats

A depends on customers repeatedly paying for integrated workflows. B depends on continued purchases of merchant capacity at competitive rates. C depends on buyers shifting enough procurement in-house or contracting directly to shrink CoreWeave’s role. D requires a funding failure that puts creditors in control. IREN’s Microsoft award supports continued outsourcing, while Microsoft’s Maia deployment plan and Anthropic’s direct procurement model support substitution. These paths can share exposure to cheaper compute, tighter credit and delivery delays. For weighting, a funding failure that forces a restructuring belongs to D regardless of the preceding operating path. A strategic sale or a larger third-party hosting business could affect the solvent paths. CoreWeave disclosed one Omni customer, with economics and scale undisclosed, so there is insufficient evidence for a separate outcome. [IREN, November 2025 Form 8-K, Exhibit 99.1, Microsoft agreement](https://www.sec.gov/Archives/edgar/data/1878848/000114036125040072/ef20058139_ex99-1.htm), [Microsoft, October 12 Maia announcement, deployment timetable](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/), [Anthropic, November 2026 prospectus, Business, Infrastructure Strategy](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), [CoreWeave, Q3 call, pp. 5–7][call]

The protection from signed customer reservations ends with their terms or earlier termination, and NVIDIA’s residual order runs through **13 April 2032** subject to delivery and availability. Some landlord leases can secure physical access beyond 2036, but the contracts also obligate CoreWeave to pay for that access. Replication delays at individual energized sites establish a current advantage. They provide limited grounds for assuming excess returns on new capacity after year 10. [CoreWeave, September 2026 10-Q, Notes 2 and 8][q], [CoreWeave, September 2025 Form 8-K, Item 1.01](https://www.sec.gov/Archives/edgar/data/1769628/000176962825000047/crwv-20250909.htm), [Core Scientific, Q3 2026 presentation, slides 9–11][corz]

**R1. A’s 12% marginal return fails the moat test at fleet scale.** The UK CMA documented real cloud switching costs. CoreWeave’s integrated workflow provides a credible mechanism, but Forge uses portable checkpoints, and the acquired Weights & Biases business was immaterial to FY 2025 consolidated results. At A’s period-10 capacity, the modeled $2.15 million yield difference from B amounts to $14.73 billion, about 15% of A revenue, before accounting for differences in workload and hardware mix. The filings aggregate the returns on workflow and infrastructure capital. I independently reproduced DigitalOcean’s **11.92%** benchmark from $156.989 million EBIT, a 24% normalized tax rate, and opening and closing invested capital of $0.859 billion and $1.143 billion. That is a whole-company historical return. DigitalOcean’s later filing also shows how GPU deployment raises depreciation and colocation costs. I retained A’s workflow and margin path and set its terminal \(R\) to **9.55%**, as for B and C. [UK CMA, *Cloud Services Market Investigation Final Decision*, §§6.320–6.323](https://assets.publishing.service.gov.uk/media/688b8891fdde2b8f73469544/final_decision_report.pdf), [CoreWeave, Forge launch, Registry and platform features](https://www.coreweave.com/news/coreweave-forge-launches-turning-the-ai-loop-production-run-into-a-better-model-and-agent), [CoreWeave, FY 2025 10-K, Note 4][k], [DigitalOcean, FY 2025 10-K, statements and Note 9](https://www.sec.gov/Archives/edgar/data/1582961/000158296126000019/docn-20251231.htm), [DigitalOcean, September 2026 10-Q, MD&A, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1582961/000162828026069141/docn-20260930.htm)

### Operating and financing economics

**R2. A and B’s renewal uplift mechanically increased fixed landlord rent.** Core Scientific discloses fixed take-or-pay rent with contractual escalators, and CoreWeave identifies utilities, security and common-area expenses as variable lease costs. The disclosed rent credits affect payment timing. They do not tie fixed rent to the price CoreWeave gets for a GPU contract. I retained the N2 yield uplift and calculated the fixed-rent schedule on pre-uplift revenue, which preserves the original rent dollars for the same capacity. In P3 this removes $342 million of implied extra rent in A and $321 million in B. The lease asset and liability roll forward on the revised rent schedule. [Core Scientific, Q3 2026 presentation, slides 10–11][corz], [CoreWeave, FY 2025 10-K, Note 1, Leases][k], [CoreWeave, September 2026 10-Q, Note 8][q], [CoreWeave, Q3 call, older-fleet repricing and renewals][call]

**R3. Book depreciation overstates cash taxes where U.S. equipment qualifies for immediate expensing.** Section 168(k) allows a permanent 100% first-year deduction for eligible property acquired and placed in service after 19 January 2025. CoreWeave discusses the enacted changes and disclosed a **$1.330 billion PP&E deferred tax liability** at FY 2025. I modeled the difference between book equipment depreciation and federal deductions when qualifying equipment enters service. The judgment inputs are **89% U.S. exposure**, based on the latest physical location of long-lived assets, and eligibility for new domestic technology equipment in the base case. Buildings retain the book depreciation proxy. I estimated the opening book-to-tax basis difference using \(1.330/21\%/(30.557-9.376)=29.9\%\) of the opening technology-equipment basis. This is a proxy because the filing aggregates temporary differences across PP&E and jurisdictions. The federal schedule starts with the filed $4.3 billion NOL and $63 million of credits, uses the 80% annual NOL limit and carries the existing interest-deduction convention. State and foreign tax use the residual 5.31% rate on positive pre-adjustment income, subject to Model’s 0.20% sales floor. No speculative 2026 NOL was added. A’s terminal cash-tax equivalent falls to **$1.349 billion** after all corrections, including a finite **$6.192 billion** tax benefit valued at period 10. At 75% eligibility for the domestic equipment instead of full eligibility, corrected weighted value is **$18.24**. The realized deduction depends on tax ownership, asset classes, geography, elections and sufficient taxable earnings. [IRS, Notice 2026-11, §§2.02, 2.05 and 3.02](https://www.irs.gov/pub/irs-drop/n-26-11.pdf), [IRS, Form 8990 instructions, adjusted taxable income and capitalized interest](https://www.irs.gov/instructions/i8990), [CoreWeave, FY 2025 10-K, Notes 5 and 12][k], [CoreWeave, September 2026 10-Q, Notes 12 and 14][q]

**R4. The model charged capitalized construction interest twice.** Its gross capex includes capitalized construction costs, while it also charged the full modeled cash coupon to net income. The filing reports P&L interest net of capitalized interest and includes construction interest in the historical cost of assets. I kept gross capex and charged the opening-debt coupon once, deducting its estimated capitalized portion from the P&L interest line. FY 2025 capitalized interest of **$182 million** was **2.89%** of average CIP. The nine-month 2026 figure of **$230 million** annualizes to **3.28%** of average CIP. I used **3.0% of average forecast CIP**, including the terminal year. This gives P1 capitalized interest of $257 million, $247 million and $236 million in A, B and C. The opening calendar bridge already uses the reported-interest guidance midpoint. [CoreWeave, FY 2025 10-K, MD&A, Interest Expense and Notes 1 and 5][k], [CoreWeave, September 2026 10-Q, Notes 5 and 10][q], [CoreWeave, Q3 2026 results presentation, p. 16, capex definition](https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Earnings-Presentation-Final.pdf#page=16)

**Funding remains the condition that separates the solvent paths from D.** The filed 2027 principal schedule is **$10.974 billion**. Management reported about **$5 billion** of undrawn committed DDTLs, expected about **$9 billion** of near-term gross customer collections and described 70%–100% loan-to-cost on eligible projects. Model’s P1 net draws are **$23.01 billion, $21.00 billion and $18.90 billion** in A, B and C. They require new project facilities and refinancing alongside customer funding. The credit agreements restrict proceeds, distributions and eligible collateral. Corrected nominal owner contributions in loss years are **$9.14 billion, $39.58 billion and $86.05 billion**. The latter two paths establish why a surviving operating franchise can still be worth zero to current equity under the owner-funding convention. The reported $4.3 billion Meta-linked syndication had no verified executed financing or draw at the cutoff. The December 1 investor event was scheduled for 11:35 a.m. ET, after this audit’s cutoff. The issuer filings and releases available at the cutoff supplied no later outcome-changing disclosure. The funding uncertainty remains in A–C’s conditional access and D’s 20% probability. [CoreWeave, September 2026 10-Q, Note 10 and MD&A, Liquidity][q], [CoreWeave, Q3 call, pp. 2 and 5–7][call], [CoreWeave, August 2026 Form 8-K, Item 1.01, DDTL 5.5](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000357/crwv-20260807.htm), [SEC, CoreWeave submissions record](https://data.sec.gov/submissions/CIK0001769628.json), [CoreWeave, Events & Presentations, December 1 listing](https://investors.coreweave.com/events-and-presentations/)

**R5. D’s waterfall had a unit and timing label error.** Model’s last waterfall row printed **−$28.988 billion**, the undiscounted event-date deficiency, beside text describing the discounted per-share calculation. The independent waterfall gives **$40.016 billion** of proceeds and **$69.005 billion** of priority claims. The event-date deficiency is **−$28.988 billion**, the valuation-date deficiency is **−$24.154 billion**, and the unfloored value is **−$39.46 per share**. The published common recovery of zero holds. Even the gross pooled proceeds fall below filed recourse debt carrying value of $41.600 billion. Project-by-project recoveries, guarantees and the event-date collateral mix could change the allocation among creditors. [Model, D waterfall](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/03-model.md>), [CoreWeave, September 2026 10-Q, balance sheet and Note 10][q]

### Independent checks

All sources were retrieved on **1 December 2026**. Filed and published figures are sourced. Calculations below are derived. The forecast and recovery inputs are judgments unless identified as sourced.

- **Baseline.** I recomputed the September TTM as FY 2025 plus nine months 2026 less nine months 2025. In USD billions, the shared baseline is revenue **9.886**, EBIT **−0.076**, net income **−2.527**, D&A **5.250**, cash capex **27.618**, SBC **0.635**, working-capital investment **−2.846**, acquisitions **0.052** and other investing outlays **1.158**. The working-capital sum uses cash-flow effects of −2.630 receivables, −1.321 prepaids and other operating assets, +0.533 payables and accruals and +6.264 deferred revenue. Cash from operations of **7.197** gives **−20.421** after cash capex. It includes the SBC add-back and is a historical cash-flow check. [CoreWeave, FY 2025 10-K and September 2026 10-Q, operations and cash flows][k] [September filing][q]
- **Constants and balances.** The 30 November Treasury 10-year par yield **4.93%** plus Damodaran’s 1 December adjusted-payout ERP **4.62%** gives exactly **9.55%**. The probabilities sum to 1.00. The cover share counts and Research’s treasury-stock inputs reproduce **612.110 million** diluted shares. **$47.522 billion** of carrying debt and finance leases divided by **$50.625 billion** of book invested capital reproduces \(L=93.8706\%\). The $3 billion operating reserve and private investment haircut produce **$1.362 billion** of excess assets. September restricted cash of $2.282 billion stays in operations. I reproduced the opening invested capital of **$52.682 billion** and opening debt of **$50.604 billion**. The December opening cash and debt bridge remains an estimate. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row and 10-Year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026), [Damodaran, Equity Risk Premiums, December 1 adjusted-payout entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [CoreWeave, September 2026 10-Q, cover, balance sheet and Notes 3, 7, 8, 10 and 11][q]
- **Timing and scale.** The $13.150 billion FY guidance midpoint less $8.314 billion through September implies $4.836 billion in Q4. December is $1.708 billion using the $20.5 billion exit ARR midpoint. P1 includes that month plus eleven months at annualized rates of $29.37 billion, $26.985 billion and $24.00 billion for A, B and C. This requires a further ramp from December. The **$47.628 billion** due for recognition in the first 24 months of September RPO supports the buildout, with renewals and post-cutoff awards required for revenue beyond that contracted amount. P5/P10 revenue is **$73.645/$98.640 billion** in A, **$56.070/$67.130 billion** in B and **$32.035/$27.221 billion** in C. Against Weigh, the differences are **+13.3%/−6.1%, +16.8%/+3.3% and +6.8%/+8.9%**. All are within 25%. [CoreWeave, Q3 outlook presentation, p. 3](https://investors.coreweave.com/files/content_files/CoreWeave-4Q-and-FY2026-Outlook-Presentation-_1_.pdf#page=3), [CoreWeave, September 2026 10-Q, Note 2][q], [Weigh, Size table](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/02-weigh.md>)
- **Margins, reinvestment and the fade.** Corrected period-10 EBIT margins are **16.75%, 12.51% and 13.15%**. From P5 to P10, A and B gain about **$0.44 and $0.81 of EBIT per added revenue dollar**. The unusually high B figure is largely a vintage effect. D&A falls from $31.02 billion to $27.18 billion while revenue grows, and gross spending still reaches 43.05% of P10 sales. In C, EBIT recovers on a shrinking revenue base as the existing fleet depreciates and spending falls. Period-10 growth is **3.01%, 3.01% and 2.93%**, within one point of the respective terminal rates. The period-7 sensitivity locks EBIT margin, capex, D&A and operating working capital to their P7 sales ratios. I checked each lock in periods 8–10 and kept the terminal reinvestment formula in all sensitivities. The sensitivity materially reduces A’s value and leaves B and C below the floor. The evidence supports retaining N4 as a nominal site-cost judgment. The published tariffs and automation evidence cannot resolve 2036 fleet-wide costs. [CoreWeave, September 2026 10-Q, Notes 5 and 8 and MD&A, Cost of Revenue][q], [EIA, September 2026 industrial tariffs, Table 5.6.A](https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a)

## Corrections and valuation bridge

The independent script builds each asset vintage from annual additions and calculates owner cash flow from normalized common net income, net investment and net borrowing. Every annual balance sheet, investment roll-forward and terminal reinvestment identity reconciled. I verified the decimal discounting with $121 over two years at 10% returning $100 and matched ten annual lines across all 30 going-concern periods to Reinforce before applying corrections. [05-refute-independent-valuation.ps1](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/workings/05-refute-independent-valuation.ps1>)

| Corrected calculation, USD billions except ratios | A | B | C |
|---|---:|---:|---:|
| P1 revenue / P1 owner cash flow | 28.631 / −2.040 | 26.445 / −3.279 | 23.708 / −5.048 |
| P10 EBIT / cash tax / common net income | 16.525 / 0.820 / 8.931 | 8.399 / 0.164 / 2.155 | 3.580 / 0.054 / 0.830 |
| P10 invested capital / debt / book equity | 106.780 / 101.386 / 4.776 | 88.174 / 83.921 / 3.635 | 35.659 / 34.625 / 0.416 |
| Terminal \(g\) / \(R\) / reinvestment share | 3.00% / 9.55% / 31.41% | 2.50% / 9.55% / 26.18% | 2.00% / 9.55% / 20.94% |
| P11 NOPAT / net investment / net borrowing | 12.936 / 4.064 / 3.815 | 6.543 / 1.713 / 1.608 | 2.775 / 0.581 / 0.546 |
| P11 D&A / gross capex | 32.966 / 37.230 | 27.859 / 29.712 | 10.481 / 11.017 |
| P11 equivalent cash tax / common net income | 1.349 / 8.658 | 0.164 / 2.221 | 0.056 / 0.852 |
| P11 owner cash flow / terminal value at P10 | 8.408 / 128.374 | 2.116 / 30.018 | 0.817 / 10.818 |
| PV of explicit owner cash flow / terminal value | 4.536 / 51.565 | −25.683 / 12.057 | −57.009 / 4.345 |
| Excess assets | 1.362 | 1.362 | 1.362 |

[q]: https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm
[k]: https://www.sec.gov/Archives/edgar/data/1769628/000176962826000104/crwv-20251231.htm
[call]: https://s205.q4cdn.com/133937190/files/content_files/CoreWeave-3Q26-Transcript-_1_.pdf
[corz]: https://www.sec.gov/Archives/edgar/data/1839341/000183934126000028/q3fy26earningsdeckvfinal.htm

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | Forge portability, the current scale of paid workflow adoption and the scope of DigitalOcean’s benchmark leave A’s company-wide 12% marginal return unsupported. [CoreWeave, Forge launch](https://www.coreweave.com/news/coreweave-forge-launches-turning-the-ai-loop-production-run-into-a-better-model-and-agent), [DigitalOcean, FY 2025 10-K](https://www.sec.gov/Archives/edgar/data/1582961/000158296126000019/docn-20251231.htm) | Confirmed, applied | −$0.10 |
| R2 | Assumption | The renewal uplift increased forecast fixed rent even though the disclosed landlord charges are fixed or escalate by contract. [Core Scientific, Q3 presentation, slides 10–11][corz], [CoreWeave, September 10-Q, Note 8][q] | Confirmed, applied | +$0.20 |
| R3 | Assumption | The forecast used book depreciation for cash tax even though eligible U.S. equipment qualifies for immediate federal expensing and the issuer reports a material PP&E basis difference. [IRS, Notice 2026-11, §§2–3](https://www.irs.gov/pub/irs-drop/n-26-11.pdf), [CoreWeave, FY 2025 10-K, Note 12][k] | Partly confirmed, applied | +$2.30 |
| R4 | Calculation error | The full opening-debt coupon and gross capex both charged the interest capitalized to construction and related equipment. [CoreWeave, FY 2025 10-K, Notes 1 and 5][k], [CoreWeave, September 10-Q, Note 5][q] | Confirmed, applied | +$0.41 |
| R5 | Calculation error | D’s waterfall printed the undiscounted USD-billion deficiency in a row described as a discounted per-share calculation. [Model, D waterfall](<C:/Users/Dylan/projects/company-reports/CRWV/CRWV-20261201T062259Z-4aa9/03-model.md>) | Confirmed, applied | $0.00 |
| R6 | Assumption | The case for merging solvent runoff with restructuring fails because buyers can insource workloads while refinancing and the creditor waterfall determine a separate outcome for common. [Microsoft, Maia deployment](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/), [CoreWeave, September 10-Q, Note 10][q] | Rejected | — |
| R7 | Assumption | Executed facilities support eligible project funding while available evidence leaves consolidated future draws and the proposed Meta-linked transaction conditional. [CoreWeave, September 10-Q, Note 10][q], [CoreWeave, Q3 call, pp. 5–7][call] | Rejected | — |
| R8 | Assumption | Published tariffs and utility disclosures give bounds for A’s revised site-cost path but lack the portfolio-specific costs needed to replace it. [EIA, Table 5.6.A](https://www.eia.gov/electricity/monthly/epm_table_grapher.php?t=epmt_5_6_a), [CoreWeave, September 10-Q, MD&A][q] | Rejected | — |

## Workings

The recomputed column uses Reinforce inputs before corrections. Parentheses show unfloored values where the floor applies.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A | $79.84 | $79.84 |
| B | $0.00 (−$24.02) | $0.00 (−$24.02) |
| C | $0.00 (−$84.98) | $0.00 (−$84.98) |
| D | $0.00 (−$39.46) | $0.00 (−$39.46) |
| **Probability-weighted** | **$15.97** | **$15.97** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $119.72 | $75.36 | $38.61 | $62.05 |
| B | $0.00 (−$16.18) | $0.00 (−$22.48) | $0.00 (−$43.50) | $0.00 (−$67.77) |
| C | $0.00 (−$85.70) | $0.00 (−$81.65) | $0.00 (−$91.03) | $0.00 (−$159.62) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Workflow Franchise | 0.20 | $93.88 |
| B | Independent Supplier | 0.40 | $0.00 |
| C | Contract Runoff | 0.20 | $0.00 |
| D | Creditor Restructuring | 0.20 | $0.00 |
| | **Probability-weighted** | **1.00** | **$18.78** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.20 → 0.20 | $79.84 → $79.33 |
| R2 | A | 0.20 → 0.20 | $79.33 → $80.33 |
| R2 | B | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$24.02 → −$22.95 |
| R3 | A | 0.20 → 0.20 | $80.33 → $91.83 |
| R3 | B | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$22.95 → −$21.99 |
| R3 | C | 0.20 → 0.20 | $0.00 → $0.00, unfloored −$84.98 → −$84.97 |
| R4 | A | 0.20 → 0.20 | $91.83 → $93.88 |
| R4 | B | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$21.99 → −$20.03 |
| R4 | C | 0.20 → 0.20 | $0.00 → $0.00, unfloored −$84.97 → −$83.81 |