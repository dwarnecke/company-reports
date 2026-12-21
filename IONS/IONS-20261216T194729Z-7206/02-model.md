# Ionis Pharmaceuticals (Nasdaq: IONS) valuation model

**Constants** · Valuation date **December 16, 2026** · **`r = 0.0484 + 0.0462 = 0.0946`** · Treasury nominal 10-year par yield **4.84%**, December 15, 2026, latest published observation available at the valuation cutoff · Damodaran implied U.S. equity risk premium **4.62%**, December 1, 2026, trailing 12 months with adjusted payout · **177.6725 million diluted common shares** · **$1,570.567 million excess assets** · **`L = 82.9750%`** · **`g = 2.50%`** · USD millions except per-share values and where indicated. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 15 row and 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, December 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## 1. Forecasts and values

The nine research probabilities give a **probability-weighted value of $27.09 per diluted share**. The eight going concerns range from **$8.95 to $55.46**. Common recovery in creditor restructuring is **$0.00**, with an unfloored residual of **−$1.24 per share**. All source retrieval dates are December 16, 2026. Reported balances and contract terms are sourced. The forecast inputs are judgments, and the schedules, sensitivities and values are derived. The [PowerShell model](/C:/Users/Dylan/projects/company-reports/IONS/IONS-20261216T194729Z-7206/workings/02-model-dcf.ps1) uses decimal arithmetic, checks a known discount calculation and reconciles all 80 annual balance sheets.

### Opening cash, equity claims and financing

