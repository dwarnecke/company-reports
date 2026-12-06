# Bath & Body Works, Inc. (NYSE: BBWI) — research-stage report

All monetary amounts are USD millions unless stated otherwise.

- **Sourced fact (S):** directly reported by a primary source.
- **Derived amount (D):** reproduced arithmetically from sourced inputs.
- **Judgment (J):** explicitly identified analytical judgment.
- **Research cutoff / valuation date:** **November 10, 2026, 3:30:40 p.m. CST**, obtained with `Get-Date`.
- The latest financial filing available at the cutoff is the 26-week Form 10-Q for August 1, 2026. No third-quarter 2026 filing was available.
- This stage develops no valuation outcomes or probabilities and uses no market quotation, consensus estimate, price target, or reverse DCF.

All calculations, including the decimal-arithmetic test, are reproducible in [01-research-bbwi-baseline.ps1](C:/Users/Dylan/projects/company-reports/BBWI/BBWI-20261110T211343Z-380a/workings/01-research-bbwi-baseline.ps1).

## Security

Bath & Body Works, Inc. is a Delaware corporation. The security is its single class of **common stock, $0.50 par value**, traded as **BBWI on the New York Stock Exchange**. Each share has one vote. This report therefore applies directly to the class traded under BBWI. The August 2026 10-Q reported 201,645,313 common shares outstanding on August 21, 2026. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm)

## Baseline financial inputs

### Trailing twelve months through August 1, 2026

The TTM calculation is fiscal 2025, ended January 31, 2026, plus the current 26 weeks, less the prior-year 26 weeks. Fiscal 2025 was a 52-week year; fiscal 2023 was a 53-week year. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm)

Working-capital investment is defined as the negative of the cash-flow effects of receivables, inventory, accounts payable/accruals, and other operating assets and liabilities. Income-tax payables are excluded because they primarily represent tax timing rather than merchandise working capital.

The resulting **raw, unnormalized owner cash flow is $692 million (D)**:

\[
781 + 246 - 242 - (-196) - 289 = 692
\]

That is net income + D&A − capex − working-capital investment + net borrowing. Net borrowing was a $289 million debt repayment. SBC is already expensed in net income and is not added back. No separately identified reinvestment beyond capex was added. This is not normalized because the TTM period contains the one-offs and supplier-finance effects discussed below.

### Working-capital contradiction

The reported operating-working-capital release was **$196 million (D)**. The supplier-finance balance rose from $7 million at February 1, 2025 to $115 million at January 31, 2026, and from $90 million at August 2, 2025 to $208 million at August 1, 2026. Therefore:

\[
(115-7)+(208-115)-(90-7)=118
\]

Supplier-finance growth explains **$118 million**, or about 60%, of the TTM operating-working-capital release. Removing that balance growth leaves a still-positive but smaller **$78 million release (D)**. The company says supplier payment terms are unchanged and it provides no guarantees; however, the obligations sit in accounts payable and operating cash flow, so later normalization should not assume continued program growth. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm)

Including income-tax payables would make the TTM release $222 million rather than $196 million; the $26 million difference is tax timing.

### Five-year history

| Fiscal year | Revenue | Gross margin | Operating margin | Net margin | D&A / revenue | Capex / revenue | Operating-WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2021 | $7,882 | 48.91% | 25.49% | 13.64% | 2.60% | 2.60% | N/A | 0.39% |
| 2022 | 7,560 | 43.06% | 18.20% | 10.50% | 2.92% | 4.34% | (0.38)% | 0.50% |
| 2023 | 7,429 | 43.56% | 17.30% | 11.82% | 3.62% | 4.01% | 1.56% | 0.58% |
| 2024 | 7,307 | 44.26% | 17.33% | 10.92% | 3.86% | 3.09% | 0.96% | 0.55% |
| 2025 | 7,291 | 43.74% | 15.44% | 8.90% | 3.48% | 3.25% | (2.33)% | 0.43% |
| TTM | 7,209 | 44.13% | 16.73% | 10.83% | 3.41% | 3.36% | (2.72)% | 0.32% |

Sources: fiscal 2023–2025 statements and cash flows in [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm); fiscal 2021–2022 continuing-operations data in [P3](https://www.sec.gov/Archives/edgar/data/701985/000070198524000010/bbwi-20240203.htm) and [P4](https://www.sec.gov/Archives/edgar/data/701985/000070198522000009/bbwi-20220129.htm); interim data in [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm). FY2021 working capital is unavailable on a comparable basis because the cash-flow statement included the discontinued Victoria’s Secret operation.

The history shows that FY2021’s pandemic-period economics are not a suitable standalone base: revenue fell 7.5% from FY2021 to FY2025 and operating margin fell roughly ten percentage points. FY2025 management itself stated that performance missed expectations and underperformed the sector. TTM margin improvement is partly explained by unusual gains and refunds rather than only core trading. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm)

### Current company guidance—not an independent forecast

