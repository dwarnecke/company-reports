# The Campbell’s Company (CPB) — Refute

**Corrected probability-weighted fair value is $19.11 per share**, down from $19.12. The model dropped the hybrid coupon four months before its assumed refinancing date. I corrected that timing and the resulting borrowing capacity in Retailer Substitution. I also corrected the displayed period-1 fiscal split. The outcome definitions and probabilities carry forward.

## Findings

### Independent challenge

**The outcomes remain distinct.** Pantry Brands Hold and Snacks Route Recovery share the pantry path, but B depends on restoring enough cases per stop to recover a distribution cost and shelf-service advantage. A assumes that advantage does not return across the business. Retailer Substitution requires a separate failure of pantry repeat purchase and price realization. Creditor Restructuring requires loss of funding access. Retailer substitution, California route-worker litigation and La Regina supply risk are supported exposures. The evidence still places them within the existing paths. I found no released results or new filing after the December 4 valuation cutoff that changed those paths. Campbell’s investor calendar still showed December 9 for its next earnings release. [Campbell FY2026 Form 10-K, Items 1 and 7 and Notes 5, 8–9][K] · [San Diego City Attorney, route-worker complaint announcement][SD] · [Campbell investor relations, financial news and December 9 event][IR]

**The moat supports a premium return in A and B, with a narrower basis than a companywide brand moat.** Pantry repeat purchase carries it in A. B also needs economical route density. The model assigns no premium return to C, while retaining positive operating margins for the surviving products. The La Regina agreements support supply continuity and give Campbell purchase rights. The public terms do not establish enduring exclusive access to industry capacity. The supplier relationship alone cannot carry a premium return beyond P10. At a competitive return of 9.70% and the cited 15.95% food-processing benchmark, a simple capital-weighted check requires about **37%** of marginal investment to earn the benchmark to reach a blended 12%. Meals was 56% of FY2026 plant capex and remains 63% of P10 sales in A and 58% in B. That makes the 12% judgment plausible. The share of future investment that earns protected returns is unobservable. [Campbell FY2026 Form 10-K, Items 1 and 7 and Notes 5 and 8][K] · [Campbell La Regina closing memorandum, consideration and options provisions][REGINA] · [Damodaran, January 2026 U.S. Return on Capital by Sector, Food Processing row][ROC]

**The margin recovery requires operating improvement.** A and B’s P1–P5 incremental EBIT equals about 42% and 37% of added revenue, respectively. Those rates include savings and better utilization on the existing revenue base. From P5 to P10, the corresponding rates fall to 7.5% and 9.7%. C still loses EBIT as volumes and trade economics weaken. Campbell’s $500 million program is a gross target with scope carried over from the prior program. Supply-chain, commodity and marketing costs have absorbed sales gains in comparable snack operations, as Hershey’s 2026 third-quarter filing shows. I found insufficient evidence to remove the fade or to apply the gross savings directly to EBIT. [Campbell FY2026 results, new savings program and guidance][Q4] · [Hershey September 2026 Form 10-Q, North America Salty Snacks][HSY]

**The opening balance sheet and cash-flow basis reproduced.** The 10-K gives $977 million of short-term debt, $6,160 million of long-term debt and $394 million of cash, including $92 million restricted to VIE obligations. Opening modeled cash of $292 million, the $200 million parent reserve and the assumed application of October proceeds remain judgments. The proxy’s October 1 share count of 298.956 million and roughly 1 million of employee-award dilution support the 300 million share convention under cash settlement. SBC stays expensed. The model charges opening-debt interest, deducts both La Regina cash payments and tracks the release of the related claims. C’s owner contributions and covenant-driven paydowns are economically consequential. Actual lender amendments and owner funding capacity remain unverified. [Campbell FY2026 Form 10-K, balance sheet and Notes 5, 10, 14 and 18][K] · [Campbell 2026 proxy, equity-plan overhang][PROXY] · [October hybrid prospectus, Use of Proceeds][HYBRID]

### Independent numerical recheck

