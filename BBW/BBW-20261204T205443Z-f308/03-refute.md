# Build-A-Bear Workshop refutation

**Corrected fair value is $30.74 per NYSE common share as of December 4, 2026**, down from the model’s published $31.88. I deducted a declared dividend payable to pre-valuation holders, carried the ordinary merchandise downturn into the terminal economics, and corrected the weighted-value rounding. The four outcome probabilities are unchanged.

Dollar figures are in USD millions except per-share amounts. Sources were retrieved December 4, 2026. Filed figures, arithmetic derived from those figures, and forecast judgments are identified below.

## Findings

### The independent rebuild

I rebuilt the forecasts from the filed starting balances and the original driver inputs. The rebuild reproduced all four original per-share values and all four sensitivities to the cent. The original outcome rows as printed weighted to $31.8740, which rounds to **$31.87**. The published $31.88 came from weighting the unrounded values. F1 corrects the rounding basis. [Original model](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261204T205443Z-f308/02-model.md) · [Independent rebuild](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261204T205443Z-f308/workings/03-refute-rebuild.ps1)

- **Discount rate and shares.** The December 3 Treasury 10-year nominal par yield of 5.08% and Damodaran’s December 1 trailing-12-month adjusted-payout premium of 4.62% add to `r = 0.0970` exactly. The diluted share estimate of **12.166096 million** starts with 12,467,170 shares at August 1, deducts 215,391 third-quarter repurchases and 102,430 subsequent repurchases through December 1, and adds 16,747 shares of observed quarterly dilution. The September 8 cover count falls inside that bridge. The precise December 4 diluted count remains an estimate. [U.S. Treasury, Daily Treasury Par Yield Curve, December 3 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve) · [NYU Stern, Damodaran Online, December 1 equity risk premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [BBW August 2026 Form 10-Q, cover and equity statement](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [BBW December 3 Form 8-K exhibit, share repurchases and EPS](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm)
- **Starting economics and period 1.** Filed results give **$507.615 million** in trailing revenue and **$46.227 million** in trailing net income. October operating working capital was **$57.043 million** before cash. Filed nine-month revenue of $353.104 million leaves implied fiscal Q4 sales of **$121.896–136.896 million**, with a midpoint of **$129.396 million**. Removing the prior-year tariff recovery from nine-month pretax income and bridging to adjusted guidance gives **$8.926 million** of Q4 pretax income at midpoint and **$8.876 million** of modeled EBIT after removing estimated cash interest. P1 includes 65% of that Q4 and the following fiscal year through December 4, 2027. The 65% allocation is a holiday timing estimate. P1 margins of 7.42% in A and 7.77% in B require better conversion and a stronger seasonal mix than the latest quarter’s roughly 4% operating margin. C continues the traffic and promotional pressure and earns 2.97%. [BBW FY2025 Form 10-K, statements of operations](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [BBW December 3 Form 8-K exhibit, statements, reconciliations and FY2026 outlook](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm)
- **Cash flow, financing and recovery.** Funded October debt was zero, so `L = 0 / 152.511 = 0` and excess assets are zero. Rent and lease balances remain operating. SBC runs through compensation, with no cash-flow add-back. The $13.2 million tariff refund received in fiscal Q2 enters once, through opening balances. C’s P4 owner cash shortfall of $12.15 million is funded by owners under the model policy. The $39.5 million of August credit availability shows a source of liquidity at that date. Availability in a future trough depends on eligible collateral. For D, I rebuilt the modeled $80 million of P4 realizations and $87 million of claims. The $7 million deficit discounts to **−$0.40 per share** before the floor. The filed Container Store example supports a higher inventory recovery under an organized sale, while BBW’s assumed impaired inventory and funding stress make that result uncertain in D. [BBW August Form 10-Q, cash flows and Capital Resources](https://www.sec.gov/Archives/edgar/data/1113809/000143774926030081/bbw20260801c_10q.htm) · [BBW FY2025 Form 10-K, cash flows and Notes 4 and 9](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [The Container Store prospectus, Chapter 7 liquidation analysis](https://www.sec.gov/Archives/edgar/data/1130713/000114036126003044/ny20060053x3_424b3.htm)
- **Revenue sizing, margins and capital.** Rebuilt P5/P10 sales are **$574.78/$662.47 million** in A, **$691.95/$931.59 million** in B, and **$409.37/$390.53 million** in C. Each is within 2% of research’s corresponding size. The cost build starts with FY2025 DTC merchandise cost of $213.229 million and segment SG&A of $146.732 million on $485.956 million in DTC sales. After the corrections, P5-to-P10 incremental EBIT per dollar of sales is about **$0.08 in A** and **$0.18 in B**. B requires a larger contribution from partner locations, where venue operators bear rent and labor. Its Commercial merchandise-cost rate still rises from 50% to 54% as the largest partners gain bargaining power. C’s sales and EBIT both shrink from P5 to P10, with a viable 2.52% ending margin after fleet and overhead reductions. Partner reorder economics and the split of store costs remain forecast judgments. [BBW FY2025 Form 10-K, Items 1 and 7 and segment Note 15](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Carnival, Build-A-Bear Workshop at Sea](https://www.carnival.com/onboard/build-a-bear-workshop-at-sea)
- **Timing and terminal checks.** I recomputed owner cash flow from net income, D&A, capex, operating working capital, film investment and borrowing, then discounted at year-end with repeated multiplication. Every annual balance sheet balanced within `1e-9` million before display rounding. The original terminal investment already followed `(g / R) × NOPAT`. The corrected run uses the same formula on revised terminal earnings. The pre-fade rerun holds P7 operating margin, capex, D&A and working-capital ratios through P10 while keeping the scenario sales paths. [Recalculation and validation script](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261204T205443Z-f308/workings/03-refute-check.ps1)

### Outcomes and moats

A requires the branded outing to recover, with ordinary distribution gains. B additionally requires several hosts to adopt the format and place sustained, profitable reorders. A larger one-off order fits A. The first Hard Rock café location and Carnival’s established program show that host expansion has a credible route, while the public disclosures give no chain-wide order commitment or reorder economics. C requires persistent substitution away from the branded visit and successful resizing. D requires losses and occupancy obligations to exhaust funding before resizing works. A temporary recession cuts through the operating outcomes. The reported third-quarter deterioration and absence of drawn debt support keeping both erosion and restructuring in the tree at their existing weights. The December 3 release was the latest earnings disclosure found in the December 4 cutoff check. I found no subsequent filing or release in that check that resolved any branch. [BBW, October 21 Hard Rock release, location launch and partnership terms disclosed](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-becomes-first-brand-partner-open-store) · [Carnival, onboard offering](https://www.carnival.com/onboard/build-a-bear-workshop-at-sea) · [BBW December 3 Form 8-K exhibit, segment and balance-sheet results](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) · [SEC, BBW filing index](https://www.sec.gov/edgar/browse/?CIK=1113809&owner=include)

Third-party operators can buy stuffing equipment and turnkey merchandise, and BBW’s rewards terms provide limited-duration incentives. The conditional barrier in A and B is the preference for a **named Build-A-Bear birthday or gifting visit**, supported by the share of sales management attributes to birthdays and by mature-store productivity. The barrier ends if substitutes capture the occasion, as C assumes. Incumbent venue position protects individual placements while they last. Venue renewal terms and broad exclusivity remain unverified. DTC still supplies about **88% of A’s** and **77% of B’s** P10 sales, so the branded-visit barrier covers a segment large enough to carry the terminal return in both. I retain the **16%** judgment for A and B, below Damodaran’s **21.71%** lease-adjusted after-tax benchmark for 94 specialty retailers. That benchmark measures returns on existing sector capital, so it is a reasonableness check on the incremental return. C earns `R = r` and keeps the operating margin supported by its smaller cost base. [BBW FY2025 Form 10-K, Items 1 and 7, birthday occasion, competition and store productivity](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Teddy Mountain, retail operator offering](https://teddymountain.com/retail-business) · [BBW Bonus Club, rewards terms](https://www.buildabear.com/brand-account-bonus-club-terms.html) · [Damodaran, January 2026 sector returns, Retail (Special Lines)](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)

### Outside views and consensus

I completed and recorded the independent challenge before opening the outside research. I ranked filed statements and direct issuer disclosures first for facts, Argus’s dated report next for the analyst’s own assumptions, the dated Simply Wall St panel and MarketScreener next for estimates, and BrokeStockBroker and the Investing.com earnings recap lower. The latter recap calls the December release fiscal Q4. The issuer’s filed exhibit identifies the period as fiscal Q3 ended October 31. [Independent challenge record](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261204T205443Z-f308/workings/03-refute-own-challenge.md) · [BBW December 3 Form 8-K exhibit, heading and statement dates](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) · [Investing.com, December 3 earnings recap](https://www.investing.com/news/earnings/buildabear-workshop-earnings-missed-by-018-revenue-fell-short-of-estimates-5064014)

**Argus.** Its September 25 report forecasts $529 million in revenue, $46.7 million of net income and $3.86 of EPS for the fiscal year ending January 2028. On this run’s share count, its income implies **$3.84**. A’s forecast for that same fiscal year before the valuation-date bridge is **$493.37 million** in sales. The Argus valuation of about $54 applies a 14× multiple to one fiscal year’s EPS. It has a different earnings basis and horizon from the ten-year owner-cash-flow model and supplies no comparable discount rate. Its forecast predates the December results. The partner venues and branded merchandise that underpin its upside already appear in the possibilities table and in A and B. The primary releases establish openings and merchandise launches. They leave recurring order volume, unit margins and purchase commitments unresolved. [Argus Research, *Build-A-Bear Workshop, Inc.*, September 25, pp. 5–8](https://www.argusresearch.com/PDFDownloader3.aspx?id=MDAwMDAxMTg3Nw%3D%3DaAB0AHQAcAA6AC8ALwByAGUAcwBvAHUAcgBjAGUAcwAuAGEAcgBnAHUAcwByAGUAcwBlAGEAcgBjAGgALgBjAG8AbQAvAHIAZQBwAG8AcgB0AHMALwAwADAALwAwADAALwA4ADMALwAxADUALwAwADAALQA5ADcAOQA5AEEAQQBDADYALQAyADAAMwAwAC0ANAAzADUANwAtADgAQwAwAEYALQA2AEEAMABDADgANQA4AEEARQA4ADMAQgAuAHAAZABmAA%3D%3D) · [BBW Hard Rock release, location and assortment](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-becomes-first-brand-partner-open-store)

**December panel.** Simply Wall St’s panel, marked last confirmed December 3, has January 2027/January 2028 sales of **$474.5/$515.0 million** and net income of **$34.3/$42.8 million**. MarketScreener prints **$477.7/$505.9 million** and **$35.22/$39.30 million** for the same fiscal ends. The vendor tables give insufficient contributor and adjustment detail to attribute the differences. For P1 I use the dated Simply Wall St series. I subtract the filed 39-week results from the first fiscal-year estimate, take 65% of the implied Q4, and add the portion of the following fiscal year through December 4. I use 28% of annual sales for that year’s Q4 revenue and the prior filed Q4 share of annual net income, **31.41%**, for its earnings. I calculate EPS using 12.166096 million shares. The dates and denominator are aligned by estimate, and the analyst income adjustments remain unverified. [Simply Wall St, Future Growth, analyst forecast table](https://simplywall.st/stocks/us/retail/nyse-bbw/build-a-bear-workshop/future) · [MarketScreener, BBW financials, projected income statement](https://www.marketscreener.com/quote/stock/BUILD-A-BEAR-WORKSHOP-INC-11776/finances/) · [BBW December 3 Form 8-K exhibit, 39-week results](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) · [BBW FY2025 Form 10-K, full-year net income](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm)

**Period 2.** The December panel stops at January 2028. Rebasing P2, which ends December 4, 2028, requires a January 2029 estimate. The November 24 BrokeStockBroker panel carries both fiscal rows, with January 2028/January 2029 sales of **$531/$641 million** and earnings of **$52/$62 million**. I rebase that older series using its own two fiscal rows and the same seasonal allocations. Its January 2027 sales estimate of $509 million already exceeds the December guidance ceiling of $490 million. The older comparison is shown with its vintage. Its analyst-level basis and post-release revisions are unavailable. For the weighted model columns only, I use C’s P1 and P2 operating results as a proxy for D prior to its modeled P4 wind-down. D’s valuation still comes from recovery. [BrokeStockBroker, November 24 update, sections 3.1 and 3.2](https://bstockb.com/bbw-stock) · [BBW December 3 Form 8-K exhibit, FY2026 outlook](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) · [Consensus bridge](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261204T205443Z-f308/workings/03-refute-consensus.ps1)

The gap tables take panel net income less A’s. Scale is the sales difference times A’s net margin. The owner model removes investment income and includes the revolver fee. The panels do not disclose those items or the treatment of tariff and other earnings adjustments by contributor. With a common reported basis, a refund included in both the current full-year and actual 39-week figures would cancel in the cutoff bridge. The panel basis is unverified, leaving pure margin and basis individually uncomputable. I print their combined residual so the observable gap reconciles.

## Corrections

**F2 — Dividend cutoff.** BBW declared **$0.23 per share** on November 11, payable January 7, 2027, to holders of record November 25. Using an estimated 12.20 million eligible shares gives a **$2.806 million** payable. The disclosed repurchase timing brackets eligible shares at roughly 12.15–12.25 million before any other share movements. After the $2.9 million of subsequent repurchases, opening gross cash is $6.795 million. After allowing for the dividend liability, cash available to the purchasers being valued is **$3.989 million**. Restoring the $8.4 million operating cash floor increases P1’s cash investment to $4.411 million. I apply this through the existing period-end cash-flow convention. P1 net income is unchanged. [BBW November 12 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1113809/000143774926036316/bbw20261110_8k.htm) · [BBW December 3 Form 8-K exhibit, repurchases and balance sheet](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm)

**F3 — Terminal cycle.** The original model took a normal-year margin into perpetuity after charging the downturn only in P4. Circana’s toy and plush data support an ordinary recurring correction. The FY2020 filing documents the separate effect of forced closures. I retained the P4 shock and used the model’s existing one-in-ten frequency as a normalization judgment. I paired each mature-year cost build with an 8% sales shock, a one-point DTC landed-cost penalty, $5 million of extra working capital, 12% lower capex and unchanged fixed spending. The resulting revenue-weighted ratios phase in over P8–P10. This lowers P10 EBIT margins from **10.36% to 9.89%** in A, **13.13% to 12.73%** in B, and **2.89% to 2.52%** in C. The cycle history supports the adjustment’s direction. It leaves the frequency and exact BBW cost response uncertain. Sales sizing, D&A ratios, `g = 2.50%` and `R` retain their prior inputs. [Circana, 2023 U.S. toy sales, industry results](https://www.circana.com/post/us-toy-industry-sales-decline-8-in-2023-while-remaining-5-7-billion-above-2019-sales-circana-reports) · [Toy Association, Circana U.S. sales data, plush row](https://toyassociation.org/ta/toys/research-and-data/data/us-sales-data.aspx) · [BBW FY2020 Form 10-K, operations and liquidity](https://www.sec.gov/Archives/edgar/data/1113809/000143774921009026/bbw20210201_10k.htm)

### Revised annual rows

The working-capital change includes changes in the operating cash balance. Ending operating cash is $8.40 million and funded debt and borrowing are zero in each row. Film investment remains in owner cash flow. The annual balances reconcile before display rounding.

| ID | Period | Revenue | EBIT | Net income | D&A | Capex | WC change | Owner cash flow | Ending operating WC | Ending P&E | Assets | Liabilities | Book equity |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | P1 | 488.10 | 36.22 | 27.29 | 16.87 | 20.79 | −5.06 | 28.05 | 47.58 | 84.34 | 328.23 | 182.19 | 146.04 |
| A | P8 | 623.58 | 60.89 | 45.91 | 20.58 | 28.20 | 2.15 | 35.67 | 63.17 | 135.10 | 443.76 | 228.35 | 215.41 |
| A | P9 | 642.13 | 62.81 | 47.36 | 21.19 | 28.79 | 2.12 | 37.15 | 65.29 | 142.70 | 460.83 | 235.22 | 225.61 |
| A | P10 | 662.47 | 65.50 | 49.39 | 21.86 | 29.45 | 2.25 | 39.05 | 67.54 | 150.29 | 478.37 | 242.41 | 235.95 |
| B | P1 | 497.90 | 38.68 | 29.14 | 17.20 | 21.87 | −2.83 | 26.91 | 49.81 | 85.09 | 333.26 | 184.22 | 149.04 |
| B | P8 | 847.28 | 101.25 | 76.38 | 27.96 | 38.35 | 10.66 | 54.57 | 118.51 | 157.60 | 568.00 | 273.61 | 294.39 |
| B | P9 | 894.58 | 111.79 | 84.34 | 29.52 | 38.41 | 9.74 | 64.90 | 128.24 | 166.49 | 599.40 | 285.56 | 313.83 |
| B | P10 | 931.59 | 118.60 | 89.48 | 30.74 | 38.61 | 7.30 | 73.45 | 135.54 | 174.36 | 625.71 | 295.85 | 329.86 |
| C | P1 | 457.89 | 13.61 | 10.21 | 15.85 | 19.41 | −5.27 | 11.55 | 47.37 | 83.99 | 324.09 | 178.62 | 145.47 |
| C | P8 | 380.62 | 7.98 | 5.97 | 12.56 | 16.28 | −0.84 | 2.71 | 36.98 | 110.69 | 332.28 | 167.85 | 164.43 |
| C | P9 | 383.95 | 8.77 | 6.56 | 12.67 | 16.35 | −0.21 | 2.71 | 36.78 | 114.37 | 337.91 | 169.63 | 168.28 |
| C | P10 | 390.53 | 9.83 | 7.36 | 12.89 | 16.56 | −0.02 | 3.32 | 36.75 | 118.05 | 344.49 | 172.17 | 172.32 |

| ID | P10 EBIT margin | R | NOPAT reinvested | Terminal NOPAT | Terminal net income | Terminal net investment | Terminal owner cash flow | Terminal value | PV of P1–P10 | PV of terminal | Rechecked value per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9.89% | 16.00% | 15.625% | 50.690 | 50.628 | 7.920 | 42.708 | 593.166 | 187.072 | 235.023 | $34.69 |
| B | 12.73% | 16.00% | 15.625% | 91.784 | 91.722 | 14.341 | 77.380 | 1,074.728 | 221.894 | 425.826 | $53.24 |
| C | 2.52% | 9.70% | 25.773% | 7.605 | 7.543 | 1.960 | 5.583 | 77.540 | 30.712 | 30.723 | $5.05 |

## Findings

Weighted effects below are successive changes in the displayed conclusion. F3 reduces the unrounded weighted value by $0.9365. The displayed conclusion moves from $31.67 to $30.74.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The original printed outcome rows produce $31.87, one cent below the published weighted value. [Original model](/C:/Users/Dylan/projects/company-reports/BBW/BBW-20261204T205443Z-f308/02-model.md) | Confirmed and applied | −$0.01 |
| F2 | Assumption | The opening cash bridge omitted the declared dividend owed to November 25 holders. [BBW November 12 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1113809/000143774926036316/bbw20261110_8k.htm) | Confirmed and applied | −$0.20 |
| F3 | Assumption | The original fade perpetuates normal-year economics despite evidence of recurring merchandise corrections. [Toy Association, Circana plush sales](https://toyassociation.org/ta/toys/research-and-data/data/us-sales-data.aspx) | Partly confirmed and applied | −$0.93 |
| F4 | Assumption | Replication and short-lived rewards weaken captivity, while the branded occasion still supports a conditional return premium in A and B. [BBW FY2025 Form 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/1113809/000143774926012501/bbw20251218c_10k.htm) · [Teddy Mountain, retail operator offering](https://teddymountain.com/retail-business) | Rejected | $0.00 |
| F5 | Assumption | Host openings and weak retail results support testing the existing breakout and erosion branches, with insufficient evidence to change their causes or weights. [BBW Hard Rock release](https://ir.buildabear.com/news-releases/news-release-details/build-bear-workshop-becomes-first-brand-partner-open-store) · [BBW December 3 Form 8-K exhibit](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) | Rejected | $0.00 |
| F6 | Outside discrepancy | Argus’s September 25 sell-side report uses higher fiscal January 2028 earnings and a 14× forward earnings multiple with no common DCF basis. [Argus, pp. 5–8](https://www.argusresearch.com/PDFDownloader3.aspx?id=MDAwMDAxMTg3Nw%3D%3DaAB0AHQAcAA6AC8ALwByAGUAcwBvAHUAcgBjAGUAcwAuAGEAcgBnAHUAcwByAGUAcwBlAGEAcgBjAGgALgBjAG8AbQAvAHIAZQBwAG8AcgB0AHMALwAwADAALwAwADAALwA4ADMALwAxADUALwAwADAALQA5ADcAOQA5AEEAQQBDADYALQAyADAAMwAwAC0ANAAzADUANwAtADgAQwAwAEYALQA2AEEAMABDADgANQA4AEEARQA4ADMAQgAuAHAAZABmAA%3D%3D) | Rejected | $0.00 |
| F7 | Outside discrepancy | The dated Simply Wall St aggregator panel implies $9.68 million more P1 net income than A, with insufficient evidence to attribute the residual or change the drivers. [Simply Wall St, analyst estimates](https://simplywall.st/stocks/us/retail/nyse-bbw/build-a-bear-workshop/future) | Rejected | $0.00 |
| F8 | Outside discrepancy | BrokeStockBroker’s lower-quality November 24 panel implies $24.53 million more P2 income than A and predates the December guidance cut. [BrokeStockBroker, section 3](https://bstockb.com/bbw-stock) · [BBW December 3 Form 8-K exhibit, outlook](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) | Rejected | $0.00 |
| F9 | Outside discrepancy | Investing.com’s secondary recap labels the December results as Q4, while the filed release identifies Q3. [Investing.com recap](https://www.investing.com/news/earnings/buildabear-workshop-earnings-missed-by-018-revenue-fell-short-of-estimates-5064014) · [BBW filed exhibit, heading and statement dates](https://www.sec.gov/Archives/edgar/data/1113809/000143774926038742/ex_1053397.htm) | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Independently recomputed before corrections |
|---|---:|---:|
| A | $35.92 | $35.92 |
| B | $54.74 | $54.74 |
| C | $5.85 | $5.85 |
| D | $0.00 | $0.00 |

### Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | December 3 panel, rebased | 500.18 | 36.97 | $3.04 |
| P1 | Probability-weighted model | 482.51 | 23.39 | $1.92 |
| P1 | A, most likely outcome | 488.10 | 27.29 | $2.24 |
| P2 | December 3 panel, rebased | Not computable | Not computable | Not computable |
| P2 | November 24 panel, rebased | 620.98 | 59.96 | $4.93 |
| P2 | Probability-weighted model | 503.75 | 29.74 | $2.44 |
| P2 | A, most likely outcome | 516.98 | 35.43 | $2.91 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1, December 3 | +9.68 | Not computable | +0.68 | Not computable separately. Margin and unidentified basis total +9.00. |
| P2, December 3 | Not computable | Not computable | Not computable | Not computable |
| P2, November 24 | +24.53 | Not computable | +7.13 | Not computable separately. Margin and unidentified basis total +17.40. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $40.71 | $30.17 | $34.69 | $34.69 |
| B | $63.81 | $45.35 | $53.24 | $49.50 |
| C | $5.70 | $4.53 | $5.05 | $4.93 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Durable Workshops | 0.55 | $34.69 |
| B | Partner Breakout | 0.20 | $53.24 |
| C | Occasion Erosion | 0.20 | $5.05 |
| D | Financial Restructuring | 0.05 | $0.00 |

**Weighted fair value is $30.74 per share.** Probabilities sum to exactly 1.00. The per-share values as printed weight to $30.7375. The JSON below was checked against the outcome table.

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F2 | A | 0.55 → 0.55 | $35.92 → $35.71 |
| F2 | B | 0.20 → 0.20 | $54.74 → $54.53 |
| F2 | C | 0.20 → 0.20 | $5.85 → $5.64 |
| F3 | A | 0.55 → 0.55 | $35.71 → $34.69 |
| F3 | B | 0.20 → 0.20 | $54.53 → $53.24 |
| F3 | C | 0.20 → 0.20 | $5.64 → $5.05 |

```json
[
  {"name": "Durable Workshops", "probability": 0.55, "fair_value": 34.69},
  {"name": "Partner Breakout", "probability": 0.20, "fair_value": 53.24},
  {"name": "Occasion Erosion", "probability": 0.20, "fair_value": 5.05},
  {"name": "Financial Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```