As of August 26, 2026, management guided to:

| Item | Company guidance |
|---|---:|
| FY2026 sales | Decline of 4.0% to 2.5% from $7,291 |
| Derived revenue range | **$6,999.360–$7,108.725 (D)** |
| GAAP diluted EPS | $3.13–$3.33 |
| Adjusted diluted EPS | $2.60–$2.80 |
| Operating cash flow | Approximately $890 |
| Capex | Approximately $240 |
| Company-defined free cash flow | Approximately $650 |
| Share repurchases assumed | None |
| Q3 sales | Decline of 5.0% to 2.5% from $1,594 |
| Q3 GAAP / adjusted EPS | $0.05–$0.10 / $0.07–$0.12 |

[P8](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-reports-second-quarter-results-exceeding/), “2026 Guidance” and forecast reconciliation.

## Non-recurring items

These items remain in the reported history and must be considered explicitly before later stages normalize earnings.

| Period | Item and amount | Income-statement location | Classification |
|---|---|---|---|
| FY2021 | $9 tornado-related inventory charge | COGS | S, expense |
| FY2021 | $195 debt-extinguishment loss | Other loss | S, loss |
| FY2022 | No material adjustment identified in company reconciliation | — | S |
| FY2023 | $8 equity-method impairment | Other income, net | S, loss |
| FY2023 | $34 debt-extinguishment gain | Other income, net | S, gain |
| FY2023 | $112 valuation-allowance release | Income taxes | S, tax benefit |
| FY2024 | $39 Easton investment sale gain | Other income, net | S, gain |
| FY2024 | $10 debt-extinguishment loss | Other income, net | S, loss |
| FY2024 | $44 valuation-allowance release | Income taxes | S, tax benefit |
| FY2025 | $15 transformation costs—approximately $1 COGS and $14 G&A/store expense | COGS and G&A/store expense | S, expense |
| FY2025 | $15 leadership-transition costs | G&A/store expense | S, expense |
| FY2025 | $8 non-core asset-sale gain | Other income, net | S, gain |
| YTD FY2026 | $88 interchange-settlement gain | Reduction of G&A/store expense | S, gain |
| YTD FY2026 | $17 transformation costs | Primarily G&A/store expense | S, expense |
| YTD FY2026 | Approximately $80 IEEPA tariff refunds | Reduction of COGS | S, gain |
| YTD FY2026 | Approximately $5 residual IEEPA interest | Other income, net | D from approximately $85 total less approximately $80 COGS |
| YTD FY2026 | $8 debt-extinguishment loss | Other income, net | S, loss |
| YTD FY2026 | $3 non-core asset-sale gain | Other income, net | S, gain |
| YTD FY2026 | $62 resolution of tax matters | Income taxes | S, tax benefit |

Sources: [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), Item 7 adjusted reconciliation and Item 8 cash flows; [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), Notes 1 and 6 and MD&A; [P3](https://www.sec.gov/Archives/edgar/data/701985/000070198524000010/bbwi-20240203.htm); [P4](https://www.sec.gov/Archives/edgar/data/701985/000070198522000009/bbwi-20220129.htm).

The TTM bridge therefore still contains:

- $32 million transformation costs (D).
- $88 million interchange gain (S).
- Approximately $85 million tariff refunds and interest (S/D).
- $8 million debt-extinguishment loss (S).
- $11 million non-core asset-sale gains (D).
- $62 million tax benefit (S).

These cannot simply be summed against net income because most are pre-tax while the $62 million item is already after tax. No normalized earnings figure is asserted at this stage.

## Balance sheet, debt, excess assets, and shares

### Debt

At August 1, 2026, debt had $3,632 million face value and $3,614 million carrying value. On August 19, BBWI redeemed $250 million principal of the 2029 notes for $253 million cash. The pro-forma principal is therefore **$3,382 million (D)** and pro-forma carrying debt approximately **$3,366 million (D)**. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm)

| Maturity | Coupon | Principal after August redemption |
|---|---:|---:|
| February 2028 | 5.250% | $444 |
| June 2029 | 7.500% | 232 |
| October 2030 | 6.625% | 844 |
| March 2033 | 6.950% | 284 |
| November 2035 | 6.875% | 802 |
| July 2036 | 6.750% | 575 |
| July 2037 | 7.600% | 201 |
| **Total** |  | **$3,382** |

Additional obligations and liquidity:

- Operating-lease liabilities were $199 million current and $931 million long term, or **$1.130 billion** total. These are not included in the debt total above.
- The $750 million ABL had no borrowings, a $632 million borrowing base, $9 million letters of credit, and $623 million availability.
- Company-disclosed ratings at August 1 were Ba2/BB+ for the corporate/guaranteed obligations and B1/BB− for unsecured debt, all below investment grade.
- BBWI remained guarantor of approximately $205 million of Victoria’s Secret leases through 2037. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), Note 7 and contractual-obligations discussion.

### Cash and excess assets

