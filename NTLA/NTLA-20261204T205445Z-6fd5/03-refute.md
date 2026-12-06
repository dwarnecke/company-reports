# Intellia Therapeutics refutation

The corrected probability-weighted fair value is **$21.17 per share**, down from **$21.27**. I reproduced all nine original values before making changes. Two errors in the Regeneron commercial settlement formula account for the revision. The outcome paths, probabilities, revenue forecasts, share count and discount rate are unchanged.

## Independent findings

**F1. The ATTR formula counted development costs in two separate settlements.** The model recognized a 25% reimbursement for qualified development costs, then deducted those same costs when computing the commercial profit payable to Regeneron. The filed Co/Co form excludes development costs from shared commercial expenses and sets up separate development and profit true-ups. The 2019 election reduced Regeneron’s share to 25%, and the FY2025 filing confirms that percentage. Where the old commercial contribution was positive, its formula left Intellia bearing 50% of the modeled qualified development costs instead of 75%. I removed those costs from the commercial profit calculation and kept the development reimbursement. [SEC-filed Co/Co form, §§1.155 and 9.2 and Schedule 9.2](https://www.sec.gov/Archives/edgar/data/1652130/000156459018025733/ntla-ex101_327.htm), [Intellia December 2019 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652130/000119312519314363/d846868d8k.htm), [Intellia FY2025 Form 10-K, ATTR collaboration](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm)

**F2. The commercial formula also suppressed reimbursements when commercial contribution was negative.** Schedule 9.2 uses a signed true-up and includes an example with no sales. Applying that rule to costs already allocated to the commercial program produces a **$1.63 million receipt in Cardiac Rescue in period 3**. The public agreement does not identify which additional prelaunch expenses in the forecast would qualify, so I kept their existing allocation. [SEC-filed Co/Co form, Schedule 9.2, Profit True-Up definitions and examples](https://www.sec.gov/Archives/edgar/data/1652130/000156459018025733/ntla-ex101_327.htm)

**Starting figures and timing.** The latest Treasury observation I could verify for the run’s cutoff was **5.08% on December 3, 2026**. Damodaran’s December 1 trailing-12-month adjusted-payout premium was **4.62%**, giving `r = 0.0970` exactly. The filings reproduce **146.656668 million** shares under the model’s dilution convention, **$135.516 million** of operating invested capital, and **55.34402%** debt share on $75 million of principal. Q3 operating cash use of $85.430 million and gross capex of $0.888 million reproduce the December 4 usable cash estimate of **$553.821457 million** and excess assets of **$490.318457 million**. The December cash balance and realizable investment values remain estimates. I found no later filing or release through the December 4 cutoff that established different inputs. [Treasury December daily par yield curve, 10-year column](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [Damodaran, December 1, 2026 Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Intellia June 2026 Form 10-Q, cash flows](https://www.sec.gov/Archives/edgar/data/1652130/000119312526337952/ntla-20260630.htm), [Intellia September 2026 Form 10-Q, cover, cash flows and Notes 8–11](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

**Period 1 and outcome logic.** Period 1 uses the remaining 27 days of 2026 at the latest quarter’s $7.163 million collaboration revenue and $129.488 million operating expense rates, plus the 2027 portion through December 4. Management’s filed rollout diagram allows prescriptions and exception access in months 0–3, first treated patients and revenue in months 3–6, and broader coverage in months 6–9. The model’s 125 paid HAE treatments by period-end can fit that timing. The evidence does not determine how many of those referrals convert. HAE efficacy, broad payer access, PN outcomes and cardiac outcomes remain distinct gates. Restricted HAE specifically assumes persistent access constraints. Capital Failure remains the separate recovery outcome. I found no evidence sufficient to merge those causes or change their probabilities. [Intellia September 2026 Form 10-Q, results and clinical programs](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm), [Intellia November 12 investor presentation, slide 70](https://intelliatherapeutics.gcs-web.com/static-files/9dc3d61f-3772-4cf4-82a4-3bbf9f68c1e7#page=70)

**Funding, margins and moats.** The OrbiMed agreement requires traditional FDA approval for its approval draw and contains a product-revenue covenant with alternative liquidity and market-cap tests. Some thresholds are redacted. Corrected peak cumulative funding before opening excess assets is **$1.63 billion in D** and **$1.96 billion in I**, including $299 million and $399 million of economic SBC, respectively, through those funding peaks. These are conditional financing requirements, with no public commitment that covers them. The model’s owner-funding convention remains in force. On economics, A earns about **$0.33 of additional EBIT per dollar of added sales from P5 to P10**, while D earns **$0.51** as sales absorb the fixed launch base. In C, about **$0.73 of EBIT is lost per dollar of declining sales**, reflecting the cost base left after the backlog clears. The pre-fade tests reproduce before correction, and all P5 and P10 revenues remain within 25% of the research sizes. The patent licenses protect specific claims and reference-product exclusivity can extend beyond P10 after approval. Independent therapies can still compete for the same patients, so I found no basis for a perpetually higher return on new capital. **`R` remains 9.70%**, and terminal investment is **20.61856% of NOPAT**, including **$163.540 million** on A’s $793.167 million of terminal NOPAT. [OrbiMed credit agreement, approval definition and §8.4](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_1.htm), [Intellia FY2025 Form 10-K, Intellectual Property](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [FDA Purple Book, reference product exclusivity](https://www.fda.gov/drugs/biosimilars/background-information-list-licensed-biological-products-reference-product-exclusivity-and)

## Corrections

I rebuilt cash flows from the scenario drivers and filing balances, without using the prior DCF functions or its annual schedules as calculation inputs. Before correction, the rebuild matched all nine original floored and unfloored values and the eight going-concern pre-fade sensitivities. I then applied F1 and F2 in order and reran the affected outcomes and all four sensitivities. All 80 annual operating balance sheets balance within `1e-9` million. Financing, working capital, terminal-year NOPAT and terminal investment are unchanged by the corrections. The lower cumulative taxable income can shift when a tax benefit is used, which also changes A’s P9 cash flow. [Independent rebuild](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/03-refute-dcf.ps1), [Corrected schedules](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/03-refute-schedules.csv)

Only changed schedule rows are printed below. A negative commercial settlement is a receipt. Figures are USD millions.

| ID | Period | Commercial settlement | EBIT | Cash tax | Net income | Owner cash flow | Present value |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 3 | 10.72 | 91.65 | 2.21 | 71.74 | 11.54 | 8.74 |
| A | 4 | 64.25 | 442.62 | 15.00 | 410.96 | 333.50 | 230.29 |
| A | 5 | 180.78 | 777.06 | 26.79 | 733.62 | 636.75 | 400.81 |
| A | 6 | 259.39 | 915.19 | 31.66 | 866.89 | 842.40 | 483.37 |
| A | 7 | 327.28 | 1,015.19 | 45.09 | 950.08 | 927.96 | 485.38 |
| A | 9 | 399.80 | 1,018.86 | 240.64 | 752.82 | 744.79 | 323.72 |
| B | 3 | 10.82 | 203.64 | 6.16 | 179.78 | 114.09 | 86.42 |
| B | 4 | 22.95 | 471.74 | 16.03 | 439.06 | 393.63 | 271.80 |
| B | 5 | 33.92 | 498.07 | 16.96 | 464.47 | 455.42 | 286.67 |
| B | 6 | 38.92 | 437.06 | 14.81 | 405.60 | 409.28 | 234.85 |
| D | 3 | −1.63 | −368.91 | 0.00 | −378.28 | −383.56 | −290.55 |
| D | 4 | 35.14 | −267.40 | 0.00 | −275.73 | −303.92 | −209.86 |
| D | 5 | 123.07 | −9.24 | 0.00 | −17.56 | −90.83 | −57.17 |
| D | 6 | 200.75 | 197.01 | 6.25 | 182.43 | 153.32 | 87.97 |
| D | 7 | 266.83 | 371.76 | 12.66 | 346.77 | 320.93 | 167.87 |
| E | 3 | 0.43 | −149.63 | 0.00 | −159.00 | −168.46 | −127.61 |
| E | 4 | 11.43 | −60.86 | 0.00 | −69.19 | −77.18 | −53.30 |
| E | 5 | 21.92 | −4.59 | 0.00 | −12.92 | −18.68 | −11.76 |
| E | 6 | 25.02 | 16.29 | 0.20 | 7.77 | 9.07 | 5.20 |
| I | 7 | 24.75 | 23.87 | 0.35 | 13.76 | −7.45 | −3.90 |
| I | 8 | 60.76 | 186.26 | 11.45 | 162.14 | 138.10 | 65.85 |
| I | 9 | 121.42 | 390.76 | 24.72 | 350.06 | 317.72 | 138.10 |

## Outside views and consensus

I opened analyst and aggregator research after completing the independent challenge. Sources below were retrieved December 4, 2026.

1. **Primary filings and the issuer’s filed rollout materials.** The November S-3ASR reported **$368.503 million** of remaining ATM capacity through November 18 and explicitly stated no ATM shares had been sold since September 30. Its 177.972 million post-offering share figure is an illustration of full hypothetical sales. The baseline share count and cash estimate therefore receive no ATM adjustment. The filed HAE rollout timeline supports allowing for payer and site delays, while actual net price and paid uptake remain unsettled. [Intellia November Form S-3ASR, The Offering and Plan of Distribution](https://www.sec.gov/Archives/edgar/data/1652130/000119312526470525/d150437ds3asr.htm), [Intellia November 12 Form 8-K/A, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1652130/000119312526460948/ntla-20261112.htm)
2. **Sell-side opinion via a secondary report.** Investing.com’s November 13 report attributed a **$30 target** and **$20 per share of HAE opportunity** to Citizens. The public report describes a sum-of-the-parts analysis but omits its discount rate, cash-flow definition, share count and modeled horizon. Its HAE component and this run’s HAE Franchise outcome also answer different questions, since the latter includes the costs of ATTR failure and the subsequent operating reset. The cited survey measures prescribing interest before verified paid starts. The source highlights the upside if uptake is faster, while the filed launch schedule leaves the actual conversion rate open. [Investing.com, Citizens on Intellia, November 13, 2026](https://www.investing.com/news/analyst-ratings/intellia-stock-price-target-maintained-at-30-by-citizens-on-hae-data-93CH-5024584), [Intellia November 12 presentation, Access and Launch Timeline](https://intelliatherapeutics.gcs-web.com/static-files/9dc3d61f-3772-4cf4-82a4-3bbf9f68c1e7#page=70)
3. **Aggregated estimates.** I used MarketScreener’s Nasdaq projected income statement for both consensus periods. It publishes annual revenue, EBIT, pretax income and net income through FY2028. The December 2026 stub uses the FY2026 estimate less nine months of filed actuals. For December 2027, I use the Q4 share of the quarterly estimates to allocate the annual total, because summing the public quarters gives a different annual forecast. FY2028 uses a day-weighted allocation. EPS is rebased net income divided by this run’s **146.656668 million** shares. The weighted model rows use original probabilities for the scheduled paths, covering **95%** of probability mass. H has a recovery waterfall and no P1–P2 income schedules. Stock Analysis labels its displayed consensus EPS adjusted and withholds later net-income figures in the public view, which limits its use for this bridge. [MarketScreener NTLA, annual and quarterly Projected Income Statement](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/), [Stock Analysis NTLA, Financial Forecast and EPS definition](https://stockanalysis.com/stocks/ntla/forecast/), [Intellia September 2026 Form 10-Q, nine-month operating results](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)
4. **Filing summaries and headlines.** Stock Titan’s headline calls 62% a reduction in mean HAE attack rate. The source distinguishes **87% lower mean monthly attacks versus placebo** from **62% of treated participants being attack-free and therapy-free** during the efficacy period. The primary endpoint supports the existing model interpretation. [Stock Titan summary headline](https://www.stocktitan.net/sec-filings/NTLA/8-k-a-intellia-therapeutics-inc-amends-material-event-report-2ce613a3c937.html), [Intellia September 2026 Form 10-Q, HAELO results](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm)

Consensus revenue is lower than A in both periods, by **$36.58 million** and **$90.87 million**, and consensus losses are larger. The requested scale calculation uses A’s negative net margin, so less revenue produces a positive scale term. For the basis bridge, the published consensus **EBT less EBIT** is **+$1.1309 million** and **−$6.2784 million**, versus modeled interest of **−$9.3750 million** and **−$17.7000 million**. Published consensus **net income less EBT** is **+$6.2525 million** and **+$8.9862 million**, versus zero model tax in both years. Those amounts give a reproducible aggregate basis proxy. Exact item-level basis and pure margin attribution are **not computable** because the public series does not separate forward treasury interest, other gains and losses, tax adjustments or contributor differences across the lines. The gap table therefore labels the basis as a proxy and the margin as its residual. The estimates were kept out of the DCF. [MarketScreener Projected Income Statement](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/), [Consensus bridge and gap calculations](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/03-refute-consensus.ps1)

## Final checks and tables

### Findings

Effects use unrounded weighted values.

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | The commercial profit formula deducted ATTR development costs already handled by the distinct development true-up in [Co/Co Schedule 9.2](https://www.sec.gov/Archives/edgar/data/1652130/000156459018025733/ntla-ex101_327.htm). | Confirmed, applied | −$0.09300 |
| F2 | Calculation error | The zero floor suppressed a signed commercial receipt permitted by [Co/Co Schedule 9.2](https://www.sec.gov/Archives/edgar/data/1652130/000156459018025733/ntla-ex101_327.htm). | Confirmed, applied | +$0.00084 |
| F3 | Assumption | The rate and opening-balance challenge found the cited observations and filed balances reproduce the inputs. [Treasury](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve), [NYU Stern](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) | Rejected | — |
| F4 | Assumption | A higher failure weight is plausible under tighter capital access, but the [credit agreement](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-ex10_1.htm) does not resolve refinancing or show that separately defined operating paths should be merged. | Rejected | — |
| F5 | Assumption | Scoped candidate rights and reference-product protection do not establish excess returns on perpetual new investment. [10-K](https://www.sec.gov/Archives/edgar/data/1652130/000119312526076550/ntla-20251231.htm), [FDA Purple Book](https://www.fda.gov/drugs/biosimilars/background-information-list-licensed-biological-products-reference-product-exclusivity-and) | Rejected | — |
| F6 | Assumption | The proposed size and fade override had no P5 or P10 gap above 25% and no failed original fade reproduction. [Independent rebuild](C:/Users/Dylan/projects/company-reports/NTLA/NTLA-20261204T205445Z-6fd5/workings/03-refute-dcf.ps1) | Rejected | — |
| F7 | Outside discrepancy | The issuer’s [S-3ASR, primary filing](https://www.sec.gov/Archives/edgar/data/1652130/000119312526470525/d150437ds3asr.htm) shows the larger post-offering share count is illustrative and confirms no ATM proceeds through November 18. | Rejected | — |
| F8 | Outside discrepancy | The [Citizens opinion reported by Investing.com, secondary sell-side attribution](https://www.investing.com/news/analyst-ratings/intellia-stock-price-target-maintained-at-30-by-citizens-on-hae-data-93CH-5024584) lacks the published inputs needed to align its target or HAE component with the run’s cash-flow basis. | Rejected | — |
| F9 | Outside discrepancy | [MarketScreener, consensus aggregator](https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/) projects lower sales and larger losses than A in both rebased periods, without primary evidence that establishes the model’s paid starts or cost assumptions are wrong. | Rejected | — |
| F10 | Outside discrepancy | [Stock Titan, filing-summary headline](https://www.stocktitan.net/sec-filings/NTLA/8-k-a-intellia-therapeutics-inc-amends-material-event-report-2ce613a3c937.html) mislabels the 62% endpoint, which the [issuer’s 10-Q](https://www.sec.gov/Archives/edgar/data/1652130/000119312526449862/ntla-20260930.htm) distinguishes from the 87% attack-rate reduction. | Rejected | — |

### Workings

The independent values below use the original assumptions and formulas for the reproduction test. The final corrected values appear in the outcome table.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A. Dual Franchise | $42.37 | $42.37 |
| B. HAE and Neuropathy | $12.52 | $12.52 |
| C. HAE Franchise | $11.65 | $11.65 |
| D. Cardiac Rescue | $14.94 | $14.94 |
| E. Neuropathy Rescue | $0.00 | $0.00, raw −$1.64 |
| F. Restricted HAE | $0.00 | $0.00, raw −$1.05 |
| G. Partner Pivot | $0.00 | $0.00, raw −$0.05 |
| H. Capital Failure | $0.00 | $0.00, raw −$0.36 |
| I. Patent Interruption | $5.04 | $5.04 |

### Consensus

Revenue and net income are USD millions. EPS uses the same diluted-share proxy throughout.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1 | MarketScreener, rebased | 109.233 | −408.650 | −2.786 |
| 1 | Probability-weighted model, scheduled paths | 116.092 | −378.748 | −2.583 |
| 1 | Most likely outcome, A | 145.809 | −389.384 | −2.655 |
| 2 | MarketScreener, rebased | 346.829 | −279.588 | −1.906 |
| 2 | Probability-weighted model, scheduled paths | 330.739 | −203.986 | −1.391 |
| 2 | Most likely outcome, A | 437.700 | −215.760 | −1.471 |

### Gaps

USD millions, consensus minus A. The basis proxy and the margin residual sum with scale to the net income gap. The exact item-by-item split between basis and margin is not computable from the public estimates.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | −19.2664 | +16.7584 proxy | +97.6767 | −133.7015 residual under proxy |
| 2 | −63.8276 | +20.4078 proxy | +44.7939 | −129.0293 residual under proxy |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $49.32 | $36.65 | $39.05 | $43.85, P8 |
| B | $13.70 | $11.36 | $11.96 | $17.03, P5 |
| D | $18.55 | $11.94 | $12.99 | $13.90, P8 |
| E | $0.00 | $0.00 | $0.00 | $0.00, P6 |
| I | $7.27 | $3.32 | $3.77 | $4.72, P9 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Dual Franchise | 0.35 | $42.20 |
| B | HAE and Neuropathy | 0.15 | $12.41 |
| C | HAE Franchise | 0.25 | $11.65 |
| D | Cardiac Rescue | 0.10 | $14.80 |
| E | Neuropathy Rescue | 0.02 | $0.00 |
| F | Restricted HAE | 0.03 | $0.00 |
| G | Partner Pivot | 0.02 | $0.00 |
| H | Capital Failure | 0.05 | $0.00 |
| I | Patent Interruption | 0.03 | $5.00 |

**Weighted fair value — $21.17 per share.** The printed outcome values recompute to $21.174 before rounding. Probabilities sum to 1.000000000, follow the permitted increments and match the parsed JSON below.

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.35 → 0.35 | $42.37 → $42.20 |
| F1 | B | 0.15 → 0.15 | $12.52 → $12.41 |
| F1 | D | 0.10 → 0.10 | $14.94 → $14.79 |
| F1 | E | 0.02 → 0.02 | $0.00 → $0.00, raw −$1.64 → −$1.67 |
| F1 | I | 0.03 → 0.03 | $5.04 → $5.00 |
| F2 | D | 0.10 → 0.10 | $14.79 → $14.80 |

```json
[
  {"name": "Dual Franchise", "probability": 0.35, "fair_value": 42.20},
  {"name": "HAE and Neuropathy", "probability": 0.15, "fair_value": 12.41},
  {"name": "HAE Franchise", "probability": 0.25, "fair_value": 11.65},
  {"name": "Cardiac Rescue", "probability": 0.10, "fair_value": 14.80},
  {"name": "Neuropathy Rescue", "probability": 0.02, "fair_value": 0.00},
  {"name": "Restricted HAE", "probability": 0.03, "fair_value": 0.00},
  {"name": "Partner Pivot", "probability": 0.02, "fair_value": 0.00},
  {"name": "Capital Failure", "probability": 0.05, "fair_value": 0.00},
  {"name": "Patent Interruption", "probability": 0.03, "fair_value": 5.00}
]
```