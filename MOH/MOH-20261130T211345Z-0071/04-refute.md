# Molina Healthcare | Refute

**Corrected probability-weighted value as of November 30, 2026 is $159.12 per NYSE common share, up $1.84 from $157.28.** Molina’s disclosed Florida Kids premium run rate raises the valuation. Pricing refinancings on the notes’ contractual maturity dates and deferring the working-capital release in Contract Displacement offset part of that increase. The four outcome definitions and probabilities stand.

All sources were retrieved November 30, 2026. Financial amounts are in USD millions except per-share amounts. Filed amounts and management statements are sourced. Reconciliations and valuations are derived. Future margins, refinancing rates, capital release and restructuring recoveries are judgments. The independent PowerShell calculation reads the published driver assumptions and rebuilds the schedules from those inputs and the filings. [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/MOH/MOH-20261130T211345Z-0071/workings/04-refute-recompute.ps1)

## Findings

**Baseline and arithmetic.** FY2025 plus nine months 2026 less nine months 2025 gives the following trailing results. The six operating working-capital changes are receivables +147, prepaids +88, claims payable +126, government settlements −309, accrued and other liabilities +62, and deferred revenue +9. They release $123 million of cash, so working-capital investment is −$123 million. The $93 million MAPD impairment takes trailing EBIT from $172 million reported to $265 million before that charge alone. Molina’s broader adjustment categories give $103 million of adjusted trailing net income, including $47 million of intangible amortization, $42 million of acquisition and integration expense, $93 million of impairment, $21 million of other items and −$52 million of related taxes. The gross $326 million of favorable prior-year claims development is partly offset by corridors and minimum loss ratios. The filings do not quantify the net trailing benefit well enough to make a further normalization. [Molina FY2025 Form 10-K, pp. 42, 56, 59 and Notes 9 and 16](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina September 2026 Form 10-Q, pp. 3, 6, 14 and 25](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [Molina Q3 2026 results, non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm)

| Trailing line | FY2025 | 9M 2026 | 9M 2025 | TTM September 2026 |
|---|---:|---:|---:|---:|
| Revenue | 45,426 | 32,752 | 34,051 | 44,127 |
| Premium | 43,052 | 30,873 | 32,337 | 41,588 |
| Medical costs | 39,488 | 28,429 | 29,352 | 38,565 |
| Operating income | 781 | 334 | 943 | 172 |
| Net income | 472 | 112 | 632 | −48 |
| D&A | 195 | 117 | 151 | 161 |
| Cash capex | 101 | 94 | 102 | 93 |
| SBC | 47 | 85 | 27 | 105 |
| Net acquisition spending | 245 | 0 | 245 | 0 |
| Operating cash flow | −535 | 629 | −237 | 331 |

**Constants and timing.** The Treasury’s November 30 nominal 10-year par yield of 4.93% and Damodaran’s November 1 trailing-12-month adjusted-payout implied U.S. premium of 4.41% sum to \(r=0.0934\) exactly. The probabilities sum to 1.00. Period 1 ends November 30, 2027 and includes December 2026 and January–November 2027, with seasonal claims accounted for in December. The rebuild reproduced all original values and all four original sensitivities to the cent. It independently reconciled equity from the operating assets and liabilities and from retained earnings in all 30 going-concern periods. The largest residual across the corrected runs was approximately \(10^{-24}\) million. The period-10 discount factor is 0.4094579469. [U.S. Treasury, November 2026 Daily Treasury Par Yield Curve, November 30 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611), [Aswath Damodaran, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

**Outcome boundaries and developments.** A covers rate and operating repair on retained access, B covers sustained losses of funded volume or services on retained awards, C requires a material loss of existing access, and D requires financing failure. Where causes overlap, the precedence remains D, C, B, then A. Molina and Elevance both report some Medicaid rate relief while utilization remains elevated. CMS’s optional hold-harmless period through June 30, 2027 changes the timing of some eligibility losses, with states asked to notify CMS by December 11. Federal eligibility and funding changes still support B. The November 20 Texas mandamus decision sent temporary relief back for reconsideration and continued the standstill. A delayed incremental Texas award remains a condition across going concerns. Virginia’s actual reassignment of Molina members supports C’s distinct mechanism. I found no filing, release or ruling dated after November 30 available at the audit cutoff. Molina’s November 24 announcement covered its reporting schedule. [Elevance Q3 2026 call, Medicaid Q&A, pp. 8–9](https://s202.q4cdn.com/665319960/files/content_files/ELV-USQ_Transcript_2026-10-21.pdf#page=8), [CMS State Medicaid Director Letter 26-006, pp. 2–3](https://www.medicaid.gov/federal-policy-guidance/downloads/smd26006.pdf#page=2), [Public Law 119-21, §§71107 and 71115–71120](https://www.govinfo.gov/content/pkg/PLAW-119publ21/html/PLAW-119publ21.htm), [Texas Supreme Court, *In re Cook Children’s Health Plan*, pp. 3–4](https://www.txcourts.gov/media/1463668/251030pc.pdf), [Virginia DMAS, Cardinal Care transition FAQ, PDF p. 4](https://www.dmas.virginia.gov/media/am4elo0h/provider-general-implementation-faq.pdf#page=4), [Molina, SEC filings and releases](https://investors.molinahealthcare.com/financial-information/sec-filings), [Molina, news release index](https://investors.molinahealthcare.com/news-events/news-releases)

**Moats and margin persistence.** Florida’s sole-plan award protects access to the transferred cohort through the expected December 2030 term, subject to termination or rebid. The agency’s transfer from Sunshine State Health Plan to Molina demonstrates that the protection can expire and the book can move. Incumbent assignment protections depend on local rules. CMS’s D-SNP alignment restrictions cover applicable full-benefit dual enrollees and affiliated Medicaid MCO service areas, with transition rules for existing enrollment. Competing plans can qualify, and loss of a Medicaid foothold can weaken the linked Medicare business. The record supports \(R=r=9.34\%\) in A–C. Historical company ROIC of approximately 20.2%, 18.5%, 7.5% and 1.5% in FY2023–25 and the TTM illustrates the rate and cost cycle. Those returns use average invested capital and estimated tax and excess-cash adjustments. The corrected operating margins below stand on the operating drivers in each outcome. [Florida AHCA, CMS Plan Transition, “What Is Changing?” and “What to Expect”](https://ahca.myflorida.com/medicaid/statewide-medicaid-managed-care/2025-2030-smmc-plans/cms-plan-transition.html), [Molina September 2026 Form 10-Q, p. 27](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [CMS §422.514(h) FAQs, pp. 1–4](https://www.cms.gov/files/document/cy-2027-updates-514h-faqs-4-13-2026-clean.pdf), [Molina FY2025 Form 10-K, balance sheets, operating results and Note 8](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina FY2023 Form 10-K, balance sheets and lease note](https://www.sec.gov/Archives/edgar/data/1179929/000117992924000033/moh-20231231.htm)

## Corrections and recomputation

**R1 | Florida premium and medical costs.** The model used $1,000 million in Q4 2026 and $3,850 million in A and C or $3,750 million in B for FY2027. Molina disclosed an estimated $6,000 million annual premium in its 10-K and explicitly included $1,500 million in its fourth-quarter guidance. The state confirmed the October 1 automatic member transfer. I apply those premium amounts across A–C. Keeping Q4 Medicaid premium at $8,850 million, $1,500 million at a 99% medical ratio and $7,350 million at 92.5% give $8,283.75 million of Medicaid medical cost and a 93.60% blended ratio. The Q4 earnings bridge now gives $95.3 million EBIT and $31.4 million normalized net income. For the additional FY2027 premium, I assume approximately break-even direct underwriting before D&A and investment income, using the existing G&A ratios and Molina’s launch commentary. From FY2028, the existing scenario medical-cost and administration curves apply to the larger book. Actual contract margins and statutory capital requirements remain unverified. [Molina FY2025 Form 10-K, p. 40, Growth Initiatives](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Molina Investor Day, May 8, 2026, slide 33](https://investors.molinahealthcare.com/static-files/fb34ad07-0207-4378-8bb1-43a83b0a6e7d#page=33), [Molina October 22, 2026 call, CFO prepared remarks and Florida Q&A](https://earningsapi.io/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22), [Florida AHCA, CMS Plan Transition](https://ahca.myflorida.com/medicaid/statewide-medicaid-managed-care/2025-2030-smmc-plans/cms-plan-transition.html)

**First-period check.** The $42,000 million full-year premium guide less $30,873 million filed through September implies $11,127 million for Q4, versus $10,457 million reported in Q3. The larger Florida contribution implies a larger contraction in the rest of Medicaid within that same Q4 total. The model still estimates October–November cash flow from two-thirds of Q4 net income plus D&A less capex, or $26.9 million, and retains it in operating liquidity. Actual post-balance-sheet movements were unavailable. Guidance implies approximately $10 million GAAP and $27 million adjusted Q4 net income. The corrected normalized result uses forecast expense lines and retains intangible amortization. Calendar FY2027 premium becomes $47,050 million, $45,638 million and $46,889 million in A–C, against management’s preliminary floor of $45,000 million. The retained-book growth and net scope entries remain scenario judgments and account for the higher modeled totals. A’s $334 million FY2027 normalized net income is about $6.76 per share after adding back acquired-intangible amortization for comparison with management’s preliminary adjusted earnings building blocks above $9.50. The difference rests chiefly on the modeled claims ratios and limited initial overhead leverage. [Molina Q3 2026 results, operating results and guidance reconciliation](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000042/moh3q26_er.htm), [Molina November 6 Form 8-K, Item 7.01](https://www.sec.gov/Archives/edgar/data/1179929/000143774926035576/moh20261106_8k.htm), [Molina October 22, 2026 call, CFO FY2027 premium and earnings bridge](https://earningsapi.io/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22)

**R2 | Interest and actual maturities.** The original 5.35% period-2 rate left the June 15, 2028 refinancing out of that period’s interest step. The five filed face amounts are $800, $650, $850, $750 and $750 million at 4.375%, 3.875%, 6.500%, 3.875% and 6.250%, due June 2028, November 2030, February 2031, May 2032 and January 2033. I charge the original coupon until maturity and prorate the replacement rate over the remainder of that period using calendar days. The model’s eventual funding rates of 6.75%, 7.25% and 7.50% in A–C also apply to incremental opening debt. A $21.29 million annual residual reconciles $191.38 million of face-note coupons to the original $212.66 million opening interest estimate. That residual remains an allowance for leases, fees and effective-interest differences. Forecast refinancing rates and the residual remain judgments. [Molina September 2026 Form 10-Q, Note 7, Debt](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

**R3 | Working-capital release in C.** Weigh specified claims runoff and settlement before surplus release. The original model released $210.2 million during the first loss period. After R1 and R2, that release would have been $182.8 million at November 2028, about eleven months after the modeled January loss. At Molina’s Virginia exit, DMAS confirmed that out-of-network claims could still be filed for 365 days from service and documented closeout work continuing after transfer. I retain the modeled $182.8 million as operating liquidity at the end of period 2 and release it in period 3. The amount and annual release date are judgments for a hypothetical contract. C’s period-2 and period-3 owner cash flows become $273.8 million and $317.9 million. [Virginia DMAS, Cardinal Care transition FAQ, PDF p. 4](https://www.dmas.virginia.gov/media/am4elo0h/provider-general-implementation-faq.pdf#page=4), [Virginia DMAS, January 2026 reprocurement implementation report, p. 5, “Closeout of Molina”](https://rga.lis.virginia.gov/Published/2026/RD5/PDF#page=5)

**Operating and funding checks.** P1 owner cash flow reconciles as net income minus net investment plus net borrowing. For A–C the inputs are $333.4/$568.3/$288.8 million, $219.6/$519.6/$264.0 million and $311.5/$573.3/$291.3 million, giving $53.9 million, −$36.0 million and $29.5 million before discounting. B’s shortfall is an owner contribution under the model policy. Its coverage proxy falls to 2.97× after the current revolver’s November 20, 2030 expiry. The agreement’s current 3.00× test uses covenant EBITDA and cash interest on a rolling quarterly basis. Future facility availability and statutory distributions remain uncertain, particularly in B. The $308 million excess-asset estimate uses $608 million of parent cash and investments less a $300 million operating buffer. Subsidiary and restricted liquidity stays in operating capital. Reported dividend capacity without prior approval was $170 million. Financing debt of $3,975 million includes the $25 million current finance-lease estimate, and \(L=3{,}975/7{,}822\). The 52.5 million shares remain an estimate from the 52.2 million cover count and 0.3 million quarterly dilution. The 51.5 million quarterly weighted-average diluted count has a different measurement basis. SBC stays in G&A, and the 25.5% forecast tax rate remains supported by historical effective rates and the federal and state tax disclosures. [Molina September 2026 Form 10-Q, cover, pp. 4 and 30–34 and Notes 3 and 7](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [Molina credit agreement, §1.1 and Article VI](https://www.sec.gov/Archives/edgar/data/1179929/000143774925035866/ex_891066.htm), [Molina FY2025 Form 10-K, Notes 8 and 12](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm)

**Incremental economics and fade.** A’s P1–P3 incremental EBIT is 15.3 cents per dollar of added revenue as Medicaid medical costs fall relative to premiums across the existing book. It slows to 0.9 cents per incremental dollar from P5 to P10 as competitive rate resets and cost growth erode part of the gains. B’s persistent claims burden limits its P10 margin, and C recovers some overhead leverage after attrition and closeout. With P5 margin, capex, D&A and working-capital ratios held, A gains value and B and C lose value, consistent with the direction of their margin paths. P10 premium growth of 3.12%, 2.58% and 2.67% approaches terminal growth of 3.00%, 2.50% and 2.50%. Merely scaling P10 capital ratios would yield $253.0 million, $170.5 million and $173.9 million of terminal-year net reinvestment. The prescribed \((g/R)\times\mathrm{NOPAT}\) instead gives $511.8 million, $169.6 million and $222.1 million. That comparison makes A’s largest terminal valuation dependency explicit. Centene’s near-100% cost ratio on directed payments also shows why gross premium growth can overstate incremental economics. Molina’s plan-level disclosure is insufficient to quantify a further adjustment. [Molina September 2026 Form 10-Q, pp. 24–30](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [Molina FY2025 Form 10-K, Note 2, premium recognition and medical cost corridors](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [Centene Q3 2026 results, p. 7, definition of State-directed Payments](https://filecache.investorroom.com/mr5ir_centene/868/download/CNC_Reports_3Q_2026_Earnings_Results.pdf#page=7)

| Corrected valuation check | A | B | C |
|---|---:|---:|---:|
| P1 premium | 46,838.6 | 45,544.1 | 46,690.8 |
| P1 owner cash flow | 53.9 | −36.0 | 29.5 |
| P5 operating margin | 3.21% | 1.23% | 1.74% |
| P10 operating margin | 2.82% | 1.39% | 1.78% |
| P11 NOPAT | 1,593.3 | 633.8 | 829.8 |
| P11 NOPAT reinvested | 32.12% | 26.77% | 26.77% |
| P11 net investment | 511.8 | 169.6 | 222.1 |
| P11 owner cash flow | 1,055.7 | 283.1 | 438.1 |
| Terminal value at P10 | 16,651.2 | 4,138.2 | 6,404.5 |
| PV of terminal value | 6,818.0 | 1,694.4 | 2,622.4 |
| PV of periods 1–10 | 5,319.6 | 1,101.7 | 1,954.7 |
| Excess assets | 308.0 | 308.0 | 308.0 |

D independently reconciles to $15,652 million of assets less $11,497 million of liabilities, $2,073 million of goodwill and intangibles, $267 million of deferred tax assets, a 35% haircut on $4,388 million of other at-risk assets and $700 million of additional claims, leakage and estate costs. The result is −$420.8 million, or **−$6.13 per share** after three years of discounting, floored at **$0.00**. Sale proceeds and plan-level creditor recoveries remain unverified. The zero floor is the middle-case recovery under these assumptions. [Molina September 2026 Form 10-Q, p. 4, Note 7 and Regulatory Capital and Dividend Restrictions](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm)

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The Florida Kids premium inputs understate management’s disclosed $1,500 million Q4 contribution and $6,000 million annual run rate. [Molina FY2025 Form 10-K, p. 40](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm), [October 22 call, Florida Q&A](https://earningsapi.io/transcripts/molina-healthcare-inc_moh_earnings_call_transcript_2026-10-22) | Confirmed, applied | +$3.3841 |
| R2 | Assumption | The annual blended interest steps miss the timing of coupon changes within periods, including the June 2028 refinancing in period 2. [Molina September 2026 Form 10-Q, Note 7](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm) | Partly confirmed, applied | −$1.5269 |
| R3 | Assumption | The first-year release in C precedes the end of claims runoff under the Virginia contract-loss precedent. [Virginia DMAS, Cardinal Care transition FAQ, PDF p. 4](https://www.dmas.virginia.gov/media/am4elo0h/provider-general-implementation-faq.pdf#page=4) | Partly confirmed, applied | −$0.0172 |
| R4 | Calculation error | A suspected discrepancy in the original discount rate, cash-flow arithmetic, balance sheets, fade or terminal values did not reproduce. [Independent PowerShell recomputation](/C:/Users/Dylan/projects/company-reports/MOH/MOH-20261130T211345Z-0071/workings/04-refute-recompute.ps1) | Rejected | $0.00 |
| R5 | Assumption | The Texas standstill and federal implementation flexibility do not establish a missing outcome or justify revised odds. [Texas Supreme Court, pp. 3–4](https://www.txcourts.gov/media/1463668/251030pc.pdf), [CMS SMD 26-006, pp. 2–3](https://www.medicaid.gov/federal-policy-guidance/downloads/smd26006.pdf#page=2) | Rejected | $0.00 |
| R6 | Assumption | The Florida award and aligned-duals rules do not support a return on new capital above \(r\) beyond period 10. [Molina September 2026 Form 10-Q, p. 27](https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm), [CMS §422.514(h) FAQs, pp. 1–4](https://www.cms.gov/files/document/cy-2027-updates-514h-faqs-4-13-2026-clean.pdf) | Rejected | $0.00 |
| R7 | Assumption | B’s later coverage proxy does not establish a current covenant failure or a binding limit on future refinancing. [Molina credit agreement, §1.1 and Article VI](https://www.sec.gov/Archives/edgar/data/1179929/000143774925035866/ex_891066.htm) | Rejected | $0.00 |

### Workings

The recomputed column uses the original assumptions and precedes R1–R3.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A — Rate Realignment | $232.88 | $232.88 |
| B — Funding Reset | $60.84 | $60.84 |
| C — Contract Displacement | $93.25 | $93.25 |
| D — Financial Restructuring | $0.00 | $0.00 |
| **Probability-weighted value** | **$157.28** | **$157.28** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $276.98 | $206.76 | $198.89 | $264.41 |
| B | $68.03 | $52.18 | $45.99 | $49.01 |
| C | $107.35 | $81.95 | $76.96 | $89.99 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Rate Realignment | 0.55 | $237.06 |
| B | Funding Reset | 0.25 | $59.13 |
| C | Contract Displacement | 0.15 | $93.05 |
| D | Financial Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$159.12** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | A | 0.55 → 0.55 | $232.88 → $238.75 |
| R1 | B | 0.25 → 0.25 | $60.84 → $60.68 |
| R1 | C | 0.15 → 0.15 | $93.25 → $94.55 |
| R2 | A | 0.55 → 0.55 | $238.75 → $237.06 |
| R2 | B | 0.25 → 0.25 | $60.68 → $59.13 |
| R2 | C | 0.15 → 0.15 | $94.55 → $93.16 |
| R3 | C | 0.15 → 0.15 | $93.16 → $93.05 |