I rebuilt product-group revenue from the volume and price drivers, then rebuilt operating costs, income to common, owner cash flow and the operating balance sheet. I compared **570 displayed financial cells** against the independent calculation. The largest difference was $0.0498 million, within the original $0.1 million display precision. The four original values reproduced before corrections.

- **Discount rate and probabilities.** Treasury’s December 3 nominal par yield was **5.08%**, confirmed in the Federal Reserve’s December 4 H.15 release. It was the latest official Treasury observation verified at the cutoff. Damodaran’s December 1 adjusted-payout premium was **4.62%**, giving **9.70%**. The probabilities sum to **1.00** in 0.05 increments. [Federal Reserve H.15, nominal Treasury constant maturities, December 3 column][H15] · [U.S. Treasury daily par yield curve, December 2026][TREASURY] · [Damodaran, December 1 implied equity risk premium][ERP]
- **Period 1 and size.** A/B’s implied FY2027 revenue of $9.489 billion falls inside the $9.354–$9.549 billion guide. P1 EBIT before execution programs is $1.077 billion in A and $1.095 billion in B, within the FY2027 adjusted EBIT guide of $1.039–$1.098 billion as a reasonableness check. P1 also includes an FY2028 slice. C’s FY2027 revenue of $9.340 billion and its $995 million of P1 EBIT before programs reflect its weaker volume and cost path. Latest reported Q4 organic sales were up 3% in Meals, including a timing benefit, and down 6% in Snacks. P5/P10 model revenue in billions is **$10.145/$11.131** in A, **$10.753/$12.229** in B and **$8.538/$8.508** in C. Every endpoint is within 3% of research’s size. [Campbell FY2026 results, quarterly organic bridge and FY2027 guidance][Q4] · [Campbell prepared remarks, segment timing and guidance][REMARKS]
- **Terminal math and fade.** Terminal reinvestment independently recomputes to **$193.48 million, $231.68 million and $120.76 million** for A/B/C. These are 18.75%, 18.75% and 23.20% of terminal NOPAT, using `(g / R) × NOPAT`. I also reran all three cases holding P5 operating margin, capex, D&A and working-capital ratios. D’s $5.869 billion going-concern realization remains below $7.587 billion of modeled priority claims. Its unfloored present value is **−$3.96 per share**, and common recovery is zero.

## Corrections

**F1 — Hybrid coupon timing.** P6 starts December 4, 2031. The prospectus fixes the 8.50% coupon through April 5, 2032, with interest calculated on a 30/360 basis. The model explicitly assumed refinancing at that reset date but applied the replacement rate from P6 opening. I charge the difference between 8.50% and the replacement rate on $300 million for **121/360 of P6**. C’s P5 debt capacity now reflects that cost. It pays down more debt in P5, which also changes P6 closing balances and P7 financing. The weighted effect is **−$0.01 per share** at displayed precision. [Campbell October 2026 prospectus, Description of the Notes — Interest and Optional Redemption][HYBRID]

Only the changed annual rows are shown. Sales, operating EBIT, reinvestment and terminal cash flows are unchanged by F1. USD millions.

| ID | P | Interest | Tax | Common NI | Net borrowing | Owner cash | PV of owner cash | Closing debt | Closing common equity | Assets = funding |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 6 | 398.751 | 208.985 | 661.786 | 18.350 | 651.016 | 373.553 | 7,412.267 | 4,110.565 | 11,632.832 |
| B | 6 | 399.628 | 259.593 | 822.044 | 38.971 | 799.170 | 458.563 | 7,588.517 | 4,214.014 | 11,912.531 |
| C | 5 | 331.489 | 89.348 | 282.935 | −284.950 | 57.411 | 36.138 | 4,872.016 | 6,449.785 | 11,431.801 |
| C | 6 | 316.312 | 91.843 | 290.837 | −15.670 | 300.034 | 172.159 | 4,856.346 | 6,440.587 | 11,406.933 |
| C | 7 | 315.662 | 89.674 | 283.968 | −23.144 | 260.306 | 136.156 | 4,833.201 | 6,464.250 | 11,407.451 |