- **Cash at the valuation date.** September 30 cash and short-term investments were $1,883.907 million. The bridge subtracts an estimated $215.219 million through December 16, leaving $1,668.688 million. It prorates 77 of 92 days of recurring Q4 activity, includes the $30 million GSK milestone earned in October, deducts approximately $5.0 million of scheduled coupon and allows for assigned royalties, capex, working capital and interest receipts. The milestone receipt date is estimated. Excess assets subtract a $100 million operating cash reserve and add $1.879 million of unrestricted listed equity. The model excludes $55.4 million of sale-restricted listed equity and $19.816 million of illiquid private holdings. The filings did not identify a material trapped balance requiring a further deduction. Investment income on cash and securities is excluded from forecast profit. [Ionis September 2026 Form 10-Q, balance sheet, Notes 5, 7, 8 and 11, and Liquidity](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) · [Ionis FY2025 Form 10-K, Note 9, foreign earnings](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm)
- **Diluted shares.** The 166.5451 million November 3 basic shares are filed. The model adds 5.842275 million full-value awards and 10.685102 million options weighted by $37.74 ÷ $76.30, using the filed employee grant-date option and RSU values as a price-independent common-equivalent proxy. The award count and basic shares come from different reporting dates. Exact December 16 awards, forfeitures and exercises are unavailable, and the grant-value ratio is an approximation. The converts stay in debt. The denominator is fixed, with SBC charged to earnings and shortfalls funded by existing owners at `r`. [Ionis 2026 Proxy, Proposal 3, equity awards outstanding](https://www.sec.gov/Archives/edgar/data/874015/000114036126016388/ny20063671x1_def14a.htm) · [Ionis September 2026 Form 10-Q, cover and Notes 6, 9 and 11](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm)
- **Debt and leases.** `L` uses funded book invested capital as the financing base. Book financing of $1,918.491 million comprises $1,324.263 million of converts, an estimated $8.6 million mortgage principal, $566.028 million of assigned-royalty liability and an estimated $19.6 million sale-leaseback financing component. Add $393.640 million of book equity for the $2,312.131 million denominator. Cash is addressed separately in the equity bridge. The forecast starts with **$1,353.6 million of recourse face debt**, including $575 million at 1.75% due June 15, 2028 and $770 million at 0% due December 1, 2030. The model applies original rates until maturity and the refinancing rate thereafter. Ordinary lease expense stays in operating costs, with matched reductions in right-of-use assets and obligations for the first seven periods. The financing component has a separate opening balance, 7% interest and modeled principal amortization. Employee retirement matching is an operating cost. The filings reviewed did not establish a defined-benefit obligation or a committed revolver. [Ionis September 2026 Form 10-Q, balance sheet, Notes 10–11 and Liquidity](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) · [Ionis FY2025 Form 10-K, Notes 7 and 10](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm)
- **Assigned royalties.** The forecast includes gross SPINRAZA royalties in sales and actual assigned cash in financing repayments. Royalty Pharma receives 25% through 2027 and 45% from 2028 on the royalties from up to $1.5 billion of annual product sales, subject to the total cap. Ionis now expects the $550 million cap following pelacarsen’s failed trial. Deducting $178.047 million paid through September and an estimated $9.207 million through the valuation date leaves $362.746 million of nominal cap capacity. The model replaces GAAP royalty-financing interest and carrying-value movements with the contractual payments. The small post-period-10 payments in early-entry outcomes and the remaining lease-financing cash flows receive separate finite present values. [Ionis September 2026 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) · [Ionis FY2025 Form 10-K, Note 7](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm)

### Period 1 and the sales build

Period 1 runs from December 17, 2026 through December 16, 2027. It includes 15 of 92 days of recurring Q4 activity and 350 of 365 days of calendar 2027. Later periods blend the corresponding calendar-year portions and end December 16. The modeled FY2026 totals are **$899.6 million revenue**, **−$630.3 million operating income** and approximately **−$450 million non-GAAP operating income**. TRYNGOLZA and DAWNZERA contribute $50 million and $115 million, within the latest company guidance. Q4 revenue of $142.8 million is below Q3’s $242.7 million because the Q3 collaboration receipts and high-dose SPINRAZA conversion demand do not repeat at that pace. The October GSK milestone belongs to the opening bridge. The two period-1 sales totals are $928 million and $878 million, principally because wider lipid access changes the 2027 paid-fill ramp. Period 2 remains cash-negative in all eight cases given the launch footprint, trial costs and modeled milestone calendar. Management’s 2028 cash-flow breakeven objective assumed stronger growth from the launch and partnered portfolio. [Ionis Q3 2026 results, guidance, revenues and reconciliations](https://ir.ionis.com/news-releases/news-release-details/ionis-reports-third-quarter-2026-financial-results-and) · [Ionis September 2026 Form 10-Q, Note 5 and MD&A](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) · [Biogen September 2026 Form 10-Q, SPINRAZA net product revenue](https://investors.biogen.com/node/31091/html) · [Ionis Innovation Day, commercial outlook and cash-flow objective](https://ir.ionis.com/news-releases/news-release-details/ionis-showcases-transformational-medicines-and-industry-leading)

Ionis reports one segment. Owned medicines start with paid treatment equivalents times manufacturer net revenue, plus foreign commercial and partner receipts. TRYNGOLZA’s calendar 2027 drivers are 3,600 U.S. paid years at $29,500 with broad access and 2,200 at $27,000 with restricted access. DAWNZERA starts at 720 U.S. paid years at $310,000. ZANVASTRO rises from 90 U.S. paid years at $465,000 to 250 at $430,000, with foreign receipts increasing to $40 million. The other owned rare-neurology line represents future launches in aggregate. The period-10 equivalent price is $242,000. Unapproved launches, private net prices and foreign reimbursement terms are estimates. [Ionis September 2026 Form 10-Q, Notes 4–5 and commercial revenue](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) · [FDA TRYNGOLZA label, §§1 and 14](https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/218614s004lbl.pdf) · [FDA ZANVASTRO integrated review, p. 19](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2026/220210Orig1s000IntegratedR.pdf#page=19)

Royalties apply 13.5% to SPINRAZA and QALSODY partner sales, 16% to WAINUA, 11% to eligible HIBSAGO sales and 12% to the illustrative other partner book. SPINRAZA and QALSODY’s disclosed bands are 11%–15%, and HIBSAGO’s is 10%–12% in eligible territories. WAINUA’s cost-sharing ends in the forward forecast following the August 2026 opt-out. The HIBSAGO build reaches 42,000 eligible annual courses at $18,000 net by calendar 2036, down from $31,000 during its branded buildout. Ordinary SPINRAZA partner sales decline from $1,590 million in 2027 to $370 million in 2036. In E–H, low-dose generic entry cuts that path to $850 million in 2029, $540 million in 2030 and $296 million in 2036. C, D, G and H also earn diranersen development or launch payments and a modeled 14% royalty on partner sales. Technical, regulatory and competitive outcomes for the individual unapproved programs remain uncertain. [Ionis FY2025 Form 10-K, Item 1 and Note 4, Biogen and AstraZeneca agreements](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) · [Ionis September 2026 Form 10-Q, Notes 4–5 and 10](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) · [Biogen September 2026 Form 10-Q, Part II, SPINRAZA patent litigation](https://investors.biogen.com/static-files/fdd9f18b-3e21-4148-9243-cdcc908a281b#page=52) · [GSK U.S. HIBSAGO approval, launch and indication](https://us.gsk.com/en-us/media/press-releases/hibsago-bepirovirsen-approved-in-the-us-for-the-treatment-of-chronic-hepatitis-b-chb)

| Period | TRYNGOLZA broad / restricted | DAWNZERA | ZANVASTRO / other owned neuro | SPINRAZA ordinary / early | WAINUA / HIBSAGO / QALSODY | Other royalties / legacy / collaborations | Diranersen success only |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 112 / 61 | 229 | 44 / 0 | 213 / 213 | 42 / 11 / 19 | 0 / 27 / 230 | 0 |
| 2 | 289 / 128 | 308 | 67 / 0 | 205 / 200 | 50 / 34 / 23 | 12 / 25 / 211 | 8 |
| 3 | 579 / 196 | 380 | 93 / 33 | 196 / 118 | 55 / 64 / 28 | 38 / 23 / 187 | 0 |
| 4 | 909 / 273 | 442 | 113 / 94 | 183 / 75 | 62 / 91 / 33 | 72 / 21 / 158 | 0 |
| 5 | 1,312 / 336 | 479 | 127 / 169 | 161 / 61 | 68 / 115 / 37 | 117 / 18 / 141 | 115 |
| 6 | 1,515 / 355 | 510 | 134 / 190 | 137 / 57 | 69 / 122 / 39 | 134 / 17 / 131 | 159 |
| 7 | 1,642 / 353 | 536 | 141 / 218 | 116 / 53 | 67 / 120 / 40 | 154 / 16 / 128 | 268 |
| 8 | 1,542 / 322 | 552 | 145 / 247 | 94 / 49 | 62 / 110 / 42 | 180 / 15 / 127 | 401 |
| 9 | 1,319 / 292 | 554 | 148 / 282 | 69 / 43 | 50 / 95 / 43 | 179 / 14 / 125 | 617 |
| 10 | 1,352 / 288 | 550 | 148 / 302 | 51 / 40 | 42 / 84 / 45 | 216 / 13 / 125 | 697 |

### Costs, taxes and cash flow

**Operating costs.** Trailing reported cost of sales, R&D and SG&A were $17.0 million, $922.8 million and $585.2 million, respectively. Period 1 strips SBC and D&A from the expense lines and shows them separately. COGS replaces preapproval inventory economics with estimated ongoing unit supply costs. R&D builds from continuing platform staff and trial programs, with trial outlays peaking in P2–P3 and tapering as studies complete. The restricted cases reduce the mature research budget by $120 million and corporate SG&A by $55 million. Early-royalty-loss cases make additional $24 million and $10 million reductions, respectively. Selling expense includes fixed corporate and launch costs, a variable direct-sales component and support charges on SPINRAZA and QALSODY royalties. SBC falls from about $166 million in P1 to $151 million in P10 as the ramp ends. Partners finance the incremental diranersen commercialization. Neither private unit costs nor future firm-wide cost savings are observable. [Ionis FY2025 Form 10-K, F-5 and Note 12](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) · [Ionis September 2026 Form 10-Q, pp. 31–36, Notes 9 and 13](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm)

**Working capital and reinvestment.** Receivables use 12.5% of direct sales, 17% of royalty revenue and 10% of collaboration revenue. Inventory is 65% of annual replacement COGS. Other operating assets include $140 million of fixed balances, sales-linked prepayments and 15% of R&D plus SG&A. Trade accruals build from $36 million of fixed balances, supply costs, selling and research expense, and direct rebates. Deferred collaboration revenue declines to about $53 million. The opening balance sheet includes part-quarter investment in working capital and PP&E. P1 releases working capital as the high September operating-asset balances normalize. Trailing operating working-capital use was approximately $196 million, a derived proxy that includes supplier and other operating balances. Trailing plant purchases, nonlease D&A and cash paid for licenses were $71.8 million, $16.3 million and $6.5 million. By P10 they reach about $82 million, $51 million and $11 million. Expensed research stays in earnings. There is no separately identifiable forecast acquisition, internally capitalized research or software program. [Ionis FY2025 Form 10-K, F-8 and Notes 1, 7 and 12](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) · [Ionis September 2026 Form 10-Q, balance sheet, cash flows and R&D discussion](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm)

**Tax.** FY2025’s provision was about $1.8 million on a $379.6 million pretax loss, and cash taxes were a net $0.6 million refund. FY2024 had a $5.6 million net refund and FY2023 paid $48.3 million. Starting with filed FY2025 federal and state NOLs of $1,206.5 million and $570.6 million, the model adds estimated 2026 losses of $350 million and $120 million, respectively. It carries reported federal and state research credits of $285.5 million and $151.7 million into the opening pools. The model uses 21% federal tax and a 3% net state charge, a $1.5 million annual near-term cash-tax floor, the federal 80% NOL offset limit, and approximations for state apportionment, tax basis and credit use. The federal and state credit-use caps are modeled at 75% and 60%, respectively. State NOL and federal credit pools begin to run off around the first disclosed expiry years. New modeled losses add to the pools. Detailed vintages, Section 382 limitations and state-by-state realizability could change cash timing. Eligible benefits remaining after P10 are finite and modeled separately from the statutory terminal tax rate. The income schedules therefore show normalized net income to common on a cash-tax basis. [Ionis FY2025 Form 10-K, F-8 and Note 9, tax attributes and valuation allowance](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) · [IRS Form 1120 Instructions, NOL deduction](https://www.irs.gov/instructions/i1120) · [IRS Form 3800 Instructions, credit limitation and carryforwards](https://www.irs.gov/instructions/i3800)

**Owner cash flow.** Each year is normalized net income plus D&A, less capex, working-capital investment and licenses, plus net borrowing. Opening recourse debt accrues interest. Incremental borrowing is `L × net investment`, including paydown where net investment is negative. Net borrowing also subtracts assigned royalties and financing-lease principal. Financing through the maturities is assumed in the solvent cases, with shareholders funding shortfalls and the share count held constant. The operating balance sheets below include minimum cash and exclude excess holdings. Their equity is the balance after financial claims, owners’ contributions and distributions. Negative balances can coexist with positive prospective cash-flow value.

### Annual schedules by outcome

Amounts are rounded to the nearest $1 million. Cost columns exclude the separately displayed D&A from R&D and SG&A. `I/T/NI` is interest, cash tax and normalized net income. `Reinvestment and financing` is D&A, capex, change in working capital, license purchases and net borrowing, in that order. A negative working-capital number is a release. `FCFE/PV` is owner cash flow and its valuation-date present value. `A/L/E` is assets, all liabilities and equity.

#### A. Broad Lipid Access · $34.03 per share

Paid sHTG use drives the early ramp and absorbs fixed field and trial costs. The 2034–35 branded and generic erosion reduces P8–P9 margins. Paid volume and other partner royalties restore modest sales growth in P10 at the lower net price.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 928 | 37/832/490/166 | −618 / −66.6% | 12/2/−631 | 21/78/−24/9/−16 | −690/−630 | 1087/2287/−1200 |
| 2 | 1,225 | 63/843/534/164 | −402 / −32.9% | 29/2/−433 | 24/80/71/10/23 | −547/−457 | 1241/2327/−1086 |
| 3 | 1,676 | 107/850/588/163 | −58 / −3.5% | 52/2/−112 | 27/83/96/11/46 | −229/−175 | 1443/2411/−969 |
| 4 | 2,178 | 158/844/644/162 | 339 / 15.6% | 63/4/271 | 31/85/101/12/55 | 159/111 | 1658/2515/−857 |
| 5 | 2,744 | 218/829/704/160 | 798 / 29.1% | 124/9/666 | 35/88/109/12/91 | 583/371 | 1891/2664/−773 |
| 6 | 2,999 | 257/799/729/157 | 1,017 / 33.9% | 133/11/873 | 39/88/52/12/92 | 852/496 | 2030/2783/−753 |
| 7 | 3,179 | 296/783/744/155 | 1,159 / 36.5% | 140/14/1005 | 42/87/38/12/78 | 987/524 | 2149/2884/−735 |
| 8 | 3,116 | 323/776/726/153 | 1,093 / 35.1% | 145/45/902 | 45/85/−4/11/38 | 893/433 | 2201/2927/−726 |
| 9 | 2,878 | 325/774/689/151 | 890 / 30.9% | 148/68/674 | 48/83/−39/11/5 | 672/298 | 2192/2916/−723 |
| 10 | 2,926 | 346/785/690/151 | 903 / 30.9% | 148/169/586 | 51/82/11/11/43 | 576/233 | 2261/2974/−713 |

#### B. Restricted Lipid Access · $9.16 per share

Smaller eligible volume delays operating breakeven to P5 despite trial and field reductions. Rare-disease uptake, partnering and rightsizing support a positive margin through lipid repricing. Cost savings and partner growth account for the small P10 margin recovery.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 878 | 31/832/476/166 | −649 / −73.9% | 12/2/−662 | 21/78/−33/9/−24 | −720/−657 | 1070/2272/−1202 |
| 2 | 1,063 | 45/843/484/164 | −497 / −46.7% | 29/2/−527 | 24/80/49/10/5 | −637/−532 | 1186/2277/−1091 |
| 3 | 1,293 | 63/835/489/163 | −283 / −21.9% | 50/2/−335 | 27/83/53/11/10 | −445/−339 | 1311/2292/−981 |
| 4 | 1,542 | 83/815/497/162 | −46 / −3.0% | 59/2/−107 | 31/85/53/12/15 | −210/−147 | 1440/2318/−878 |
| 5 | 1,767 | 103/784/507/160 | 178 / 10.1% | 117/2/60 | 35/88/45/12/37 | −13/−8 | 1560/2365/−805 |
| 6 | 1,839 | 111/740/504/157 | 287 / 15.6% | 123/3/161 | 39/88/15/12/62 | 147/85 | 1632/2423/−791 |
| 7 | 1,889 | 120/708/499/155 | 365 / 19.3% | 127/4/234 | 42/87/10/12/54 | 222/118 | 1696/2474/−778 |
| 8 | 1,896 | 126/687/490/153 | 395 / 20.8% | 131/4/260 | 45/85/2/11/43 | 250/121 | 1750/2517/−768 |
| 9 | 1,850 | 130/670/481/151 | 371 / 20.0% | 134/4/233 | 48/83/−8/11/30 | 225/100 | 1787/2547/−760 |
| 10 | 1,862 | 135/665/475/151 | 385 / 20.7% | 136/4/245 | 51/82/1/11/35 | 237/96 | 1834/2585/−751 |

#### C. Dual Franchise Growth · $55.46 per share

Broad lipid commercialization funds the early operating expansion. Biogen’s diranersen launch adds royalties and initial milestones by P5, then cushions lipid price erosion in P8–P9. A larger royalty mix raises company margins with limited Ionis selling expense.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 928 | 37/832/490/166 | −618 / −66.6% | 12/2/−631 | 21/78/−24/9/−16 | −690/−630 | 1087/2287/−1200 |
| 2 | 1,232 | 63/843/534/164 | −395 / −32.0% | 29/2/−425 | 24/80/72/10/24 | −540/−450 | 1242/2328/−1086 |
| 3 | 1,677 | 107/850/588/163 | −58 / −3.5% | 52/2/−111 | 27/83/95/11/45 | −229/−174 | 1443/2412/−969 |
| 4 | 2,178 | 158/844/644/162 | 339 / 15.6% | 63/4/271 | 31/85/101/12/55 | 159/111 | 1658/2515/−857 |
| 5 | 2,859 | 218/829/704/160 | 913 / 31.9% | 124/10/780 | 35/88/129/12/107 | 693/441 | 1910/2680/−770 |
| 6 | 3,158 | 257/799/729/157 | 1,176 / 37.3% | 135/12/1029 | 39/88/59/12/99 | 1008/586 | 2057/2806/−748 |
| 7 | 3,447 | 296/783/744/155 | 1,427 / 41.4% | 141/29/1257 | 42/87/56/12/93 | 1236/657 | 2195/2922/−727 |
| 8 | 3,517 | 323/776/726/153 | 1,493 / 42.5% | 148/139/1206 | 45/85/18/11/56 | 1193/579 | 2269/2983/−714 |
| 9 | 3,495 | 325/774/689/151 | 1,508 / 43.1% | 152/303/1054 | 48/83/−2/11/35 | 1045/463 | 2297/3003/−706 |
| 10 | 3,623 | 346/785/690/151 | 1,600 / 44.2% | 154/323/1124 | 51/82/25/11/54 | 1111/450 | 2379/3072/−693 |

#### D. Neurology Leads · $31.50 per share

Restricted lipid access sets the early revenue and cost base. From P5, diranersen raises the royalty share while the narrower field remains in place. This mix change supports the margin gain in P6–P10.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 878 | 31/832/476/166 | −649 / −73.9% | 12/2/−662 | 21/78/−33/9/−24 | −720/−657 | 1070/2272/−1202 |
| 2 | 1,071 | 45/843/484/164 | −489 / −45.7% | 29/2/−519 | 24/80/51/10/6 | −630/−526 | 1187/2278/−1091 |
| 3 | 1,294 | 63/835/489/163 | −283 / −21.9% | 50/2/−334 | 27/83/52/11/9 | −444/−339 | 1311/2292/−981 |
| 4 | 1,542 | 83/815/497/162 | −46 / −3.0% | 59/2/−107 | 31/85/53/12/15 | −210/−147 | 1440/2318/−878 |
| 5 | 1,882 | 103/784/507/160 | 293 / 15.6% | 117/3/174 | 35/88/65/12/54 | 98/62 | 1579/2381/−802 |
| 6 | 1,998 | 111/740/504/157 | 447 / 22.3% | 124/5/318 | 39/88/23/12/68 | 302/176 | 1659/2445/−786 |
| 7 | 2,158 | 120/708/499/155 | 634 / 29.4% | 129/7/498 | 42/87/28/12/70 | 482/256 | 1742/2512/−770 |
| 8 | 2,297 | 126/687/490/153 | 796 / 34.6% | 133/8/654 | 45/85/24/11/61 | 640/310 | 1818/2574/−756 |
| 9 | 2,467 | 130/670/481/151 | 988 / 40.0% | 138/10/840 | 48/83/29/11/61 | 826/366 | 1892/2634/−742 |
| 10 | 2,559 | 135/665/475/151 | 1,082 / 42.3% | 142/22/918 | 51/82/15/11/46 | 907/367 | 1952/2683/−731 |

#### E. Lipid Offset · $33.88 per share

The early SPINRAZA loss reduces P3–P5 earnings. Paid lipid growth and the cost reset restore the operating trajectory. Lower assigned payments preserve cash. P8–P9 lipid erosion then trims margins, with partner royalties and the lower field and trial cost base supporting P10.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 928 | 37/832/490/166 | −618 / −66.6% | 12/2/−631 | 21/78/−24/9/−16 | −690/−630 | 1087/2287/−1200 |
| 2 | 1,220 | 63/843/533/164 | −406 / −33.3% | 29/2/−437 | 24/80/70/10/23 | −550/−459 | 1240/2327/−1087 |
| 3 | 1,599 | 107/847/575/163 | −120 / −7.5% | 52/2/−173 | 27/83/83/11/70 | −253/−193 | 1427/2434/−1007 |
| 4 | 2,069 | 158/838/624/162 | 256 / 12.4% | 62/4/190 | 31/85/96/12/99 | 128/89 | 1636/2581/−945 |
| 5 | 2,643 | 218/820/684/160 | 726 / 27.5% | 122/8/596 | 35/88/110/12/117 | 538/342 | 1869/2756/−886 |
| 6 | 2,918 | 257/787/711/157 | 966 / 33.1% | 132/10/824 | 39/88/55/12/70 | 777/452 | 2012/2852/−840 |
| 7 | 3,116 | 296/768/728/155 | 1,128 / 36.2% | 139/12/977 | 42/87/41/12/56 | 935/496 | 2134/2931/−798 |
| 8 | 3,071 | 323/758/712/153 | 1,080 / 35.2% | 145/31/905 | 45/85/−2/11/18 | 873/424 | 2188/2954/−766 |
| 9 | 2,853 | 325/753/676/151 | 899 / 31.5% | 147/50/702 | 48/83/−36/11/−12 | 679/301 | 2183/2926/−743 |
| 10 | 2,915 | 346/761/678/151 | 928 / 31.8% | 148/147/633 | 51/82/14/11/27 | 604/245 | 2254/2968/−714 |

#### F. Royalty Cliff · $8.95 per share

The early generic loss and restricted lipid demand produce the largest discounted funding need of the solvent cases. Cost reductions, DAWNZERA and other rare-disease sales offset the royalty loss over time. Owner cash flow turns positive in P6, conditional on refinancing and owner funding.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 878 | 31/832/476/166 | −649 / −73.9% | 12/2/−662 | 21/78/−33/9/−24 | −720/−657 | 1070/2272/−1202 |
| 2 | 1,059 | 45/843/484/164 | −501 / −47.3% | 29/2/−531 | 24/80/49/10/6 | −640/−534 | 1185/2278/−1093 |
| 3 | 1,216 | 63/832/475/163 | −345 / −28.3% | 50/2/−396 | 27/83/40/11/34 | −469/−357 | 1295/2315/−1020 |
| 4 | 1,434 | 83/809/477/162 | −129 / −9.0% | 58/2/−188 | 31/85/47/12/59 | −242/−169 | 1418/2384/−966 |
| 5 | 1,667 | 103/775/487/160 | 107 / 6.4% | 115/2/−10 | 35/88/46/12/64 | −58/−37 | 1539/2457/−918 |
| 6 | 1,758 | 111/728/486/157 | 236 / 13.4% | 122/3/112 | 39/88/19/12/39 | 72/42 | 1614/2492/−878 |
| 7 | 1,827 | 120/693/483/155 | 334 / 18.3% | 126/4/204 | 42/87/13/12/33 | 167/89 | 1681/2521/−840 |
| 8 | 1,851 | 126/669/475/153 | 383 / 20.7% | 130/4/248 | 45/85/5/11/23 | 215/105 | 1737/2545/−808 |
| 9 | 1,825 | 130/649/468/151 | 379 / 20.8% | 133/4/242 | 48/83/−5/11/13 | 214/95 | 1778/2558/−780 |
| 10 | 1,851 | 135/641/463/151 | 410 / 22.2% | 136/4/270 | 51/82/4/11/19 | 243/99 | 1827/2579/−753 |

#### G. Growth Despite Generics · $55.33 per share

The SPINRAZA loss precedes the diranersen launch. Broad lipid demand and the smaller cost base bridge that interval. By P10, royalty mix and the reduced fixed-cost base generate a higher operating margin than in C, while earlier cash flows leave the value slightly lower.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 928 | 37/832/490/166 | −618 / −66.6% | 12/2/−631 | 21/78/−24/9/−16 | −690/−630 | 1087/2287/−1200 |
| 2 | 1,228 | 63/843/533/164 | −398 / −32.5% | 29/2/−429 | 24/80/71/10/24 | −542/−453 | 1241/2328/−1087 |
| 3 | 1,599 | 107/847/575/163 | −119 / −7.5% | 52/2/−173 | 27/83/82/11/69 | −253/−193 | 1427/2434/−1007 |
| 4 | 2,069 | 158/838/624/162 | 256 / 12.4% | 62/4/190 | 31/85/96/12/99 | 128/89 | 1636/2581/−945 |
| 5 | 2,758 | 218/820/684/160 | 842 / 30.5% | 122/9/710 | 35/88/130/12/133 | 648/413 | 1889/2772/−883 |
| 6 | 3,078 | 257/787/711/157 | 1,126 / 36.6% | 134/12/980 | 39/88/63/12/76 | 932/542 | 2039/2874/−835 |
| 7 | 3,385 | 296/768/728/155 | 1,396 / 41.2% | 141/20/1236 | 42/87/59/12/71 | 1191/632 | 2179/2969/−790 |
| 8 | 3,472 | 323/758/712/153 | 1,481 / 42.6% | 147/83/1250 | 45/85/21/11/37 | 1214/589 | 2257/3011/−754 |
| 9 | 3,470 | 325/753/676/151 | 1,516 / 43.7% | 151/305/1061 | 48/83/1/11/18 | 1032/457 | 2288/3013/−725 |
| 10 | 3,612 | 346/761/678/151 | 1,625 / 45.0% | 154/328/1143 | 51/82/27/11/38 | 1112/450 | 2372/3066/−694 |

#### H. Neurology Offsets Generics · $31.30 per share

This case bears F’s early commercial and royalty pressures. Later diranersen royalties improve sales and margins across a smaller expense base. The financing bridge must last through P4 before owner cash flow turns positive in P5.

| P | Sales | COGS/R&D/SG&A/SBC | EBIT and margin | I/T/NI | Reinvestment and financing | FCFE/PV | A/L/E |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 878 | 31/832/476/166 | −649 / −73.9% | 12/2/−662 | 21/78/−33/9/−24 | −720/−657 | 1070/2272/−1202 |
| 2 | 1,067 | 45/843/484/164 | −493 / −46.2% | 29/2/−523 | 24/80/50/10/7 | −632/−528 | 1186/2279/−1092 |
| 3 | 1,216 | 63/832/475/163 | −344 / −28.3% | 50/2/−396 | 27/83/39/11/33 | −468/−357 | 1295/2315/−1020 |
| 4 | 1,434 | 83/809/477/162 | −129 / −9.0% | 58/2/−188 | 31/85/47/12/59 | −242/−169 | 1418/2384/−966 |
| 5 | 1,782 | 103/775/487/160 | 222 / 12.4% | 115/3/104 | 35/88/66/12/80 | 53/34 | 1558/2473/−915 |
| 6 | 1,918 | 111/728/486/157 | 396 / 20.6% | 123/4/269 | 39/88/26/12/46 | 227/132 | 1641/2514/−873 |
| 7 | 2,095 | 120/693/483/155 | 603 / 28.8% | 128/6/468 | 42/87/31/12/48 | 428/227 | 1727/2559/−833 |
| 8 | 2,252 | 126/669/475/153 | 783 / 34.8% | 133/8/642 | 45/85/27/11/42 | 605/294 | 1805/2601/−796 |
| 9 | 2,442 | 130/649/468/151 | 997 / 40.8% | 137/11/849 | 48/83/32/11/44 | 815/361 | 1883/2645/−762 |
| 10 | 2,548 | 135/641/463/151 | 1,107 / 43.5% | 142/21/945 | 51/82/17/11/30 | 916/371 | 1945/2678/−732 |

#### I. Creditor Restructuring · $0.00 per share

| Recovery component | $m |
|---|---:|
| Cash at resolution after $785 million of modeled cash use | 883.7 |
| Owned medicine rights | 230.0 |
| Partner rights after assigned claims | 110.0 |
| Net tangible proceeds | 45.0 |
| **Gross estate** | **1,268.7** |
| Recourse face debt | (1,353.6) |
| Separate lease-financing claim | (19.3) |
| Priority claims, cures and wind-down | (160.0) |
| **Unfloored common residual at resolution** | **(264.2)** |
| **Valuation-date residual per share after two years’ discounting** | **−$1.24** |
| **Floored common recovery per share** | **$0.00** |

Resolution near the 2028 maturity and all sale recoveries are judgments. Aegerion’s restructuring shows how marketed rights can retain value while creditors control the proceeds. Ionis-specific bids and lien-adjusted rights appraisals are unavailable. The modeled estate would need another $264 million of proceeds, lower claims or lower cash use before common recovered anything. The opening cash is already included in the estate. [Amryt Form F-1, Aegerion restructuring and product rights](https://www.sec.gov/Archives/edgar/data/1783010/000114036121000696/nt10014690x7_f1.htm) · [Ionis September 2026 Form 10-Q, Notes 10–11 and Liquidity](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm)

### Size and terminal reconciliation

Modeled P5 sales are 2.8%–4.2% above the research anchors, and P10 sales are 1.1%–1.7% above. No gap crosses the 25% threshold. Faster partner and rare-franchise contributions account for most of the difference. The updated broad lipid path uses more paid years and a lower mature net price, with the revenue effect largely offsetting. No research size or probability changed.

| ID | P5 model / research | P10 model / research | P5 / P10 gap | P10 revenue growth | P10 net investment |
|---|---:|---:|---:|---:|---:|
| A | 2,743.6 / 2,660 | 2,926.0 / 2,880 | +3.1% / +1.6% | 1.68% | 53.6 |
| B | 1,767.1 / 1,700 | 1,861.8 / 1,830 | +3.9% / +1.7% | 0.63% | 43.6 |
| C | 2,858.7 / 2,780 | 3,623.0 / 3,580 | +2.8% / +1.2% | 3.66% | 67.1 |
| D | 1,882.2 / 1,820 | 2,558.8 / 2,530 | +3.4% / +1.1% | 3.70% | 57.1 |
| E | 2,643.3 / 2,560 | 2,915.4 / 2,870 | +3.3% / +1.6% | 2.20% | 56.0 |
| F | 1,666.8 / 1,600 | 1,851.2 / 1,820 | +4.2% / +1.7% | 1.44% | 46.0 |
| G | 2,758.4 / 2,680 | 3,612.5 / 3,570 | +2.9% / +1.2% | 4.10% | 69.5 |
| H | 1,781.9 / 1,720 | 2,548.2 / 2,520 | +3.6% / +1.1% | 4.34% | 59.5 |

P10 growth is within two percentage points of `g` in every outcome. Ten periods capture the modeled launches and main patent repricing, with no evidence for a further decade of materially above-terminal growth. The mature portfolios carry ongoing trial programs and replacement supply costs. Terminal-year revenue grows at 2.50%, with P10 operating margins held constant and $1,997 million to $2,282 million of opening recourse debt charged at the refinancing rate. FY2025 ROIC on average funded book capital of $2,598.378 million was **−14.69%** on reported EBIT and **−25.63%** excluding the $280 million Ono upfront and $4.2 million sale-leaseback gain. There is no company-wide terminal return premium. **`R = r = 9.46%`, so terminal reinvestment is `g/R = 26.43%` of NOPAT.** This formula increases terminal net investment above visible P10 plant, licenses and working capital. The additional amount is an implied portfolio renewal requirement. Its mix of assets and programs is unverified. [Ionis FY2025 Form 10-K, F-4–F-5, Item 1 patent table, Notes 4, 7 and 9](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm)

The terminal bridge uses `FCFE = net income − net investment + L × net investment` and `TV = FCFE / (r − g)`. Equity value adds the period 1–10 PV, terminal PV, finite tax benefits and excess assets, then subtracts the finite royalty and lease tail. The terminal and explicit cash flows use the same equity discount rate. The figures displayed below are rounded, with per-share values calculated before rounding.

| ID | P1–10 PV | Terminal NOPAT | Terminal NI | Terminal net investment | Terminal new debt | Terminal FCFE | Terminal value | Terminal PV | Finite tax PV | Finite liability PV deducted | Unfloored $/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1,204 | 704 | 589 | 186 | 154 | 558 | 8,011 | 3,244 | 30 | 2.3 | 34.03 |
| B | −1,163 | 300 | 195 | 79 | 66 | 182 | 2,614 | 1,059 | 164 | 2.3 | 9.16 |
| C | 2,031 | 1,247 | 1,127 | 329 | 273 | 1,071 | 15,388 | 6,232 | 22 | 2.3 | 55.46 |
| D | −130 | 843 | 733 | 223 | 185 | 695 | 9,991 | 4,046 | 113 | 2.3 | 31.50 |
| E | 1,067 | 723 | 609 | 191 | 159 | 576 | 8,280 | 3,353 | 31 | 2.6 | 33.88 |
| F | −1,326 | 320 | 215 | 84 | 70 | 201 | 2,883 | 1,168 | 180 | 2.6 | 8.95 |
| G | 1,898 | 1,266 | 1,147 | 335 | 278 | 1,090 | 15,656 | 6,341 | 24 | 2.6 | 55.33 |
| H | −293 | 863 | 753 | 228 | 189 | 714 | 10,260 | 4,155 | 131 | 2.6 | 31.30 |

## 2. Material assumptions

The five largest one-at-a-time tests are N1–N5 below. This table gives the other ranged inputs. The endpoint columns are weighted values per share with one input changed at a time. Ranges are judgment ranges informed by the cited observations.

| Assumption and scope | Base and range | Weighted value at low / high | Basis |
|---|---|---:|---|
| Other owned rare-neurology paid years, A–H | 1,250 in P10, 700–1,750 | $23.55 / $30.26 | Small diagnosed populations and specialty-center capacity constrain utilization. Timing and number of successful launches remain uncertain. [Ionis FY2025 Form 10-K, Item 1, neurological development programs](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) |
| DAWNZERA U.S. net revenue, A–H | $280k per paid year in P10, $220k–$340k | $23.91 / $30.22 | Gross four-week pricing is much higher. The approved eight-week regimen, rebates and oral or injectable alternatives reduce realized annual revenue. [Oklahoma Health Care Authority, February 2026 DUR packet, p. 117](https://oklahoma.gov/content/dam/ok/en/okhca/docs/about/boards-and-committees/dur/2026/february/02112026%20DUR%20Packet.pdf#page=117) · [FDA DAWNZERA trial snapshot, use and regimens](https://www.fda.gov/drugs/drug-trials-snapshots/drug-trials-snapshots-dawnzera) |
| Replacement supply cost, A–H | $4k TRYNGOLZA, $18k DAWNZERA, $36k ZANVASTRO and $22k other rare per equivalent, plus $6m undivided supply overhead. Unit costs tested at 0.75–1.30× | $29.49 / $24.18 | Range reflects supply scale, device and fill-finish costs and commercial inventory replacing preapproval stock expensed to R&D. Private supplier prices are unavailable. [Ionis FY2025 Form 10-K, inventory policy and supply risks](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) |
| Diranersen commercial scale, C/D/G/H | 200k worldwide treatment equivalents in P10, 100k–290k, at $25k partner net and 14% royalty | $24.39 / $29.49 | Successful cases require pivotal replication, reimbursement and clinic capacity. P2 has an $8m developmental receipt and calendar 2031 has $43m launch-related milestone contribution. Biogen’s Phase 2 missed its primary dose-response endpoint but advanced the program. The contract allows royalties up to the mid-teens. [Biogen June 2026 Form 10-Q, Diranersen](https://www.sec.gov/Archives/edgar/data/875045/000087504526000075/biib-20260630.htm) · [Ionis FY2025 Form 10-K, Note 4, MAPT agreement](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) |
| Other partnered product sales, A–H | $1,810m underlying in P10 at 12%, $1,100m–$2,200m | $24.40 / $28.55 | Several potential launches and mature royalties support the center. Attrition, weaker labels or delayed approvals support the low end. [Ionis FY2025 Form 10-K, Note 4, Biogen, Roche and Otsuka arrangements](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) |
| Recurring collaborations, A–H | $125m in P10, $75m–$175m | $25.23 / $28.93 | $61m of ongoing research and license services plus $64m of milestone receipts distributed over a renewing portfolio. Programs and option schedules support a recurring stream below recent totals that contain large one-time receipts. [Ionis September 2026 Form 10-Q, Notes 4–5](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) |
| Terminal growth, A–H | 2.50%, 2.00%–3.20% | $26.07 / $28.78 | Patent turnover and payer pressure constrain real growth. Continued renewal lets the business grow modestly above steady inflation. [Federal Reserve December 2026 Summary of Economic Projections, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm) · [CBO economic outlook, longer-run nominal GDP](https://www.cbo.gov/publication/61882) |
| Refinance rate, A–H | 6.90%, 5.70%–8.70% | $28.10 / $25.55 | Existing low-coupon converts set near-term interest. A specialty-biotech secured comparator carries SOFR + 450 bp. The low end requires stronger credit or convertible economics. An actual Ionis quote is unavailable. [Ionis September 2026 Form 10-Q, Note 11](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) · [BioCryst September 2026 Form 10-Q, Note 8](https://www.sec.gov/Archives/edgar/data/882796/000162828026070112/bcrx-20260930.htm) |
| Broad foreign TRYNGOLZA revenue, A/C/E/G | $198m in P10, $120m–$260m. Restricted path is $60m | $25.70 / $28.18 | Market access follows local reimbursement and rollout. Positive CHMP review supports the commercial route. Net pricing and payment timing remain country-dependent. [Ionis October 2026 CHMP announcement, clinical and EU decision sections](https://ir.ionis.com/news-releases/news-release-details/tryngolzar-olezarsen-recommended-approval-eu-chmp-severe) |
| Restricted U.S. TRYNGOLZA paid years, B/D/F/H | 15k in P10, 10k–23k | $26.26 / $28.38 | Paid use remains concentrated in refractory and higher-absolute-risk patients, against restrictive criteria and observed launch conversion. [Centene policy CP.PHAR.689, §I.B](https://www.ambetterhealth.com/content/dam/centene/policies/pharmacy-policies/phar/CP.PHAR.689.pdf#page=2) · [Ionis Q3 2026 results, revised sales guidance](https://ir.ionis.com/news-releases/news-release-details/ionis-reports-third-quarter-2026-financial-results-and) |
| Plant capex, A–H | $82m in P10, $60m–$120m | $27.36 / $26.62 | Trailing plant outlay was $71.8m. Commercial volumes increase facility needs, with contract supply retaining some capital flexibility. [Ionis September 2026 Form 10-Q, cash flows and manufacturing risk](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) |
| Usable tax pools, A–H | 100% of modeled pools before statutory and modeled restrictions, 65%–100% | $26.41 / $27.09 | Full valuation allowance and unverified vintage and jurisdiction mix warrant a lower realization case. [Ionis FY2025 Form 10-K, Note 9](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) |
| Net state cash-tax rate, A–H | 3.0%, 2.0%–4.3% | $27.30 / $26.78 | Reflects apportionment and credits across potential earnings jurisdictions. The state cash-rate spread is a judgment. [Ionis FY2025 Form 10-K, Note 9, provision reconciliation](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm) |
| Sales-linked prepayments, A–H | 10% of direct revenue, 7%–16% | $27.25 / $26.75 | Supplier commitments, inventory lead time and launch support make the balance grow with direct sales. Supplier schedules are private. [Ionis September 2026 Form 10-Q, other assets and commitments](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) |

## 3. Research on the five key assumptions

The provisional model ranked the five assumptions below before the follow-up searches. The model used the same mechanics for the provisional and final valuations. The evidence changed the mature lipid net price, broad paid volume and direct variable selling expense. Those changes moved weighted value from **$25.84** to **$27.09**. R&D and DAWNZERA paid volume stayed at their provisional figures. The same five tests remain the largest after the updates.

**N1. TRYNGOLZA realized net price.** Amgen cut Repatha’s U.S. list price by about 60% to $5,850 when coverage and affordability limited uptake. That demonstrates the size of a possible access-driven price reset in specialty lipids. The product, market size and list-to-net basis differ from TRYNGOLZA. FDA’s multi-entrant generic study shows progressively deeper generic acquisition-price declines as suppliers enter. The study does not measure originator net prices. In the other direction, Arrowhead and CVS Health’s claims analysis puts substantial cost behind severe pancreatitis events, with table estimates of about $36,700 per claims-defined event and roughly $65,800 per clinically adjudicated event. Avoided event costs support payer value among the highest-risk patients, with no direct estimate of net savings per treated year. Competition and expiry therefore justify a modestly lower midpoint, while the number and substitutability of eventual entrants remain unsettled. [Amgen October 2018 Repatha pricing release, price and access](https://investors.amgen.com/news-releases/news-release-details/amgen-makes-repathar-evolocumab-available-us-60-percent-reduced/) · [FDA, Generic Competition and Drug Prices, results tables](https://www.fda.gov/about-fda/center-drug-evaluation-and-research-cder/generic-competition-and-drug-prices) · [Arrowhead and CVS Health, December 2026 claims poster, Table 2](https://ir.arrowheadpharma.com/static-files/14b7e8be-1c60-4fad-b112-7affbd0f0c76#page=1)

**N2. Mature R&D.** Ionis’s nine-month drug development expense excluding SBC fell from $351.5 million to $309.5 million while facility costs rose. Completed or outsourced studies can free meaningful budget. Alnylam’s Q3 non-GAAP R&D increased from $310.1 million to $375.7 million as it funded new trials and preclinical work after several launches. BioMarin’s quarterly GAAP R&D fell from $188.5 million to $180.5 million while nine-month spending increased from $508.6 million to $566.3 million. These peers illustrate program timing and continuing portfolio replacement. They have different ownership, sponsor arrangements and clinical mixes. The $785 million mature broad-case budget already assumes a decline from the peak trial load while preserving $365 million of platform outlay and $420 million of trials. The evidence supports keeping it. [Ionis September 2026 Form 10-Q, Note 13 significant expenses](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/R73.htm) · [Alnylam Q3 2026 results, R&D and non-GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000074/alny2026q3earningsrelease.htm) · [BioMarin Q3 2026 results, statements and R&D](https://www.sec.gov/Archives/edgar/data/1048477/000104847726000021/earningsrelease-2nov26ex991.htm)

**N3. Broad-access paid volume.** UnitedHealthcare’s commercial criteria provide a route for patients with triglycerides at or above 500 mg/dL who meet the policy’s other requirements. That supports reach beyond a pancreatitis-history niche, while reauthorization and plan-level rules retain friction. In Navar and colleagues’ 45,029-patient analysis of early PCSK9 prescriptions, approximately half were approved and roughly one-third of approved prescriptions were abandoned. Amgen’s later $666 million of Q3 2026 U.S. Repatha sales shows what improved access and scale can support in a much larger LDL market. The CVS claims poster’s drop from 84,613 single high readings to 18,197 repeat readings shows how tightly the eligible pool can depend on its definition. The change to 68,000 paid years is modest relative to the roughly 2.5 million P10 U.S. patients in the research denominator, or about 2.7%. There are no national paid-fill and persistence data to establish that penetration today. [UnitedHealthcare commercial TRYNGOLZA criteria, §2.B](https://www.uhcprovider.com/content/dam/provider/docs/public/prior-auth/drugs-pharmacy/commercial/r-z/PA-Notification-Tryngolza.pdf#page=2) · [Navar et al., JAMA Cardiology, Results](https://jamanetwork.com/journals/jamacardiology/fullarticle/2654960) · [Amgen Q3 2026 results, Repatha product table](https://www.sec.gov/Archives/edgar/data/318154/000031815426000153/amgn-20260930earningsrelea.htm) · [Arrowhead and CVS Health, December 2026 claims poster, cohort definitions](https://ir.arrowheadpharma.com/static-files/14b7e8be-1c60-4fad-b112-7affbd0f0c76#page=1)

**N4. DAWNZERA paid volume.** BioCryst estimates about 7,600 treated U.S. HAE patients in 2025 and about 9,700 in 2034, with different definitions from research’s prevalence estimate. Its ambition for ORLADEYO and navenibart conveys expected rival capacity. Pharvaris reported an 83% reduction in attacks versus placebo in CHAPTER-3 and a planned 2027 filing for its oral preventive. Published formulary criteria show how a preferred agent can control switching. BioCryst also disclosed an inventory build affecting reported quarterly sales, limiting their usefulness as a direct check on starts. The larger treated market supports the higher end, while oral rivalry and step edits support the lower end. The evidence does not settle paid persistence or justify moving the 1,800 midpoint. [BioCryst November 2026 presentation, slide 12](https://biocryst.gcs-web.com/static-files/cb2f6855-5c25-4852-931a-6c22c9acd294#page=12) · [Pharvaris September 2026 CHAPTER-3 results, efficacy and filing](https://www.sec.gov/Archives/edgar/data/1830487/000119312526384339/phvs-ex99_1.htm) · [Gold Kidney June 2026 Prior Authorization Criteria, HAE section](https://goldkidney.com/wp-content/uploads/2026/06/Prior_Authorization_20260601_EN_508.pdf#page=107) · [BioCryst September 2026 Form 10-Q, MD&A, ORLADEYO](https://www.sec.gov/Archives/edgar/data/882796/000162828026070112/bcrx-20260930.htm)

**N5. Variable selling expense.** Alnylam’s Q3 year-over-year change in non-GAAP SG&A divided by the change in product sales was **7.52%**, derived from SG&A of $295.743 million versus $262.590 million and product sales of $1,291.946 million versus $851.082 million. BioCryst’s operating plan also illustrates growth across a relatively fixed expense base, although its plan is forward-looking. Ionis’s historical SG&A jump during three concurrent launches supports material upfront staffing and higher costs if payer exceptions remain labor-intensive. Fixed launch and central costs stay explicit in the schedules. The evidence supports lowering the ongoing variable rate to 15.5% while keeping it above the quarter-derived peer observation. [Alnylam Q3 2026 results, product sales and adjusted expense reconciliations](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000074/alny2026q3earningsrelease.htm) · [BioCryst November 2026 presentation, slide 13](https://biocryst.gcs-web.com/static-files/cb2f6855-5c25-4852-931a-6c22c9acd294#page=13) · [Ionis September 2026 Form 10-Q, MD&A, SG&A](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm)

## 4. Final tables

### Persistence

M4’s ZANVASTRO composition patents run to 2041 in the U.S. and 2040 in Europe. The product represents about $148 million of P10 revenue, or roughly 4%–8% of the company across the solvent cases. M1, M2 and M5–M7 have shorter modeled relevance. M3 fades on ordinary expiry or earlier challenged entry. A persistent company-wide return premium would require a larger share of protected or otherwise defensible economics. [Ionis FY2025 Form 10-K, Item 1, intellectual property and patent tables](https://www.sec.gov/Archives/edgar/data/874015/000087401526000115/form10k.htm)

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | Return on new capital `R` | Benchmark or peer for `R` |
|---|---|---|---|---:|---|
| A | P10 / 30.87% | Lower mature lipid price, broader paid volumes and recurring trials | M4, too small to lift group `R` | 9.46% | None at `r` |
| B | P10 / 20.70% | Smaller lipid book and lower field and trial costs | M4, too small to lift group `R` | 9.46% | None at `r` |
| C | P10 / 44.17% | A’s cost base with the added partnered neurology royalty | M4, too small to lift group `R` | 9.46% | None at `r` |
| D | P10 / 42.30% | Narrower field and sponsor-funded neurology commercialization | M4, too small to lift group `R` | 9.46% | None at `r` |
| E | P10 / 31.84% | Broad lipid use after early royalty loss and partial cost reset | M4, too small to lift group `R` | 9.46% | None at `r` |
| F | P10 / 22.16% | Rare disease and partnerships with the lowest trial and field spend | M4, too small to lift group `R` | 9.46% | None at `r` |
| G | P10 / 44.99% | E’s lower cost base with incoming neurology royalties | M4, too small to lift group `R` | 9.46% | None at `r` |
| H | P10 / 43.46% | F’s focused platform with a higher royalty mix | M4, too small to lift group `R` | 9.46% | None at `r` |

### Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at low / high | What would raise or lower it | Evidence | Figure after and why |
|---|---|---|---:|---|---|---|
| N1 | P10 U.S. TRYNGOLZA annual manufacturer net, A–H | Initially $18k broad, $12k–$25k tested. Restricted starts $2k lower and moves at 0.8× the broad change | $21.83 / $35.44 | Longer protection or limited entry raises it. Preferred-formulary competition or several generic entrants lowers it. | [Amgen Repatha pricing](https://investors.amgen.com/news-releases/news-release-details/amgen-makes-repathar-evolocumab-available-us-60-percent-reduced/) · [FDA generic study](https://www.fda.gov/about-fda/center-drug-evaluation-and-research-cder/generic-competition-and-drug-prices) · [Arrowhead/CVS Table 2](https://ir.arrowheadpharma.com/static-files/14b7e8be-1c60-4fad-b112-7affbd0f0c76#page=1) | **$17k broad, $15.2k restricted.** Access-driven discounts and eventual entrant competition support lower mature net prices. |
| N2 | P10 ongoing R&D before D&A and SBC, A–H | $785m broad ordinary baseline, $620m–$950m | $32.65 / $21.40 | Recurring late-stage trial backfill raises it. Lasting reductions or sponsor-financed work lower it. | [Ionis 10-Q, Note 13](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/R73.htm) · [Alnylam Q3 R&D](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000074/alny2026q3earningsrelease.htm) · [BioMarin Q3 R&D](https://www.sec.gov/Archives/edgar/data/1048477/000104847726000021/earningsrelease-2nov26ex991.htm) | **Kept $785m.** P10 is $665m in restricted cases and another $24m lower with early generics. Continuing platforms and trial renewal limit the lasting cuts. |
| N3 | P10 U.S. broad TRYNGOLZA paid years, A/C/E/G | Initially 64k, 43k–85k | $22.00 / $30.51 | Broad authorizations and paid conversion raise it. Failed fills, poor persistence or rival preferences lower it. | [UnitedHealthcare §2.B](https://www.uhcprovider.com/content/dam/provider/docs/public/prior-auth/drugs-pharmacy/commercial/r-z/PA-Notification-Tryngolza.pdf#page=2) · [Navar et al., Results](https://jamanetwork.com/journals/jamacardiology/fullarticle/2654960) · [Amgen Q3 Repatha sales table](https://www.sec.gov/Archives/edgar/data/318154/000031815426000153/amgn-20260930earningsrelea.htm) | **68k.** Published coverage criteria support higher paid potential within this outcome. National conversion remains unverified. |
| N4 | P10 U.S. DAWNZERA paid years, A–H | 1,800, 1,250–2,350 | $22.80 / $31.31 | More treated patients and persistent switches raise it. Oral rivalry and unfavorable formularies lower it. | [BioCryst slide 12](https://biocryst.gcs-web.com/static-files/cb2f6855-5c25-4852-931a-6c22c9acd294#page=12) · [Pharvaris CHAPTER-3](https://www.sec.gov/Archives/edgar/data/1830487/000119312526384339/phvs-ex99_1.htm) · [Gold Kidney HAE criteria](https://goldkidney.com/wp-content/uploads/2026/06/Prior_Authorization_20260601_EN_508.pdf#page=107) | **Kept 1,800.** A larger treated denominator comes with greater rival capacity and unsettled switching. |
| N5 | Variable selling expense per incremental direct dollar, A–H | Initially 17.0%, 12.5%–23.0% | $29.25 / $21.62 | A larger field, slower reimbursement or more patient support raises it. Reuse of established infrastructure lowers it. | [Alnylam Q3 sales and SG&A](https://www.sec.gov/Archives/edgar/data/1178670/000117867026000074/alny2026q3earningsrelease.htm) · [BioCryst slide 13](https://biocryst.gcs-web.com/static-files/cb2f6855-5c25-4852-931a-6c22c9acd294#page=13) · [Ionis 10-Q, SG&A](https://www.sec.gov/Archives/edgar/data/874015/000087401526000271/form10q.htm) | **15.5%.** Specialty peers show some incremental savings over an established field presence. |

### Sensitivities

The rate tests use 8.46% and 10.46%, with `R` equal to the tested discount rate. The no-new-borrowing test retains contractual refinancing and repayments, with zero incremental borrowing against investment. The last column holds P7 margin, capex-to-sales, D&A-to-sales and working-capital-to-sales ratios through P8–P10 and uses the resulting margin in the terminal bridge. P7 is the last year before the material lipid repricing, and using the same year across outcomes makes the later shift toward neurology royalties visible. All four sensitivities report floored per-share values.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at P7 |
|---|---:|---:|---:|---:|
| A | $39.83 | $29.65 | $28.01 | $38.71 |
| B | $10.95 | $7.84 | $6.42 | $8.29 |
| C | $66.20 | $47.43 | $45.44 | $52.59 |
| D | $38.27 | $26.49 | $24.67 | $21.80 |
| E | $39.81 | $29.41 | $27.73 | $37.51 |
| F | $10.87 | $7.54 | $6.07 | $6.63 |
| G | $66.20 | $47.21 | $45.18 | $51.46 |
| H | $38.20 | $26.20 | $24.34 | $20.31 |
| I | $0.00 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **$32.13** | **$23.31** | **$21.74** | **$26.91** |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Broad Lipid Access | 0.35 | $34.03 |
| B | Restricted Lipid Access | 0.25 | $9.16 |
| C | Dual Franchise Growth | 0.10 | $55.46 |
| D | Neurology Leads | 0.10 | $31.50 |
| E | Lipid Offset | 0.05 | $33.88 |
| F | Royalty Cliff | 0.05 | $8.95 |
| G | Growth Despite Generics | 0.02 | $55.33 |
| H | Neurology Offsets Generics | 0.03 | $31.30 |
| I | Creditor Restructuring | 0.05 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$27.09** |