Cash was $794 million at August 1, 2026. The portfolio consisted principally of U.S. government obligations, Treasury and AAA money-market funds, commercial paper, and bank deposits. No restricted-cash or trapped-cash balance was disclosed, but absence of a separate disclosure does not establish that all international cash is immediately fungible. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm)

**Minimum operating cash: $350 million (J).** The judgment is grounded in the $364 million cash balance at the comparable August 2025 seasonal point, approximately $7.2 billion revenue scale, inventory build ahead of the holidays, and the fact that the fourth quarter ordinarily provides about 40% of annual sales. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm)

| Cash bridge | Amount |
|---|---:|
| Cash at August 1 | $794.000 |
| Less August debt redemption cash | (253.000) |
| Less September dividend | (40.000) |
| Less November 6 declared dividend: $0.20 × 201.645313m shares | (40.329) |
| **Known-outflow cash bridge** | **$460.671** |
| Less minimum operating cash judgment | (350.000) |
| **Provisional excess over minimum** | **$110.671** |

The $110.671 million is not an estimate of actual November 10 cash: intervening third-quarter operations and the seasonal inventory build are unknown. The Q3 filing is needed to establish the balance. The November dividend is payable December 4 to holders of record November 20. [P9](https://bbwinc.gcs-web.com/news-releases/news-release-details/bath-body-works-declares-cash-dividend-17)

Easton assets were separate from cash: $81 million of primarily undeveloped land held for sale and $34 million of other Easton investments, both at carrying value. The combined **$115 million carrying amount (S)** is not a demonstrated realizable value and should be valued separately only when sale/fair-value evidence exists. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), Note 1, “Easton Investments.”

### Shares

The best-supported current diluted count is:

\[
201.645313\text{ million cover shares} + \text{approximately }1.0\text{ million incremental diluted awards}
= \mathbf{202.645\text{ million}}
\]

This is a **derived estimate** based on exact August 21 shares and the latest approximately one-million-share difference between basic and diluted EPS denominators. It is preferable to an older fiscal weighted average, but remains approximate.

A September 21 grant to CEO Daniel Heaf has a target 591,366 PSUs and four stock-price hurdles over four years. It is not added to the current diluted count because it is performance contingent and not shown to have been earned. [P7](https://www.sec.gov/Archives/edgar/data/701985/000119312526399454/d130416d8k.htm), Item 5.02.

## Company investigation

### Business model

BBWI has one reportable segment. It sells body care and fragrances, candles and other home-fragrance products, hand soaps and sanitizers, and gifts/accessories. FY2025 North American category mix was approximately 42% home fragrance, 37% body care, 14% soaps and sanitizers, and 7% other, based on company and Circana/internal data. [P10](https://investors.bbwinc.com/static-files/2e9eb954-0ae8-4834-b926-b6c53bebe271), slide 29.

| Channel | FY2025 revenue | Share of FY2025 | YTD FY2026 | YTD change |
|---|---:|---:|---:|---:|
| U.S./Canada stores | $5,582 | 76.6% (D) | $2,194 | (4.9)% |
| U.S./Canada direct | 1,395 | 19.1% (D) | 521 | 0.8% |
| International and other | 314 | 4.3% (D) | 177 | 18.1% |
| **Total** | **$7,291** | **100%** | **$2,892** | **(2.7)%** |

[P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), Note 2; [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), MD&A.

At August 1, BBWI had 1,823 U.S. and 114 Canadian company stores, or 1,937 total, plus 596 partner-operated international/travel-retail stores. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), MD&A store tables.

Economics by channel:

- **Company stores/direct:** revenue is consumer purchases net of promotions, returns, and discounts. There are no long-term consumer contracts; demand depends on transactions and average dollar/order size. Gift cards, loyalty rewards, and undelivered direct orders create deferred revenue, which was $195 million at August 1.
- **International franchise/licence/wholesale:** BBWI controls assortment, pricing architecture, promotion, store design, and real-estate approval; local partners fund the stores and provide local operating knowledge. Royalties are recognized when the partner sells to consumers; wholesale revenue is recognized on transfer of control. Partner receivables generally have 45–75-day terms. Renewal durations and partner-level economics are not disclosed.
- **Marketplace channels:** Ulta and Amazon expand discovery and appear in “international and other” wholesale revenue. The filing establishes growth in that line but not whether sales are incremental or cannibalize BBWI’s direct channels.
- **Owner-cash drivers:** transactions, average unit retail/order size, promotional depth, merchandise mix, tariffs/input/freight costs, store labor and occupancy, marketing, store productivity/count, capex, holiday inventory and payable timing, interest expense, and partner/wholesale volume.

### Industry and competitors

The market is fragmented across specialist fragrance and beauty retailers, prestige multi-brand retailers, department stores, mass merchants, online marketplaces, and candle/home-fragrance specialists. BBWI identifies product, brand/image, design, marketing, price, service, assortment, fulfillment, and quality as competitive factors. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), Item 1A, “Highly competitive retail industry.”

