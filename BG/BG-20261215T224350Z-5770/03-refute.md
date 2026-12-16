**Bunge Global SA’s corrected probability-weighted fair value is $112.77 per NYSE registered share as of December 15, 2026.** The independent rebuild reproduced all five original values before corrections. The largest correction moves $442 million of net interest-rate derivative liabilities into financing. The evidence supports the original five outcomes and their probabilities. Outside forecasts show a materially stronger 2028 than the model’s downturn year, but they do not establish when the next downturn will occur.

## Findings and supporting work

I rebuilt each segment’s revenue and costs from the saved volume, yield, price and contribution inputs, with the opening balance transcribed from Bunge’s filing. I then recalculated cash tax, common income, reinvestment, borrowing, owner cash flow and the terminal year. The rebuild used no prior forecast outputs as inputs. Before corrections, its 40 annual periods reconciled to the original schedules across 21 lines within `1e-9` in USD millions. The original weighted value reproduced at **$113.40574963**. The PowerShell scripts use decimal arithmetic and repeated multiplication for discounting. Public sources were retrieved December 15, 2026. [Independent rebuild](<C:/Users/Dylan/projects/company-reports/BG/BG-20261215T224350Z-5770/workings/03-refute-rebuild.ps1>), [Findings recorded before the outside search](<C:/Users/Dylan/projects/company-reports/BG/BG-20261215T224350Z-5770/workings/03-refute-before-outside.md>)

### Claims, outcomes and economics

