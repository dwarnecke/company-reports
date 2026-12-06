# XOM refutation audit — November 30, 2026

**Corrected probability-weighted fair value is $106.05 per share, up $1.37 from $104.68.** The independent rebuild reproduced all six original values before corrections. Three findings changed the valuation: double-counted capitalized interest, the tax rate applied to December 2026, and a November debt tender omitted from opening cash and debt. The outcomes and their probabilities remain in place.

## Findings and checks

### Original valuation reproduced

I rebuilt sales from the stated segment volumes and price inputs, then independently rolled income, investment, borrowing, cash flow and the operating balance sheet. Only after that rebuild did I compare the results with the model’s schedules. All 50 original going-concern periods reconciled across sales, EBIT, net income, investment, owner cash, discounting and closing balances. The corrected schedules also balance. The [independent PowerShell audit](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/workings/04-refute-audit.ps1) prints the reconciliation and exports the corrected annual schedules.

The November 30 Treasury 10-year nominal par yield was **4.93%**. Damodaran’s November 1 adjusted-payout trailing-12-month premium was **4.41%**. They sum exactly to **9.34%**. The six probabilities sum to **1.00** without rescaling. All source checks were retrieved November 30, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, NYU Stern, November 1 Equity Risk Premiums update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

The common trailing baseline is FY2025 plus nine-month 2026 less nine-month 2025. It reconciles to **$388.232 billion** in sales, **$48.131 billion** in operating income on the model’s definition, and **$40.622 billion** in net income to common. Trailing D&A, cash PP&E, working-capital investment, equity-award amortization and other net investment were **$29.978 billion, $27.625 billion, $4.369 billion, $0.991 billion and $0.831 billion**. The financing cash-flow lines give **negative $6.560 billion** of net borrowing. That yields **$31.215 billion** of historical owner cash using reported earnings. Earnings excluding identified items were **$44.272 billion**, or **$47.877 billion** after also removing estimated timing effects. A normalized trailing owner-cash figure would require aligning impairment adjustments in net income and D&A. The reported D&A line includes impairments. [ExxonMobil, FY2025 Form 10-K, income, cash-flow and equity statements and Note 17](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [ExxonMobil, Q3 2026 Form 10-Q, corresponding statements](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [ExxonMobil, Q3 2026 results, adjusting items](https://investor.exxonmobil.com/company-information/press-releases/detail/1213/exxonmobil-announces-third-quarter-2026-results), [ExxonMobil, Q1 2026 results, Q4 2025 comparative timing effects](https://investor.exxonmobil.com/company-information/press-releases/detail/1204/exxonmobil-announces-first-quarter-2026-results)

### Three findings that change value

**R1 — Capitalized financing interest was charged twice.** The forecast charged 5% on all opening debt and used cash PP&E calibrated to a filed line that includes capitalized interest. ExxonMobil’s accounting policy puts construction interest into PP&E. The supplemental cash-flow disclosures identify **$1.534 billion** in FY2025, **$0.818 billion** in nine-month 2026 and **$1.140 billion** in nine-month 2025. Trailing capitalized cash interest was therefore **$1.212 billion**, or **4.38733%** of trailing cash PP&E. I use that observed ratio to remove the financing component from forecast PP&E inputs before the fade, while retaining the full opening-debt interest charge. The ratio is a forecast proxy because project-level capitalized interest is unavailable. The pre-valuation bridge still uses legacy expensed interest and reported-basis capex. That bridge charged the two components once. [ExxonMobil, FY2025 Form 10-K, Note 1 PP&E policy and Note 17 cash interest paid](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [ExxonMobil, Q3 2026 Form 10-Q, supplementary disclosures below the cash-flow statement](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm)

**R2 — December 2026 received the 2027 operating tax rate.** The standalone Q4 build uses **28%** and the FY2027 build uses **29%**. Period 1 includes December from the first build, but the original calculation taxes its EBIT at the rate from the second build. Applying 28% to December EBIT and 29% to January–November reduces operating tax by **$0.0602 billion** and increases net income to common by **$0.0581 billion**, after the existing minority allocation. The interest tax shield keeps its original rate. [Original model, Period 1 bridge and Tax assumptions](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/03-model.md)

**R3 — The November tender belongs in the opening cash and debt bridge.** The November 23 issuer announcement gives **$1.764557 billion** of accepted principal across four notes and tender consideration that sums to **$1.604991 billion** before interest. Coupon dates and the offer’s 30/360 rule produce **$0.012216 billion** of accrued interest and **$1.617207 billion** of estimated settlement cash. The offer specified cash on hand, expected November 24 settlement and cancellation of purchased notes. I include the expected settlement because that date had passed by the valuation date and no withdrawal was found. A separate settlement confirmation and November carrying amounts remain unavailable. Accepted principal proxies for the debt removed. The cash bridge credits **$0.009646 billion** of post-September interest already reflected in the existing two-month forecast and **$0.000804 billion** of late-November after-tax interest avoided. The resulting reduction to estimated November cash is **$1.606757 billion**. [ExxonMobil, November 23 tender results, accepted amounts and prices table and settlement terms](https://investor.exxonmobil.com/company-information/press-releases/detail/1217/exxonmobil-announces-pricing-terms-expiration-and-results), [Pioneer and Exxon Mobil, Offer to Purchase, Source of Funds and Schedule A](https://www.gbsc-usa.com/exxon/XOM_Tender_Offer_%28November%202026%29-Offer_to_Purchase_%28Final%20Version%29.pdf), [Pioneer 2030 note, interest payment dates](https://www.sec.gov/Archives/edgar/data/1038357/000119312520212064/d70559dfwp.htm), [Pioneer 2031 note, interest payment dates](https://www.sec.gov/Archives/edgar/data/1038357/000119312521022508/d94540dex41.htm), [Exxon 2030 and 2040 notes, fixed-rate payment dates](https://www.sec.gov/Archives/edgar/data/34088/000119312520078352/d851825dex42.htm)

I checked the issuer’s release archive and EDGAR through the audit cutoff on November 30. The tender is relevant because the announced settlement preceded the valuation date. I found no later primary disclosure through the cutoff that supersedes the September operating statements or changes an outcome. [ExxonMobil, newsroom releases](https://corporate.exxonmobil.com/news/news-releases), [SEC EDGAR, ExxonMobil Holdings filing history](https://www.sec.gov/edgar/browse/?CIK=0002115436&owner=include)

### Challenges that did not warrant a change

- **Outcome causes and odds.** C and D yield similar prices but lose different cash flows. Permian inventory deterioration affects development returns and can occur under intact Stabroek terms. D requires a lasting impairment of entitlement or access. Guyana’s new Longtail licence and its clarification of existing cost recovery support the current contract. The audit process and unresolved boundary dispute remain reasons to retain D. E requires permanent impairment of linked Gulf Coast assets. Ordinary spread normalization stays in A and the other operating paths. B requires a viable additional service network, while F requires creditor impairment. More LNG volume and a longer disruption can change individual paths without creating a separate company outcome. The hierarchy still handles overlap, and the evidence supports keeping the existing odds. [Guyana Ministry of Natural Resources, Longtail approval and November fiscal clarification](https://dpi.gov.gy/press-release-gog-approves-eight-petroleum-production-licence-longtail-petroleum-production-licence/), [Guyana Ministry of Natural Resources, cost recovery explanation](https://dpi.gov.gy/press-statement-ministry-clarifies-claims-about-guyanas-oil-share-following-longtail-approval/), [Guyana Embassy in Caracas, November briefing on the pending boundary ruling](https://caracas.mission.gov.gy/news/exxonmobil-guyana-reaffirms-confidence-1899-border-ruling-eyes-future-exploration-north-70), [EIA, Permian longer wells and adoption](https://www.eia.gov/TodayinEnergy/detail.php?id=67984), [LyondellBasell, Houston refinery closure and sale](https://www.lyondellbasell.com/en/who-we-are/updates-events/corporate--financial-news/lyondellbasell-agrees-to-sell-former-refinery-site-in-houston)
- **Moat size, duration and \(R\).** The Guyana licence register shows Liza Phase 1’s initial term ending in **2037**, Payara’s in **2040**, and Uaru’s in **2043**. Those are after period 10 ends in November 2036. The rights have finite lives and renewal risk. The staggered terms support the weigh-stage durability classification. Upstream had **$209.934 billion** of **$305.775 billion** in FY2025 average capital employed, making the surviving upstream barrier material in A, B, C and E. **11.00%** is a judgment consistent with XOM’s **12.7%** FY2024 ROCE and Chevron’s **10.1%** in FY2024 and **11.9%** in FY2023. Their weaker FY2025 returns of **9.3%** and **6.6%** limit confidence in a higher figure. D keeps \(R=r\). Its surviving Gulf Coast integration protects part of the portfolio, and the filings leave a group-wide premium on replacement capital unsupported. Permian automation and longer laterals face rival adoption. OEM qualification protects particular programs and earns no consolidated terminal premium here. [Guyana EITI, 2023 Report, p. 48, petroleum production licence register](https://eiti.org/sites/default/files/GYEITI-2023-Report_31-Dec.pdf?hash=1779184800#page=48), [ExxonMobil, FY2025 Form 10-K, segment capital and corporate ROCE](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [Chevron, FY2025 Form 10-K, Return on Average Capital Employed](https://www.sec.gov/Archives/edgar/data/93410/000009341026000078/cvx-20251231.htm), [ExxonMobil, Permian automated-drilling deployment](https://corporate.exxonmobil.com/locations/united-states/permian-basin/newsroom/2026/technology-and-people-driving-the-next-generation-of-drilling-in-the-permian), [ExxonMobil, Porsche qualification and factory-fill relationship](https://investor.exxonmobil.com/company-information/press-releases/detail/1131/high-performance-partnership-continues)
- **Carbon storage and the margin path.** Rose’s permit is a real entry barrier on that site, with a finite injection period. The statutory capture credit generally runs **12 years** from qualifying equipment placement. A competing CF Industries facility selected Occidental. The modeled B throughput therefore depends on more sites, contracting and customer economics, and remains conditional on B. The group’s \(R\) premium rests on the established business. Separately, A earns **31%** of each incremental sales dollar as EBIT from the FY2025 anchor to period 10. E earns **44%** on that comparison because its additional revenue is smaller after fuel and chemical throughput losses, and its period-10 absolute EBIT remains below A. The modeled consolidated margin rebound in E is consistent with losing lower-margin pass-through sales while retained upstream assets grow. It does not imply recovery of the lost downstream cost advantage. The filings support the direction of those mix effects and leave their future magnitude uncertain. [Railroad Commission of Texas, Rose permit vote](https://www.rrc.texas.gov/news/commissioner-christian-votes-no-on-carbon-capture-permit/), [Railroad Commission of Texas, Rose draft permit, injection term](https://www.rrc.texas.gov/media/uh3ecad5/draft-permit-1.pdf#page=1), [IRS, Form 8933 instructions, credit period](https://www.irs.gov/instructions/i8933), [Occidental, CF Industries Blue Point agreement](https://www.oxy.com/news/news-releases/1pointfive-signs-25-year-sequestration-agreement-with-cf-industries/), [ExxonMobil, Q3 2026 Form 10-Q, segment earnings bridges](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm)
- **Shares, costs, working capital and funding.** The September cover reports **4.079222444 billion** actual shares and the EPS note shows **4.140 billion** as Q3’s weighted denominator. They support the scale of the **4.119876444 billion** constant-share input. An exact valuation-date fully diluted total remains unavailable because the awards proxy is older and includes cash-settled units. The rebuild keeps SBC expensed. Filed September operating NWC was **$9.786 billion**. The forecast range of **2.6%–2.8%** of sales allows for a return toward the FY2025 relationship. October–November derivative collateral and minimum cash remain estimates. The tender’s repurchase yields span approximately **4.87%–5.60%**, supporting retention of the **5%** refinancing judgment. I retained \(L\) from the latest reported balance sheet and applied the tender to opening debt. The rebuilt cases maintain positive annual owner cash. The funding rule therefore has no shareholder shortfall to finance in A–E. [ExxonMobil, Q3 2026 Form 10-Q, cover, EPS, balance sheet and liquidity disclosures](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm), [ExxonMobil, FY2025 Form 10-K, balance sheet and Note 18](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [ExxonMobil, November 23 tender, reference yields and fixed spreads](https://corporate.exxonmobil.com/news/news-releases/2026/1123-exxonmobil-announces-pricing-terms-expiration-and-results-of-cash-tender-offers)

## Corrections applied

Opening debt is now estimated at **$32.594443 billion**, November cash at **$15.435934 billion**, and excess assets at **$6.071166 billion** after the original operating-cash reserve and dividend payable. The opening financing rate remains 5%, \(L\) remains **11.46347%**, and the share count and discount rate are unchanged.

The independent period-1 bridge reproduced **$390.199 billion** in sales and **$52.494 billion** in EBIT. Its Q4 2026 estimate was **$114.027 billion** of sales and **$18.071 billion** of EBIT, compared with the latest quarterly **$110.503 billion** in sales and **$18.758 billion** of EBIT on the same definition. Q4 cash capex of **$8.024 billion** plus the reported **$19.976 billion** through September reproduces **$28.000 billion** on the company guidance basis, inside **$27–29 billion**. The corrected forward cash PP&E figure uses the operating-only basis of R1. The rebuilding and subsequent independent checks apply the year-end timing convention to every cash flow. [ExxonMobil, Q3 2026 Form 10-Q, statements, capex reconciliation and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm)

In corrected period 1, net income is **$39.503499 billion**. Owner cash is **$37.477569 billion** after adding **$27.716667 billion** of D&A, deducting **$28.779414 billion** of operating PP&E and **$1.266333 billion** of other investment, releasing **$0.040838 billion** of working capital and adding **$0.262312 billion** of borrowing. Its present value is **$34.276174 billion**. F’s adjusted realizable assets and claims are **$198.668 billion** and **$231.068 billion**. The unfloored present value is **negative $5.03 per share**, giving zero for common shareholders after the floor.

I independently froze each path’s period-5 EBIT margin, capex, D&A and NWC ratios. The original freeze reruns reproduced the model’s values to the cent. After R1, the corrected pre-fade cash PP&E ratios for A–E are **8.35%, 8.52%, 7.97%, 8.11% and 8.73%**, respectively. The frozen-ratio stress uses those ratios through period 11. The base terminal schedules still use \(g/R\) applied directly to period-11 NOPAT. Neither book equity nor balance-sheet ROIC enters the terminal investment calculation. Amounts below are USD billions except percentages.

| ID | \(g/R\) | P11 NOPAT | P11 net investment | P11 net income | P11 net borrowing | P11 owner cash | Undiscounted terminal | PV periods 1–10 | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 20.45% | 49.521 | 10.129 | 48.087 | 1.161 | 39.119 | 551.743 | 229.374 | 225.916 |
| B | 20.45% | 50.028 | 10.233 | 48.582 | 1.173 | 39.522 | 557.433 | 228.410 | 228.246 |
| C | 15.91% | 39.034 | 6.210 | 37.663 | 0.712 | 32.164 | 423.774 | 207.630 | 173.518 |
| D | 16.06% | 39.905 | 6.409 | 38.523 | 0.735 | 32.849 | 418.998 | 207.137 | 171.562 |
| E | 13.64% | 42.888 | 5.848 | 41.501 | 0.670 | 36.323 | 463.306 | 212.235 | 189.704 |

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Forecast PP&E inherited capitalized cash interest while the income schedule charged full opening-debt interest. [FY2025 Form 10-K, Notes 1 and 17](https://www.sec.gov/Archives/edgar/data/34088/000003408826000045/xom-20251231.htm), [Q3 2026 Form 10-Q, supplemental cash-flow disclosures](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm) | Confirmed, applied | +$1.55 |
| R2 | Calculation error | Period 1 applied the FY2027 tax rate to the December 2026 EBIT drawn from the Q4 build. [Original model, Period 1 bridge and tax assumptions](C:/Users/Dylan/projects/company-reports/XOM/XOM-20261130T211010Z-00c3/03-model.md) | Confirmed, applied | +$0.01 |
| R3 | Assumption | The flat-debt opening bridge omitted a priced pre-valuation tender with $1.765 billion of accepted principal and an expected November 24 settlement. [ExxonMobil, November 23 tender results](https://investor.exxonmobil.com/company-information/press-releases/detail/1217/exxonmobil-announces-pricing-terms-expiration-and-results) | Partly confirmed, applied | −$0.20 |
| R4 | Assumption | The proposed merger of Permian erosion and concession erosion fails because drilling productivity and sovereign entitlement can change independently. [EIA, Permian longer wells](https://www.eia.gov/TodayinEnergy/detail.php?id=67984), [Guyana Ministry of Natural Resources, profit-oil clarification](https://dpi.gov.gy/press-statement-ministry-clarifies-claims-about-guyanas-oil-share-following-longtail-approval/) | Rejected | — |
| R5 | Assumption | The proposed removal of all terminal return premiums on expiry grounds fails because several material Stabroek production licences extend past period 10. [Guyana EITI, 2023 Report, p. 48](https://eiti.org/sites/default/files/GYEITI-2023-Report_31-Dec.pdf?hash=1779184800#page=48) | Rejected | — |
| R6 | Assumption | Rose’s finite permit and competing storage capacity limit B’s economics but leave its conditional multi-site buildout viable. [Railroad Commission of Texas, Rose permit](https://www.rrc.texas.gov/media/uh3ecad5/draft-permit-1.pdf#page=1), [Occidental, Blue Point storage agreement](https://www.oxy.com/news/news-releases/1pointfive-signs-25-year-sequestration-agreement-with-cf-industries/) | Rejected | — |
| R7 | Assumption | The proposed cut to E’s ending group margin based solely on the downstream impairment overlooks the larger upstream profit mix and lower absolute EBIT. [ExxonMobil, Q3 2026 Form 10-Q, segment earnings bridges](https://www.sec.gov/Archives/edgar/data/2115436/000211543626000020/xom-20260930.htm) | Rejected | — |

## Workings

Recomputed values in this table use the original assumptions, before applying R1–R3.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Integrated Renewal | $110.59 | $110.59 |
| B — Carbon Network | $110.90 | $110.90 |
| C — Acreage Advantage Erodes | $92.66 | $92.66 |
| D — Concession Erosion | $92.05 | $92.05 |
| E — Integration Advantage Erodes | $97.68 | $97.68 |
| F — Creditor Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$104.68** | **$104.68** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $129.70 | $98.63 | $109.97 | $116.70 |
| B | $130.18 | $98.85 | $110.26 | $115.42 |
| C | $107.29 | $83.75 | $92.76 | $100.69 |
| D | $105.23 | $83.94 | $92.14 | $97.80 |
| E | $113.19 | $88.09 | $97.84 | $96.60 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Renewal | 0.60 | $111.98 |
| B | Carbon Network | 0.10 | $112.32 |
| C | Acreage Advantage Erodes | 0.15 | $93.99 |
| D | Concession Erosion | 0.06 | $93.39 |
| E | Integration Advantage Erodes | 0.08 | $99.03 |
| F | Creditor Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted fair value** | **1.00** | **$106.05** |

## Change log

Effects were calculated on unrounded values. The displayed cents can differ from the sum of individually rounded effects.

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| R1 | A | 0.60 → 0.60 | $110.59 → $112.17 |
| R1 | B | 0.10 → 0.10 | $110.90 → $112.50 |
| R1 | C | 0.15 → 0.15 | $92.66 → $94.18 |
| R1 | D | 0.06 → 0.06 | $92.05 → $93.59 |
| R1 | E | 0.08 → 0.08 | $97.68 → $99.23 |
| R2 | A | 0.60 → 0.60 | $112.17 → $112.18 |
| R2 | B | 0.10 → 0.10 | $112.50 → $112.51 |
| R2 | C | 0.15 → 0.15 | $94.18 → $94.19 |
| R2 | D | 0.06 → 0.06 | $93.59 → $93.60 |
| R2 | E | 0.08 → 0.08 | $99.23 → $99.24 |
| R3 | A | 0.60 → 0.60 | $112.18 → $111.98 |
| R3 | B | 0.10 → 0.10 | $112.51 → $112.32 |
| R3 | C | 0.15 → 0.15 | $94.19 → $93.99 |
| R3 | D | 0.06 → 0.06 | $93.60 → $93.39 |
| R3 | E | 0.08 → 0.08 | $99.24 → $99.03 |