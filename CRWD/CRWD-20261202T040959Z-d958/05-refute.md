# CrowdStrike — Refute

**Corrected probability-weighted value is $29.21 per share, down from $31.56 after Reinforce.** The independent rebuild reproduced all five prior values before corrections. The two largest errors were the omission of capitalized stock compensation from owner cash flow and the treatment of a fixed-dollar component of terminal interest as growing forever. The evidence also supports a smaller terminal return premium in Integrated Platform. All five outcome probabilities remain in place.

## Findings and evidence

**R1 — Capitalized stock compensation fell out of owner cash flow.** The prior model charged P&L SBC, added back D&A and deducted cash capex. This omitted newly capitalized equity compensation from both operating expense and reinvestment. CrowdStrike’s supplemental cash-flow disclosures give **$56.956 million** in FY26 and **$56.859 million / $42.493 million** in the current and comparative nine months. That gives **$71.322 million** trailing, or **5.405852%** of the **$1,319.348 million** trailing P&L SBC estimate. Zscaler capitalized **$39.851 million** in FY26, or **4.848508%** of the **$821.923 million** cash-flow SBC adjustment. Both ratios are derived. I charge the incremental cost as incurred, apply the ratios by forecast revenue mix to the modeled SBC, and keep cash capex separate. This is an economic expense under the constant-share convention. [CrowdStrike FY26 Form 10-K and October 2026 Form 10-Q, supplemental noncash investment disclosures and SBC tables](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [CrowdStrike FY26 Form 10-K, Item 8, cash flows and equity awards](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm) · [Zscaler FY26 Form 10-K, cash flows and Note 5, capitalized internal-use software](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm)

**R2 — The terminal cash-flow formula overstated value in all four going concerns.** With P11 borrowing \(b=L\times\text{net investment}_{11}\) growing at \(g\), opening terminal debt follows

\[
D_{10+n}=(b/g)(1+g)^n+(D_{10}-b/g).
\]

The second term is fixed in dollars. The prior model charged interest on actual P10 debt for P11 and then grew the entire resulting cash flow at \(g\). The corrected valuation keeps the P11 cash flow and applies a financing bridge at P10:

\[
k(1-t)(D_{10}-b/g)\left[\frac{1}{r-g}-\frac{1}{r}\right],
\]

where \(k\) is the refinancing coupon and \(t\) is the marginal tax rate on interest. The base-case tax floor is inactive for this bridge. The correction keeps the opening debt and prescribed borrowing rule, with no assumed recapitalization. An independent 600-year debt roll-forward reproduced the analytical interest PV. In the frozen-ratio D sensitivity, the model caps repayments at remaining debt. [Model stage, cash flow and terminal valuation conventions](</C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/03-model.md>) · [Independent terminal checks](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/05-refute-recompute.ps1)

**R3 — D’s finite federal loss shield has value after P10.** The prior model excluded all remaining attributes from terminal value even though the operating path returned to taxable profit. CrowdStrike’s FY26 filing says the **$2.600 billion** federal NOL balance carries forward indefinitely. The corrected D forecast leaves **$1.974 billion** at P10. Rolling it forward using the model’s U.S. income allocation, cash-tax floor and federal limitation gives a separate **$0.316 billion** P10 PV of finite tax savings. A–C exhaust modeled federal attributes by P10. D’s **$0.227 billion** remaining research credits receive no separate value because the public filing gives the expiry range without amounts by vintage. The perpetual cash flow continues to use unshielded tax. [CrowdStrike FY26 Form 10-K, Note 7, loss and credit carryforwards](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm) · [IRS, Instructions for Form 1120, line 29a](https://www.irs.gov/instructions/i1120)

**R4 — Filed maturities support more precise interest timing.** The replacement coupons start on **July 15, 2028** for the target’s P2 refinancing and **February 15, 2029** for CrowdStrike’s P3 refinancing. Those are **139/366** and **289/365** of the respective model years, versus the prior **38%** and **80%** approximations. The original CrowdStrike coupon in P3 uses its contractual **74/360** accrual. The Zscaler notes pay a stated **0%**. Zscaler also disclosed **$750 million** of fair-value swaps that convert some exposure to floating. The filings establish the exposure and leave the projected net settlements and closing treatment unverified. The standalone note coupon and refinancing assumptions are retained, with the swap uncertainty reflected in the confidence placed on the financing sensitivities. [CrowdStrike FY21 Form 10-K, Risk Factors, Senior Notes maturity](https://www.sec.gov/Archives/edgar/data/1535527/000153552721000007/crwd-20210131.htm) · [CrowdStrike 2021 prospectus supplement, Description of Notes, Interest](https://www.sec.gov/Archives/edgar/data/1535527/000110465921003919/tm2039203-5_424b5.htm) · [Zscaler FY26 Form 10-K, Notes 8 and 10](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm)

**R5 — A’s present moat supports a terminal premium, with weaker evidence for the extra joint premium.** Zscaler’s deployment guide shows that customers can already use Falcon posture in private-access policies. This creates real migration work where deployed. The integration is opt-in and the parties’ filed customer FAQ preserves existing contracts, independent data and an open API ecosystem. It describes broader integration as post-close work. The evidence supports retaining A’s conditional joint adoption, cross-selling and operating leverage. It does not establish broad, additional captivity sufficient for the extra two points of perpetual return. I use **15%** for A, the return already used for the independently supported Falcon workflow barrier in C, versus **17%** previously. Falcon subscriptions are **66.3%** of A’s P10 revenue, so the established barrier is large enough to carry a premium. B retains **14%** with parallel selling and engineering. C retains **15%**, and D stays at the **9.68%** hurdle. Damodaran’s **22.95%** normalized system and application software ROIC is a plausibility check from mature companies. It measures returns on existing capital across an industry and cannot establish CrowdStrike’s incremental return. [Zscaler and CrowdStrike Deployment Guide, p. 14, conditional access](https://help.zscaler.com/downloads/zscaler-technology-partners/c-e/zscaler-and-crowdstrike-deployment-guide/Zscaler-CrowdStrike-Deployment-Guide-FINAL.pdf#page=14) · [Zscaler November 23 Rule 425 Customer and Partner FAQ, contract, data and technology-partner sections](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000230/customerpartnerenablementg.htm) · [El Dorado County, Falcon renewal and continuity findings](https://eldorado.legistar.com/LegislationDetail.aspx?FullText=1&GUID=300F5412-4115-4A47-86D9-A242A4ED9F44&ID=7143945&Options=&Search=) · [Damodaran, *Return on Capital by Sector (US)*, January 2026, System & Application Software row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

**R6 — Fiddler’s $400 million is base consideration.** CrowdStrike’s acquisition release describes predominantly cash consideration with some stock subject to vesting. The earlier model described the entire amount as cash. The corrected description is a **$0.400 billion P1 owner-cost allowance**, including stock consideration under the constant-share convention. The cash-stock allocation and closing payment are unverified. The modeled outlay and value are unchanged. [CrowdStrike November 3 Fiddler release, Transaction Details](https://www.crowdstrike.com/en-us/press-releases/crowdstrike-to-acquire-fiddler-to-deliver-agent-observability/) · [CrowdStrike October 2026 Form 10-Q, Note 11, definitive agreement and base consideration](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm)

**Outcome and probability challenge.** The weigh-stage ordering already covers displacement with a failed deal. E takes precedence if ordinary financing fails, D applies when the core Falcon barrier fails, and the remaining paths split by closing and durable joint adoption. A and B differ in joint versus separate procurement and use. A narrower revenue miss within either case is a tail. The merger agreement preserves regulatory and voting dependencies and specifies a **November 23, 2027** outside date with conditions for extension. Buying evidence shows both Falcon attach and migration to paid-for bundles. It provides no cohort frequencies that contradict the earlier odds. Committed contracts are typically **one to three years** and do not carry the terminal premium. FedRAMP authorization, shared telemetry and hosting scale have continuing costs and credible substitutes. The terminal premium retained in A–C rests on deployed workflow switching costs. [CrowdStrike–Zscaler merger agreement, §§9.01–9.03 and 10.01](https://www.sec.gov/Archives/edgar/data/1535527/000110465926130785/tm2630454d1_ex2-1.htm) · [CrowdStrike October 2026 Form 10-Q, remaining performance obligations and risk factors](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [UK CMA, Microsoft business software proposed decision, §4.246 and footnote 467](https://assets.publishing.service.gov.uk/media/6ad1dfa3e5db84746b4796dd/Proposed_decision__1_.pdf#page=99)

**New information through the review.** The shell date was still **December 1, 2026 in America/Chicago**. I checked SEC filings and company releases through the review and found no verified development after the valuation cutoff requiring a change. The separate December 1 release reports **$5 billion** of cumulative AWS Marketplace sales. The same-day collaboration announcement also describes greater infrastructure and distribution commitments. Cumulative channel sales provide evidence of distribution and leave incremental annual GAAP revenue, delivery rates and unit profitability unverified. [SEC EDGAR, CrowdStrike filings](https://www.sec.gov/edgar/browse/?CIK=1535527&owner=include) · [SEC EDGAR, Zscaler filings](https://www.sec.gov/edgar/browse/?CIK=1713683) · [CrowdStrike December 1 Marketplace release, opening paragraphs](https://www.crowdstrike.com/en-us/press-releases/crowdstrike-surpasses-5-billion-aws-marketplace-sales/) · [CrowdStrike December 1 AWS collaboration release, commercial terms](https://ir.crowdstrike.com/news-releases/news-release-details/crowdstrike-expands-strategic-collaboration-aws-through-multi)

## Corrections and numerical checks

All financial amounts below are **USD billions** except ratios and dollars per post-split CRWD Class A share. Source retrieval date is **December 1, 2026**.

**Discount rate, shares and opening capital.** The Treasury’s December 1 nominal 10-year par yield is **5.06%** and Damodaran’s December 1 U.S. trailing-12-month adjusted-payout premium is **4.62%**, giving **\(r=0.0968\)** exactly. The December 1 Treasury homepage tile supplied the dated observation. The interactive series did not independently reproduce the December row in the retrieved view. The Model stage’s **\(g=3.50\%\)** is retained. The diluted proxy is **1.030596521 + 1.052189 − 1.025830 = 1.056955521 billion shares**. October operating invested capital reconciles to **$1.814530 billion** and book debt to **$0.746588 billion**, giving **\(L=41.1449796917108\%\)**. Opening excess assets reconcile to **$5.366651 + $0.068423 − $0.550000 − $0.040878 − $0.074600 = $4.769596 billion**. Zscaler’s **$3.591241 billion** estimated excess at closing contributes **$2.753678 billion** PV to legacy holders in A, B and D, using **84.1%** ownership and one period of discounting. The actual share-cap cash fallback, awards and convertible settlement remain conditional. [U.S. Treasury, December 1 Daily Treasury Par Yield Curve CMT Rates tile](https://home.treasury.gov/?trk=article-ssr-frontend-pulse_little-text-block) · [Damodaran, December 1 Equity Risk Premiums entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [CrowdStrike October Form 10-Q, cover, balance sheet, EPS and subsequent events](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [Zscaler October earnings exhibit, balance sheet](https://www.sec.gov/Archives/edgar/data/1713683/000119312526470942/d255961dex991.htm) · [Joint release, transaction details](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471211/d115803dex991.htm) · [Merger agreement, §§2.02 and 2.04](https://www.sec.gov/Archives/edgar/data/1535527/000110465926130785/tm2630454d1_ex2-1.htm)

**Trailing data.** I re-derived CRWD as FY26 plus current nine months less the comparative nine months, and Zscaler as FY26 plus current October quarter less the comparative quarter. A, B and D all open on CRWD’s reported balance sheet. Their historical combined revenue check is **$9.259057 billion**. C remains standalone. E uses standalone historical assets only as inputs to its future recovery judgment. CRWD’s **−$0.075510 billion** cash-flow working-capital investment includes gross commission outlays. Netting **$0.444287 billion** of separately added-back commission amortization gives **−$0.519797 billion** on an income-bridge basis. The forecast uses changes in the commission asset, which captures net investment. CRWD’s trailing operating cash diagnostic after cash capex, deferred compensation investment, acquisitions, purchased technology and both forms of SBC is **−$0.702616 billion**. It includes actual cash timing and is separate from normalized forecast owner cash flow. [CrowdStrike FY26 Form 10-K, Item 8 operations and cash flows](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm) · [CrowdStrike October Form 10-Q, comparative operations, cash flows and Note 10](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [Zscaler FY26 Form 10-K, Item 8](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm) · [Zscaler October earnings exhibit, comparative operations and cash flows](https://www.sec.gov/Archives/edgar/data/1713683/000119312526470942/d255961dex991.htm)

| Independently derived TTM line | CRWD | Zscaler |
|---|---:|---:|
| Revenue | 5.745320 | 3.513737 |
| GAAP operating income | −0.071488 | −0.130147 |
| Net income to common | 0.096627 | −0.078999 |
| D&A | 0.363137 | 0.201628 |
| Cash capex | 0.579537 | 0.440086 |
| SBC cash-flow adjustment | 1.319349 | 0.866416 |
| Cash acquisitions and purchased technology | 1.008657 | — |

**P1 and revenue sizes.** P1 ends **December 1, 2027**. Its **$7.314067 billion** of revenue equals two-thirds of the **$1.6411 billion** sourced Q4 guidance midpoint plus model judgments of **$5.550 billion** for February–October and **$0.670 billion** for November FY28. The nine-month forecast is **25.00%** above the comparable filed period. P1 is above the **$6.333676 billion** annualized latest-quarter rate because it includes a growing FY28 book. The October quarter itself grew about **28.3%**, and **46%** of the **$11.7 billion** remaining obligations were expected to convert within one year. The timing and growth assumptions are consistent with that evidence. The corrected P1 includes **$0.088962 billion** of capitalized SBC expense. Its EBIT is **$0.009391 billion**, close to the latest quarter’s reported breakeven. Its owner cash flow is **−$0.315940 billion**, from **−$0.071621 billion** net income, **$0.504671 billion** D&A, **$0.775291 billion** cash capex, **−$0.423725 billion** working-capital investment, **$0.568224 billion** other reinvestment and **$0.170800 billion** net borrowing. [CrowdStrike November 23 earnings exhibit, Financial Outlook](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000035/crwd-20261123xex991.htm) · [CrowdStrike October Form 10-Q, operations and remaining performance obligations](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm)

| ID | P5 revenue / Weigh / gap | P10 revenue / Weigh / gap | P10 growth | P5 → P10 EBIT margin | P5–P10 EBIT per added dollar of sales | P10 cash capex / sales |
|---|---|---|---:|---|---:|---:|
| A | 21.68 / 21.00 / +3.3% | 34.43 / 36.00 / −4.4% | 5.04% | 14.40% → 22.42% | $0.36 | 10.47% |
| B | 18.71 / 17.00 / +10.1% | 26.23 / 25.00 / +4.9% | 4.43% | 9.37% → 15.31% | $0.30 | 9.22% |
| C | 13.06 / 12.00 / +8.8% | 18.98 / 19.00 / −0.1% | 4.82% | 13.00% → 19.48% | $0.34 | 9.39% |
| D | 12.18 / 11.50 / +5.9% | 13.95 / 13.00 / +7.3% | 3.59% | −1.52% → 7.30% | $0.68 | 7.64% |

**Margins, working capital and financing.** The largest size gap is **10.1%**, below the 25% trigger. P10 growth is within two points of \(g\) in all four outcomes. The higher incremental margin in A relies on integration and selling leverage, with management’s **$500 million** cost synergy estimate a target. C retains single-platform leverage. D’s **$0.68** incremental EBIT is a recovery from a loss-making P5 with costs falling as a share of sales. Its 7.30% mature margin and pre-fade result show how much depends on that recovery. The model preserves the two Reinforce cost increases. CRWD’s trailing **10.1%** cash capex and Zscaler’s **12.5%** provide anchors for the continuing infrastructure spend. Forecast deferred revenue reaches **74.2%, 71.8%, 72.5% and 60.2%** of P10 sales in A–D. The contrast in D follows shorter payment terms and weaker prepaid demand already in the scenario. The filing’s **$7.100 billion** of multiyear purchase commitments is material to cash costs, with supplier-level payment and utilization data unavailable. [CrowdStrike October Form 10-Q, cash flows, deferred revenue and Note 11 purchase obligations](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [Joint release, Financial Benefits](https://www.sec.gov/Archives/edgar/data/1713683/000119312526471211/d115803dex991.htm) · [Zscaler FY26 Form 10-K, cash flows and colocation commitments](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm)

D requires **$7.753 billion** of gross undiscounted owner funding in its negative years, against about **$8.361 billion** of estimated opening and later target excess assets before timing, availability and investment liquidity. It draws no new debt in P2–P5 under the existing capacity test after the corrections. The revolver expired and refinancing remains a material assumption. The solvent case has a narrow funding cushion, and E covers failure to refinance or otherwise fund the shortfall. In E, derived recovery proceeds **$3.03 billion** fall **$1.17 billion** short of **$4.20 billion** in assumed claims. Discounting the residual four periods gives **−$0.764926 per share** unfloored and **$0.00** to common. [CrowdStrike October Form 10-Q, Notes 6 and 11 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [Model stage, E recovery waterfall](</C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/03-model.md>)

### Recomputed cash flows and terminal bridge

Owner cash flows are before the legacy ownership allocation. The PV applies **100%** in P1, **84.1%** thereafter for A, B and D, and **100%** throughout C. The independent rebuild used the original driver arrays and Reinforce inputs, with no prior schedule values in the calculation. Decimal discount factors were built through repeated multiplication or division. The known discount test passed, probabilities sum to **1.00**, and all **40 annual operating balance sheets** and all four P11 balance sheets reconcile. The annual schedules and calculations are rerunnable. [05-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/05-refute-recompute.ps1)

| ID | Owner cash flow P1 through P10 | PV of explicit cash flow to legacy holders |
|---|---|---:|
| A | −0.316 / −0.564 / 0.431 / 1.579 / 2.664 / 3.400 / 4.133 / 4.771 / 5.188 / 5.029 | 10.879 |
| B | −0.316 / −0.924 / −0.201 / 0.502 / 1.199 / 1.678 / 1.925 / 2.209 / 2.267 / 2.424 | 4.050 |
| C | −0.316 / −0.126 / 0.336 / 0.857 / 1.271 / 1.763 / 1.979 / 2.269 / 2.355 / 2.364 | 6.351 |
| D | −0.316 / −2.356 / −2.194 / −1.711 / −0.880 / −0.296 / 0.024 / 0.268 / 0.422 / 0.524 | −4.489 |

Each P11 investment amount independently reconciles as both **\((g/R)\times\text{NOPAT}\)** and **cash capex − D&A + working-capital investment + other reinvestment**. The terminal values below are pre-ownership allocations at P10 until the last column. The legacy PV is divided by constant diluted shares after adding the explicit PV and excess assets.

| ID | \(R\) / NOPAT reinvested | P11 NOPAT / net investment / debt draw | P11 owner cash flow before finite shield | First-year Gordon / debt bridge / finite NOL | Corrected terminal / legacy PV |
|---|---|---|---:|---|---|
| A | 15.00% / 23.33% | 6.072 / 1.417 / 0.583 | 5.081 | 82.216 / −3.744 / 0.000 | 78.471 / 26.196 |
| B | 14.00% / 25.00% | 3.158 / 0.790 / 0.325 | 2.476 | 40.060 / −1.325 / 0.000 | 38.735 / 12.931 |
| C | 15.00% / 23.33% | 2.908 / 0.678 / 0.279 | 2.412 | 39.035 / −1.673 / 0.000 | 37.362 / 14.831 |
| D | 9.68% / 36.16% | 0.801 / 0.290 / 0.119 | 0.446 | 7.211 / −0.129 / 0.316 | 7.398 / 2.470 |

The pre-fade test holds recurring P5 margins, cash capex, D&A and working-capital ratios after P5, while event expenses run off independently. Recurring margins with the ratios held are **14.73%, 9.62%, 13.00% and −0.70%** in A–D. D’s unfloored result in that test is **−$0.02 per share**. The other three retain positive value with substantially less operating leverage. The rate tests move D’s \(R\) with \(r\). The no-new-borrowing test preserves assumed refinancing of existing debt.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Modeled owner cash flow omitted the capitalized equity compensation shown in the issuers’ investment disclosures. [CRWD October 10-Q, supplemental cash flows](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [ZS FY26 10-K, Note 5](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm) | Confirmed, applied | −$1.41 |
| R2 | Calculation error | The terminal formula grew the fixed-dollar interest component generated by the opening debt and borrowing rules. [Independent rebuild, terminal debt recurrence](</C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/workings/05-refute-recompute.ps1>) | Confirmed, applied | −$0.66 |
| R3 | Assumption | D’s indefinite federal losses can benefit the forecast after P10, while the usable credit balance by vintage is unverified. [CRWD FY26 10-K, Note 7](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000010/crwd-20260131.htm) | Partly confirmed, applied | +$0.01 |
| R4 | Calculation error | The maturity-year coupon splits used rounded fractions where the filed dates and original CRWD day-count basis establish the timing. [CRWD note prospectus, Description of Notes](https://www.sec.gov/Archives/edgar/data/1535527/000110465921003919/tm2039203-5_424b5.htm) · [ZS FY26 10-K, Note 10](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000157/zs-20260731.htm) | Confirmed, applied | +$0.00016 |
| R5 | Assumption | A’s current integration supports workflow switching costs where used but does not establish the additional group-wide terminal return premium. [Zscaler deployment guide, p. 14](https://help.zscaler.com/downloads/zscaler-technology-partners/c-e/zscaler-and-crowdstrike-deployment-guide/Zscaler-CrowdStrike-Deployment-Guide-FINAL.pdf#page=14) · [Zscaler Customer and Partner FAQ, technology partners](https://www.sec.gov/Archives/edgar/data/1713683/000171368326000230/customerpartnerenablementg.htm) | Partly confirmed, applied | −$0.29 |
| R6 | Assumption | Fiddler’s disclosed base consideration includes stock subject to vesting as well as cash. [CrowdStrike Fiddler release, Transaction Details](https://www.crowdstrike.com/en-us/press-releases/crowdstrike-to-acquire-fiddler-to-deliver-agent-observability/) | Confirmed, applied to the description | $0.00 |
| R7 | Assumption | The proposed overlap between displacement and deal termination is already addressed by D’s precedence and no-close tail, with E taking precedence on forced restructuring. [Weigh stage, Outcomes](</C:/Users/Dylan/projects/company-reports/CRWD/CRWD-20261202T040959Z-d958/02-weigh.md>) · [Merger agreement, closing and termination](https://www.sec.gov/Archives/edgar/data/1535527/000110465926130785/tm2630454d1_ex2-1.htm) | Rejected | — |
| R8 | Assumption | The challenge to P1 growth and the P5/P10 size anchors is unsupported by guided sales, remaining performance obligations or the recomputed gaps. [CRWD October 10-Q, revenue and remaining obligations](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) · [CRWD earnings exhibit, Financial Outlook](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000035/crwd-20261123xex991.htm) | Rejected | — |
| R9 | Assumption | The record establishes refinancing and working-capital risks in D but does not establish a different funding or collection midpoint within its solvent path. [CRWD October 10-Q, Notes 6, 10 and 11](https://www.sec.gov/Archives/edgar/data/1535527/000153552726000038/crwd-20261031.htm) | Rejected | — |

## Workings

This compares the prior model with the independent rebuild **before** corrections. The corrected values follow in the outcome table.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Integrated Platform | $45.53 | $45.53 |
| B — Parallel Platforms | $25.08 | $25.08 |
| C — Independent Falcon | $26.36 | $26.36 |
| D — Bundle Displacement | $6.11 | $6.11 |
| E — Forced Restructuring | $0.00 | $0.00 |
| **Weighted** | **$31.56** | **$31.56** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $50.40 | $36.27 | $40.43 | $31.06 |
| B | $27.23 | $20.28 | $21.82 | $17.05 |
| C | $29.20 | $21.21 | $23.34 | $18.38 |
| D | $5.63 | $4.88 | $4.87 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.40 | $42.19 |
| B | Parallel Platforms | 0.30 | $23.18 |
| C | Independent Falcon | 0.20 | $24.55 |
| D | Bundle Displacement | 0.09 | $5.21 |
| E | Forced Restructuring | 0.01 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$29.21** |

## Change log

Applied in sequence on unrounded values. The R4 changes are smaller than one cent in each outcome.

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | A | 0.40 → 0.40 | $45.53 → $43.92 |
| R1 | B | 0.30 → 0.30 | $25.08 → $23.60 |
| R1 | C | 0.20 → 0.20 | $26.36 → $25.18 |
| R1 | D | 0.09 → 0.09 | $6.11 → $5.15 |
| R2 | A | 0.40 → 0.40 | $43.92 → $42.91 |
| R2 | B | 0.30 → 0.30 | $23.60 → $23.18 |
| R2 | C | 0.20 → 0.20 | $25.18 → $24.55 |
| R2 | D | 0.09 → 0.09 | $5.15 → $5.11 |
| R3 | D | 0.09 → 0.09 | $5.11 → $5.21 |
| R4 | A | 0.40 → 0.40 | $42.91 → $42.91 |
| R4 | B | 0.30 → 0.30 | $23.18 → $23.18 |
| R4 | C | 0.20 → 0.20 | $24.55 → $24.55 |
| R4 | D | 0.09 → 0.09 | $5.21 → $5.21 |
| R5 | A | 0.40 → 0.40 | $42.91 → $42.19 |