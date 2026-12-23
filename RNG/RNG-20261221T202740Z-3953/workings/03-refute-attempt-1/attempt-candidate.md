# RingCentral refutation

**RingCentral’s revised fair value is $58.48 per diluted common share as of December 21, 2026, versus $58.54 in the original model.** The independent rebuild reproduced all seven original values to the cent before corrections. The largest correction was an omitted acquisition liability. The Avaya filing also changed the partner downside from a loss of the existing customer book to a loss of future distribution. The evidence supported keeping all seven probabilities.

The valuation uses NYSE Class A common stock, 87.401901 million diluted common shares, $106.212 million of net excess assets and a 70.289916% opening debt share of invested capital. The cost of equity is \(0.0498+0.0462=0.0960\), using the December 18 Treasury 10-year par yield and Damodaran’s December 1 implied U.S. equity risk premium with trailing-12-month adjusted payout. December 18 was the latest official Treasury observation I could verify for the model’s rate snapshot. Source retrieval date throughout is December 21, 2026. Dollar schedules are in USD millions, except per-share figures. Filed figures are sourced, reconciliations and values are derived, and forecast inputs and probabilities are judgments. [U.S. Treasury, Daily Treasury Par Yield Curve, December 18 row](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) · [Damodaran, Equity Risk Premiums, December 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444) · [RingCentral 2026 proxy, Security Ownership](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000065/rng-20261116.htm) · [RingCentral Q3 2026 Form 10-Q, cover and Note 13](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm)

## Challenge and independent rebuild