**Rates, share count and opening facts.** The December 15 Treasury 10-year nominal par yield was 4.84%, and Damodaran’s December 1 trailing 12-month adjusted-payout premium was 4.62%. Their exact sum is **9.46%**. The 193.902983 million diluted-share proxy is 192.143784 million October 27 shares outstanding plus 1.759199 million quarterly dilutive awards. The November cancellation reduced legal share capital by retiring previously repurchased shares. The cover count and subsequent filing support keeping the proxy without a second deduction. Filed September gross debt was $16.746bn. Net debt on a cash-and-short-investments basis was $15.856bn, distinct from financing debt used in the model. September TTM revenue and common income recompute to $93.468bn and $1.159bn. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 15 row](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [NYU Stern, Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Bunge September 2026 Form 10-Q, cover, pp. 3–6 and Notes 6, 13 and 18](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Bunge FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1996862/000162828026009842/bg-20251231.htm), [Bunge November 24 Form 8-K, Item 5.03](https://www.sec.gov/Archives/edgar/data/1996862/000162828026075684/bg-20261123.htm)

**Outcome boundaries.** Funding Failure requires a loss of funding and a creditor process. Among solvent outcomes, Competitive Bypass requires the loss of the local origination or freight advantage. Fuel Contracting and Feedstock Substitution both retain that local advantage and turn on whether buyers add recurring crop-oil commitments or displace existing crop-oil demand. Integrated Network covers continued integration when neither fuel shift dominates. A regional crop shock or a temporary global crush glut can occur inside those paths. A permanent global glut independent of local bypass or fuel substitution would warrant a different outcome. The USDA documents new capacity and record meal exports, but provides no evidence that global capacity will remain structurally underused after a full cycle. The original probability rationales survive that test. [Competition Bureau Canada, Bunge–Viterra report, §§6–12](https://competition-bureau.canada.ca/en/how-we-foster-competition/education-and-outreach/report-minister-transport-and-parties-transaction-pursuant-subsection-5322-canada-transportation-act), [USDA ERS, U.S. Soybean Meal Exports Reach New Highs, pp. 2–4 and 9](https://www.ers.usda.gov/media/30507/special-article-us-soybean-meal-exports-reach-new-highs.pdf#page=2), [Bunge and Chevron, Destrehan investment announcement, purchase rights](https://bunge.com/press-releases/destrehan-investment), [OECD–FAO Agricultural Outlook 2026–2035, oilseeds chapter](https://www.oecd.org/en/publications/2026/06/oecd-fao-agricultural-outlook-2026-2035_5610f218/full-report/oilseeds-and-oilseed-products_9bae7101.html)

**Moat.** The Canadian regulator identifies limited alternatives around specific sites, including Altona and Nipawin, and for certain eastern truck-only buyers. Cargill’s Regina plant is operating at 1 Mt of annual nameplate capacity. LDC’s Yorkton expansion adds another credible route. The evidence supports a local, conditional advantage and makes bypass credible. It does not establish that the new sites match all the relevant catchments or that Bunge can sustain a group-wide excess return. The approval’s temporary capacity and customer protections also limit what current economics establish about durability. Terminal `R` stays at **9.46%** in each solvent outcome. [Competition Bureau Canada, Bunge–Viterra report, canola origination and oil supply findings](https://competition-bureau.canada.ca/en/how-we-foster-competition/education-and-outreach/report-minister-transport-and-parties-transaction-pursuant-subsection-5322-canada-transportation-act), [Canada Gazette, approval order and Schedule](https://gazette.gc.ca/rp-pr/p1/2025/2025-01-25/html/order-decret-eng.html), [Cargill, Regina opening announcement](https://www.cargill.com/2026/cargill-opens-regina-canola-facility%2C-expanding-market-access-fo), [LDC 2025 Integrated Report, p. 25](https://www.ldc.com/wp-content/uploads/LDC_IR2025-Single-Pages_secured.pdf#page=25)

**Operating and investment checks.** The rebuild gives Q4 2026 revenue of $23.977bn, EBIT of $1.018bn and normalized common income of $613m. The implied FY2026 adjusted EPS check is $9.54 against guidance of $9.25–$9.75. P1 takes the remaining 16 Q4 days and the first 349 days of FY2027. A then earns $7.63 per share. Its $2.737bn EBIT compares with the latest quarter’s $727m of gross profit less SG&A, or $2.908bn annualized. The P1 step-down from the stronger modeled Q4 comes from lower assumed crop contribution and higher opening-debt interest. The **$1.35bn Q4 working-capital release is still an estimate**. I reproduced the $370m FY2025 Q4 release from comparable cash-flow lines. The larger September 2026 inventory position supports scope for a larger release, while actual December balances and collateral are unavailable. The latest filing also shows only $97m of nine-month cash taxes, net of refunds, on $1.519bn of pretax income. That exposes a timing difference worth tracking. It does not isolate a sustainable rate or an additional tax asset beyond the model’s limited relief allowance. [Bunge Q3 2026 earnings release, Outlook and condensed earnings](https://investors.bunge.com/news-and-events/press-releases/2026/10-29-2026-100043413), [Bunge September 2026 Form 10-Q, cash flows and Notes 1, 5 and 9](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Bunge FY2025 Form 10-K, cash flows and Note 14](https://www.sec.gov/Archives/edgar/data/1996862/000162828026009842/bg-20251231.htm)

The rebuilt P5/P10 sales are **$106.15bn / $125.24bn in A, $95.00bn / $102.08bn in B, $112.27bn / $142.53bn in C, and $100.56bn / $112.12bn in D**. The largest deviation from research’s size is 3.22%. Between P6 and P10, each additional dollar of revenue earns about **2.7¢ of EBIT in A, 6.6¢ in B, 4.1¢ in C and 6.1¢ in D**. B and D earn a higher increment while replacing weak throughput and spreading the existing plant bill. Their group margins stay below A’s. A’s crush contribution moderates after P6, and C incurs more investment to sustain its incremental throughput. The changes in NOPAT divided by changes in operating book capital over those four years are approximately 8.0%, 23.5%, 11.5% and 18.5%, respectively. The high B and D figures depend on recovery using existing assets. They give no basis for a higher perpetual return on newly deployed capital. [Bunge September 2026 Form 10-Q, Note 19, segment cost and EBIT rows](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Bunge Q3 2026 earnings presentation, Returns Trend and reconciliation, pp. 9 and 28](https://investors.bunge.com/~/media/Files/B/Bunge-IR/documents/financial-information/quarterly-results/2026/q3-2026-earnings-presentation.pdf)

I checked SBC inside operating costs and found no addback in owner cash flow. The model charges interest on opening financing debt, applies the debt share to net investment, and funds negative owner cash flow through common equity at the fixed share count. B’s deepest owner funding requirement is approximately $982m in P4, when stock rebuilds after the trough. Bunge’s reported gross liquidity and financed inventory make continued operation possible in that path. A withdrawal of committed funding is the separate E condition. E recomputes to $25.307bn of proceeds against $30.151bn of senior claims and costs, or **−$17.40 per share unfloored** at P4 and **$0.00 to common**. The court precedent supports the failure mechanism. Bunge-specific liquidation discounts and creditor recoveries remain estimates. [Bunge September 2026 Form 10-Q, cash flows, Notes 11–13 and Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [U.S. Bankruptcy Court, District of Delaware, Pipeline Foods memorandum opinion, §§I–II](https://www.deb.uscourts.gov/sites/deb/files/opinions/final-memorandum-opinion-amerra-motion-dismiss_0.pdf)

The fade test fixes the P6 EBIT margin, capex/sales, D&A/sales and working-capital/sales from P7 onward. Those four ratios are **4.04% / 1.16% / 0.97% / 15.26%** in A, **2.32% / 1.05% / 1.06% / 15.52%** in B, **5.12% / 1.45% / 1.00% / 15.08%** in C and **2.99% / 1.10% / 1.01% / 15.42%** in D. The terminal year still reinvests `0.028 / 0.0946`, or **29.60% of terminal NOPAT**. The base P11 capex equals the P10 ratio carried forward at `g`, and the terminal balance sheets reconcile. The freeze increases A and C values and reduces B and D values, where it arrests the recovery in margin.

### Cutoff developments and corrections supported by the evidence

I found no later-dated filing or release by the December 15 review. The lookback from September found two transactions relevant to the cutoff. Bunge stepped out of Brazilian sugar milling in November, as the company confirmed in statements reported by Reuters and Bloomberg. Its December trading wind-down is consistent with the same exit. The filed cash agreement supports moving the mill sale proceeds to the cutoff, but final net proceeds and their use are undisclosed. The European spreads transaction was still expected to close in 2027 in the September filing. The October 30 Central Washington Corn Processors closing adds a dual-rail feed facility. The November GDM partnership adds a crop-oil opportunity. Neither release gives sufficient financial terms or customer volume commitments to size an additional cash flow or change an outcome probability. [Bunge September 2026 Form 10-Q, Note 2, Dispositions](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Reuters, December 2026 Bunge statement on sugar trading and November mill sales](https://www.esmmagazine.com/supply-chain/bunge-to-wind-down-sugar-trading-327791), [Bloomberg Línea, December 5 Bunge statement](https://www.bloomberglinea.com.br/agro/bunge-vai-encerrar-trading-de-acucar-apos-vender-usinas-no-brasil-e-foca-em-graos/), [Bunge, Central Washington acquisition closing](https://www.bunge.com/press-releases/bunge-acquires-pacific-northwest-feed-processor), [Bunge and GDM, Enerseed announcement](https://www.bunge.com/press-releases/bunge-and-gdm-announce-joint-venture-enerseed)

### Outside views and consensus

I ranked filings and regulator decisions highest for facts, followed by identifiable sell-side research reported by a named publisher, data aggregators for numerical consensus, and systematic or automated summaries for hypotheses. The original UBS and Barclays valuation workpapers were unavailable. The copies I could read identify the date, security and target. They do not disclose the analysts’ cash-flow bases, discount rates or share assumptions.

- **UBS, September 10, and Barclays, December 8.** UBS’s reported $155 target emphasized certainty from reallocating small-refinery exemptions. EPA’s final rule reallocated 70% of the specified 2023–2025 exempt obligations. The October proposal would reallocate 100% of the *additional* 2025 exemptions, with two timing alternatives. The latter was a proposal at the cutoff. Neither action establishes a long-term Bunge crop-oil purchase commitment. Barclays’ reported $135 target after its December revision is a forward target with no public cash-flow bridge. It provides no basis to alter the December 15 intrinsic value or probabilities. [The Fly via TipRanks, UBS note, September 10](https://www.tipranks.com/news/the-fly/bunge-price-target-raised-to-155-from-145-at-ubs-thefly-news), [TipRanks, Barclays December 8 rating and target](https://www.tipranks.com/stocks/bg/forecast), [EPA, final 2026–2027 Renewable Fuel Standards, volume table](https://www.epa.gov/renewable-fuel-standard/final-renewable-fuel-standards-2026-and-2027), [Federal Register, October 16 proposal, §§I and V](https://www.govinfo.gov/content/pkg/FR-2026-10-16/html/2026-21155.htm)
- **MCH Analysis, published December 14.** The report’s $74.63 DCF uses five years of unlevered FCF, 9.0% WACC, a 10× exit multiple and 196.959735m implied shares after one year of dilution. Its narrative was authored October 21 and its DCF uses June 30 net debt of $14.426bn. Substituting only September net debt of $15.856bn on the same cash-plus-short-investments definition and 193.902983m shares gives a **$68.43 diagnostic**. The outside exit multiple, operating projections and FCFF basis still govern that number. MCH’s own Gordon alternative is $129. Its capex notes say 6% of revenue, while its $96bn–$100bn sales schedule shows about $2bn of annual capex. Its 0.4% SBC/sales premise is also above Bunge’s $89m on $93.468bn TTM sales, about 0.095%. The report expressly uses generic scenario weights and separately values an ordinary trough, upcycle and spike. Its structural reset is worth tracking through the existing competition and substitution possibilities. The disclosures do not establish an additional cause with a supported probability. [MCH Analysis, Bunge Global SA, Scenario Analysis, DCF Line Items and Assumption Register](https://www.mchanalysis.com/research/bg-research-2026.html), [Bunge September 2026 Form 10-Q, balance sheet, cash flows and Notes 6, 13 and 18](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Bunge FY2025 Form 10-K, cash flows](https://www.sec.gov/Archives/edgar/data/1996862/000162828026009842/bg-20251231.htm)
- **Undervaluable and QDD Research.** Undervaluable provides FY2026–FY2028 revenue and net income estimates that can be rebased to the model’s dates. Its separately displayed FY net income and EPS imply denominators of 166.32m–166.80m if paired, and its automated unlevered DCF displays 166.5m shares, 5.91% WACC and 1.0% terminal growth. The filing supports the higher diluted share count. QDD’s December report gives another revenue and normalized EPS series for all three fiscal years, with no common-income reconciliation. Earlier-dated Yahoo estimates supply a Q4 2026 stub and FY2027, but no FY2028 on that page. The Yahoo quarter-stub P1 arithmetic gives $95.69bn sales and $11.02 EPS before share-basis adjustment. These diagnostics support investigating earnings and timing differences. None identifies the normalized cash earnings basis or a case-specific route to the stronger 2028 forecast. [Undervaluable, Bunge Forecast, Estimates by Year and DCF assumptions](https://undervaluable.com/stock/bg/forecast), [QDD Research, Bunge Global, Consensus Estimates and Implied Multiples](https://www.qddresearch.com/us/bg/), [Yahoo Finance, Bunge Analyst Estimates, December 2026 quarter and FY2027](https://finance.yahoo.com/quote/BG/analysis/)

For the comparison below I used one vendor’s published revenue and net income series for both periods. P1 weights the last 16 days of FY2026 and the first 349 days of FY2027. P2 weights the last 16 days of FY2027 and the first 350 days of leap-year FY2028. Annual estimates are apportioned by days. Rebased EPS is rebased net income divided by 193.902983m. Source net income and EPS use unreconciled bases, so the vendor’s separately published EPS is shown only as a diagnostic. The vendor does not itemize exclusions, investment income, hedge timing or other basis adjustments. Likewise, E has no operating earnings schedule before its P4 resolution, so a complete all-outcome weighted earnings forecast is unavailable. The table shows both the 95% contribution at original weights and the conditional solvent mean. [Undervaluable, Estimates by Year, FY2026–FY2028](https://undervaluable.com/stock/bg/forecast), [Consensus and JSON validation script](<C:/Users/Dylan/projects/company-reports/BG/BG-20261215T224350Z-5770/workings/03-refute-consensus.ps1>)

## Corrections

1. **Put interest-rate derivatives in financing.** Bunge reports $457m of interest-rate derivative liabilities and $15m of corresponding asset balances. Its $453m of noncurrent derivative liabilities matches the active debt hedge carrying adjustment in Note 12. I moved $453m out of noncurrent operating liabilities and removed the $11m current net asset from working capital, putting the $442m net obligation beside the reported hedged debt. This retains both sides of the hedge and applies the existing debt-share formula to corrected financing and operating capital. [Bunge September 2026 Form 10-Q, Notes 10–13 and 16](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm)
2. **Put the separate $20m ViOil contingent purchase claim in acquisition financing.** Note 10 places it in other current liabilities. Note 13’s $34m deferred cash consideration is already included in the debt schedule. The corrected September financing debt is **$16.956bn**, operating capital **$34.598bn**, and `L = 0.4900861321463668420139892479`. The December 15 estimate is **$15.723bn financing debt**, **$16.488bn operating working capital** and **$33.733bn operating capital**. Actual payment or refinancing of the ViOil balance by the cutoff is unverified. [Bunge September 2026 Form 10-Q, Notes 10 and 13](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm)
3. **Move the $365m estimated net Brazilian mill proceeds to the cutoff.** The midpoint cash estimate from the original model carries over. I credit it in excess assets because the company confirmed a November sale and did not disclose how it used the proceeds. The $215m European estimate remains a P1 receipt. The resulting excess-asset PV is **$589.419m**, calculated as `$28m + $365m + $215m / 1.0946`. [Bunge September 2026 Form 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Bloomberg Línea, December 5 company statement](https://www.bloomberglinea.com.br/agro/bunge-vai-encerrar-trading-de-acucar-apos-vender-usinas-no-brasil-e-foca-em-graos/)
4. **Keep the final 16 eligible days of the state incentives in P7.** The filing says both incentives run through 2032. P7 begins December 16, 2032. The original formula dropped the modeled $140m sales credit and $14m cost credit for all of P7. The correction restores about **$7.04m of P7 revenue** and **$7.76m of P7 EBIT** in each solvent case after cost inflation. This also makes a small change to P7 working capital and its P8 reversal. [Bunge FY2025 Form 10-K, Note 1, Governmental Assistance](https://www.sec.gov/Archives/edgar/data/1996862/000162828026009842/bg-20251231.htm)

### Corrected annual schedule

USD billions. The table gives the affected cash-flow and capital lines for the four changed outcomes. P7 consolidated sales / EBIT are **113.654 / 4.402** for A, **97.695 / 2.245** for B, **124.899 / 6.295** for C and **105.086 / 3.147** for D. The other operating asset balance increases by $453m throughout. Noncontrolling interests are $1.584bn. The detailed schedule reconciles to the terminal and per-share values. [Full-precision annual roll-forward](<C:/Users/Dylan/projects/company-reports/BG/BG-20261215T224350Z-5770/workings/03-refute-annual.csv>), [Full-precision segment schedule](<C:/Users/Dylan/projects/company-reports/BG/BG-20261215T224350Z-5770/workings/03-refute-segments.csv>)

| ID | P | Interest | Cash tax | Common NI | WC investment | Net borrowing | Owner cash | Operating capital | Closing debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 0.770 | 0.446 | 1.479 | −2.096 | −0.769 | 2.279 | 32.164 | 14.955 | 15.626 |
| A | 2 | 0.733 | 0.000 | −0.062 | −0.269 | 0.044 | −0.108 | 32.254 | 14.999 | 15.671 |
| A | 3 | 0.735 | 0.000 | −0.413 | −1.236 | −0.496 | 0.102 | 31.243 | 14.503 | 15.156 |
| A | 4 | 0.711 | 0.405 | 1.298 | 2.725 | 1.440 | −0.200 | 34.181 | 15.943 | 16.654 |
| A | 5 | 0.781 | 0.754 | 2.329 | 0.666 | 0.450 | 1.861 | 35.099 | 16.393 | 17.122 |
| A | 6 | 0.803 | 0.893 | 2.705 | 0.501 | 0.378 | 2.312 | 35.871 | 16.771 | 17.516 |
| A | 7 | 0.822 | 0.877 | 2.656 | 0.566 | 0.421 | 2.218 | 36.730 | 17.192 | 17.954 |
| A | 8 | 0.842 | 0.908 | 2.749 | 0.543 | 0.416 | 2.316 | 37.578 | 17.608 | 18.386 |
| A | 9 | 0.863 | 0.940 | 2.848 | 0.576 | 0.493 | 2.335 | 38.585 | 18.101 | 18.899 |
| A | 10 | 0.887 | 0.972 | 2.947 | 0.575 | 0.559 | 2.365 | 39.726 | 18.660 | 19.481 |
| B | 1 | 0.833 | 0.404 | 1.350 | −2.128 | −0.793 | 2.176 | 32.114 | 14.930 | 15.600 |
| B | 2 | 0.791 | 0.000 | −0.660 | −0.647 | −0.190 | −0.463 | 31.727 | 14.740 | 15.403 |
| B | 3 | 0.781 | 0.000 | −1.295 | −1.586 | −0.731 | −0.534 | 30.235 | 14.009 | 14.642 |
| B | 4 | 0.742 | 0.045 | 0.187 | 2.253 | 1.124 | −0.982 | 32.527 | 15.133 | 15.811 |
| B | 5 | 0.802 | 0.287 | 0.889 | 0.412 | 0.232 | 0.648 | 33.001 | 15.365 | 16.052 |
| B | 6 | 0.814 | 0.350 | 1.032 | 0.180 | 0.122 | 0.905 | 33.249 | 15.486 | 16.179 |
| B | 7 | 0.821 | 0.349 | 1.028 | 0.167 | 0.121 | 0.902 | 33.496 | 15.607 | 16.305 |
| B | 8 | 0.827 | 0.380 | 1.123 | 0.190 | 0.138 | 0.979 | 33.778 | 15.745 | 16.448 |
| B | 9 | 0.834 | 0.410 | 1.214 | 0.194 | 0.154 | 1.054 | 34.092 | 15.899 | 16.609 |
| B | 10 | 0.843 | 0.433 | 1.284 | 0.184 | 0.167 | 1.111 | 34.432 | 16.066 | 16.782 |
| C | 1 | 0.786 | 0.472 | 1.560 | −2.056 | −0.684 | 2.272 | 32.338 | 15.040 | 15.714 |
| C | 2 | 0.752 | 0.036 | 0.222 | −0.060 | 0.286 | −0.075 | 32.921 | 15.325 | 16.012 |
| C | 3 | 0.766 | 0.008 | 0.113 | −1.185 | −0.267 | 0.390 | 32.376 | 15.058 | 15.734 |
| C | 4 | 0.753 | 0.622 | 1.966 | 2.992 | 1.811 | 0.082 | 36.071 | 16.869 | 17.618 |
| C | 5 | 0.843 | 1.094 | 3.377 | 0.838 | 0.759 | 2.588 | 37.619 | 17.628 | 18.407 |
| C | 6 | 0.881 | 1.275 | 3.884 | 0.910 | 0.763 | 3.090 | 39.176 | 18.391 | 19.201 |
| C | 7 | 0.920 | 1.317 | 4.012 | 0.893 | 0.732 | 3.251 | 40.669 | 19.123 | 19.962 |
| C | 8 | 0.956 | 1.379 | 4.201 | 0.915 | 0.729 | 3.443 | 42.157 | 19.852 | 20.721 |
| C | 9 | 0.993 | 1.439 | 4.387 | 0.853 | 0.796 | 3.558 | 43.782 | 20.648 | 21.550 |
| C | 10 | 1.032 | 1.477 | 4.503 | 0.830 | 0.894 | 3.573 | 45.606 | 21.542 | 22.480 |
| D | 1 | 0.802 | 0.413 | 1.379 | −2.080 | −0.768 | 2.178 | 32.166 | 14.955 | 15.626 |
| D | 2 | 0.763 | 0.000 | −0.453 | −0.444 | −0.066 | −0.384 | 32.031 | 14.889 | 15.558 |
| D | 3 | 0.759 | 0.000 | −1.001 | −1.430 | −0.609 | −0.368 | 30.788 | 14.280 | 14.924 |
| D | 4 | 0.728 | 0.163 | 0.553 | 2.526 | 1.310 | −0.811 | 33.461 | 15.590 | 16.287 |
| D | 5 | 0.795 | 0.444 | 1.373 | 0.514 | 0.325 | 1.035 | 34.124 | 15.915 | 16.625 |
| D | 6 | 0.812 | 0.554 | 1.660 | 0.289 | 0.224 | 1.427 | 34.581 | 16.139 | 16.858 |
| D | 7 | 0.823 | 0.569 | 1.708 | 0.314 | 0.249 | 1.449 | 35.089 | 16.388 | 17.117 |
| D | 8 | 0.836 | 0.608 | 1.825 | 0.316 | 0.260 | 1.555 | 35.619 | 16.647 | 17.387 |
| D | 9 | 0.849 | 0.644 | 1.935 | 0.325 | 0.302 | 1.630 | 36.218 | 16.941 | 17.693 |
| D | 10 | 0.864 | 0.679 | 2.043 | 0.325 | 0.329 | 1.701 | 36.889 | 17.270 | 18.035 |

For D in P9, the net borrowing used in the valuation is **$0.294bn**, as calculated by `L × net investment` and reflected in the closing debt and owner cash above.

| ID | P11 common NI | P11 NOPAT | P11 net investment | P11 net borrowing | P11 owner cash | Terminal value at P10 | PV of terminal | PV of explicit cash | Excess assets |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.027 | 3.769 | 1.116 | 0.547 | 2.458 | 36.910 | 14.948 | 8.753 | 0.589 |
| B | 1.332 | 2.026 | 0.600 | 0.294 | 1.026 | 15.401 | 6.237 | 3.320 | 0.589 |
| C | 4.617 | 5.481 | 1.622 | 0.795 | 3.790 | 56.908 | 23.047 | 12.232 | 0.589 |
| D | 2.106 | 2.823 | 0.835 | 0.409 | 1.680 | 25.225 | 10.216 | 5.248 | 0.589 |

## Findings

Weighted effects are signed dollars per share against the prior step, calculated before rounding individual outcome values.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | The original opening balance treated $442m of net interest-rate hedges as operating despite their financing role. [Bunge Q3 10-Q, Notes 11–13 and 16](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm) | Confirmed, applied | −$0.8306 |
| F2 | Assumption | The $20m ViOil contingent purchase liability was in operating working capital even though it finances an acquisition. [Bunge Q3 10-Q, Notes 10 and 13](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm) | Confirmed, applied | +$0.0312 |
| F3 | Assumption | Bunge confirmed the Brazilian mills sold in November, so their estimated proceeds belong at the cutoff, with the actual net amount undisclosed. [Bunge Q3 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm), [Bloomberg Línea, December 5 company statement](https://www.bloomberglinea.com.br/agro/bunge-vai-encerrar-trading-de-acucar-apos-vender-usinas-no-brasil-e-foca-em-graos/) | Partly confirmed, applied | +$0.1545 |
| F4 | Calculation error | The expiry formula removed 16 eligible December 2032 days from P7. [Bunge FY2025 Form 10-K, Note 1](https://www.sec.gov/Archives/edgar/data/1996862/000162828026009842/bg-20251231.htm) | Confirmed, applied | +$0.0152 |
| F5 | Assumption | Competitor entry establishes credible bypass but does not establish that every constrained Canadian catchment has already acquired equivalent alternatives. [Competition Bureau, canola sections](https://competition-bureau.canada.ca/en/how-we-foster-competition/education-and-outreach/report-minister-transport-and-parties-transaction-pursuant-subsection-5322-canada-transportation-act), [Cargill Regina opening](https://www.cargill.com/2026/cargill-opens-regina-canola-facility%2C-expanding-market-access-fo) | Rejected | — |
| F6 | Assumption | The September stock build and low cash tax payments leave December cash and NOL use uncertain without proving a different normalized path. [Bunge Q3 10-Q, cash flows and Notes 1, 5 and 9](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm) | Rejected | — |
| F7 | Assumption | The feed processor purchase and Enerseed venture establish additional activity without terms sufficient to resize or add an outcome. [Bunge, Central Washington closing](https://www.bunge.com/press-releases/bunge-acquires-pacific-northwest-feed-processor), [Bunge and GDM, Enerseed](https://www.bunge.com/press-releases/bunge-and-gdm-announce-joint-venture-enerseed) | Rejected | — |
| F8 | Outside discrepancy | UBS’s sell-side view as reported by The Fly gives reallocation too much weight as a commitment for Bunge, since the full incremental reallocation was proposed and customer volumes were undisclosed. [The Fly, September 10](https://www.tipranks.com/news/the-fly/bunge-price-target-raised-to-155-from-145-at-ubs-thefly-news), [EPA October proposal](https://www.govinfo.gov/content/pkg/FR-2026-10-16/html/2026-21155.htm) | Rejected | — |
| F9 | Outside discrepancy | Barclays’ sell-side target differs from the model on a forward target basis with no disclosed DCF bridge. [TipRanks, December 8 Barclays row](https://www.tipranks.com/stocks/bg/forecast) | Rejected | — |
| F10 | Outside discrepancy | Undervaluable’s aggregator uses a materially lower share basis and its rebased earnings exceed A without a forecast reconciliation for the difference. [Undervaluable, Estimates by Year](https://undervaluable.com/stock/bg/forecast), [Bunge Q3 10-Q, cover and Note 18](https://www.sec.gov/Archives/edgar/data/1996862/000162828026068130/bg-20260930.htm) | Rejected | — |
| F11 | Outside discrepancy | QDD’s aggregator forecasts higher P2 revenue and positive EPS, while the capacity, crop and policy sources support a cycle without fixing its timing. [QDD, Consensus Estimates](https://www.qddresearch.com/us/bg/), [USDA ERS, soybean meal report, pp. 2–9](https://www.ers.usda.gov/media/30507/special-article-us-soybean-meal-exports-reach-new-highs.pdf#page=2) | Rejected | — |
| F12 | Outside discrepancy | MCH’s systematic DCF uses dated net debt, added share dilution and a 10× exit multiple, while its stated 6% capex intensity fails to reconcile with its own schedule. [MCH Analysis, DCF Line Items and Assumption Register](https://www.mchanalysis.com/research/bg-research-2026.html) | Rejected | — |
| F13 | Outside discrepancy | MCH’s systematic scenario template treats ordinary cycle phases as outcomes and supplies insufficient evidence for a separate permanent global reset. [MCH Analysis, Scenario Analysis and Anti-Thesis](https://www.mchanalysis.com/research/bg-research-2026.html), [USDA ERS, December soybean meal report, pp. 2–9](https://www.ers.usda.gov/media/30507/special-article-us-soybean-meal-exports-reach-new-highs.pdf#page=2) | Rejected | — |

## Workings

USD per share. This table compares the published model with the independent rebuild **before** corrections.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A Integrated Network | $125.91 | $125.91 |
| B Competitive Bypass | $53.22 | $53.22 |
| C Fuel Contracting | $185.43 | $185.43 |
| D Feedstock Substitution | $83.56 | $83.56 |
| E Funding Failure | $0.00 | $0.00 |

## Consensus

Revenue and net income in USD billions. EPS in USD per share. P1 and P2 end December 15, 2027 and 2028, respectively.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | Undervaluable consensus, rebased on published net income | 94.919 | 1.829 | 9.43 |
| 1 | QDD consensus, period rebased, source EPS denominator | 96.676 | Not published | 10.76 |
| 1 | Model, A–D contribution at original probabilities | 88.113 | 1.388 | 7.16 |
| 1 | Model, conditional on a going concern | 92.751 | 1.461 | 7.53 |
| 1 | Model, most likely outcome A | 92.739 | 1.479 | 7.63 |
| 2 | Undervaluable consensus, rebased on published net income | 94.934 | 2.003 | 10.33 |
| 2 | QDD consensus, period rebased, source EPS denominator | 97.956 | Not published | 11.61 |
| 2 | Model, A–D contribution at original probabilities | 79.644 | −0.145 | −0.75 |
| 2 | Model, conditional on a going concern | 83.836 | −0.153 | −0.79 |
| 2 | Model, most likely outcome A | 84.137 | −0.062 | −0.32 |

## Gaps

Undervaluable’s rebased consensus less outcome A, USD millions. Scale uses A’s net margin in each period. A’s P2 net margin is negative, so selling more at that margin reduces income. Rebased share count affects EPS and contributes zero to the dollar income gap. After subtracting scale, the combined accounting-basis and margin residual is **$315.0m in P1** and **$2,073.2m in P2**.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| 1 | +349.8 | Not computable. Vendor does not identify forecast earnings adjustments. | +34.8 | Not computable separately. Basis and margin together are +315.0. |
| 2 | +2,065.2 | Not computable. Vendor does not identify forecast earnings adjustments. | −8.0 | Not computable separately. Basis and margin together are +2,073.2. |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $147.44 | $108.38 | $104.87 | $131.64 |
| B | $61.10 | $45.59 | $43.66 | $46.67 |
| C | $219.22 | $158.99 | $152.62 | $190.78 |
| D | $97.57 | $71.52 | $68.74 | $76.06 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Network | 0.55 | $125.27 |
| B | Competitive Bypass | 0.15 | $52.33 |
| C | Fuel Contracting | 0.15 | $184.98 |
| D | Feedstock Substitution | 0.10 | $82.79 |
| E | Funding Failure | 0.05 | $0.00 |

**Weighted fair value is $112.77 per share.** The printed scenario values sum to $112.774 at exactly 1.00 total probability. Weighting before rounding each scenario gives $112.77606512. The reported fair value uses the printed values, as specified. The JSON parses and matches those values and probabilities.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.55 → 0.55 | $125.91 → $125.06 |
| F1 | B | 0.15 → 0.15 | $53.22 → $52.13 |
| F1 | C | 0.15 → 0.15 | $185.43 → $184.76 |
| F1 | D | 0.10 → 0.10 | $83.56 → $82.58 |
| F2 | A | 0.55 → 0.55 | $125.06 → $125.09 |
| F2 | B | 0.15 → 0.15 | $52.13 → $52.15 |
| F2 | C | 0.15 → 0.15 | $184.76 → $184.80 |
| F2 | D | 0.10 → 0.10 | $82.58 → $82.61 |
| F3 | A | 0.55 → 0.55 | $125.09 → $125.26 |
| F3 | B | 0.15 → 0.15 | $52.15 → $52.31 |
| F3 | C | 0.15 → 0.15 | $184.80 → $184.97 |
| F3 | D | 0.10 → 0.10 | $82.61 → $82.77 |
| F4 | A | 0.55 → 0.55 | $125.26 → $125.27 |
| F4 | B | 0.15 → 0.15 | $52.31 → $52.33 |
| F4 | C | 0.15 → 0.15 | $184.97 → $184.98 |
| F4 | D | 0.10 → 0.10 | $82.77 → $82.79 |

```json
[
  {"name": "Integrated Network", "probability": 0.55, "fair_value": 125.27},
  {"name": "Competitive Bypass", "probability": 0.15, "fair_value": 52.33},
  {"name": "Fuel Contracting", "probability": 0.15, "fair_value": 184.98},
  {"name": "Feedstock Substitution", "probability": 0.10, "fair_value": 82.79},
  {"name": "Funding Failure", "probability": 0.05, "fair_value": 0.00}
]
```