**F2 — Period-1 fiscal split.** The original report copied the two revenue slices incorrectly. The calculation already used the stated 36% Meals and 33% Snacks seasonality weights correctly. The corrected split below preserves P1 totals and values.

| ID | Remaining FY2027 in P1 | Opening FY2028 in P1 | P1 revenue |
|---|---:|---:|---:|
| A | 6,181.9 | 3,351.1 | 9,533.0 |
| B | 6,181.9 | 3,388.6 | 9,570.5 |
| C | 6,084.3 | 3,167.4 | 9,251.7 |

### Outside views

I read outside research after completing the independent challenge. I ranked primary contractual and filing evidence first, original credit and equity research second for judgments, and dated consensus and target aggregators below them. Commentary and automated valuation summaries had insufficient disclosure to resolve a model finding. All sources were retrieved December 4, 2026.

| Source and quality | Alignment and discrepancy | Resolution |
|---|---|---|
| **Campbell filings and Fitch rating disclosure.** Primary for the facility terms and rating action, respectively. | Fitch’s September action lists a 2030 revolver maturity and a **BBB− Negative** issuer rating. Its instrument date precedes the September 16 amendment. The rating concerns creditor risk and supplies no equity horizon, share count or discount rate. | The filed extension confirms **April 2031**, as the model already used. The rating supports retaining the financing risk in C and D. [Fitch September rating disclosure, issuer and revolving facility rows][FITCH] · [Campbell FY2026 Form 10-K, Note 14][K] |
| **Morningstar Q1 2026 North America Market Outlook.** Original equity research. | Published a **$60** fair value and a **wide moat** view before the FY2026 close. It expected low-single-digit growth supported by brand investment of about 5% of sales and the prior $375 million savings program. The public report does not supply Campbell’s cash-flow schedule, forecast horizon, diluted share count or discount rate. I could not rebase its fair value to the December owner-cash-flow model. | Brand support is already in the operating costs. FY2026’s organic sales decline, Snacks impairments and revised savings program argue against adopting a companywide durability assumption from the earlier report. The subsequent Morningstar company note was inaccessible in full. [Morningstar Q1 2026 outlook, p. 64][MS] · [Campbell FY2026 Form 10-K, Item 7 and Note 7][K] · [Campbell FY2026 results, savings program][Q4] |
| **Barclays target as reported by The Fly.** Sell-side view through an aggregator. | The September **$18** target is a 12-month market target. The public entry does not specify a cash-flow basis, share bridge or discount rate. | It cannot be put on the model’s December 4, ten-period owner-cash-flow basis. No model change. [The Fly, Campbell analyst forecast entries][FLY] |
| **MarketScreener financial consensus and Stock Analysis’s S&P Global data.** Aggregated forecasts. | MarketScreener reports **$709.5m and $711.5m** of fiscal FY2027/FY2028 free cash flow. Its historical FY2026 $678m equals Campbell’s $1,039m of cash from operations less $361m of plant capex. Model A’s December-year owner cash is $439.8m and $509.7m. The outside fiscal cash series has no comparable bridge for economic SBC, routes, seller settlements and financing. Stock Analysis dates its snapshot December 3 and labels forecast EPS adjusted. | Keep the model cash-flow basis. Use the annual sales and net income series solely for the operating diagnostic below. [MarketScreener, Projected Income Statement and Cash Flow][CONS] · [Stock Analysis, forecast data and methodology notes][SA] · [Campbell FY2026 Form 10-K, cash-flow statement][K] |

### Consensus method and earnings gap

I used MarketScreener’s August fiscal-year consensus for FY2027–29. Raw sales were **$9,503m, $9,471m and $9,563m**, with net income of **$515.1m, $560.7m and $583.3m**. I converted to December periods by replacing the opening slice of each fiscal year with the opening slice of the next. The opening slice is Q1 plus one-third of Q2 as a share of the four quarterly forecasts. This yields FY2027/FY2028 weights of **35.90%/35.79% for sales** and **33.16%/36.12% for net income**. I used FY2028 seasonality for FY2029 because the quarterly series ends at FY2028. EPS is rebased net income divided by **300 million**. The provider’s native EPS and net-income averages imply different denominators and do not establish actual diluted shares. [MarketScreener, annual and quarterly Projected Income Statement and Items per Share][CONS] · [Campbell FY2026 Form 10-K, Note 10][K] · [Campbell 2026 proxy, outstanding shares][PROXY]

