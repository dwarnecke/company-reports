# Eli Lilly | Refutation

The corrected probability-weighted fair value is **$553.27 per common share**, down **$5.60** from Model’s published $558.87. The change comes from setting Prevention Standard’s perpetual return on new capital to **9.70%**. Its operating forecast and probability remain intact.

## Findings

### Independent checks

I rebuilt all five valuations in PowerShell from the disclosed drivers and filed starting figures before reviewing analyst forecasts. The rebuild reproduced all 50 annual operating and cash-flow rows, all five original terminal values, and all 20 original sensitivities. It independently rolled debt, plant and software, IP, working capital, and operating equity. It charged interest on opening debt, kept SBC expensed, and discounted period-end owner cash flow by repeated decimal multiplication. The dates, balances and outcome probabilities reconciled. [Independent recomputation script](<C:/Users/Dylan/projects/company-reports/LLY/LLY-20261204T205445Z-6dfc/workings/03-refute-recompute.ps1>)

- **Rates and starting financials.** I verified the December 3 Treasury row at **5.08%** and Damodaran’s December 1 adjusted-payout premium at **4.62%**, giving **0.0970**. The filed bridge gives $86.462 billion of trailing revenue and $27.580 billion of trailing net income. September borrowings were $49.503 billion and cash was $4.885 billion. The October 26 legal share count of 940.745 million, less approximately 50 million employee benefit trust shares and plus 1.5 million of incremental Q3 dilution, gives the model’s **892.245 million** economic proxy. The filed Q3 diluted weighted average was 893.4 million. I reproduced $92.760 billion of classified operating capital and the 53.3667529…% funding ratio. The $5.859 billion excess-asset estimate and −$3.499 billion net equity adjustment reconcile on Model’s assumptions. December 4 cash, the precise Merida upfront payment, and full bank covenant headroom remain undisclosed. [Treasury, December 3 nominal par yield row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve), [Damodaran, December 1 implied ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [Lilly Q3 2026 Form 10-Q, cover, financial statements and Notes 4 and 8](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Lilly 2025 Form 10-K, financial statements and Employee Benefit Trust](https://www.sec.gov/Archives/edgar/data/59478/000005947826000013/lly-20251231.htm)
- **Near-term and fade.** The FY2026 guidance midpoint and filed nine-month sales imply $24.330 billion in Q4 revenue, compared with $24.397 billion reported in Q3. The independently rebuilt FY2027 inputs give $105.640 billion. Blending 27 days of Q4 with 338 days of FY2027 gives P1 sales of $104.9659 billion, net income of $44.1004 billion and owner cash flow of $36.6899 billion. I found two presentation and input issues in the product bridge, corrected below. Every P5 and P10 revenue is within 1% of its Research size. P10 growth ranges from 1.81% to 3.23% against 3.20% perpetual growth. Holding P7 margin, capex, D&A and working-capital ratios through P10 reproduced the original fade tests. [Lilly Q3 2026 earnings release, guidance and selected product revenues](https://www.sec.gov/Archives/edgar/data/59478/000005947826000104/q326lillysalesandearningsp.htm)
- **Operating economics and funding.** Prevention Standard earns about $0.69 of additional EBIT per additional dollar of revenue from P1 to P10. Its forecast spends more on R&D and production in dollars while assuming substantial operating leverage. The 60.14% endpoint is demanding conditional on paid volumes, oral mix and utilization. Lilly’s own 52.0–52.5% FY2026 performance-margin guidance and Novo’s experience with expansion costs provide useful checks, but they do not establish a replacement margin for B. In the downside cases, lower sales release working capital, while idle production and continuing R&D keep the cost base from falling proportionally. Even E has about 5× terminal EBIT coverage of interest on the modeled debt. I found no lender evidence strong enough to override the specified borrowing rule, and used the no-new-borrowing sensitivity to expose that dependence. [Lilly Q3 2026 earnings release, performance margin](https://www.sec.gov/Archives/edgar/data/59478/000005947826000104/q326lillysalesandearningsp.htm), [Novo Nordisk FY2025 annual report, development in costs and operating profit](https://annualreport.novonordisk.com/2025/strategic-aspirations/financial-performance.html), [Lilly Q3 2026 Form 10-Q, liquidity and debt](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm)

### Outcomes and moats

The five cases still describe distinct causes. B requires outcomes-driven reimbursement beyond selective access. C requires sustained payer substitution among clinically acceptable products. D requires effective U.S. copy entry well before the compound patent expires. E requires a validated safety signal that materially restricts use. The Medicare Bridge remains time-limited, the ANDA disputes remain unresolved, and product-liability allegations have not established the restriction that defines E. Faster opening uptake, better persistence and variations in launch schedules belong within those mechanisms. I retained all five probabilities. [CMS, Medicare GLP-1 Bridge, duration and eligibility](https://www.cms.gov/medicare/coverage/prescription-drug-coverage/medicare-glp-1-bridge/information-providers), [Lilly Q3 2026 Form 10-Q, Note 9](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [FDA GLP-1 safety communication, agency findings](https://www.fda.gov/drugs/drug-safety-communications/fda-requests-removal-suicidal-behavior-and-ideation-warning-glucagon-peptide-1-receptor-agonist-glp)

The FDA’s October supplement confirms **May 13, 2036** for the listed U.S. tirzepatide compound patent and **September 26, 2037** for the listed U.S. Foundayo substance and product patent. Later tirzepatide device and use claims have narrower scope. Canada’s Foundayo data-protection listing expires in November 2034. Selected specialty and foreign rights can protect their products on their own schedules. They cannot establish a perpetual return premium for the whole incretin franchise. Lilly’s qualified plant network offers a real supply and absorption benefit, but Novo has competing filling capacity and had already reached eight markets with oral Wegovy by its November update. Lilly still describes retatrutide as investigational. Those facts support B’s conditional operating scale and its near-term product economics. They do not establish a barrier that can protect returns on successive waves of new investment after the relevant rights expire. Damodaran’s 29.30% benchmark measures sector book returns on existing capital and cannot supply that missing evidence. **B therefore uses `R = r` under the model’s moat rule, with its margin unchanged.** [FDA Orange Book, tirzepatide listings](https://www.fda.gov/media/72973/download#page=272), [FDA Orange Book, Foundayo NDA 220934](https://www.fda.gov/media/72973/download#page=241), [Health Canada Register of Innovative Drugs, Foundayo row](https://www.canada.ca/en/health-canada/services/drugs-health-products/drug-products/applications-submissions/register-innovative-drugs.html), [Novo fill-and-finish capacity announcement](https://www.novonordisk.com/news-and-media/news-and-ir-materials/news-details.html?id=167017), [Novo 9M 2026 report, oral Wegovy rollout](https://www.sec.gov/Archives/edgar/data/353278/000162828026069805/caq32026.htm), [Lilly, retatrutide approval status](https://www.lilly.com/news/stories/what-to-know-about-retatrutide), [Damodaran, January 2026 sector ROC, Pharmaceuticals row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/mgnroc.html)

I checked public filings, releases and news available through December 4. Health Canada’s approval and the December 4 report of the Chinese launch support the international rollout already assumed in P1. The launch report supplies neither booked sales nor realized prices. Lilly’s December 2 hematology update supports the existing specialty pipeline allowance. I found no subsequent periodic filing or dated release in the available window that changes the forecast inputs. Lilly’s December 7 Innovation Day was still scheduled. [Lilly SEC filing index](https://investor.lilly.com/financial-information/sec-filings), [Health Canada, Foundayo Notice of Compliance](https://health-products.canada.ca/noc-ac/nocInfo?lang=eng&no=38645), [Reuters, December 4 China launch report](https://finance.yahoo.com/healthcare/articles/eli-lilly-launches-weight-loss-151652060.html), [Lilly December 2 hematology release](https://investor.lilly.com/news-releases/news-release-details/lilly-showcases-growing-hematology-portfolio-new-results), [Lilly webcast calendar](https://investor.lilly.com/webcasts-and-presentations)

### Outside views and consensus

I gave filed records and regulator sources precedence for factual disputes. For opinions, I ranked Morningstar’s named analyst research first, followed by the reported UBS sell-side view, MarketScreener’s aggregated estimates, Reuters Breakingviews’ interpretation of Visible Alpha estimates, and the self-published QSILabs report. I read these after completing the independent valuation challenge.

- **Morningstar** maintained an October fair-value estimate of **$980**, raised its FY2026 revenue forecast to $92.7 billion, and forecast 18% FY2027 growth. That implies roughly $109.4 billion of FY2027 sales versus $105.64 billion here. Its analyst attributes the valuation to durable patent economics, underlying leverage and early pipeline opportunities. The public material does not disclose enough of the forecast cash flows, horizon, discount rate or share denominator to translate the fair value into this owner-cash-flow model. FDA listings and competing production evidence do not support adopting the wider terminal return premise. [Morningstar, October 29 Lilly earnings research](https://www.morningstar.com/company-reports/1506052-eli-lilly-earnings-medicare-zepbound-demand-outpaced-our-expectations-but-shares-overvalued), [Morningstar, Q2 valuation and early pipeline discussion](https://www.morningstar.com/stocks/eli-lilly-earnings-strong-q2-higher-margin-expectations)
- **UBS**, as reported from its November 30 note, raised its target to **$1,720** and identified more than **$50 billion of potential peak sales** beyond obesity. The public account gives a forward target and potential product peaks, without the full projected cash flows, risk adjustments, timing, share denominator or discount rate. Lilly’s filing supports an expanding specialty pipeline. Its stage and indication disclosures support including specialty upside in the existing paths, with insufficient evidence for a separate commercial outcome of that magnitude. [UBS note as reported December 1](https://finance.yahoo.com/markets/stocks/articles/eli-lilly-30-ubs-sees-080415549.html), [Lilly Q3 2026 Form 10-Q, clinical development pipeline and acquisitions](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm)
- **Visible Alpha via Reuters Breakingviews** projects Lilly sales rising nearly 10% over four years after 2031. In A, modeled sales move from $125.63 billion at P5 to $117.94 billion at P9 as patent transition and competition outweigh specialty growth. The outside comparison is a sales forecast, so share count and discount rate do not enter it. The public write-up gives no product-level bridge for the consolidated increase. The successor timing and penetration needed to adopt that path remain uncertain. [Reuters Breakingviews, November 18, Visible Alpha discussion](https://www.breakingviews.com/40925ca4af2b/columns/big-view/eli-lillys-14-trln-valuation-is-heavy-with-hope-2026-11-18/)
- **QSILabs** reports **$565.79** on a Q3-balance-sheet product and pipeline rNPV, using 893.4 million Q3 diluted shares and an **8.98% WACC**. Using this run’s share count alone gives $566.52 under its original cash flows. It separately reports $788.08 for a going-concern DCF. The rNPV models named product expiry and a distinct R&D value contribution. The report does not provide the annual owner-cash-flow and financing series required to translate it to December 4, a 9.70% equity rate and a ten-year horizon with recurring portfolio investment. The filed 893.4 million is a quarterly average and the 892.245 million used here is a point-in-time estimate. [QSILabs, November 2 report, Value Bridge and Sensitivities](https://www.quantitativesuperintelligencelabs.com/research/eli-lilly-stock-q3-2026-earnings-mounjaro-zepbound/eli-lilly-stock-q3-2026-earnings-mounjaro-zepbound.pdf#page=14), [Lilly Q3 2026 Form 10-Q, cover and EPS statement](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm)
- **MarketScreener** projects **$1.822 billion of net cash at FY2027 end**. The owner-distribution model closes P1 on December 4 with $57.984 billion of funded debt and $3 billion of operating cash. The aggregator does not disclose a sufficiently detailed borrowing, cash-retention and distribution bridge to align those projections. The September filing anchors actual borrowed debt and cash. The comparison exposes how strongly the forecast debt line depends on the specified financing and payout convention. [MarketScreener, Forecast Balance Sheet](https://www.marketscreener.com/quote/stock/ELI-LILLY-AND-COMPANY-13401/finances/), [Lilly Q3 2026 Form 10-Q, balance sheet and liquidity](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm)

For consensus, I used MarketScreener’s December 4 annual sales of **$91.693bn / $106.825bn / $119.228bn** and net income of **$30.936bn / $43.329bn / $50.011bn** for FY2026–28. I stripped filed nine-month FY2026 figures out of its FY2026 estimates and used 27/92 of the implied Q4 plus 338/365 of FY2027 for P1. P2 uses 27/365 of FY2027 plus 339/366 of FY2028. EPS is recalculated on this run’s 892.245 million shares from the rebased net income series. The aggregator’s separately published EPS averages imply different denominators and adjustment mixes. [MarketScreener, Projected Income Statement and Items per Share](https://www.marketscreener.com/quote/stock/ELI-LILLY-AND-COMPANY-13401/finances/), [Lilly Q3 2026 Form 10-Q, nine-month operating statement](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [Consensus rebasing script](<C:/Users/Dylan/projects/company-reports/LLY/LLY-20261204T205445Z-6dfc/workings/03-refute-consensus.ps1>)

The P1 consensus gap is **−$1.0435 billion** of net income versus A, despite **+$0.4848 billion** from higher sales at A’s margin. P2 consensus is **+$0.5428 billion** higher, with **+$1.7631 billion** from scale. The vendor does not break out forecast acquired IPR&D, one-offs, taxes or nonoperating income on the same contributor basis. The filed $7.541 billion of nine-month acquired IPR&D relates to periods already stripped from P1. Share-count changes affect EPS only. The combined basis-and-margin remainder is measurable, while the two components are not separately computable. The consensus figures are diagnostics and no estimate enters the DCF. [Lilly Q3 2026 Form 10-Q, operating statement and Note 4](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm), [MarketScreener, annual forecast rows](https://www.marketscreener.com/quote/stock/ELI-LILLY-AND-COMPANY-13401/finances/)

## Corrections

**F1 changes only B’s terminal schedule.** The operating path remains broad outcomes-based reimbursement for differentiated treatment. Its resolution still depends on outcomes evidence, additional paid indications and durable payer uptake by around 2031. All annual cash flows stay as independently rebuilt.

| B terminal line | Model | Corrected |
|---|---:|---:|
| Return on new capital | 14.00% | 9.70% |
| Share of NOPAT reinvested | 22.86% | 32.99% |
| NOPAT | $86.6568bn | $86.6568bn |
| Net investment | $19.8073bn | $28.5878bn |
| Net borrowing | $10.5705bn | $15.2564bn |
| Owner cash flow | $72.7575bn | $68.6629bn |
| Terminal value at P10 | $1,119.3463bn | $1,056.3516bn |
| Present value of terminal value | $443.5047bn | $418.5451bn |

**F2–F4 correct arithmetic presentation and the common P1 sales allocation.** The original printed outcome prices weighted to $558.8649, which rounds to $558.86. Using the unrounded outputs had produced the published $558.87. The corrected table weights to **$553.2689**, or **$553.27**. The rounding fix has a standalone effect of −$0.01 on the original table and $0.00 at the final cent after F1. The FY2027 narrative’s other-sales subtotal is **$32.500 billion**, giving **$105.640 billion** total. Those are the amounts already used by the code. Finally, filed nine-month product sales give $44.049 billion of newer incretins and $9.828 billion of legacy cardiometabolic sales. Correcting the two P1 sales buckets leaves consolidated P1 revenue, fixed stub costs and owner cash unchanged. [Lilly Q3 2026 earnings release, selected product revenues](https://www.sec.gov/Archives/edgar/data/59478/000005947826000104/q326lillysalesandearningsp.htm), [Lilly Q3 2026 Form 10-Q, Note 2](https://www.sec.gov/Archives/edgar/data/59478/000005947826000108/lly-20260930.htm)

| Changed common P1 revenue lines | Model | Corrected |
|---|---:|---:|
| Newer incretins | $72.5280bn | $72.5136bn |
| Legacy cardiometabolic | $12.3252bn | $12.3396bn |

I revalued B from its drivers, recalculated all four B sensitivities, and validated the final probabilities, change log, printed-price weighted sum and JSON against the independent output. Every equity remains positive before flooring. [Terminal rerun](<C:/Users/Dylan/projects/company-reports/LLY/LLY-20261204T205445Z-6dfc/workings/03-refute-terminal-B.csv>), [Final validation script](<C:/Users/Dylan/projects/company-reports/LLY/LLY-20261204T205445Z-6dfc/workings/03-refute-recheck.ps1>)

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | Existing qualified capacity and finite listed rights support B’s operating advantage, but fail to establish a perpetual incremental return premium given competing capacity and investigational successors. [Novo 9M 2026](https://www.sec.gov/Archives/edgar/data/353278/000162828026069805/caq32026.htm), [FDA Orange Book](https://www.fda.gov/media/72973/download#page=241), [Lilly retatrutide status](https://www.lilly.com/news/stories/what-to-know-about-retatrutide) | Partly confirmed, applied | −$5.60 |
| F2 | Calculation error | The original displayed fair value used unrounded case values and was one cent above the result from its printed outcome table. [Independent recomputation](<C:/Users/Dylan/projects/company-reports/LLY/LLY-20261204T205445Z-6dfc/workings/03-refute-recompute.ps1>) | Confirmed, applied | $0.00 at the final cent |
| F3 | Calculation error | The FY2027 other-sales subtotal was copied as $32.550 billion while the disclosed treatment drivers and forecast used $32.500 billion. [Model driver script](<C:/Users/Dylan/projects/company-reports/LLY/LLY-20261204T205445Z-6dfc/workings/02-model-dcf.ps1>) | Confirmed, applied | $0.00 |
| F4 | Calculation error | The reported nine-month product split used in the Q4 bridge understated newer-incretin sales by $49 million and overstated legacy cardiometabolic sales by the same amount. [Lilly Q3 earnings release, selected products](https://www.sec.gov/Archives/edgar/data/59478/000005947826000104/q326lillysalesandearningsp.htm) | Confirmed, applied | $0.00 |
| F5 | Assumption | Newly verified oral access in Canada and the reported China launch support the rollout already modeled, with insufficient paid-volume evidence for a new path or probability shift. [Health Canada](https://health-products.canada.ca/noc-ac/nocInfo?lang=eng&no=38645), [Reuters launch report](https://finance.yahoo.com/healthcare/articles/eli-lilly-launches-weight-loss-151652060.html) | Rejected | $0.00 |
| F6 | Outside discrepancy | Morningstar’s direct analyst research gives a $980 fair value and a wider durability premise whose cash-flow and discount-rate inputs are insufficiently disclosed for adoption here. [Morningstar Q3 analyst report](https://www.morningstar.com/company-reports/1506052-eli-lilly-earnings-medicare-zepbound-demand-outpaced-our-expectations-but-shares-overvalued) | Rejected | $0.00 |
| F7 | Outside discrepancy | The publicly reported UBS sell-side note describes over $50 billion of potential non-obesity peak sales, with insufficient product timing and probability evidence for a separate commercial outcome. [November 30 UBS note as reported December 1](https://finance.yahoo.com/markets/stocks/articles/eli-lilly-30-ubs-sees-080415549.html) | Rejected | $0.00 |
| F8 | Outside discrepancy | Visible Alpha estimates cited by Reuters Breakingviews, a secondary report, imply consolidated growth after 2031 where A declines, with the product-level replacement bridge undisclosed. [Reuters Breakingviews, November 18](https://www.breakingviews.com/40925ca4af2b/columns/big-view/eli-lillys-14-trln-valuation-is-heavy-with-hope-2026-11-18/) | Rejected | $0.00 |
| F9 | Outside discrepancy | MarketScreener’s aggregator forecast has net cash at FY2027 end, while the owner-distribution model shows rising gross borrowings and the public consensus provides no comparable retention and financing bridge. [MarketScreener, Forecast Balance Sheet](https://www.marketscreener.com/quote/stock/ELI-LILLY-AND-COMPANY-13401/finances/) | Rejected | $0.00 |
| F10 | Outside discrepancy | MarketScreener’s aggregator consensus has higher rebased sales in P1 and P2, with net-income differences that cannot be attributed to a specific model assumption on the disclosed accounting basis. [MarketScreener, Projected Income Statement](https://www.marketscreener.com/quote/stock/ELI-LILLY-AND-COMPANY-13401/finances/) | Rejected | $0.00 |
| F11 | Outside discrepancy | QSILabs’ self-published product rNPV and conventional DCF use different franchise and financing assumptions, without enough cash-flow detail for a December 4 owner-cash-flow rebasing. [QSILabs, Value Bridge and Sensitivities](https://www.quantitativesuperintelligencelabs.com/research/eli-lilly-stock-q3-2026-earnings-mounjaro-zepbound/eli-lilly-stock-q3-2026-earnings-mounjaro-zepbound.pdf#page=14) | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A · Differentiated Care | $590.50 | $590.499415 |
| B · Prevention Standard | $884.82 | $884.817663 |
| C · Formulary Substitution | $360.21 | $360.214458 |
| D · Early Generics | $277.32 | $277.317462 |
| E · Safety Restriction | $223.70 | $223.696516 |

These are the independent reproductions of the **original** assumptions. The subsequent B correction is reflected below.

### Consensus

Revenue and net income are in USD billions. EPS is in USD per diluted common share.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener consensus, rebased | 106.1198 | 43.0569 | 48.2568 |
| P1 | Probability-weighted model | 104.9659 | 44.1004 | 49.4263 |
| P1 | A · Differentiated Care | 104.9659 | 44.1004 | 49.4263 |
| P2 | MarketScreener consensus, rebased | 118.3346 | 49.5268 | 55.5081 |
| P2 | Probability-weighted model | 113.3190 | 48.2797 | 54.1103 |
| P2 | A · Differentiated Care | 114.2234 | 48.9840 | 54.8997 |

### Gaps

USD billions, consensus minus A. Scale uses A’s net margin. The joint remainder is calculated before rounding.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | −1.0435 | Not computable from undisclosed forecast adjustments | +0.4848 | Not separately computable. Basis plus margin **−1.5284** |
| P2 | +0.5428 | Not computable from undisclosed forecast adjustments | +1.7631 | Not separately computable. Basis plus margin **−1.2203** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| B | $1,001.59 | $747.28 | $720.39 | $856.22 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Differentiated Care | 0.45 | $590.50 |
| B | Prevention Standard | 0.20 | $856.84 |
| C | Formulary Substitution | 0.25 | $360.21 |
| D | Early Generics | 0.07 | $277.32 |
| E | Safety Restriction | 0.03 | $223.70 |

**Weighted fair value $553.27 per share**

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | B | 0.20 → 0.20 | $884.82 → $856.84 |

```json
[
  {"name": "Differentiated Care", "probability": 0.45, "fair_value": 590.50},
  {"name": "Prevention Standard", "probability": 0.20, "fair_value": 856.84},
  {"name": "Formulary Substitution", "probability": 0.25, "fair_value": 360.21},
  {"name": "Early Generics", "probability": 0.07, "fair_value": 277.32},
  {"name": "Safety Restriction", "probability": 0.03, "fair_value": 223.70}
]
```