| Company/business | Relevant FY2025 evidence | Comparability limitation |
|---|---|---|
| **BBWI** | $7.291bn sales; $1.126bn operating income; 15.4% margin | Pure personal-care/home-fragrance retailer, one segment |
| **Ulta Beauty** | $12.393bn sales; $1.533bn operating income; 12.4% margin; comparable sales +5.4%, including ticket +3.3% and transactions +2.0% | Broad multi-brand beauty retailer; acquired Space NK |
| **LVMH Selective Retailing / Sephora** | €18.348bn revenue; €1.780bn recurring profit; 9.7% margin; organic growth +4% | Segment also includes DFS and Le Bon Marché; not Sephora-only economics |
| **Victoria’s Secret** | $6.553bn sales; $271m operating income; 4.1% margin; comparable sales +5% | Beauty is not separately reported from apparel/intimates |
| **Newell/Yankee Candle** | Home-fragrance sales $648m, down from $674m | No separate home-fragrance operating margin |

Sources: [P11](https://www.sec.gov/Archives/edgar/data/1403568/000110465926035243/ulta-20260131x10k.htm), Results of Operations; [P12](https://www.sec.gov/Archives/edgar/data/1856437/000185643726000004/vsco-20260131.htm), FY2025 Overview; [P13](https://www.sec.gov/Archives/edgar/data/814453/000081445326000008/nwl-20251231.htm), Note 16 product-group sales; [P14](https://www.lvmh.com/static/letter-to-shareholders-january-2026/selective-retailing.html), Selective Retailing.

No audited category-share table was disclosed by BBWI or these competitors. BBWI’s “market leader” language and category presentation are company claims using Circana/internal definitions; they do not establish a numeric share or an economic barrier.

**Industry-structure judgments:**

- Entry into individual fragrance, body-care, or candle products is comparatively easy through third-party formulation, manufacturing, and e-commerce. Building national awareness, a store network, and repeat demand is harder and requires sustained marketing and occupancy capital.
- Substitution is high: consumers can shift among prestige, specialty, mass-market/private-label, candles, diffusers, warmers, perfumes, and non-fragrance gifting.
- Customer bargaining power is high because purchases are discretionary, promotions are visible, and consumers have no contracts or meaningful monetary switching costs.
- BBWI’s scale may support purchasing and marketing efficiency, but no competitor-adjusted unit-cost evidence establishes an unmatchable cost advantage.

### Customers and suppliers

No consumer concentration is disclosed. The customer base is fragmented, but that does not weaken individual customer choice because switching is immediate and inexpensive.

The loyalty program had 40 million active members at January 31, 2026. In the prior-year filing, BBWI said nearly 80% of U.S. sales involved loyalty members and that members had higher spend, trips, cross-channel behavior, and retention. This demonstrates engagement and a large proprietary transaction history, but not causality: higher-value customers may self-select into the program. The loyalty deferred-revenue estimate was the auditor’s critical audit matter because reward value and redemption require judgment. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), Item 1 and auditor report.

Supplier concentration is material:

- Approximately 90 merchandise vendors, primarily U.S.-based.
- Largest vendor: 12% of purchases.
- Five largest: 40%.
- No other vendor exceeded 10%.
- Manufacturing and distribution are geographically concentrated around central Ohio.
- BBWI lacks full visibility into parts of Chinese suppliers’ sub-tier chains, creating UFLPA and disruption risk. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), Item 1 “Merchandise Vendors” and Item 1A supply-chain risks.

Supplier power is therefore **moderate (J)**: BBWI is a large buyer with a predominantly domestic chain, but vendor and geographic concentration, quality dependence, and the growing supplier-finance balance prevent treating procurement as a durable cost moat.

### Unit economics and return on capital

| Measure | FY2025 | YTD FY2026 | Interpretation |
|---|---:|---:|---|
| Sales per average store | $2.921m | $1.135m | FY2025 down 1%; YTD down 6.5% |
| Sales per average selling sq. ft. | $1,026 | $398 | FY2025 down 2%; YTD down 6.8% |
| Average store size | 2,851 sq. ft. | 2,851 sq. ft. | Stable |
| FY2025 company-store openings / closures | 94 / 62 | 37 / 27 | Continued off-mall migration |
| FY2025 real-estate capex | Approximately $140m | — | Includes openings **and remodels** |
| Real-estate capex / gross opening | $1.489m (D) | — | Upper bound only, not actual new-store investment |

[P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), pp. 27 and 32; [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), pp. 16–18.

BBWI does not disclose four-wall contribution, new-store cost, cash payback, mature-store cohorts, customer-acquisition cost, loyalty-member contribution, or incremental return on store/remodel capital. Consequently, a defensible per-store or incremental-store ROIC cannot be established. The missing data matter because net store growth can increase revenue while destroying value if new-store economics or cannibalization are weak.

### Management and capital allocation