The probability-weighted operating diagnostic uses C’s P1 and P2 operations as a proxy for D before its modeled P4 event. D has a recovery waterfall and no standalone interim income forecast. The proxy affects only this diagnostic. The earnings gaps use **consensus minus A**, the most likely case.

Scale can be calculated at A’s net margin. The exact basis adjustment cannot. The vendor’s historical FY2026 $394 million is Campbell’s diluted EPS numerator, versus $403 million attributable to Campbell and $405 million consolidated. It gives no forward reconciliation of exclusions. A includes **$60.80 million and $57.00 million after tax** in execution costs in P1/P2. Campbell excludes specified optimization costs from its own adjusted figures, but I could not verify how much of these modeled amounts the consensus panel excludes. The gap table therefore gives the combined basis-and-margin residual without attributing it to either component. [MarketScreener, annual income statement][CONS] · [Campbell FY2026 Form 10-K, earnings statement and Note 10][K] · [Campbell FY2026 results, adjustment reconciliations][Q4]

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | P6 omitted the October hybrid’s contractual 8.50% coupon before its April 5, 2032 reset. [Campbell prospectus, Description of the Notes][HYBRID] | Confirmed, applied | −$0.01 |
| F2 | Calculation error | The displayed P1 fiscal-year slices differ from the stated segment weights applied to the model’s fiscal forecasts. [Independent recomputation](C:/Users/Dylan/projects/company-reports/CPB/CPB-20261204T205444Z-56a8/workings/03-refute-recompute.ps1) | Confirmed, applied | $0.00 |
| F3 | Assumption | The published savings program and comparable margins do not establish that Campbell can retain all gross savings beyond P5. [Campbell FY2026 release][Q4] · [Hershey Q3 2026 Form 10-Q][HSY] | Rejected | $0.00 |
| F4 | Assumption | The supplier agreement and route litigation already map to the existing operating outcomes and do not establish a separate outcome or a different probability. [Campbell Note 5][K] · [San Diego City Attorney][SD] | Rejected | $0.00 |
| F5 | Assumption | The evidence does not displace A/B’s 12% marginal return or justify excess returns in C. [Campbell segment capital and earnings, Note 8][K] · [Damodaran food-processing benchmark][ROC] | Rejected | $0.00 |
| F6 | Outside discrepancy | Morningstar’s original equity research assigns a wider moat and a materially higher fair value on an earlier, unreconciled basis. [Morningstar Q1 2026 outlook][MS] | Rejected | $0.00 |
| F7 | Outside discrepancy | Fitch’s primary rating disclosure shows a 2030 facility maturity that predates the filed 2031 extension. [Fitch September action][FITCH] · [Campbell Note 14][K] | Rejected | $0.00 |
| F8 | Outside discrepancy | Barclays’ target through The Fly is a sell-side market target with no published bridge to the December owner-cash-flow valuation. [The Fly, analyst forecast entries][FLY] | Rejected | $0.00 |
| F9 | Outside discrepancy | MarketScreener’s aggregator cash-flow and earnings forecasts exceed model A’s figures on different cash-flow or earnings bases. [MarketScreener, projected statements][CONS] · [Campbell cash-flow statement and Note 10][K] | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---|
| A — Pantry Brands Hold | $23.08 | $23.08 as written, **$23.07 corrected** |
| B — Snacks Route Recovery | $28.29 | $28.29 as written, **$28.28 corrected** |
| C — Retailer Substitution | $3.85 | $3.85 as written, **$3.84 corrected** |
| D — Creditor Restructuring | $0.00 | **$0.00**, unfloored −$3.96 |

### Consensus

