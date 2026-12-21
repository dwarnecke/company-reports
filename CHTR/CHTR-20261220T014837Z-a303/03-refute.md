# Charter Communications refutation

**Revised probability-weighted fair value is $354.45 per Nasdaq CHTR share as of December 19, 2026**, up $18.64 from the model. Most of the increase comes from correcting near-term capex to reflect management’s November outlook. The refinancing calculation, December cash-tax bridge and a contractual receivable account for the rest. The six operating paths and their probabilities remain in place.

Figures are USD billions unless stated otherwise. **S** means sourced, **D** derived and **J** judgment. External sources were retrieved December 19, 2026, U.S. Central. The valuation uses 164.814320 million diluted common equivalents, a 9.60% discount rate and 2.00% terminal growth. The receivable correction brings the debt share of book invested capital to 78.5349%.

## Evidence and working

I recorded the ten-year failure stories before searching and saved the independent findings before reading investment opinions. The independent rebuild starts from Q3 pro forma product revenue and separate customer counts, with its own pricing, cost, capex and financing paths. It does not use the prior model’s annual schedules. [Premortem](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-premortem.md), [Findings recorded before outside views](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-own-findings.md), [Independent rebuild](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-independent.ps1).

### What changed

- **F1 — Terminal debt service.** Let \(D_{10}\) be funded debt at the end of year 10 and \(B_{11}=L\times\text{net investment}_{11}\). In terminal year \(11+n\), opening debt is \(D_{10}+B_{11}[(1+g)^n-1]/g\). The old perpetuity grew interest on all of \(D_{10}\) at \(g\). The corrected model charges the exit coupon on the actual debt path, applies the terminal interest-deduction screen and carries those same cash flows into the Cox preferred exercise calculation. For example, C starts the terminal period with $81.02bn of debt and adds $0.91bn in P11. Growing the entire opening debt balance by 2% would imply about $1.62bn of additional debt in the first year. B has the opposite mismatch, so this correction reduces B’s value. The exit coupon remains a financing assumption. [Charter, 3Q26 Debt Schedules, principal and coupon tables](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318#page=6), [Corrected PowerShell calculation](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-dcf.ps1).
- **F2 — Capital spending.** Interim CFO Kevin Howard put 2027 combined capex at **$11bn or less before transition capital** on the November 6 call (S). The original P1 forecasts were $12.15bn–$12.64bn. The corrected P1 range is $10.95bn–$11.22bn, including transition capital and the December 2026 stub. Charter’s earlier slide also puts standalone legacy capex at $7.5bn–$8.0bn in 2028 and 2029 (S). The revised combined core inputs for those two years are $9.55bn/$9.55bn in A, $10.15bn/$10.35bn in B, $9.25bn/$9.00bn in C, $9.85bn/$9.70bn in D and $9.45bn/$9.40bn in E (J). They allow for Cox and each scenario’s build needs. The reductions come from rural construction, other extensions and upgrade spending. The 2028–29 combined inputs are estimates. The evidence supports a near-term spending step-down and gives less information about replacement spending after it. [Charter, November 6 investor call archive](https://ir.charter.com/events/event-details/3q26-charter-investor-conference-call), [Kevin Howard’s prepared remarks, Capital Expenditures and Cash Taxes, transcript](https://singjupost.com/charter-communications-q3-2026-earnings-call-transcript/), [Charter, 2Q26 Results Presentation, slide 11](https://ir.charter.com/static-files/cd81c53c-7c32-451c-ba82-8f9dc5625759#page=12).
- **F3 — Cash taxes at the valuation date.** Charter reported $64m, $101m and $431m of net cash tax in Q1 through Q3 (S). Adding the old $270m Q4 estimate gives $866m, above the $500m–$800m outlook repeated on November 6 (S). The correction uses $204m for Q4, the high end of the remaining allowance. The modeled tender revolver draw falls from $459m to $401m, and opening funded principal falls to $108.220bn (D). The 25% normalized book tax rate remains in the operating forecast. [Charter, 1Q26 Results Presentation, Cash Taxes](https://ir.charter.com/static-files/48559221-10a2-46d6-96ca-2d42bbbd3690#page=13), [Charter, 2Q26 Results Presentation, Cash Taxes](https://ir.charter.com/static-files/cd81c53c-7c32-451c-ba82-8f9dc5625759#page=13), [Charter, 3Q26 Results Presentation, slide 17](https://ir.charter.com/static-files/5f075804-b1eb-44f4-bf7e-b33b7300957f#page=18), [November 6 call, cash-tax outlook](https://singjupost.com/charter-communications-q3-2026-earnings-call-transcript/).
- **F4 — Comscore receivable.** Comscore agreed to pay $2m each to Charter and Liberty on June 30, 2028, even if they no longer held its securities. Charter succeeded to Liberty’s position at closing. The combined $4m payment has a $3.476m present value at the run’s discount rate (D). I treated it as a nonoperating receivable and used two-thirds of Comscore’s $4.9m recorded aggregate liability as the September book reclassification proxy. The carrying amount within Charter’s accounts and any separate realization tax are undisclosed. Transfer limits and the continuing data-licensing relationship make the strategic securities harder to treat as available proceeds. The receivable is absorbed by senior claims in F. [Comscore, September 2026 Form 10-Q, Notes 6 and 9](https://www.sec.gov/Archives/edgar/data/1158172/000115817226000083/scor-20260930.htm), [Charter, Comscore Schedule 13D/A, Items 4–5](https://www.sec.gov/Archives/edgar/data/1091667/000114036126034034/xslSCHEDULE_13D_X02/primary_doc.xml), [Comscore, recapitalization proxy, stockholders agreement transfer provisions](https://www.sec.gov/Archives/edgar/data/1158172/000119312525272289/d84672ddef14a.htm).

### What held up

The independent Q4 rebuild gives sales of **$16.594bn** and capex of **$3.176bn** (D), against $16.515bn and $3.188bn in the original model. Q3 pro forma sales were $16.505bn, or $66.020bn annualized. The independently rebuilt P1 revenue range is $63.29bn–$66.14bn, and the corrected P1 capex range in the independent rebuild is $10.88bn–$11.20bn. Independent P5/P10 revenues are A $67.70bn/$74.63bn, B $77.10bn/$90.96bn, C $56.16bn/$54.36bn, D $63.86bn/$69.29bn and E $64.99bn/$71.31bn. The largest deviation from research is B’s P10 revenue, 5.8% above its rough size. The value differences come chiefly from expenses, capital intensity and funding rather than a different market size. [Charter, Q3 2026 release, pro forma addendum](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm), [Independent annual schedules, with capex outlook](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-independent-guided.md).

- **M1, installed last mile.** CableLabs and Comcast demonstrate that rival cable operators can use the same upgrade technology. The defensible advantage is local use of plant already installed. AT&T’s October open-access venture with GIP and CPP Investments weakens that barrier by combining outside infrastructure capital and retail demand. This is a credible route to C. Where effective overlap is limited, the cost advantage can persist. The 10.50% new-capital return in A, D and E and 11.50% in B exceed the 8.40%–8.71% historical total-company book returns and fall below the 12.10% cable benchmark. The bridge is reuse of installed capacity, especially in B. Charter-specific incremental returns are unavailable. I retained the premiums as conditional judgments and retained C at \(R=r\). The independent C margin is 11.48% in P10 against 13.57% in the corrected model. At the independent margin C still floors at zero. That gap is a material unresolved difference in cost flexibility. [CableLabs, DOCSIS 4.0 technology and shared specification](https://www.cablelabs.com/technologies/docsis-4-0-technology), [Comcast and CommScope, DOCSIS 4.0 deployment](https://corporate.comcast.com/press/releases/comcast-commscope-notch-milestone-next-generation-connectivity-millions-across-us), [AT&T, GIP and CPP Investments, October 6 joint venture](https://about.att.com/story/2026/forged-fiber-37-gigapower-joint-venture.html), [Charter FY2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [Damodaran, January 2026 Margins and ROC, Cable TV row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html).
- **M2 and M3.** Charter’s enterprise contracts generally run one to seven years, with a weighted average of about three (S). In-term fees support M2’s time-boxed durability. Renewal pricing and retention beyond the contract term are undisclosed. M3 survives only in equipped buildings where existing wiring and access lower the cost of serving tenants. FCC rules bar covered exclusionary arrangements and require disclosure of certain exclusive marketing. The valuation assigns neither item a separate terminal return premium. [Charter FY2025 Form 10-K, revenue recognition and remaining performance obligations](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000017/chtr-20251231.htm), [FCC 22-12, Improving Competitive Broadband Access to Multiple Tenant Environments, §§ III.A–C](https://docs.fcc.gov/public/attachments/FCC-22-12A1.pdf).
- **Probabilities and recovery.** The operating cases have distinct causes. A is gradual share loss, B paid convergence, C viable substitute access, D migration failure and E a residential wholesale reset. F applies when a funding failure transfers control. A downturn in ads or a weak credit market can condition the operating cases without creating another case. The independent F waterfall gives enterprise value of $97.41bn from $19.1bn of EBITDA at 5.10× (J/D) and about **−$65.13 per share** before the floor. The Optimum carve-out depended on negotiated terms and releases. Charter’s own reorganization cancelled old common. The evidence gives no basis to assign that carve-out to Charter’s central F case or to change its 6% probability. I found no verified company development after the valuation cutoff and through retrieval that changes these paths. Charter schedules its December-quarter results for January 29, 2027. [Optimum, December 2026 Disclosure Statement, §§ II and IV](https://www.sec.gov/Archives/edgar/data/1702780/000121390026130300/ea031577601ex99-2.htm), [Charter, FY2010 Form 10-K, emergence from Chapter 11](https://www.sec.gov/Archives/edgar/data/1091667/000109166711000029/body.htm), [Charter, December 15 results announcement](https://corporate.charter.com/newsroom/charter-to-hold-webcast-to-discuss-fourth-quarter-and-full-year-2026-financial-and-operating-results).
- **Presentation corrections.** The $6.326bn franchise charge applied to a **legacy Charter** accounting unit. Its removal from normalized cash earnings was already correct. Research’s mobile method row called the handset facility financing, while research’s capital note and the model netted it against the financed receivables. The bankruptcy-remote, asset-specific facility supports the model treatment. [Charter, Q3 2026 Form 10-Q, Note 7 and MD&A, Valuation and Impairment of Franchises and Goodwill](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm).

### Outside valuation comparisons

| View | Comparison on this run’s basis | Result |
|---|---|---|
| **Stock Analyza, December 4**, transparent independent FCFE analysis | $45 bear, $259 base and $652 bull, using five years, 162.75m common equivalents, a 10.61% cost of equity and −2% base terminal cash-flow growth. It subtracts preferred distributions and cash required to deleverage. Its P5 adjusted EBITDA of $25.97bn is close to A’s $25.96bn on the same add-back basis (D). At its own discount rate, changing terminal growth to zero takes its base to $358. | Most of its central valuation gap comes from what it assumes after year five and the required return. Charter’s ownership slide supports the higher share count used here. Its useful capex challenge is F2. [Stock Analyza, December 4, valuation methodology, cash-flow table and sensitivities](https://stockanalyza.com/analysis/chtr/), [Charter, 3Q26 Results Presentation, slide 18](https://ir.charter.com/static-files/5f075804-b1eb-44f4-bf7e-b33b7300957f#page=19). |
| **Fundamental Research Corp., December 16**, automated DCF | $4,902.70 per share, $3.93bn starting free cash flow, 74.8% EPS growth input, five years, 10% discount rate, 3% terminal growth and 116.94m shares. Its public inputs do not establish a consistent owner-cash definition or debt bridge. | Charter’s disclosed free cash flow is operating cash less capex and capital accrual effects. A rebound in EPS from a year with a franchise impairment and debt gains cannot establish five years of comparable cash growth. The quoted denominator also omits economic units. [FRC, Charter fair-value model inputs](https://www.researchfrc.com/stocks/CHTR/charter-communications-inc), [Charter, Q3 2026 release, non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000072/chtrex991earningsrelease93.htm). |
| **Alluvium Q3 investor letter** and **Morningstar July 17 and November 6 research** | Alluvium capitalizes maintainable owner earnings and tests 6.5% debt interest. It does not publish a comparable Charter share bridge, forecast horizon or capitalization rate. Morningstar’s public July value was $280 before the closings. Its November note expects a smaller business and deleveraging, with the revised DCF inputs unavailable. | Charter’s $108.574bn September principal and 3.93× management leverage support the starting financing concerns. Weaker broadband penetration fits A and C. Lower capital spending supports F2. The sources provide no distinct cause with a supported new value. [Alluvium, September 2026 quarterly letter, Charter discussion](https://seekingalpha.com/article/4961344-conventum-alluvium-global-fund-q3-2026-report), [Morningstar, July 17 cable penetration note](https://www.morningstar.com/stocks/us-cable-lower-broadband-penetration-assumptions-hit-fair-values-shares-still-look-cheap), [Morningstar, November 6 Charter note](https://www.morningstar.com/company-reports/1509398-adding-cox-wont-solve-charters-growth-challenges-but-it-does-bring-cost-cutting-opportunities), [Charter, Q3 2026 Form 10-Q, Liquidity and Capital Resources](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). |
| **Reported analyst extremes**, December 9 and 14 | BNP Paribas $76 and MoffettNathanson $505. The publicly accessible reports state targets and dates. They do not provide the cash flows, horizon, share counts or discount rates needed for a valuation bridge. | Treated as evidence of disagreement only. The disclosed operating claims were tested against the underlying filings and forecasts above. [MT Newswires via MarketScreener, December 14 and December 9 target notices](https://www.marketscreener.com/news/moffettnathanson-adjusts-price-target-on-charter-communications-to-505-from-490-ce7850deda89f024). |

### Recomputed schedules

These schedules cover A–E, the cases changed by F1–F4. Cash tax includes the effect of the revised capex timing. P11 gives the first terminal-year cash flow before the separate fixed-interest and preferred adjustments. The operating balance sheets reconcile in every explicit period. [Full corrected annual schedules](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-corrected-schedules.md).

| ID | P | Revenue | EBIT | Cash tax | Common NI | Capex | Net investment | Net borrowing | Owner CF | End debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 64.49 | 12.42 | 1.52 | 4.57 | 11.14 | −0.04 | −2.31 | 2.31 | 105.92 |
| A | 2 | 65.17 | 12.89 | 1.86 | 5.01 | 9.66 | −1.44 | −6.52 | −0.07 | 99.40 |
| A | 3 | 65.12 | 12.90 | 1.97 | 5.28 | 9.42 | −1.29 | −7.18 | −0.62 | 92.22 |
| A | 4 | 66.67 | 13.58 | 2.08 | 6.08 | 10.89 | −0.42 | −0.33 | 6.17 | 91.89 |
| A | 5 | 67.72 | 14.01 | 2.11 | 6.17 | 11.03 | −0.07 | −0.05 | 6.18 | 91.83 |
| A | 6 | 69.25 | 14.50 | 2.17 | 6.45 | 11.31 | 0.08 | 0.06 | 6.44 | 91.90 |
| A | 7 | 70.13 | 14.59 | 2.15 | 6.46 | 11.60 | 0.33 | 0.26 | 6.39 | 92.16 |
| A | 8 | 71.56 | 15.01 | 2.23 | 6.71 | 12.06 | 0.69 | 0.54 | 6.56 | 92.70 |
| A | 9 | 73.04 | 15.73 | 2.39 | 7.16 | 12.70 | 1.49 | 1.17 | 6.84 | 93.87 |
| A | 10 | 74.51 | 16.29 | 2.55 | 7.50 | 13.47 | 2.29 | 1.80 | 7.00 | 95.67 |
| A | 11 | 76.00 | 16.62 | 2.68 | 7.63 | 13.71 | 2.37 | 1.86 | 7.12 | 97.53 |
| B | 1 | 65.33 | 13.20 | 1.71 | 5.15 | 11.15 | −0.13 | −2.31 | 2.97 | 105.92 |
| B | 2 | 67.99 | 15.02 | 2.31 | 6.61 | 10.24 | −1.15 | −5.37 | 2.40 | 100.55 |
| B | 3 | 70.28 | 16.54 | 2.76 | 7.96 | 10.21 | −0.90 | −0.70 | 8.15 | 99.84 |
| B | 4 | 73.83 | 18.01 | 2.93 | 9.01 | 11.87 | 0.11 | 0.09 | 8.99 | 99.93 |
| B | 5 | 76.73 | 19.05 | 3.12 | 9.59 | 12.13 | 0.52 | 0.41 | 9.48 | 100.34 |
| B | 6 | 79.96 | 20.18 | 3.34 | 10.36 | 12.51 | 0.69 | 0.54 | 10.21 | 100.88 |
| B | 7 | 82.30 | 20.86 | 3.47 | 10.81 | 12.90 | 0.97 | 0.76 | 10.60 | 101.65 |
| B | 8 | 85.21 | 21.87 | 3.73 | 11.49 | 13.44 | 1.34 | 1.06 | 11.20 | 102.70 |
| B | 9 | 87.94 | 22.99 | 4.02 | 12.25 | 14.17 | 2.21 | 1.74 | 11.77 | 104.44 |
| B | 10 | 90.46 | 23.82 | 4.28 | 12.77 | 14.99 | 3.05 | 2.39 | 12.11 | 106.84 |
| B | 11 | 92.27 | 24.30 | 4.47 | 13.00 | 15.21 | 3.17 | 2.49 | 12.32 | 109.33 |
| C | 1 | 62.79 | 11.16 | 1.23 | 3.63 | 10.95 | −0.03 | −2.31 | 1.35 | 105.92 |
| C | 2 | 60.97 | 10.28 | 1.24 | 3.06 | 9.37 | −1.41 | −5.35 | −0.88 | 100.56 |
| C | 3 | 58.08 | 8.77 | 0.93 | 2.12 | 8.89 | −1.44 | −5.76 | −2.20 | 94.80 |
| C | 4 | 56.79 | 8.41 | 0.93 | 2.04 | 9.37 | −1.30 | −2.55 | 0.79 | 92.25 |
| C | 5 | 54.86 | 7.72 | 0.72 | 1.28 | 8.98 | −1.32 | −3.90 | −1.31 | 88.35 |
| C | 6 | 54.16 | 7.32 | 0.64 | 1.03 | 9.06 | −1.32 | −2.68 | −0.33 | 85.67 |
| C | 7 | 53.13 | 6.75 | 0.52 | 0.61 | 9.19 | −1.14 | −3.30 | −1.55 | 82.37 |
| C | 8 | 52.62 | 6.51 | 0.41 | 0.51 | 9.56 | −0.81 | −1.95 | −0.63 | 80.42 |
| C | 9 | 52.76 | 6.81 | 0.41 | 0.74 | 10.31 | 0.09 | −0.28 | 0.37 | 80.14 |
| C | 10 | 53.31 | 7.23 | 0.46 | 1.00 | 11.29 | 1.12 | 0.88 | 0.76 | 81.02 |
| C | 11 | 54.37 | 7.38 | 0.51 | 1.00 | 11.54 | 1.15 | 0.91 | 0.75 | 81.92 |
| D | 1 | 63.79 | 10.98 | 1.14 | 3.49 | 11.22 | 0.09 | −2.31 | 1.09 | 105.92 |
| D | 2 | 63.40 | 10.40 | 1.18 | 3.15 | 10.03 | −1.01 | −6.52 | −2.36 | 99.40 |
| D | 3 | 62.20 | 9.37 | 1.04 | 2.63 | 9.67 | −0.93 | −7.18 | −3.62 | 92.22 |
| D | 4 | 62.80 | 9.97 | 1.20 | 3.37 | 10.62 | −0.50 | −0.67 | 3.20 | 91.54 |
| D | 5 | 63.11 | 10.45 | 1.26 | 3.44 | 10.50 | −0.36 | −0.29 | 3.52 | 91.26 |
| D | 6 | 64.22 | 10.85 | 1.29 | 3.62 | 10.73 | −0.27 | −0.21 | 3.68 | 91.05 |
| D | 7 | 64.87 | 10.94 | 1.26 | 3.61 | 10.99 | −0.03 | −0.02 | 3.62 | 91.03 |
| D | 8 | 66.06 | 11.36 | 1.33 | 3.84 | 11.38 | 0.28 | 0.22 | 3.78 | 91.25 |
| D | 9 | 67.42 | 12.07 | 1.47 | 4.28 | 12.01 | 1.07 | 0.84 | 4.05 | 92.09 |
| D | 10 | 68.89 | 12.70 | 1.62 | 4.65 | 12.74 | 1.85 | 1.45 | 4.26 | 93.54 |
| D | 11 | 70.27 | 12.95 | 1.72 | 4.73 | 12.91 | 1.85 | 1.45 | 4.34 | 95.00 |
| E | 1 | 64.04 | 11.94 | 1.40 | 4.21 | 11.09 | −0.06 | −2.31 | 1.96 | 105.92 |
| E | 2 | 63.84 | 11.71 | 1.58 | 4.13 | 9.56 | −1.48 | −6.52 | −0.90 | 99.40 |
| E | 3 | 62.71 | 10.95 | 1.50 | 3.82 | 9.28 | −1.37 | −6.65 | −1.46 | 92.75 |
| E | 4 | 63.65 | 11.47 | 1.57 | 4.46 | 10.62 | −0.61 | −0.48 | 4.59 | 92.27 |
| E | 5 | 64.42 | 11.83 | 1.58 | 4.46 | 10.71 | −0.28 | −0.22 | 4.52 | 92.05 |
| E | 6 | 65.72 | 12.26 | 1.62 | 4.69 | 10.98 | −0.12 | −0.09 | 4.71 | 91.95 |
| E | 7 | 66.47 | 12.34 | 1.59 | 4.67 | 11.27 | 0.15 | 0.12 | 4.64 | 92.08 |
| E | 8 | 67.77 | 12.76 | 1.65 | 4.90 | 11.71 | 0.49 | 0.38 | 4.80 | 92.46 |
| E | 9 | 69.35 | 13.52 | 1.82 | 5.39 | 12.32 | 1.26 | 0.99 | 5.11 | 93.45 |
| E | 10 | 71.12 | 14.23 | 2.00 | 5.82 | 13.06 | 2.02 | 1.59 | 5.38 | 95.04 |
| E | 11 | 72.54 | 14.51 | 2.11 | 5.92 | 13.27 | 2.07 | 1.63 | 5.47 | 96.66 |

| ID | PV of P1–P10 cash | PV of P11 Gordon value | PV of fixed preferred coupon correction | PV of terminal debt correction | PV of conversion right deducted |
|---|---:|---:|---:|---:|---:|
| A | 25.80 | 37.47 | +0.45 | +0.12 | −1.38 |
| B | 49.98 | 64.83 | +0.45 | −0.87 | −4.45 |
| C | −2.31 | 3.97 | +0.45 | +2.11 | −0.01 |
| D | 10.04 | 22.81 | +0.45 | +1.12 | −0.24 |
| E | 17.83 | 28.79 | +0.45 | +0.72 | −0.53 |

## Futures

| Story | Assumption it breaks | Strongest evidence today | Outcome that covers it or finding |
|---|---|---|---|
| Wholesale-funded fiber reaches overlapping neighborhoods. Lower density erodes margins, then weakens refinancing. | Local duplication cost protects enough subscriber density. | AT&T is combining two commercial open-access networks with institutional capital. Frontier’s historical subscriber ramp shows the competitive mechanism. [AT&T, October 6 joint venture](https://about.att.com/story/2026/forged-fiber-37-gigapower-joint-venture.html), [Frontier, FY2024 fiber subscriber metrics](https://www.sec.gov/Archives/edgar/data/20520/000114036125005263/ef20043706_ex99-1.htm). | C while refinancing is available. F if rollover fails. |
| Verizon reprices wholesale mobile access, weakening both mobile and broadband acquisition. | Charter maintains unit economics as promotions convert to paid subscriptions. | The residential wholesale relationship exists and Verizon competes for the same converged customers. The additional T-Mobile agreement is scoped to businesses. [Verizon, Q3 2026 Form 10-Q, business overview and Frontier acquisition](https://www.sec.gov/Archives/edgar/data/732712/000073271226000052/vz-20260930.htm), [Charter and Comcast, T-Mobile agreement](https://ir.charter.com/news-releases/news-release-details/charter-and-comcast-announce-agreement-leverage-t-mobile-5g/). | E |
| Cox service disruption and mandated onshoring keep costs duplicated. | Systems can be retired while service and retention improve. | The FCC received an 18-month onshoring commitment. Cox lost 77,000 Internet accounts in Q3, with early improvement reported around the package rollout. [FCC, DA 26-211, onshoring commitment](https://docs.fcc.gov/public/attachments/DA-26-211A1.pdf#page=15), [Charter, 3Q26 Results Presentation, Cox subscriber trends](https://ir.charter.com/static-files/5f075804-b1eb-44f4-bf7e-b33b7300957f#page=13). | D |
| Paid convergence adds more subscribers across the existing plant and the new footprint. | Promotions mainly slow fixed losses. | Q3 legacy mobile growth had both volume and rate contributions. Cohort-level retention after the free promotion remains unreported. [Charter, Q3 2026 Form 10-Q, Residential Mobile Service Revenue](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). | B |
| Construction spending steps down even if customer growth takes longer. | Spending follows the old early-year run rate. | The interim CFO quantified a lower 2027 budget before transition costs. The prior legacy capex outlook already showed an additional 2028–29 step-down. [Charter, November 6 call, capital outlook](https://singjupost.com/charter-communications-q3-2026-earnings-call-transcript/), [Charter, 2Q26 Results Presentation, slide 11](https://ir.charter.com/static-files/cd81c53c-7c32-451c-ba82-8f9dc5625759#page=12). | F2 |
| Satellite replaces dense urban access or affordability conditions become general rate controls. | Protected areas keep attractive pricing and utilization. | Starlink offers fixed residential service with tiered network priority. New York imposed specified affordable-service and investment commitments. The evidence establishes local competition and targeted regulation. [Starlink, Residential plan terms](https://starlink.com/support/article/886607c4-df3e-cdbd-4b3b-f998eda7ad98), [New York PSC, 2026 Broadband Report, Charter–Cox conditions](https://documents.dps.ny.gov/public/Common/ViewDoc.aspx?DocRefId=%7B8082B79E-0000-CE6C-9CCA-9CB97B5625D5%7D#page=11). | F7 |
| Creditor negotiations leave a common stub despite insufficient enterprise value. | Strict claim priority determines the cash distribution. | Optimum proposed a conditional 4.45% equity pool as part of a negotiated settlement, while old Charter common was cancelled. [Optimum, Disclosure Statement, § IV](https://www.sec.gov/Archives/edgar/data/1702780/000121390026130300/ea031577601ex99-2.htm), [Charter, FY2010 Form 10-K, emergence](https://www.sec.gov/Archives/edgar/data/1091667/000109166711000029/body.htm). | F11 |

## Findings

| ID | Type | Finding and source | Disposition | Signed effect per share on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Terminal interest grew faster than incremental debt in some cases and slower in B. Rebuilt the funding tail and preferred exercise. [Correction script](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-dcf.ps1) | Confirmed | +$1.31 |
| F2 | Outside discrepancy | Stock Analyza’s capital challenge led to the issuer’s November 6 CFO outlook and earlier capex chart. The blog is inspectable, with company guidance used for the correction. [Stock Analyza](https://stockanalyza.com/analysis/chtr/), [Charter investor call](https://ir.charter.com/events/event-details/3q26-charter-investor-conference-call) | Partly confirmed | +$17.11 |
| F3 | Assumption | Reported year-to-date cash taxes plus the modeled December tax exceeded the CFO’s full-year high end. [Charter earnings-call prepared remarks](https://singjupost.com/charter-communications-q3-2026-earnings-call-transcript/) | Confirmed | +$0.20 |
| F4 | Assumption | Comscore’s June 2028 cash payment is separable. The associated security block has transfer and conversion restrictions. [Comscore Q3 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1158172/000115817226000083/scor-20260930.htm) | Partly confirmed | +$0.02 |
| F5 | Assumption | Corrected the description of the legacy Charter impairment and resolved the research/model classification disagreement on asset-backed EIP funding. [Charter Q3 Form 10-Q, Note 7 and impairment discussion](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm) | Confirmed | $0.00 |
| F6 | Assumption | C’s late cost savings and the protected cases’ terminal return premiums remain uncertain. Peer returns and observed build economics do not establish a better point estimate. [Frontier, FY2024 results](https://www.sec.gov/Archives/edgar/data/20520/000114036125005263/ef20043706_ex99-1.htm), [Damodaran, Cable TV return on capital](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html) | Rejected | |
| F7 | Assumption | Current satellite capacity and state conditions do not establish a separate nationwide pricing shock. [Starlink residential plans](https://starlink.com/us/residential), [New York PSC conditions](https://documents.dps.ny.gov/public/Common/ViewDoc.aspx?DocRefId=%7B8082B79E-0000-CE6C-9CCA-9CB97B5625D5%7D#page=11) | Rejected | |
| F8 | Outside discrepancy | Stock Analyza’s lower base is substantially a horizon, terminal growth and discount-rate difference. The disclosed FCFE method is comparable after those adjustments. [Stock Analyza, sensitivity table](https://stockanalyza.com/analysis/chtr/) | Rejected | |
| F9 | Outside discrepancy | FRC’s automated upper case uses EPS growth as a cash-flow input and omits exchangeable common units. Its visible inputs fail the issuer reconciliation. [FRC, DCF inputs](https://www.researchfrc.com/stocks/CHTR/charter-communications-inc), [Charter, diluted ownership](https://ir.charter.com/static-files/5f075804-b1eb-44f4-bf7e-b33b7300957f#page=19) | Rejected | |
| F10 | Outside discrepancy | Alluvium and Morningstar provide sourced operating arguments but incomplete valuation inputs. The reported broker targets lack public workings. Their arguments fit the existing cases. [Alluvium letter](https://seekingalpha.com/article/4961344-conventum-alluvium-global-fund-q3-2026-report), [Morningstar November 6 note](https://www.morningstar.com/company-reports/1509398-adding-cox-wont-solve-charters-growth-challenges-but-it-does-bring-cost-cutting-opportunities), [MT Newswires target reports](https://www.marketscreener.com/news/moffettnathanson-adjusts-price-target-on-charter-communications-to-505-from-490-ce7850deda89f024) | Rejected | |
| F11 | Assumption | A negotiated common recovery is possible. Charter’s claim shortfall and the absence of a comparable concession support zero in F’s middle case. [Optimum, December plan disclosure](https://www.sec.gov/Archives/edgar/data/1702780/000121390026130300/ea031577601ex99-2.htm), [Charter, FY2010 Form 10-K](https://www.sec.gov/Archives/edgar/data/1091667/000109166711000029/body.htm) | Rejected | |

## Workings

The independent values below incorporate the capex outlook once identified. Before that update, the independently recorded values were $350.11, $701.16, $0.00, $195.06, $262.36 and $0.00, respectively. The independent run uses its own expense and funding estimates. It corroborates the ordering of the cases and shows how easily C’s remaining equity can disappear.

| Outcome | Modeled value before refutation | Independently recomputed value |
|---|---:|---:|
| A · Managed Erosion | $358.99 | $368.10 |
| B · Bundle Adoption | $652.84 | $717.24 |
| C · Access Parity | $0.00 | $0.00 |
| D · Cox Integration Stall | $184.51 | $207.14 |
| E · Wholesale Reset | $263.77 | $279.35 |
| F · Creditor Restructuring | $0.00 | $0.00 |

## Consensus

MarketScreener’s December snapshot carries calendar FY2027/FY2028 revenue of $64.567bn/$63.845bn and parent net income of $5.721bn/$6.279bn (S). I rebase each annual figure by adding 12/92 of the prior Q4 and removing 12/92 of the current Q4. Q4 2028 is the annual figure less the three published quarterly estimates. To compare with the model’s economic common earnings, I gross up parent earnings using its approximately 70.2% share of the diluted common base, then divide by 164.814320m for EPS. This assumes comparable earnings per economic unit and cannot remove any undisclosed analyst adjustments or tax-allocation differences. F uses C’s operating results as a proxy before the restructuring date solely for this diagnostic. [MarketScreener, Charter calendar, annual and quarterly results tables](https://www.marketscreener.com/quote/stock/CHARTER-COMMUNICATIONS-IN-27738754/calendar/), [Charter, 3Q26 Results Presentation, economic ownership](https://ir.charter.com/static-files/5f075804-b1eb-44f4-bf7e-b33b7300957f#page=19).

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 · Dec. 19, 2027 | Consensus, rebased to all common | 64.60 | 8.11 | $49.18 |
| P1 | Probability-weighted model | 64.25 | 4.40 | $26.67 |
| P1 | A · Managed Erosion | 64.49 | 4.57 | $27.74 |
| P2 · Dec. 19, 2028 | Consensus, rebased to all common | 63.92 | 9.00 | $54.64 |
| P2 | Probability-weighted model | 64.76 | 4.78 | $29.00 |
| P2 | A · Managed Erosion | 65.17 | 5.01 | $30.41 |

Revenue differs by less than $1bn between consensus and the weighted model in each period. The consensus earnings gap begins above the financing line. Its published calendar EBIT is approximately $15bn in both years, compared with $12.42bn and $12.89bn for A on this run’s close dates. Grossing up parent earnings widens the comparison further. The public estimates do not disclose enough detail to attribute the remainder to specific depreciation, tax, ownership or earnings adjustments. [MarketScreener, Charter calendar, annual EBIT and net income](https://www.marketscreener.com/quote/stock/CHARTER-COMMUNICATIONS-IN-27738754/calendar/).

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at peak margin |
|---|---:|---:|---:|---:|
| A | $441.20 | $329.86 | $345.72 | $379.03 |
| B | $773.26 | $583.77 | $618.30 | $667.11 |
| C | $33.84 | $19.18 | $11.12 | $109.54 |
| D | $246.69 | $176.53 | $181.87 | $207.44 |
| E | $335.63 | $248.22 | $257.85 | $286.80 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.40 → 0.40 | $358.99 → $359.72 |
| F1 | B | 0.25 → 0.25 | $652.84 → $648.20 |
| F1 | C | 0.15 → 0.15 | $0.00 → $9.21 |
| F1 | D | 0.10 → 0.10 | $184.51 → $190.89 |
| F1 | E | 0.04 → 0.04 | $263.77 → $267.82 |
| F2 | A | 0.40 → 0.40 | $359.72 → $378.87 |
| F2 | B | 0.25 → 0.25 | $648.20 → $666.79 |
| F2 | C | 0.15 → 0.15 | $9.21 → $25.37 |
| F2 | D | 0.10 → 0.10 | $190.89 → $207.18 |
| F2 | E | 0.04 → 0.04 | $267.82 → $286.53 |
| F3 | A | 0.40 → 0.40 | $378.87 → $379.01 |
| F3 | B | 0.25 → 0.25 | $666.79 → $667.09 |
| F3 | C | 0.15 → 0.15 | $25.37 → $25.62 |
| F3 | D | 0.10 → 0.10 | $207.18 → $207.42 |
| F3 | E | 0.04 → 0.04 | $286.53 → $286.78 |
| F4 | A | 0.40 → 0.40 | $379.01 → $379.03 |
| F4 | B | 0.25 → 0.25 | $667.09 → $667.11 |
| F4 | C | 0.15 → 0.15 | $25.62 → $25.64 |
| F4 | D | 0.10 → 0.10 | $207.42 → $207.44 |
| F4 | E | 0.04 → 0.04 | $286.78 → $286.80 |

## Outcome table

**Weighted fair value is $354.45 per share.** The printed values and JSON both recompute to $354.4515 before rounding, and probabilities sum to 1.00. [PowerShell reconciliation and export](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261220T014837Z-a303/workings/03-refute-report.ps1).

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Managed Erosion | 0.40 | $379.03 |
| B | Bundle Adoption | 0.25 | $667.11 |
| C | Access Parity | 0.15 | $25.64 |
| D | Cox Integration Stall | 0.10 | $207.44 |
| E | Wholesale Reset | 0.04 | $286.80 |
| F | Creditor Restructuring | 0.06 | $0.00 |

```json
[
  {"name": "Managed Erosion", "probability": 0.40, "fair_value": 379.03},
  {"name": "Bundle Adoption", "probability": 0.25, "fair_value": 667.11},
  {"name": "Access Parity", "probability": 0.15, "fair_value": 25.64},
  {"name": "Cox Integration Stall", "probability": 0.10, "fair_value": 207.44},
  {"name": "Wholesale Reset", "probability": 0.04, "fair_value": 286.80},
  {"name": "Creditor Restructuring", "probability": 0.06, "fair_value": 0.00}
]
```