Daniel Heaf has served as CEO since May 2025. His prior roles included Nike strategy/transformation and Nike Direct, and digital/customer-data roles at Burberry. His BBWI operating record remains short. [P5](https://www.sec.gov/Archives/edgar/data/701985/000114036126017465/ny20054083x771_def14a.htm), pp. 8–9.

Eva Boratto resigned as CFO effective June 12, 2026 to pursue another opportunity; Tom Javitch became interim CFO. No permanent CFO appointment was identified by the cutoff. [P6](https://www.sec.gov/Archives/edgar/data/701985/000070198526000012/bbwi-20260520.htm), Item 5.02.

FY2025 short-term incentives were 65% adjusted operating income and 35% sales. Long-term PSUs used adjusted operating margin and relative TSR. These measures create accountability for revenue and margin, but neither owner cash flow nor deleveraging was a primary disclosed incentive metric. [P5](https://www.sec.gov/Archives/edgar/data/701985/000114036126017465/ny20054083x771_def14a.htm), pp. 29–43 and 57.

| Period | Share repurchases | Dividends | Note-debt repayment |
|---|---:|---:|---:|
| FY2022 | $1,312 | $186 | $0 |
| FY2023 | 148 | 182 | 447 |
| FY2024 | 401 | 177 | 522 |
| FY2025 | 401 | 167 | 0 |
| YTD FY2026 | 0 | 80 | 289 |
| **Total** | **$2,262** | **$792** | **$1,258** |

Cash-flow statements in [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), and [P3](https://www.sec.gov/Archives/edgar/data/701985/000070198524000010/bbwi-20240203.htm).

**Assessment (J):** allocation has materially reduced shares and debt, but the result is mixed. BBWI has spent substantially more on repurchases than on note repayment while $3.382 billion of principal remains and ratings remain below investment grade. No material acquisition program complicates the record. Management’s new $250 million two-year cost-savings target—$175 million planned for FY2026—is primarily intended for reinvestment in product and brand, so gross savings should not be treated as net earnings improvement without a disclosed expense bridge. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), Item 7.

### Governance and ownership

- Ten directors, nine independent, with separate CEO and chair roles; Sarah Nash is independent chair.
- Annual director elections, no classified board, no supermajority requirement, and no poison pill.
- One common share has one vote; no controlling share class exists.
- Directors and current executives as a group held 657,315 shares, less than 1%, as of April 14, 2026.
- Reported holders above 5% were AQR, 11.446 million/5.59% as of December 31, 2025; BlackRock, 18.851 million/8.8% as of March 31, 2025; and FMR, 20.867 million/8.3% as of March 31, 2026. These dates are stale relative to the valuation date.
- No related-person transaction was reported for FY2025.
- Ernst & Young has been auditor since 2003 and issued unqualified financial-statement and internal-control opinions. Long tenure is a governance consideration, not evidence of a reporting failure.
- Loyalty deferred revenue was the critical audit matter. No restatement, material weakness, or adverse auditor conclusion was identified. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), auditor report and Item 9A; [P5](https://www.sec.gov/Archives/edgar/data/701985/000114036126017465/ny20054083x771_def14a.htm), pp. 15–21 and 60–62.

### Litigation and regulation

- The latest 10-Q describes ordinary-course contract, employment, IP, consumer, and product matters and says management does not expect a material adverse result. That is management’s assessment, not an independent guarantee. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), Part II, Item 1.
- The payment-card interchange litigation produced the $88 million settlement gain and is no longer an open earnings source.
- The $205 million Victoria’s Secret lease guarantee is a contingent contractual exposure.
- **Cosmetics/MoCRA:** responsible persons must report serious adverse events, substantiate safety, list products annually, and register manufacturing facilities biennially. FDA can order recalls and suspend facility registration; MoCRA also requires GMP and fragrance-allergen rules. These requirements create compliance, recall, and reputational exposure but do not provide BBWI exclusive regulatory standing. [P15](https://www.fda.gov/cosmetics/cosmetics-laws-regulations/modernization-cosmetics-regulation-act-2022-mocra), “MoCRA establishes requirements” and “new authorities.”
- **Privacy:** California’s final CCPA regulations, effective January 1, 2026, added risk-assessment, cybersecurity-audit, and automated-decision requirements and opt-out rights. The exposure matters because the loyalty program is large and personalization is part of strategy. [P16](https://www.cppa.ca.gov/regulations/ccpa_updates), “Effective Date” and adopted-regulations summary.
- **Trade and sourcing:** tariffs, customs implementation, and UFLPA enforcement can affect inputs, availability, and compliance costs. BBWI’s approximately $85 million IEEPA refund was historical and the company said it represented the significant majority expected; it is not evidence of recurring margin relief.
- FASB ASU 2024-03 expense-disaggregation disclosures become effective for annual fiscal years beginning after December 15, 2026. This should improve expense visibility but does not itself affect cash flow. [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), Note 1.

## Outside-view challenge

Outside sources were used to identify questions, not to set assumptions:

| Outside lead | What it suggests | Verification status |
|---|---|---|
| [Retail Brew, “How Bath & Body Works creates 200 scents a year”](https://www.retailbrew.com/stories/2025/04/17/how-bath-and-body-works-creates-200-scents-a-year) | Rapid scent/product cadence and roughly one-year development cycles | Company-executive discussion, but no comparative yield/cost data; capability, not proven moat |
| [Reddit customer thread on candle scent/throw](https://www.reddit.com/r/bathandbodyworks/comments/1v2o5ow/candles_smell_bad/) | Possible quality or formulation inconsistency | Anecdotal and self-selected; no disclosed return, defect, or complaint series verifies a systemic problem |
| [Indeed employee reviews](https://www.indeed.com/cmp/Bath-%26-Body-Works/reviews) and [Glassdoor reviews](https://www.glassdoor.ca/Reviews/Bath-and-Body-Works-Reviews-E13902.htm) | Mixed views on store workload, management, and staffing | Self-selected; BBWI does not publish comparable frontline turnover or engagement data |
| [Yahoo Finance report of Goldman commentary](https://au.finance.yahoo.com/news/bath-body-works-slides-goldman-120211047.html) | Third-party channel cannibalization and weakening brand sentiment are issues to test | Ratings, targets, estimates, and market reaction excluded; primary filings verify channel expansion and weak store transactions, but not cannibalization |
| [Morningstar company commentary](https://www.morningstar.com/company-reports/1417245-bath-body-works-turnaround-strategy-set-but-may-take-some-time-to-surface-gains) | Turnaround timing and brand relevance | Analyst rating and valuation excluded; the company itself confirms underperformance and early-stage transformation |

All outside pages were retrieved November 10, 2026, 3:13–3:31 p.m. CST.

## Primary-source register

| Code | Publisher and document | Precise locator | Retrieved |
|---|---|---|---|
| P1 | SEC / Bath & Body Works, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | Cover; Item 1 pp. 1–3; Item 1A pp. 6–19; Item 7 pp. 25–37; statements pp. 44–47; Notes 1–13; auditor report pp. 40–43 | 2026-11-10 15:31 CST |
| P2 | SEC / Bath & Body Works, [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) | Cover; statements pp. 3–7; Notes 1–2 pp. 8–10; Note 7 pp. 12–13; MD&A pp. 15–25; legal proceedings p. 28 | 2026-11-10 15:31 CST |
| P3 | SEC / Bath & Body Works, [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198524000010/bbwi-20240203.htm) | Item 7 adjusted reconciliation; Item 8 statements of income and cash flows; debt and tax notes | 2026-11-10 15:22 CST |
| P4 | SEC / Bath & Body Works, [FY2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/701985/000070198522000009/bbwi-20220129.htm) | Item 7 adjustments; Item 8 continuing-operations statements and debt-extinguishment note | 2026-11-10 15:22 CST |
| P5 | SEC / Bath & Body Works, [2026 Proxy Statement](https://www.sec.gov/Archives/edgar/data/701985/000114036126017465/ny20054083x771_def14a.htm) | Director/CEO biography pp. 8–9; governance pp. 15–21; compensation pp. 29–57; ownership pp. 60–62 | 2026-11-10 15:31 CST |
| P6 | SEC / Bath & Body Works, [May 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/701985/000070198526000012/bbwi-20260520.htm) | Item 5.02, CFO departure and interim appointment | 2026-11-10 15:31 CST |
| P7 | SEC / Bath & Body Works, [September 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/701985/000119312526399454/d130416d8k.htm) | Item 5.02, Heaf PSU terms | 2026-11-10 15:31 CST |
| P8 | Bath & Body Works, [Q2 FY2026 results and guidance](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-reports-second-quarter-results-exceeding/) | “2026 Guidance”; reported-to-adjusted and cash-flow reconciliations | 2026-11-10 15:31 CST |
| P9 | Bath & Body Works, [November 6 dividend release](https://bbwinc.gcs-web.com/news-releases/news-release-details/bath-body-works-declares-cash-dividend-17) | Dividend amount, record date, payment date | 2026-11-10 15:31 CST |
| P10 | Bath & Body Works, [Q2 FY2026 investor presentation](https://investors.bbwinc.com/static-files/2e9eb954-0ae8-4834-b926-b6c53bebe271) | Slide 29, category mix | 2026-11-10 15:22 CST |
| P11 | SEC / Ulta Beauty, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1403568/000110465926035243/ulta-20260131x10k.htm) | Results of Operations pp. 37–39 | 2026-11-10 15:31 CST |
| P12 | SEC / Victoria’s Secret, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1856437/000185643726000004/vsco-20260131.htm) | FY2025 Overview and financial statements | 2026-11-10 15:31 CST |
| P13 | SEC / Newell Brands, [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/814453/000081445326000008/nwl-20251231.htm) | Note 16, product-group sales pp. 80–81 | 2026-11-10 15:31 CST |
| P14 | LVMH, [2025 Selective Retailing results](https://www.lvmh.com/static/letter-to-shareholders-january-2026/selective-retailing.html) | Revenue, recurring profit, margin, organic growth | 2026-11-10 15:31 CST |
| P15 | U.S. FDA, [Modernization of Cosmetics Regulation Act](https://www.fda.gov/cosmetics/cosmetics-laws-regulations/modernization-cosmetics-regulation-act-2022-mocra) | “New authorities,” “new requirements,” and required rulemakings | 2026-11-10 15:31 CST |
| P16 | California Privacy Protection Agency, [CCPA regulations](https://www.cppa.ca.gov/regulations/ccpa_updates) | Adopted-regulations summary and January 1, 2026 effective date | 2026-11-10 15:31 CST |

## Required ending tables

### Baseline

| Line | Latest fiscal year | Current year-to-date | Prior-year year-to-date | Trailing twelve months |
|---|---:|---:|---:|---:|
| Revenue | $7,291 S | $2,892 S | $2,974 S | **$7,209 D** |
| Gross profit | 3,189 S | 1,279 S | 1,287 S | **3,181 D** |
| Operating income | 1,126 S | 447 S | 367 S | **1,206 D** |
| Net income attributable to common | 649 S | 301 S | 169 S | **781 D** |
| D&A | 254 S | 120 S | 128 S | **246 D** |
| Capex | 237 S | 98 S | 93 S | **242 D** |
| Operating-WC investment | (170) D | 5 D | 31 D | **(196) D** |
| SBC—already expensed in net income | 31 S | 10 S | 18 S | **23 D** |
| Net borrowing | 0 S | (289) S | 0 S | **(289) D** |
| Raw owner cash flow | — | — | — | **$692 D, unnormalized** |

Sources: [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm), statements of income and cash flows; [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm), statements of income and cash flows.

### Moats

| Item | Bucket | Benefit | Barrier | End condition | Durability class |
|---|---|---|---|---|---|
| Bath & Body Works brand and scent associations | Brand, trust and reputation | Existing consumer preference and retained direct demand; possible pricing benefit, although no measured price premium is disclosed | More than 35 years of accumulated recognition, repeat purchase behavior, proprietary branding/scent associations, registered marks, and 40m active loyalty members; these cannot be recreated immediately by a new entrant | Material decline in quality or cultural relevance; excessive promotions; substitution; reputational damage; trademark challenge or failed enforcement | **Outcome-dependent**—holds only if product quality, relevance, and engagement stabilize; FY2025 sector underperformance and YTD store-transaction weakness are current erosion evidence [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) |
| First-party loyalty and transaction history | Proprietary data and evidence base | Better targeting, personalization, assortment, and retention; benefit is partly prospective because incremental economics are undisclosed | Proprietary purchase, redemption, and cross-channel histories for 40m active members are unavailable to rivals and require time/transactions to reproduce | Privacy restrictions, opt-outs, data/security failure, member inactivity, migration to third-party channels, or rivals building equivalent histories | **Outcome-dependent**—only if data produces measurable incremental retention or spending after privacy/compliance costs [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) [P16](https://www.cppa.ca.gov/regulations/ccpa_updates) |

No structural moat is demonstrated by present evidence to operate reliably beyond forecast year 10. In particular, no issued product IP, regulatory exclusivity, switching cost, network effect, exclusive resource, unmatchable process cost, counter-position, protected distribution channel, or structural funding advantage was established.

### Not moats

| Item | Reason | Where it enters the analysis |
|---|---|---|
| “Market leader” or category share | Result mistaken for cause; no auditable numeric share or protected mechanism disclosed | Current position and competitive-pressure evidence |
| Roughly 2,500 global locations | Result mistaken for cause; stores are leased/replicable and physical traffic can shift | Store productivity, fixed-cost leverage, capex, channel risk |
| 40m loyalty members by itself | Result mistaken for cause; membership size does not establish incremental spending or switching cost | The proprietary history is evaluated separately as a data moat; membership count tests engagement |
| Predominantly domestic/vertically integrated supply chain | Capability claim; no rival-adjusted unit-cost, yield, or cycle-time proof | Merchandise margin, tariff exposure, continuity, working capital |
| Product quality, innovation, scent cadence, and approximately 200 scents a year | Product merit/capability that rivals may imitate; no protected formulation or learning evidence | Brand relevance, transactions, full-price selling, execution |
| Attractive or growing fragrance categories | Market opportunity; growth attracts entrants and substitutes | Addressable demand and competitive intensity |
| Off-mall migration and new stores | Capability/investment plan, not entry barrier; store-level returns are undisclosed | Reinvestment rate, cannibalization, store economics |
| Amazon and Ulta distribution | Support rivals can obtain; channels are not exclusive | Discovery, wholesale growth, margin/channel mix, cannibalization and customer-data risk |
| International franchise/licence model | Cushion/capability; partners and asset-light structures are available to rivals | Growth execution, capital intensity, partner credit/renewal risk |
| $250m transformation savings target | Contingent or unproven; savings are planned and substantially reinvested | Execution risk and later margin assumptions only after verification |
| Liquidity and $623m ABL availability | Cushion, not a rival barrier | Funding and downside resilience |
| Scale, historic margin, or installed base | Result mistaken for cause; no demonstrated unmatchable cost mechanism | Baseline profitability and operating leverage |
| Management experience and culture | Capability claim without an evidenced result rivals cannot match | Execution and governance assessment |
| Tariff refunds or favorable settlements | One-off support that rivals may also receive; not recurring | Normalization of TTM earnings and cash flow |

### Open questions

| Question | Evidence so far, with sources | What would settle it |
|---|---|---|
| Is the transaction decline mainly cyclical/value-seeking behavior or structural brand erosion? | FY2025 management says BBWI underperformed its sector; YTD store revenue fell 4.9% and store productivity 6.5%–6.8%, primarily from transactions. [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) | Q3/Q4 transaction, AUR, full-price mix, customer-cohort and external category-share data |
| Can Consumer First Formula restore body-care and younger-customer demand without sacrificing margin? | Management cites early improvement and stronger new-product AUR but guides to a full-year sales decline; $175m savings are intended for reinvestment. [P8](https://investors.bbwinc.com/news-releases/news-release-details/bath-body-works-reports-second-quarter-results-exceeding/) | Repeat-purchase cohorts, transactions, full-price rate, category mix, and a gross-savings/reinvestment/net-profit bridge |
| Are online candle-quality complaints isolated or systemic? | Outside customer comments are mixed and self-selected; filings disclose product-quality risk but no defect or return series | Return/refund rates, complaint and recall trends, controlled product tests, and candle-category retention |
| What do new stores and remodels actually earn? | Sales/store and sales/sq.-ft. are disclosed, but four-wall profit, investment, payback, and cohorts are not [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | New-store/remodel capex, mature contribution, closure costs, cannibalization, and cohort ROIC |
| How much of the $250m cost plan becomes lasting profit? | Company expects $175m in FY2026 and says savings will fund revenue initiatives [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | Expense-line bridge separating gross savings, restructuring costs, reinvestment, and net savings |
| What were cash and seasonal working capital at the valuation date? | August cash was $794m; known subsequent redemption/dividend outflows reduce it, but Q3 operations are unknown [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) [P9](https://bbwinc.gcs-web.com/news-releases/news-release-details/bath-body-works-declares-cash-dividend-17) | Q3 10-Q balance sheet and cash flow |
| Will supplier-finance growth recur? | It explains $118m of the TTM $196m operating-WC release; balances grew to $208m [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) | Vendor adoption maturity, AP days, subsequent balances, and confirmation that terms remain stable |
| Does loyalty create incremental economics or mainly identify already-loyal customers? | 40m active members and high member sales/spend/trips, but no controlled incremental data; loyalty accounting is a critical audit matter [P1](https://www.sec.gov/Archives/edgar/data/701985/000070198526000008/bbwi-20260131.htm) | Matched/control cohorts, churn, reward cost, incremental trips, and member contribution margin |
| Are Ulta/Amazon sales incremental or cannibalizing direct channels and first-party data? | International/other grew 18.1% while stores declined and direct grew 0.8%; filings do not disclose overlap [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) | Channel-level new-to-brand rates, repeat behavior, margin after wholesale economics, and direct-channel overlap |
| What are BBWI’s actual category shares and recent changes? | Company claims leadership, but public filings provide no auditable category definitions or numeric shares | Consistent Circana/category data by body care, candle, soap, and fragrance subcategory |
| Will leadership stabilize? | Heaf became CEO in 2025; the CFO departed in June 2026 and an interim CFO remains [P5](https://www.sec.gov/Archives/edgar/data/701985/000114036126017465/ny20054083x771_def14a.htm) [P6](https://www.sec.gov/Archives/edgar/data/701985/000070198526000012/bbwi-20260520.htm) | Permanent CFO appointment, executive retention, and delivery against disclosed operating milestones |
| What is the monetizable value of Easton assets? | $115m combined carrying amount, including $81m held for sale, but no current fair value or signed sale [P2](https://www.sec.gov/Archives/edgar/data/701985/000070198526000029/bbwi-20260801.htm) | Binding sale agreement, appraisal, disposal proceeds, taxes, and transaction costs |
| What will MoCRA, privacy, and trade compliance cost? | Applicable obligations and rule changes are identifiable, but BBWI does not quantify ongoing cost [P15](https://www.fda.gov/cosmetics/cosmetics-laws-regulations/modernization-cosmetics-regulation-act-2022-mocra) [P16](https://www.cppa.ca.gov/regulations/ccpa_updates) | Final rules, compliance capex/opex, adverse-event history, audits, and company-specific quantified disclosures |