# Aurora Innovation refutation

**Corrected probability-weighted fair value is $0.89 per Nasdaq Class A share as of December 4, 2026.** The independent rebuild reproduced all four original values. The audit then added option exercise consideration to Integrated Platform and finite federal tax savings to Competitive Licensing and Regional Carrier. Integrated Platform increased from $4.38 to $4.45 per share. The other three outcomes still have zero common equity value. The four probabilities stand.

Dollar figures are U.S. dollars in millions unless per share. Sources were retrieved December 4, 2026. Filed and published inputs are identified as such. Rebased figures, present values and gap calculations are derived. Forecasts, recoveries and probabilities are judgments.

## Findings

### Independent challenge

I rebuilt revenue from the active trucks, paid miles and fee anchors, then rebuilt the cost, tax, reinvestment and financing schedules. I discounted annual owner cash flow at period end and recomputed the terminal cash flow, the distressed recovery and all four sensitivities. All 50 annual operating balance sheets balanced. The original results matched the independent calculation within `1e-9`. I completed and recorded this check before opening analyst research or consensus. [Independent challenge](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261204T205443Z-cbdb/workings/03-refute-independent.md) · [Independent PowerShell rebuild](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261204T205443Z-cbdb/workings/03-refute-recompute.ps1)

- **Rate and starting position.** The newest available Treasury observation was the December 3 nominal 10-year par yield of 5.08%. Damodaran’s December 1 trailing-12-month adjusted-payout premium was 4.62%. Their exact decimal sum is `0.0970`. Aurora reported 1,730,329,427 Class A and 290,118,430 Class B shares outstanding on October 21. Adding the September awards used in the model gives 2,211.447857 million gross diluted common-equivalent shares. The award and basic-share dates differ, and a December 4 award roll-forward was unavailable. September unrestricted cash and short-term investments were $1,034 million. Prorating the company’s $250 million Q4 cash-use estimate over the 65 elapsed days gives estimated December 4 liquidity of $857.37 million. Deducting the model’s $75 million minimum gives excess assets of $782.37 million. This is an estimate of the December balance. Aurora reported no funded debt, so `L = 0`. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, December 3 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202612) · [Aswath Damodaran, Implied ERP, December 1 adjusted-payout entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm) · [Aurora, September 2026 Form 10-Q, cover, balance sheets and Note 6](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, Q3 2026 shareholder letter, financial outlook](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm)
- **Period 1 and the revenue checkpoints.** Filed FY2025 plus 9M2026 less 9M2025 gives trailing revenue of $7 million, operating loss of $1,005 million and net loss of $933 million. P1 uses the remaining 27 days of Q4 2026 and 338 days of FY2027. Q4 guidance implies about $3 million in quarterly revenue, matching Q3. A, B and C imply full-year 2027 revenues of $112.02 million, $80.65 million and $42.94 million. The September Investor Day illustration was about $200 million, and its cash-flow plan called for positive free cash flow on an exit-2028 run-rate basis. The earlier model should have reconciled those points explicitly. The October update moved the 200-truck milestone to late February 2027 and still targeted more than 1,000 trucks at 2027 year-end. A year-end fleet target leaves the paid annual average, delivered miles and billing mix unresolved. The P1 scenarios retain their ramp assumptions. Rebuilt P5/P10 revenues were $3,324/$11,217 million for A, $905/$3,574 million for B and $179/$570 million for C. The research checkpoints were $3,110/$11,271 million, $778/$3,251 million and $179/$589 million. Each gap passes the 25% test. [Aurora, 2025 Form 10-K, consolidated statements of operations](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [Aurora, September 2026 Form 10-Q, consolidated statements of operations](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, September 2026 Investor Day, Estimated Annual Revenue & Gross Margin and free cash flow slides](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Aurora, Q3 2026 shareholder letter, p. 12](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000092/aurora26q3shareholderlet.htm)
- **Outcomes and moats.** A requires Aurora to retain an integration advantage as OEM production scales. B requires commercial adoption and viable licensing with competition limiting the premium. C rests on a narrower set of profitable lanes. D is financial distress followed by a recovery waterfall. Competitive premium erosion changes the cause of B relative to A, and limits on the addressable operating network change the cause of C relative to B. The current AUMOVIO arrangement runs through March 31, 2031, before P5, so continued supply on equivalent terms requires renewal or replacement. Kodiak’s disclosed 75-truck order and Volvo/Waabi’s customer operations show that customers have alternatives, with Waabi’s cited launch still using a safety observer. The roadside-warning waiver runs to October 7, 2031 and is available to eligible operators. These facts support retaining the contingent integration advantage within A and using `R = r` for all three terminal years. They also add an explicit 2031 renewal checkpoint. I found no material post-valuation issuer release or filing through the December 4 retrieval that invalidated an outcome or its probability. [Aurora, 2025 Form 10-K, Item 1A, Continental relationship](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) · [Aurora–Continental collaboration agreement, §20.1](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm) · [Kodiak, Q3 2026 results, DTL and Charger disclosures](https://www.sec.gov/Archives/edgar/data/1853138/000162828026071058/exhibit991_financialresults.htm) · [Volvo Group, Volvo and Waabi customer operations, October 2026](https://www.volvogroup.com/en/news-and-media/news/2026/oct/volvo-and-waabi-kick-off-customer-operations-in-texas--starting-with-warp-tm-.html) · [FMCSA, October 9, 2026 final disposition](https://www.govinfo.gov/content/pkg/FR-2026-10-09/html/2026-20734.htm) · [Aurora, filings index](https://ir.aurora.tech/sec-filings/all-sec-filings) · [Aurora, press releases](https://ir.aurora.tech/news-events/press-releases)
- **Economics, fade and financing.** In A, EBIT rises by about $3,443 million on $7,893 million of added revenue from P5 to P10, a 43.6% incremental margin. The rebuild traces that to the shift toward customer-owned trucks, per-mile hardware and support costs, and R&D and overhead rising more slowly than revenue. It takes paid mileage, fee retention and production economics that current disclosures cannot establish. A’s EBIT then declines from about $3,236 million at P10 to about $2,742 million at P20 as competition and the margin fade take effect. Holding P14 ratios would have produced $6.81 per share before the option correction. The equivalent test left B and C below the equity floor. SBC stays expensed, working capital rolls from the operating balances, and interest and net borrowing are zero. The undiscounted owner-funding peaks before applying excess cash are $5,579 million, $8,346 million and $2,927 million for A, B and C. These amounts exceed available liquidity by substantial margins. Owner funding at the required return and a constant share count are valuation conventions, and actual access to that capital remains unverified. [Aurora, September 2026 Form 10-Q, liquidity discussion, Note 6 and ATM disclosure](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Aurora, September 2026 Investor Day, TCO and DaaS slides](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) · [Aurora–Continental agreement, §§1.3 and 5](https://www.sec.gov/Archives/edgar/data/1828108/000182810823000219/a23q3ex102.htm)
- **Terminal and recovery checks.** At `g = 3.00%` and `R = 9.70%`, required terminal reinvestment is 30.9278% of NOPAT. The rebuilt terminal NOPAT and investment pairs are $2,146.44/$663.85 million for A, $226.16/$69.95 million for B and $14.62/$4.52 million for C. A’s explicit P20 net investment is only $23.09 million. The increase at the boundary follows from the return assumed on new capital, so I kept it. The D waterfall begins with $857.37 million, spends $780 million, adds $95 million in asset recoveries and deducts $200 million in claims. The resulting P2 residual is −$27.63 million, or −$22.96 million present value. Embark and TuSimple support allowing some asset or technology proceeds, with no Aurora bid or verified claims schedule to justify a different common recovery. [Aurora, September 2026 Form 10-Q, balance sheet and Notes 8–11](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) · [Embark, acquisition announcement, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1827980/000110465923064691/tm2316862d1_ex99-1.htm) · [TuSimple, November 2023 Form 8-K, Item 2.05](https://www.sec.gov/Archives/edgar/data/1823593/000162828023040615/tsp-20231130.htm)

### Outside views and consensus

**Quality ranking.** I used SEC filings and regulator records for reported capital, earnings and contractual facts, then issuer, customer and supplier releases for operating milestones. Among outside research, Morgan Stanley’s directly published carrier survey and lane analysis provided the most usable evidence. J.P. Morgan’s initiation was available through a news account, and Morningstar’s October 29 note had a public landing page with insufficient detail for a valuation bridge. MarketScreener and Stock Analysis were usable as aggregators for published estimates. Blog and AI summaries lacked a traceable set of underlying cash flows, assumptions and dates. [Morgan Stanley, *Autonomous Trucking: Time to Get Real*, pp. 5–6](https://www.morganstanley.com/content/dam/mscampaign/wealth-management/wmir-assets/On-The-Markets.pdf?cid=smfa-0814af6b-ef4e-4684-866f-e7eb5e4a6671-20260624#page=5) · [Investing.com, J.P. Morgan December 3 initiation](https://www.investing.com/news/analyst-ratings/aurora-innovation-stock-gets-jpmorgan-coverage-initiation-with-7-target-93CH-5063329) · [Morningstar, Aurora October 29 earnings note](https://www.morningstar.com/company-reports/1505622-aurora-innovation-earnings-shares-fall-following-near-term-guidance-cut-maintaining-valuation?listing=0P0001NPUY) · [MarketScreener, Aurora projected income statement](https://www.marketscreener.com/quote/stock/AURORA-INNOVATION-INC-122419570/finances/) · [Stock Analysis, Aurora forecast and analyst targets](https://stockanalysis.com/stocks/aur/forecast/)

**Operating discrepancies.** About 60% of Morgan Stanley’s 146 survey respondents said less than 10% of their freight would be suitable if human drivers were required at both ends. Its lane analysis still estimated about 11% savings under a hybrid operation, with a bundled driverless-mile input of $0.85. McLane confirms that such a hybrid workflow can operate. The survey informs the adoption constraint already in the outcome set. Its bundled input does not establish the fee Aurora can retain or the costs its customers still bear. J.P. Morgan’s reported $7 target is for December 2028, and Stock Analysis’s $11.20 average is a 12-month target as of the latest December 3 update. A cash-flow basis, share count, discount rate and forecast horizon sufficient to align either target with this run were unavailable. MarketScreener’s standardized 2022 operating loss of $738 million also differs from Aurora’s filed $1,852 million loss by the $1,114 million goodwill impairment. The filed amount governs the historical comparison. [Morgan Stanley, *Autonomous Trucking: Time to Get Real*, pp. 5–6](https://www.morganstanley.com/content/dam/mscampaign/wealth-management/wmir-assets/On-The-Markets.pdf?cid=smfa-0814af6b-ef4e-4684-866f-e7eb5e4a6671-20260624#page=5) · [McLane, Aurora partnership and pilot workflow](https://www.mclaneco.com/aurora-and-mclane-company-partner-to-bring-autonomous-trucks-to-u-s-restaurant-supply-chain/) · [Investing.com, J.P. Morgan December 3 initiation](https://www.investing.com/news/analyst-ratings/aurora-innovation-stock-gets-jpmorgan-coverage-initiation-with-7-target-93CH-5063329) · [Stock Analysis, analyst targets](https://stockanalysis.com/stocks/aur/forecast/) · [MarketScreener, historical income statement](https://www.marketscreener.com/quote/stock/AURORA-INNOVATION-INC-122419570/finances/) · [Aurora, 2022 Form 10-K, consolidated statements and goodwill impairment](https://www.sec.gov/Archives/edgar/data/1828108/000182810823004315/aur-20221231.htm)

**Consensus rebase.** I preserved MarketScreener’s FY2027 and FY2028 totals because the published quarterly polls need not sum to the annual polls. P1 adds `27/92` of Q4 2026 and removes the same fraction of Q4 2027 from FY2027. P2 makes the corresponding exchange between Q4 2027 and Q4 2028, with Q4 2028 derived as FY2028 less its first three published quarters. EPS uses rebased net income divided by 2,211.447857 million shares throughout. The basis bridge takes the differences between consensus EBIT, pretax income and net income. The respective differences are +$6.53 million and +$11.00 million in P1, and +$28.02 million and −$12.22 million in P2. A breakdown into specific investment income, tax, SBC or other adjustments is **not computable** from the published consensus. The large negative scale component follows from applying B’s loss margin on its small revenue base. The margin residual captures the earnings needed to get from that mechanical result to consensus. The comparison shows a materially faster revenue ramp and smaller losses in consensus. Primary disclosures do not establish the paid fleet and cost path needed to adopt it. D has a recovery schedule, so complete four-outcome weighted operating figures are **not computable**. The tables give the actual A–C weighted contribution and a separate continuation-only average. [MarketScreener, annual and quarterly projected income statements](https://www.marketscreener.com/quote/stock/AURORA-INNOVATION-INC-122419570/finances/) · [Consensus rebase and gap calculations](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261204T205443Z-cbdb/workings/03-refute-consensus.ps1)

## Corrections

**F1 applies the consideration attached to the modeled option dilution.** The original gross share count included 77 million options. The filing gives a $2.26 weighted-average exercise price, including options with uncertain vesting, timing and actual exercise. In A, I paired the gross denominator’s as-if exercise treatment with $174.02 million of as-if exercise consideration in the common equity bridge. December 4 liquidity stays as estimated, and the constant share denominator stays fixed. The weighted increase before rounding is $0.01574 per share. [Aurora, September 2026 Form 10-Q, Note 6, stock option activity](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm)

**F2 values a finite federal loss carryforward.** The normalized perpetuity had dropped B’s and C’s remaining modeled federal loss benefits at the horizon. I excluded the entire opening loss pool from the calculation, which produces a conservative modeled balance attributable to losses incurred in the forecast. I used the 21% federal rate and the statutory 80% taxable-income limit. Opening-vintage benefits, state shields, credits and any future ownership-change limitation remain unresolved. The finite savings are discounted separately from the normalized perpetuity. There is no change to the terminal NOPAT or reinvestment formulas. The corrected values for B and C remain below zero before applying the common equity floor. [26 U.S.C. §172, deduction limit and carryforward](https://uscode.house.gov/us/usc/119-120/t26/s172/) · [Aurora, 2025 Form 10-K, income taxes note](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm)

| Changed tax schedule | Starting period | Eligible federal loss at start | First-period taxable income | First-period tax saved | Exhaustion period | Present value |
|---|---:|---:|---:|---:|---:|---:|
| B | 21 | 5,596.03 | 297.58 | 49.99 | 39 | 79.59 |
| C | 11 | 2,581.33 | 19.23 | 3.23 | 71 | 18.69 |

Taxable income grows at 3% in these schedules. Annual loss use is the lesser of the remaining pool and 80% of taxable income. Tax saved is discounted at 9.70% from the period in which it occurs. [B annual tax schedule](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261204T205443Z-cbdb/workings/03-refute-B-tax-tail.csv) · [C annual tax schedule](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261204T205443Z-cbdb/workings/03-refute-C-tax-tail.csv)

| Changed equity bridge | Original unfloored equity PV | Exercise consideration | Finite federal tax PV | Corrected unfloored equity PV | Corrected unfloored per share |
|---|---:|---:|---:|---:|---:|
| A | 9,675.60 | 174.02 | 0.00 | 9,849.62 | $4.45392 |
| B | −4,298.33 | 0.00 | 79.59 | −4,218.74 | −$1.90768 |
| C | −1,404.22 | 0.00 | 18.69 | −1,385.53 | −$0.62653 |

I recomputed the three affected values and sensitivities from the drivers and adjustment schedules. The final probabilities sum to 1.00 using five-point increments. The final JSON parsed with exactly the three requested keys and matched all four printed outcome rows. [Recomputed results](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261204T205443Z-cbdb/workings/03-refute-recomputed.csv) · [Validation script](/C:/Users/Dylan/projects/company-reports/AUR/AUR-20261204T205443Z-cbdb/workings/03-refute-consensus.ps1)

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Assumption | A’s gross option dilution warrants corresponding as-if exercise consideration. [Aurora Q3 Form 10-Q, Note 6](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000094/aur-20260930.htm) | Partly confirmed, applied | +$0.01574 |
| F2 | Assumption | Some modeled federal losses in B and C retain finite tax value beyond the explicit horizons. [26 U.S.C. §172](https://uscode.house.gov/us/usc/119-120/t26/s172/) | Partly confirmed, applied | +$0.00000 |
| F3 | Assumption | The current AUMOVIO term ends before P5, making renewal or replacement a checkpoint for A. [Aurora 2025 Form 10-K, Item 1A](https://www.sec.gov/Archives/edgar/data/1828108/000182810826000016/aur-20251231.htm) | Partly confirmed, checkpoint applied | +$0.00000 |
| F4 | Assumption | The guidance comparison omitted the September FY2027 revenue illustration, while the paid-fleet ramp remains unresolved. [Aurora Investor Day, revenue slide](https://ir.aurora.tech/sec-filings/all-sec-filings/content/0001828108-26-000082/auroraanalystinvestorday.htm) | Partly confirmed, comparison corrected | +$0.00000 |
| F5 | Outside discrepancy | Morgan Stanley’s direct sell-side survey quantifies the endpoint constraint, while its hypothetical bundled rate does not establish Aurora’s realized fee. [Morgan Stanley, pp. 5–6](https://www.morganstanley.com/content/dam/mscampaign/wealth-management/wmir-assets/On-The-Markets.pdf?cid=smfa-0814af6b-ef4e-4684-866f-e7eb5e4a6671-20260624#page=5) | Rejected | — |
| F6 | Outside discrepancy | J.P. Morgan via secondary news and Stock Analysis as an aggregator publish forward targets without a comparable cash-flow bridge. [Investing.com](https://www.investing.com/news/analyst-ratings/aurora-innovation-stock-gets-jpmorgan-coverage-initiation-with-7-target-93CH-5063329) · [Stock Analysis](https://stockanalysis.com/stocks/aur/forecast/) | Rejected | — |
| F7 | Outside discrepancy | MarketScreener’s aggregated consensus assumes faster scale and smaller losses than B, with insufficient primary evidence to change B’s drivers. [MarketScreener, projected income statements](https://www.marketscreener.com/quote/stock/AURORA-INNOVATION-INC-122419570/finances/) | Rejected | — |
| F8 | Outside discrepancy | MarketScreener’s standardized historical operating loss differs from filed 2022 operating loss by the goodwill impairment. [MarketScreener](https://www.marketscreener.com/quote/stock/AURORA-INNOVATION-INC-122419570/finances/) · [Aurora 2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1828108/000182810823004315/aur-20221231.htm) | Rejected | — |

## Workings

These are the original marks and the independent reproduction before corrections.

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| A Integrated Platform | $4.375234 | $4.375234 |
| B Competitive Licensing | $0.000000 | $0.000000 |
| C Regional Carrier | $0.000000 | $0.000000 |
| D Distressed Exit | $0.000000 | $0.000000 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 1, ends Dec. 4, 2027 | Consensus, rebased | 126.30 | −1,012.89 | −$0.4580 |
| 1 | B, most likely outcome | 75.57 | −1,215.25 | −$0.5495 |
| 1 | A–C weighted contribution | 59.28 | −936.86 | −$0.4236 |
| 1 | Model, conditional on continuation | 74.10 | −1,171.08 | −$0.5296 |
| 2, ends Dec. 4, 2028 | Consensus, rebased | 697.93 | −806.19 | −$0.3646 |
| 2 | B, most likely outcome | 187.65 | −1,190.53 | −$0.5383 |
| 2 | A–C weighted contribution | 175.20 | −847.13 | −$0.3831 |
| 2 | Model, conditional on continuation | 219.00 | −1,058.91 | −$0.4788 |

## Gaps

Consensus minus B, in USD millions.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| 1 | +202.3613 | +17.5326 | −815.9039 | +1,000.7326 |
| 2 | +384.3378 | +15.7935 | −3,237.5152 | +3,606.0595 |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $5.49 | $3.63 | $4.45 | $6.89 |
| B | $0.00 | $0.00 | $0.00 | $0.00 |
| C | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Platform | 0.20 | $4.45 |
| B | Competitive Licensing | 0.40 | $0.00 |
| C | Regional Carrier | 0.20 | $0.00 |
| D | Distressed Exit | 0.20 | $0.00 |

**Weighted fair value per share is $0.89.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.20 → 0.20 | $4.38 → $4.45 |
| F2 | B | 0.40 → 0.40 | $0.00 → $0.00, unfloored −$1.94 → −$1.91 |
| F2 | C | 0.20 → 0.20 | $0.00 → $0.00, unfloored −$0.63 → −$0.63 |

```json
[
  { "name": "Integrated Platform", "probability": 0.20, "fair_value": 4.45 },
  { "name": "Competitive Licensing", "probability": 0.40, "fair_value": 0.00 },
  { "name": "Regional Carrier", "probability": 0.20, "fair_value": 0.00 },
  { "name": "Distressed Exit", "probability": 0.20, "fair_value": 0.00 }
]
```