I recorded both directions of failure before searching and fixed the independent findings before reading outside valuations. The PowerShell rebuild used the editable operating hypotheses and rebuilt the calendar, unit revenue, expense lines, tax pools, investment, balance sheets and DCF without using the original schedules. For each product it multiplied billable equivalents by realized monthly prices, rebuilt delivery costs by product, and allocated stock compensation and depreciation across the expense lines. It rolled capitalized software and commissions by vintage and checked all 60 annual operating balance sheets and capital bridges. RingCentral reports one operating segment, and realized prices, billable units, native-versus-resold profitability and renewal cohorts remain private. The rebuild checks the calculations and tests those inputs against disclosures and comparables. [RingCentral Q3 2026 Form 10-Q, Notes 2–3 and Item 2](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [Five9 Q3 2026 Form 10-Q, Item 2, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1288847/000128884726000145/fivn-20260930.htm)

**The largest risk to the valuation is terminal financing.** On the corrected forecasts, applying the 70.29% funding share to terminal investment indefinitely while charging interest on the existing modeled debt path gives $66.54 per share. Those debt proceeds and that interest bill imply different leverage paths. The adopted case caps terminal borrowing at 3% of closing debt and charges interest on closing debt. It also raises net investment to 31.25% of terminal NOPAT, including a rise from $29.75m to $219.79m in C. The rise comes from the required 9.60% return on new capital. The credit agreement establishes the present borrowing limits and 2030 maturity. Funding and replacement investment a decade out remain judgments. [RingCentral Credit Agreement, §§7.03 and 7.11–7.12](https://www.sec.gov/Archives/edgar/data/1384905/000138490525000053/rng-20250930x10qxex102.htm) · [RingCentral Q3 2026 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm)

**M1 and M2 still protect some cash flow during the forecast.** RingCX’s standard terms commit customers to minimum seats through the contract term. Complex migrations also require routing, emergency-location and integration work. Portability, interoperability and unavailable gross churn by cohort limit the evidence for a durable price premium. Avaya’s amendment preserves the exclusive qualified route for future sales while RingCentral takes over the existing account book and support. Both protections remain outcome-dependent. No case credits a return above \(r\) after P10. The historical book ROIC check was 0.20% in FY2024 and 10.76% in FY2025. That improvement gives one year around the required return, with results sensitive to expensed investment and a book equity balance affected by buybacks. A’s 24.27% terminal operating margin requires a richer native product mix and lower selling costs. Zoom’s reported 23.1% FY2026 GAAP operating margin gives a scale check, with a different product mix. [RingCentral RingCX Service Attachment, §§2–3](https://assets.ringcentral.com/legal/customer-services-agreements/service-attachment/ringcx/rc/nam/sa-ringcx-rc-us-english.pdf#page=1) · [FCC DA 25-878, ¶¶2–5](https://docs.fcc.gov/public/attachments/DA-25-878A1_Rcd.pdf#page=1) · [RingCentral Q3 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [RingCentral FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231.htm) · [Zoom FY2026 Form 10-K, Item 7](https://www.sec.gov/Archives/edgar/data/1585521/000158552126000030/zm-20260131.htm)

**The outcomes still have distinct causes.** C earns on ordinary migration, A captures additional workflow spend, B loses core seats and pricing to integrated suites, and S retains more core voice business while a CRM or cloud provider captures automation spend. P loses access to new partner sales, T loses customers through a trust shock, and D takes precedence when refinancing fails and common recovery depends on the capital structure. New rival offerings establish mechanisms for B and S. The evidence gives little purchase on the amount of realized seat loss, so their probabilities stay at 0.15 and 0.05. A recession remains a condition within a path. The filings show company revenue growing through the recent period, with the COVID renewal pressure concentrated in parts of enterprise. I found insufficient evidence of repeated sharp sales or margin cycles to impose a separate recurring downturn. [RingCentral FY2025 Form 10-K, Item 7 and consolidated statements](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231.htm) · [RingCentral Q3 2026 Form 10-Q, Item 2](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [RingCentral December 7 Wells Fargo webcast](https://ir.ringcentral.com/events-and-presentations/event-details/default.aspx) · [Microsoft, Teams Phone release notes, October–December](https://techcommunity.microsoft.com/blog/MicrosoftTeamsBlog/whats-new-in-microsoft-teams--october---december-2026/4572650) · [AWS, Amazon Connect Customer A2A announcement](https://aws.amazon.com/about-aws/whats-new/2026/09/Amazon-Connect-Customer-A2A/)

**P1 and the size checks hold up.** The first period ends December 21, 2027. It uses 10/92 of Q4 2026 and 355/365 of FY2027. The FY2026 guide midpoint less nine-month results gives Q4 revenue of $676.247m, close to Q3’s $676.043m. The Q4 margin midpoint is 14.0% versus 8.0% reported in Q3. Lower acquired-intangible amortization and SBC support the direction. The individual P1 margin paths also reflect workflow investment in A, competitive pressure in B and trust costs in T. I corrected the split of guided Q4 expenses without shifting the separately guided stub margin. Every P5 and P10 revenue is within 25% of its research size. [RingCentral Q3 results, Financial Outlook and Table 7](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Third-Quarter-2026-Financial-Results/default.aspx) · [RingCentral Q3 Form 10-Q, statements and Note 3](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm)

| ID | P1 revenue | P1 operating margin | P5 revenue | P5 versus research | P10 revenue | P10 versus research |
|---|---:|---:|---:|---:|---:|---:|
| C | 2,822.52 | 12.40% | 3,452.15 | +1.53% | 4,449.28 | +1.12% |
| A | 2,903.22 | 11.54% | 3,999.76 | −2.44% | 5,888.29 | −1.86% |
| B | 2,707.19 | 8.78% | 2,553.63 | +2.15% | 2,452.85 | +9.02% |
| P | 2,770.01 | 10.47% | 2,891.85 | +3.28% | 3,596.30 | +4.24% |
| S | 2,796.30 | 11.11% | 3,168.05 | +0.57% | 3,770.32 | +1.90% |
| T | 2,723.53 | 8.79% | 2,844.08 | −0.21% | 3,617.87 | +3.37% |

The cash bridge begins with September unrestricted cash of $101.718m, adds 82/92 of derived Q4 free cash flow of $147.398m, and deducts $45.000m of principal, the $1.063m note call premium and $10.632m of dividends. Usable cash is $176.400m before deducting the $65m operating reserve and acquisition claims. The claims are $0.444m current and $2.567m long-term earn-outs plus $2.176m present value for the $2.4m CommunityWFM holdback. I used January 15, 2028 as the holdback payment date and its face amount as the September carrying-value proxy. The August 2026 $4m holdback payment related to a separate acquisition. Daily collections, the December award and buyback roll-forward, specific tax-lot utilization and preferred exit incidence remain unverified. EDGAR, issuer news and the litigation docket yielded no verified outcome-changing release after the valuation snapshot. [RingCentral Q3 Form 10-Q, Notes 3–7 and 11–13](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [RingCentral FY2025 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231.htm) · [RingCentral 2030 note indenture, §3.07](https://www.sec.gov/Archives/edgar/data/1384905/000138490523000043/rng-20230815xxex41xbondind.htm) · [SEC RingCentral filings](https://www.sec.gov/edgar/browse/?CIK=1384905) · [RingCentral news](https://ir.ringcentral.com/news/default.aspx) · [Searle docket and filings](https://docketnexus.com/case/searle-et-al-v-ringcentral-inc--cand-475692/)

## Outside views

| Outside view | Date, basis and comparison | Primary-source test |
|---|---|---|
| **MCH Analysis, $81.69 DCF and $117–$148 upside targets** | October 27 publication, October 26 reference inputs, and October 2027 market targets. The DCF uses five years, 9.0% WACC, 83.924m shares, $4bn year-five sales and 14× final unlevered FCF. Terminal value is 73% of enterprise value. Changing only the share denominator gives $78.44. The scenario blend applies one year of SBC dilution and uses broker-adjusted earnings multiples. The disclosed terminal multiple also links the ostensibly separate valuation methods. | The FY+1 guidance label for $2.8bn sales and $5.03 EPS fails verification. The issuer guided FY2026 sales to $2.650–$2.657bn and adjusted EPS to $5.07–$5.12. MCH’s 3% capex compares with 3.47% actual in FY2025 and 3.86% at the FY2026 guide midpoint. The upside revenue scale is already close to A at P5. [MCH, Parts 3 and 8 and scenario table](https://www.mchanalysis.com/research/rng-research-2026.html) · [RingCentral Q3 results, Outlook and Table 7](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Third-Quarter-2026-Financial-Results/default.aspx) · [RingCentral FY2025 Form 10-K, cash-flow statement](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231.htm) |
| **Needham, $110 target** | October 23 broker call reported by Benzinga. Its price-target horizon is approximately October 2027. A share count, cash-flow bridge and discount rate were unavailable in the public account. | The December CFO discussion confirms enterprise seat and price rationalization into H1 2027 and a stable enterprise NiCE base. More than $400m refers to ARR from customers using paid AI products, including their other subscriptions. The renewal drag is narrower than the annual, companywide price assumption used here. Stronger AI attachment is already A. [Benzinga, Analyst Boosts Forecast](https://www.benzinga.com/trading-ideas/movers/26/10/62565586/ringcentral-targets-stronger-2027-growth-as-ai-adoption-accelerates) · [RingCentral December 7 Wells Fargo webcast](https://ir.ringcentral.com/events-and-presentations/event-details/default.aspx) · [CFO remarks, transcript reproduction, enterprise and contact center](https://www.investing.com/news/transcripts/ringcentral-at-wells-fargo-tmt-summit-ai-adds-lift-to-core-business-93CH-5071660) · [RingCentral November AI release, adoption paragraph](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Wins-Two-Industry-Awards-for-AI-Powered-Customer-Engagement-and-Integrated-Communications/default.aspx) |
| **Morgan Stanley, $22 bear, and MCH, $20.41 structural bear** | Morgan Stanley’s January 2026 document, available as a hosted copy, uses about 5× FY2027 FCF for its bear target. MCH’s October 2027 target combines AI substitution and multiple compression. The public bear schedules give no verified common owner-cash and discount-rate bridge to this run. | Teams Phone’s ability to embed calling in AI agents and AWS’s voice interoperability support the routes in B and S. They provide no measure of cohort loss or realized prices sufficient to move either probability. Morgan Stanley’s January range predates the latest results. Its October target was reported at $91, illustrating how far apart the snapshots are. [Morgan Stanley, Application Software 2026 Outlook, RingCentral Risk Reward](https://www.scribd.com/document/988564925/1-%E8%8B%B1%E6%96%87-MS-Application-Software-2026-Outlook-What-Will-It-Take-to-Overcome-the-AI-Fear-1-16) · [MCH, Anti-Thesis and scenario table](https://www.mchanalysis.com/research/rng-research-2026.html) · [Microsoft, October–December Teams Phone](https://techcommunity.microsoft.com/blog/MicrosoftTeamsBlog/whats-new-in-microsoft-teams--october---december-2026/4572650) · [AWS, Amazon Connect Customer A2A](https://aws.amazon.com/about-aws/whats-new/2026/09/Amazon-Connect-Customer-A2A/) · [Benzinga, Analyst Boosts Forecast](https://www.benzinga.com/trading-ideas/movers/26/10/62565586/ringcentral-targets-stronger-2027-growth-as-ai-adoption-accelerates) |
| **Polen Capital investor letter** | The Q3 2026 holder letter credits stronger results, contact-center momentum and partner expansion. It provides no fair value, forecast horizon, share count or discount rate. | The raised guidance and expanded distribution are verifiable. The report supplies no evidence of incremental product economics beyond the facts already supporting A. I found no public issuer-specific activist short report with a verifiable valuation bridge. [Polen, Q3 2026 Small Growth Commentary, What helped performance](https://www.polencapital.com/insights/commentary/5perspectives-small-growth) · [RingCentral Q2 2026 results, Outlook](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Second-Quarter-2026-Financial-Results/default.aspx) · [NiCE Form 6-K, Exhibit 99.6](https://www.sec.gov/Archives/edgar/data/1003935/000117891326003887/exhibit_99-6.htm) |

## Revised schedules

**P — Partner Pipeline Loss.** Existing Avaya Cloud Office customers and support migrate to RingCentral. In this outcome, the flow of new qualified introductions and resold contact-center wins weakens, with attrition emerging through renewals. Direct sales and native CX replace part of the lost volume at higher selling cost. I moved the hypothetical $45m partner impairment to P3 and retained the previous P5 and P10 scale. P3’s $281.32m book EBIT includes that charge. The capital roll recognizes the write-down separately, so its $4.09m of normalized net investment supports $2.87m of borrowing. I included no immediate cash-tax benefit for the impairment because its tax basis is unknown. **Resolved by** the next NiCE Contact Center renewal decision, with 2027 the working window, and evidence on Avaya and other partner bookings through FY2029. NiCE disclosed a one-year extension of the contact-center arrangement and a separate multiyear RingEX resale agreement. It did not disclose the precise renewal dates or economics. [RingCentral Q3 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [NiCE Form 6-K, Exhibit 99.6](https://www.sec.gov/Archives/edgar/data/1003935/000117891326003887/exhibit_99-6.htm) · [RingCentral FY2025 Form 10-K, Note 3, prior noncash write-down](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231.htm)

| P | Revenue | Cost of sales | R&D | Selling | G&A | Book EBIT | Interest | Cash tax | Net investment | Closing operating capital | Closing debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,770.01 | 692.88 | 342.46 | 1,177.89 | 266.77 | 290.03 | 58.39 | 13.85 | 8.02 | 610.18 | 977.53 |
| 2 | 2,748.22 | 688.00 | 340.84 | 1,159.99 | 262.70 | 296.70 | 59.52 | 13.74 | 3.46 | 613.64 | 979.96 |
| 3 | 2,793.36 | 694.29 | 346.36 | 1,207.21 | 264.18 | 281.32 | 59.78 | 13.97 | 4.09 | 572.73 | 982.84 |
| 4 | 2,842.16 | 701.88 | 351.96 | 1,145.79 | 265.64 | 376.90 | 68.80 | 15.28 | 26.69 | 599.42 | 1,001.60 |
| 5 | 2,891.85 | 707.72 | 357.01 | 1,152.42 | 266.58 | 408.13 | 70.11 | 16.99 | 19.79 | 619.22 | 1,015.52 |
| 6 | 3,016.95 | 728.19 | 369.37 | 1,209.46 | 272.80 | 437.13 | 71.09 | 27.37 | 8.62 | 627.84 | 1,021.57 |
| 7 | 3,144.73 | 753.69 | 383.37 | 1,245.25 | 280.00 | 482.43 | 71.51 | 66.65 | 13.41 | 641.25 | 1,031.00 |
| 8 | 3,277.77 | 780.48 | 398.02 | 1,283.06 | 287.42 | 528.82 | 72.17 | 114.16 | 16.57 | 657.82 | 1,042.65 |
| 9 | 3,457.67 | 820.10 | 418.10 | 1,336.95 | 298.44 | 584.08 | 72.99 | 127.77 | 20.64 | 678.45 | 1,057.15 |
| 10 | 3,596.30 | 851.94 | 433.50 | 1,376.54 | 305.80 | 628.51 | 74.00 | 138.63 | 21.39 | 699.84 | 1,072.19 |

Each cell below shows **common owner cash flow / net borrowing**. P1 includes $0.500m of estimated cash severance across going concerns, based on the disclosed separation agreement and the latest published salary severance figure. The payment is a discrete cash charge outside normalized income. The agreement’s health reimbursement, equity acceleration and precise payroll schedule were unavailable. Applying the prior equity-acceleration estimate separately could duplicate awards already in the dilution and ongoing compensation assumptions. [RingCentral December 11 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000070/rng-20261207.htm) · [RingCentral 2026 proxy, pp. 41–42](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000065/rng-20261116.htm) · [RingCentral Severance Policy, §§2–9](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231xex1019.htm)

| P | C | A | B | P | S | T |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 278.79 / −9.54 | 257.02 / 5.51 | 167.19 / −8.12 | 213.09 / 5.64 | 237.05 / −2.97 | 164.30 / 2.71 |
| 2 | 327.74 / −3.71 | 338.25 / 14.42 | 168.09 / −10.52 | 220.53 / 2.43 | 272.44 / 0.96 | 141.20 / −3.80 |
| 3 | 375.44 / 3.62 | 411.39 / 22.30 | 181.82 / −9.45 | 249.24 / 2.87 | 304.24 / 5.74 | 183.73 / −2.30 |
| 4 | 421.08 / 6.49 | 488.15 / 22.86 | 179.46 / −8.83 | 282.49 / 18.76 | 328.13 / 6.68 | 213.55 / 1.06 |
| 5 | 450.19 / 9.94 | 504.47 / 27.63 | 199.05 / −14.37 | 312.49 / 13.91 | 362.05 / 4.81 | 255.79 / −0.56 |
| 6 | 425.53 / 16.65 | 548.30 / 35.11 | 212.04 / −9.27 | 333.28 / 6.06 | 378.27 / 11.16 | 304.96 / 9.43 |
| 7 | 466.55 / 18.31 | 640.83 / 39.80 | 217.19 / −10.21 | 337.41 / 9.43 | 348.38 / 12.25 | 333.98 / 12.69 |
| 8 | 515.80 / 19.57 | 746.90 / 43.28 | 225.33 / −9.12 | 334.72 / 11.65 | 379.40 / 13.29 | 347.83 / 15.09 |
| 9 | 571.48 / 21.05 | 886.15 / 49.20 | 238.13 / −6.70 | 374.01 / 14.50 | 411.22 / 14.58 | 348.92 / 17.19 |
| 10 | 619.32 / 20.91 | 986.29 / 49.17 | 228.23 / −3.37 | 406.08 / 15.03 | 440.24 / 15.16 | 382.44 / 16.94 |

Add $106.212m of net excess assets to the two present values, deduct the preferred claim and divide by diluted common shares. The full product, investment and capital rolls are in [03-refute-annual.csv](/C:/Users/Dylan/projects/company-reports/RNG/RNG-20261221T202740Z-3953/workings/03-refute-annual.csv).

| ID | P10 EBIT margin | P11 net investment | P11 borrowing | P11 owner cash | PV annual cash | PV terminal | PV preferred deduction |
|---|---:|---:|---:|---:|---:|---:|---:|
| C | 20.46% | 219.79 | 32.26 | 461.47 | 2,625.81 | 2,795.72 | 11.24 |
| A | 24.27% | 344.99 | 38.44 | 732.58 | 3,281.01 | 4,438.16 | 8.45 |
| B | 14.58% | 86.34 | 26.46 | 163.76 | 1,221.33 | 992.12 | 14.31 |
| P | 17.48% | 151.73 | 32.17 | 307.06 | 1,817.65 | 1,860.29 | 12.83 |
| S | 17.79% | 161.89 | 31.61 | 331.61 | 2,070.63 | 2,009.00 | 12.58 |
| T | 16.46% | 143.74 | 31.21 | 290.36 | 1,541.40 | 1,759.08 | 13.00 |

The default waterfall reproduced $797.5m of sale proceeds at 5.5× $145m EBITDA, plus $35m of released cash, against $860m secured, $75m unsecured, $55m other priority, $40m costs and $200m preferred. The unfloored residual is −$397.5m at the P4 event, or −$3.15 per share discounted to today. The common recovery floor still binds. [RingCentral Q3 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [RingCentral Series A certificate, §§5 and 9](https://www.sec.gov/Archives/edgar/data/1384905/000119312521324526/d440055dex31.htm) · [Mitel, Restructuring Emergence FAQs](https://www.mitel.com/about/financial-restructuring)

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| RingCentral becomes the voice and workflow layer for AI even outside its core phone base. | AI remains primarily a phone upsell. | AIR Pro can be sold separately, while incremental AI revenue from those sales is undisclosed. [RingCentral AIR Pro, availability](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Expands-AIR-Pro-to-Deliver-Agentic-AI-Capabilities-Across-Customer-Engagement-Portfolio/default.aspx) | A |
| Carriers and contact-center partners accelerate migrations. | Migration and channel productivity improve gradually. | NiCE added an EX resale route alongside CX resale and RingCentral signed additional wholesale partners. [NiCE Form 6-K, Exhibit 99.6](https://www.sec.gov/Archives/edgar/data/1003935/000117891326003887/exhibit_99-6.htm) · [RingCentral Q3 results, Additional Highlights](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Third-Quarter-2026-Financial-Results/default.aspx) | C or A according to who captures added workflow spending. F9 for a faster independent migration shock. |
| A strategic buyer removes overlapping costs or the tax balance creates early cash. | Standalone cash flows explain the value. | The deferred-tax release is documented. I found no verified transaction or immediate refund. [RingCentral Q3 Form 10-Q, Notes 11–12 and Item 1A](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) | F8, F9 |
| Bundled calling wins renewals, stranding commissions and tightening funding. | Service quality and migration friction protect core seat economics. | Microsoft gives its own and third-party agents access to Teams Phone calling. [Microsoft, Teams Phone release notes](https://techcommunity.microsoft.com/blog/MicrosoftTeamsBlog/whats-new-in-microsoft-teams--october---december-2026/4572650) | B if solvent, D if refinancing fails |
| A CRM or cloud vendor captures usage as automation removes human seats. | AI spending accrues to the communications vendor. | AWS supports voice handoffs to third-party AI agents. [AWS, Connect Customer A2A announcement](https://aws.amazon.com/about-aws/whats-new/2026/09/Amazon-Connect-Customer-A2A/) | S |
| Competitors lower delivery cost per successful interaction, or recurring compensation savings stall. | RingCentral can keep its modeled gross profit and selling efficiency. | Five9 cites third-party and public-cloud delivery costs. RingCentral’s lower SBC ratio remains a management objective. [Five9 Q3 Form 10-Q, Item 2, Cost of Revenue](https://www.sec.gov/Archives/edgar/data/1288847/000128884726000145/fivn-20260930.htm) · [RingCentral Q3 script, p. 9](https://s24.q4cdn.com/639777509/files/doc_financials/2026/q3/Q3-2026-Earnings-Script.pdf#page=9) | S for usage economics, F5 for broader margin pressure |
| New partner referrals dry up while Avaya’s installed accounts transfer. | Partner pipeline and installed accounts decline together. | The June amendment transfers the book and support while preserving exclusivity. [RingCentral Q3 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) | F3, revised P |
| A security or compliance shock becomes permanent procurement exclusion. | Remediation restores retention. | The issuer disclosed affected customer data. Court papers establish allegations, with permanent customer exclusions unverified. [RingCentral July advisory](https://origin-aws78.ringcentral.com/trust-center/security-bulletin.html) · [Searle docket papers](https://docketnexus.com/case/searle-et-al-v-ringcentral-inc--cand-475692/) | T for recovery, D for a financing break, F9 for permanent loss while solvent |
| Lenders supply much more or much less growth funding. | Closing debt and modeled rates can be sustained. | Current facilities mature in 2030 and draw availability depends on covenants. [RingCentral Q3 Form 10-Q, Note 5](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [Credit Agreement, §§7.03 and 7.11–7.12](https://www.sec.gov/Archives/edgar/data/1384905/000138490525000053/rng-20250930x10qxex102.htm) | F4 for solvent funding paths, D for failure |

## Findings

Effects use the probability-weighted outcome prices rounded to cents at each step. The log also shows changes at four decimals where printed values stayed the same.

| ID | Type | Finding and source | Disposition | Signed weighted effect per share |
|---|---|---|---|---:|
| F1 | Calculation error | Add the long-term earn-out and separate CommunityWFM holdback, and map the current earn-out to accrued liabilities. [Q3 Form 10-Q, Notes 4 and 7](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [FY2025 Form 10-K, Note 8](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231.htm) | Confirmed | −$0.0656 |
| F2 | Calculation error | Use $335m economic swap notional through the February 2028 expiry. $285m is the accounting designation. The swap mark stays outside excess assets. [RingCentral Q3 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) | Confirmed | +$0.0000 printed, +$0.0011 at full precision |
| F3 | Assumption | Avaya transfers the installed ACO book and support. The downside chiefly affects future distribution and renewals. [RingCentral Q3 Form 10-Q, Note 3](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) | Partly confirmed | +$0.0036 |
| F4 | Assumption | Terminal leverage and reinvestment drive a material spread. The credit agreement permits testing present borrowing capacity. It supplies no future funding commitment. [RingCentral Credit Agreement, §§7.03 and 7.11–7.12](https://www.sec.gov/Archives/edgar/data/1384905/000138490525000053/rng-20250930x10qxex102.htm) | Rejected as an error | |
| F5 | Assumption | Rival implementations and the limited welcome offer establish contestability. Realized portfolio prices, costs per interaction and customer losses remain private. [Zoomtopia 2026, AI Receptionist](https://news.zoom.com/zoomtopia-2026-workplace/) · [RingCentral six-month offer, eligibility](https://assets.ringcentral.com/legal/terms-and-conditions/6monthsfree.pdf#page=1) | Partly confirmed | |
| F6 | Assumption | RingCX minimums apply in-term. Evidence for a permanent renewal barrier or premium is insufficient. [RingCX Service Attachment, §§2–3](https://assets.ringcentral.com/legal/customer-services-agreements/service-attachment/ringcx/rc/nam/sa-ringcx-rc-us-english.pdf#page=1) · [FCC DA 25-878, ¶¶2–5](https://docs.fcc.gov/public/attachments/DA-25-878A1_Rcd.pdf#page=1) | Partly confirmed | |
| F7 | Calculation error | The forecast dates, P1 revenue bridge and research size tests reconcile independently. [RingCentral Q3 results, Financial Outlook](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Third-Quarter-2026-Financial-Results/default.aspx) | Rejected | |
| F8 | Assumption | Cash timing, equity grants, tax shield realization and preferred exit incidence remain estimates. The filings and rate review yielded no newer inputs verified for the snapshot. [SEC RingCentral filings](https://www.sec.gov/edgar/browse/?CIK=1384905) · [U.S. Treasury, Daily Treasury Rates](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) | Partly confirmed | |
| F9 | Assumption | No verified buyer, permanent solvent trust collapse or distinct migration shock supported another outcome or changed a probability. [RingCentral Q3 Form 10-Q, Item 1A](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) · [Searle docket papers](https://docketnexus.com/case/searle-et-al-v-ringcentral-inc--cand-475692/) | Rejected as an omission | |
| F10 | Outside discrepancy | Secondhand Needham coverage identifies the renewal drag that the CFO confirms. Paid-AI customer ARR measures the broader cohort. [Benzinga, Analyst Boosts Forecast](https://www.benzinga.com/trading-ideas/movers/26/10/62565586/ringcentral-targets-stronger-2027-growth-as-ai-adoption-accelerates) · [RingCentral Wells Fargo webcast](https://ir.ringcentral.com/events-and-presentations/event-details/default.aspx) | Partly confirmed | |
| F11 | Outside discrepancy | MCH’s published model has different shares, capex and terminal treatment. Its FY+1 issuer-guidance label fails verification. [MCH, Parts 3 and 8](https://www.mchanalysis.com/research/rng-research-2026.html) · [RingCentral Q3 results, Financial Outlook and Table 7](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Third-Quarter-2026-Financial-Results/default.aspx) | Confirmed | |
| F12 | Outside discrepancy | The hosted Morgan Stanley research and MCH’s published bear case identify real threats to seat economics. Their quoted prices rely on different forecast dates and valuation multiples. [Morgan Stanley, RingCentral Risk Reward](https://www.scribd.com/document/988564925/1-%E8%8B%B1%E6%96%87-MS-Application-Software-2026-Outlook-What-Will-It-Take-to-Overcome-the-AI-Fear-1-16) · [MCH, Anti-Thesis](https://www.mchanalysis.com/research/rng-research-2026.html) | Partly confirmed | |
| F13 | Outside discrepancy | Aggregated consensus implies higher pretax earnings and lower P1 tax. The annual and quarterly net-income series do not fully add up. [MarketScreener, annual and quarterly Projected Income Statement](https://www.marketscreener.com/quote/stock/RINGCENTRAL-INC-14383012/finances/) · [RingCentral Q3 Form 10-Q, Note 12](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000061/rng-20260930.htm) | Confirmed as a diagnostic | |
| F14 | Calculation error | The noncash partner write-down reduced borrowing through negative investment. Move the book impairment to the capital roll and normalize cash earnings and investment. [RingCentral FY2025 Form 10-K, Note 3](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000021/rng-20251231.htm) | Confirmed | +$0.0054 |
| F15 | Outside discrepancy | Polen’s firsthand investor letter corroborates momentum already in A. It gives no cash-flow forecast or standalone company valuation. [Polen 3Q commentary, What helped performance](https://www.polencapital.com/insights/commentary/5perspectives-small-growth) · [RingCentral Q2 results, Outlook](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Second-Quarter-2026-Financial-Results/default.aspx) | Rejected as an omission | |
| F16 | Calculation error | The filed $59.5m midpoint replaces $66.054m in the Q4 SBC stub input, reducing stub SBC $0.712m. The separately guided total margin fixes total expense for that stub. [RingCentral Q3 results, Financial Outlook and Table 7](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Third-Quarter-2026-Financial-Results/default.aspx) | Confirmed | $0.0000 |
| F17 | Assumption | The filed separation disclosure and most recent policy benefit estimate support $0.500m of P1 cash severance. The definitive benefit breakdown remains pending. [December 11 Form 8-K, Item 5.02](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000070/rng-20261207.htm) · [2026 proxy, pp. 41–42](https://www.sec.gov/Archives/edgar/data/1384905/000138490526000065/rng-20261116.htm) | Partly confirmed | $0.0000 printed, −$0.0050 at full precision |

## Workings

| Outcome | Modeled value | Independently recomputed and corrected value |
|---|---:|---:|
| C | $63.19 | $63.12 |
| A | $89.52 | $89.44 |
| B | $26.43 | $26.38 |
| P | $43.06 | $43.15 |
| S | $47.82 | $47.75 |
| T | $38.89 | $38.83 |
| D | $0.00 | $0.00 |

The editable rebuild and checks are in [03-refute-rebuild.ps1](/C:/Users/Dylan/projects/company-reports/RNG/RNG-20261221T202740Z-3953/workings/03-refute-rebuild.ps1) and [03-refute-tables.ps1](/C:/Users/Dylan/projects/company-reports/RNG/RNG-20261221T202740Z-3953/workings/03-refute-tables.ps1).

## Consensus

P1 and P2 end December 21, 2027 and December 21, 2028. I rebased each annual consensus series by adding 10/92 of the outgoing Q4 and subtracting 10/92 of the incoming Q4. FY2027 consensus inputs were $2,782m revenue and $294m consolidated income, and FY2028 inputs were $2,909m and $377.2m. I inferred Q4 2028 at $750.20m and $122.48m from the annual totals less the published first three quarters. FY2027 quarterly net-income estimates sum to $275.62m versus the $294m annual figure, so the annual series controls and the quarters set only the stubs. The common-income rebase removes the modeled preferred participation and uses the same diluted shares for every EPS line. The weighted model conditions on the 0.96 going-concern probability since D supplies no P1 or P2 income statement. [MarketScreener, Projected Income Statement, annual and quarterly](https://www.marketscreener.com/quote/stock/RINGCENTRAL-INC-14383012/finances/)

| Period | Series | Revenue | Net income to common | EPS |
|---|---|---:|---:|---:|
| 1 | Rebased consensus | 2,778.71 | 289.01 | $3.31 |
| 1 | Weighted model, going concerns | 2,815.71 | 192.33 | $2.20 |
| 1 | Cloud Migration | 2,822.52 | 216.96 | $2.48 |
| 2 | Rebased consensus | 2,904.34 | 369.35 | $4.23 |
| 2 | Weighted model, going concerns | 2,968.52 | 226.89 | $2.60 |
| 2 | Cloud Migration | 3,004.78 | 257.32 | $2.94 |

P1 consensus has $310.96m of implied pretax earnings against $258.62m in the weighted model. Its implied 6.27% book tax rate adds to the gap against the model’s 25% normalized book rate. The DCF separately recognizes cash tax shields. In FY2028 consensus implies about 24.10% tax at the fiscal-year level, so higher anticipated pretax profitability accounts for most of its P2 earnings advantage. The modeled expense paths retain full SBC and include weaker operating outcomes. The aggregator’s EBIT and net-income series use different bases, which limits attribution to individual expense lines. This comparison is diagnostic only. [MarketScreener, annual and quarterly Projected Income Statement](https://www.marketscreener.com/quote/stock/RINGCENTRAL-INC-14383012/finances/) · [RingCentral Q3 results, GAAP to non-GAAP reconciliations](https://ir.ringcentral.com/news/press-release-details/2026/RingCentral-Announces-Third-Quarter-2026-Financial-Results/default.aspx)

## Sensitivities

Every operating path first reaches its peak margin in P10, so holding peak ratios gives the base result. The rate shocks also change \(R\), since \(R=r\) in every going concern. The default floor binds in all four tests.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the peak margin |
|---|---:|---:|---:|---:|
| C | $71.70 | $56.21 | $60.72 | $63.12 |
| A | $102.78 | $78.77 | $86.09 | $89.44 |
| B | $29.46 | $23.86 | $24.69 | $26.38 |
| P | $48.83 | $38.56 | $40.75 | $43.15 |
| S | $53.95 | $42.74 | $45.44 | $47.75 |
| T | $44.15 | $34.53 | $36.59 | $38.83 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | C, A, B, P, S, T | 0.40, 0.25, 0.15, 0.06, 0.05, 0.05 in both calculations | C 63.1892 → 63.1206, A 89.5218 → 89.4407, B 26.4323 → 26.3805, P 43.0606 → 42.9988, S 47.8162 → 47.7520, T 38.8942 → 38.8325 |
| F2 | C, A, B, P, S, T | 0.40, 0.25, 0.15, 0.06, 0.05, 0.05 in both calculations | C 63.1206 → 63.1217, A 89.4407 → 89.4418, B 26.3805 → 26.3816, P 42.9988 → 42.9999, S 47.7520 → 47.7531, T 38.8325 → 38.8337 |
| F3 | P | 0.06 → 0.06 | 42.9999 → 43.0571 |
| F14 | P | 0.06 → 0.06 | 43.0571 → 43.1543 |
| F17 | C, A, B, P, S, T | 0.40, 0.25, 0.15, 0.06, 0.05, 0.05 in both calculations | C 63.1217 → 63.1165, A 89.4418 → 89.4367, B 26.3816 → 26.3765, P 43.1543 → 43.1492, S 47.7531 → 47.7479, T 38.8337 → 38.8285 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| C | Cloud Migration | 0.40 | $63.12 |
| A | Workflow Expansion | 0.25 | $89.44 |
| B | Suite Consolidation | 0.15 | $26.38 |
| P | Partner Pipeline Loss | 0.06 | $43.15 |
| S | Seat Substitution | 0.05 | $47.75 |
| T | Trust Impairment | 0.05 | $38.83 |
| D | Debt Restructuring | 0.04 | $0.00 |

**Weighted fair value is $58.48 per share.** The seven probabilities sum to 1.00 and the prices as printed give $58.4830 before rounding. The full-precision schedules also round to $58.48.

```json
[
  {"name": "Cloud Migration", "probability": 0.40, "fair_value": 63.12},
  {"name": "Workflow Expansion", "probability": 0.25, "fair_value": 89.44},
  {"name": "Suite Consolidation", "probability": 0.15, "fair_value": 26.38},
  {"name": "Partner Pipeline Loss", "probability": 0.06, "fair_value": 43.15},
  {"name": "Seat Substitution", "probability": 0.05, "fair_value": 47.75},
  {"name": "Trust Impairment", "probability": 0.05, "fair_value": 38.83},
  {"name": "Debt Restructuring", "probability": 0.04, "fair_value": 0.00}
]
```