Revenue and net income are USD millions. EPS uses 300 million shares throughout.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1, to Dec. 4, 2027 | Rebased consensus | 9,481.6 | 546.79 | $1.82 |
| P1 | Probability-weighted model, with pre-event D proxy | 9,470.2 | 465.25 | $1.55 |
| P1 | A — Pantry Brands Hold | 9,533.0 | 481.04 | $1.60 |
| P2, to Dec. 4, 2028 | Rebased consensus | 9,503.9 | 568.86 | $1.90 |
| P2 | Probability-weighted model, with pre-event D proxy | 9,520.3 | 466.80 | $1.56 |
| P2 | A — Pantry Brands Hold | 9,654.7 | 506.91 | $1.69 |

### Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---|
| P1 | +$65.75m | Not computable. A includes $60.80m of after-tax execution costs; consensus exclusions are unavailable. | −$2.59m | Not computable separately. Basis and margin together are +$68.34m. |
| P2 | +$61.95m | Not computable. A includes $57.00m of after-tax execution costs; consensus exclusions are unavailable. | −$7.91m | Not computable separately. Basis and margin together are +$69.87m. |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $26.64 | $20.35 | $20.40 | $24.32 |
| B | $32.84 | $24.80 | $24.91 | $29.50 |
| C | $4.90 | $3.03 | $2.48 | $4.94 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Pantry Brands Hold | 0.55 | $23.07 |
| B | Snacks Route Recovery | 0.20 | $28.28 |
| C | Retailer Substitution | 0.20 | $3.84 |
| D | Creditor Restructuring | 0.05 | $0.00 |

**Weighted fair value is $19.11 per share.** The displayed values give $19.1125 before rounding. The probabilities sum to exactly 1.00, and the JSON was parsed and checked against the table.

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 | A | 0.55 → 0.55 | $23.08 → $23.07 |
| F1 | B | 0.20 → 0.20 | $28.29 → $28.28 |
| F1 | C | 0.20 → 0.20 | $3.85 → $3.84 |

[K]: https://www.sec.gov/Archives/edgar/data/16732/000001673226000026/cpb-20260802.htm
[SD]: https://www.sandiego.gov/sites/default/files/2026-02/nr260224a.pdf
[IR]: https://investor.thecampbellscompany.com/
[REGINA]: https://www.sec.gov/Archives/edgar/data/16732/000001673226000012/cpb-exh21x05032026x10xq.htm
[ROC]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html
[Q4]: https://www.sec.gov/Archives/edgar/data/16732/000001673226000020/exhibit991-q42026.htm
[HSY]: https://www.sec.gov/Archives/edgar/data/47111/000162828026068136/hsy-20260927.htm
[PROXY]: https://www.sec.gov/Archives/edgar/data/16732/000001673226000031/cpb-20261007.htm
[HYBRID]: https://www.sec.gov/Archives/edgar/data/16732/000119312526412539/d120599d424b2.htm
[H15]: https://www.federalreserve.gov/releases/h15/
[TREASURY]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202612&type=daily_treasury_yield_curve
[ERP]: https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm
[REMARKS]: https://investor.thecampbellscompany.com/static-files/a16fcf63-c781-48b6-b360-21d519970027#page=11
[FITCH]: https://assets.fitchratings.com/downloadFile?slug=corporate-finance%2Ffitch-affirms-the-campbell-company-at-bbb-f3-outlook-negative-08-09-2026&reportType=doddFrank&sfReport=false
[MS]: https://www.morningstar.com/content/cs-assets/v3/assets/blt9415ea4cc4157833/blt874a8929284ea035/6966a0879e0faf0008a3c71e/Q12026_NA_Market_Outlook.pdf#page=64
[FLY]: https://www.thefly.com/cpb/forecasts
[CONS]: https://www.marketscreener.com/quote/stock/THE-CAMPBELL-S-COMPANY-12154/finances/
[SA]: https://stockanalysis.com/stocks/cpb/forecast/

```json
[
  {"name": "Pantry Brands Hold", "probability": 0.55, "fair_value": 23.07},
  {"name": "Snacks Route Recovery", "probability": 0.20, "fair_value": 28.28},
  {"name": "Retailer Substitution", "probability": 0.20, "fair_value": 3.84},
  {"name": "Creditor Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```