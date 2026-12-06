# Palo Alto Networks refutation

I independently reproduced the six original values and all four sensitivities. The audit found one valuation omission. The model carried a separately disclosed **$73 million income-tax receivable** in a fixed operating asset line, so it never reached owner cash flow or the equity bridge. Correcting that treatment raises the probability-weighted fair value from **$67.91 to $68.00 per share**. The six outcomes and their probabilities are unchanged.

## Findings and evidence

### Independent challenge

I rebuilt the model from its operating inputs and the filings before reading outside valuation work. The rebuild used the same paid-volume and price paths, separately reconstructed the working-capital and asset roll-forwards, and recalculated owner cash flow and discount factors. It reproduced the original values to the cent. I checked all 60 explicit going-concern periods for both the balance-sheet identity and the change in invested capital. [Independent recomputation script](C:/Users/Dylan/projects/company-reports/PANW/PANW-20261204T205445Z-15fa/workings/03-refute-recompute.ps1).

**Starting figures and timing.** Treasury’s December 3 nominal 10-year par yield was **5.08%**, the latest official observation I could verify at the December 4 cutoff. Damodaran’s December 1 adjusted-payout, trailing-12-month implied U.S. premium was **4.62%**. The sum is **9.70%**. October trailing revenue was **$12.451 billion**, calculated as $11.480 billion for FY2026 plus $3.445 billion less $2.474 billion for the two comparable first quarters. The latest filed basic count was **821 million** on November 11. Adding the quarter’s **17 million** employee-plan dilution gives the model’s **838 million** proxy. Remaining convertible principal is **$1.097 billion**. The $1.930 billion debt carrying value and $169 million capped call support the model’s separate **$664 million** net premium claim. I found no subsequent filing or issuer release available at the run cutoff that superseded these inputs or resolved an outcome. [U.S. Treasury, December 3 daily par-yield row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date=2026-05-15&page=24&type=daily_treasury_yield_curve). [Federal Reserve H.15, December 4 release](https://www.federalreserve.gov/releases/h15/default.htm). [Damodaran, December 1 premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm). [PANW FY2026 10-K, income statement](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm). [PANW Q1 FY2027 10-Q, cover, statements and Notes 9 and 16](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm). [SEC filing index](https://www.sec.gov/edgar/browse/?CIK=1327567). [PANW investor releases](https://investors.paloaltonetworks.com/news-and-events/news-releases).

I recalculated period 1 as **$14.545 billion fiscal guidance less $3.445 billion of reported Q1 revenue, plus $4.085 billion of modeled Q1 FY2028 revenue and a $0.235 billion Q2 stub adjustment**. The stub weights the difference between successive January quarters by **34/92**. That gives **$15.420 billion** before Applied Compute, **$15.530 billion** in A–D and **$15.690 billion** in E. The standalone figure requires growth over the latest $3.445 billion quarter and retains the fiscal seasonality underlying management’s **$3.530–$3.550 billion** Q2 range. The FY2028 quarterly inputs remain estimates. The period-5 and period-10 revenue gaps to research were **+19.9%/+15.0%** for A, **+22.1%/+18.0%** for B, **+12.5%/+14.8%** for C, **+10.5%/+8.9%** for D and **+6.9%/+12.6%** for E. Each passed the 25% test. [PANW November 18 results, fiscal guidance](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000030/ex991q127earningsrelease.htm). [Research outcome sizes](C:/Users/Dylan/projects/company-reports/PANW/PANW-20261204T205445Z-15fa/workings/01-research-outcomes.md).

**Outcome causes and probabilities.** The procurement evidence supports three distinct paths. San Bernardino authorized a paid consolidation that replaces several standalone products, supporting A’s mechanism. Contra Costa renewed specified network controls and subscriptions, supporting an installed franchise that can persist even when purchasing stays segmented, as in B. Microsoft offers security through existing entitlements and discounted telemetry commitments, supporting C’s displacement mechanism. D requires a company-specific loss of trust and continuing solvency. F requires creditor intervention and uses a recovery calculation. E requires significant paid standalone compute usage. The announced purchase and early run rate establish a route to E, while conditional closing and unreported customer and capacity economics leave it at 0.05. I tested post-quantum migration and accelerated firewall demand as possible missing outcomes. The government guidance establishes a refresh catalyst, with no evidence that PANW captures enough of it through a distinct business to warrant a new path. I retained the research probabilities. [San Bernardino retirement association File 26-267.1, contract scope](https://sbcera.legistar.com/LegislationDetail.aspx?FullText=1&GUID=4D626C45-3C94-447B-946B-16ECA36B8821&ID=8086462&Options=&Search=). [Contra Costa File 26-86, renewal](https://contra-costa.legistar.com/LegislationDetail.aspx?FullText=1&GUID=3DB49BAA-4159-48CE-A5A0-1F5770FD4F1F&ID=7798352&Options=&Search=). [Microsoft Sentinel commitment pricing](https://learn.microsoft.com/en-us/azure/sentinel/billing). [PANW Applied Compute merger filing](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000030/panw-20261117.htm). [Applied Compute run-rate disclosure](https://www.appliedcompute.com/company/100m-run-rate-fundraise). [NSA post-quantum guidance](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/).

**Moat and terminal returns.** IBM’s offer to fund eligible QRadar cutovers provides evidence that replacement takes work and that a rival can absorb the bill. Existing configurations, audit procedures and validated response workflows still impose migration and operational risk. In A and B those barriers protect substantial parts of the forecast, with B’s protection limited to retained control layers. FedRAMP is a product-specific qualification advantage. It carries no terminal return premium in this model. I rechecked Damodaran’s **22.95%** figure. It is a normalized historical industry return, with different capital definitions and company mix. It supports an attainable range, with PANW’s own **4.43% FY2026 return on average operating capital** weighing against carrying over the industry figure. The **13.0%** A and **11.5%** B incremental returns require successful renewals and profitable new deployment. The evidence supports maintaining those conditional judgments. C, D and E earn `r` on new terminal capital. Their margins continue to follow the operating cost schedules. [IBM QRadar transition and cutover terms](https://www.ibm.com/new/announcements/palo-alto-networks-ibm-qradar-saas). [FedRAMP Marketplace, Idira authorization](https://marketplace.fedramp.gov/products/FR2001619337/). [Damodaran January 2026 industry ROIC, software row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html). [PANW FY2026 10-K, balance sheets and acquired intangibles](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm).

**Incremental economics and fade.** From P5 to P10, incremental EBIT per added revenue dollar was **28.0¢ in A, 23.7¢ in B, 25.9¢ in C and 50.4¢ in D**. C benefits from acquisition amortization running down and a slower cost build. D’s figure captures recovery from a loss-making post-incident year and exceeds its sustainable margin. E earns **11.1¢** on each added dollar from P10 to P20 as compute delivery and capacity take a larger share. Holding the earlier ratios reproduced the original sensitivity, including the sharp reduction in D when its P5 incident economics persist and the increase in E when its P10 mix persists. Last-period growth was **5.00%, 4.92%, 4.87%, 4.93% and 4.10%**, respectively, against `g = 3.50%`. [Independent recomputation script](C:/Users/Dylan/projects/company-reports/PANW/PANW-20261204T205445Z-15fa/workings/03-refute-recompute.ps1).

Working capital is an important source of model risk. On the same historical definition, PANW released **$923 million in FY2025**, **$579 million in FY2026** and **$203 million trailing October 31, 2026**. That supports a cash benefit from customer funding with material variation from receivables, financed sales and commissions. Reinvesting less than D&A in parts of the explicit horizon reflects amortization of capital already paid for and net customer funding. The terminal formula resets investment to the economic amount required for growth. I checked terminal investment against **`g/R × NOPAT`** for each case. The implied investments were **$2.643/$1.714/$0.593/$0.567/$4.640 billion** in A–E. Recomputing the owner's cash flow with SBC expensed and opening-debt interest charged reproduced the original values. The financing assumption requires cash coverage of the period-1 shortfall or the economic equivalent under the stated constant-share convention. The filed Applied Compute terms call for stock. The model charges its cash-equivalent cost, which keeps that claim in the valuation. [PANW FY2026 10-K, cash-flow statements and financing-receivable policy](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm). [PANW Q1 FY2027 10-Q, cash flows and Notes 2, 5 and 9](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm). [PANW Applied Compute terms, Item 1.01](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000030/panw-20261117.htm).

**The omitted asset.** Note 14 separates a **$73 million income-tax receivable** from a **$296 million deferred tax asset**, both related to a historical transaction. The original script held the receivable in fixed other operating assets and modeled no realization. The forecast tax-credit budget pertains to loss and credit carryforwards. I reclassified the identified receivable into the equity bridge at filed carrying amount, a valuation proxy because refund timing is undisclosed. The deferred tax asset requires future tax realization. The separately disclosed **$81 million Israeli R&D incentive asset** also carries explicit eligibility and implementation uncertainty. I left those two assets out of the immediate cash bridge and retained the existing normalized tax and R&D forecasts. [PANW Q1 FY2027 10-Q, Notes 14–15](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm).

### Outside research

I ranked the sources by their ability to settle the specific question. **SEC filings and issuer releases** establish reported numbers and contractual terms. **Professional equity research** can challenge forecast and moat judgments. Morningstar’s November note was identifiable, but the full company-specific assumptions were unavailable, so I excluded it from numerical comparison. **TON618** publishes a more reconstructible independent model. **MarketScreener** provides broad estimate coverage useful for the consensus comparison. **MCH and Aardvark** provide published analysis with narrower uses here, including explicit model-vintage and expense-basis checks. [Morningstar November 19 equity note](https://www.morningstar.com/stocks/palo-alto-earnings-fears-around-ai-ai-assisted-breaches-drives-more-dollars-firms-top-line). [TON618 November 19 valuation update](https://ton618capital.com/ton618-research/panw-q1-fy27-update/). [MarketScreener projected income statement](https://www.marketscreener.com/quote/stock/PALO-ALTO-NETWORKS-INC-11067980/finances/). [MCH December 2 research](https://www.mchanalysis.com/research/panw-research-2026.html). [Aardvark November 20 earnings review](https://research.aardvarklabs.co/research/panw/earnings/2027-fq1/panw-2027-fq1-recap).

- **TON618’s $124.97 value** was dated November 19 and used fiscal-year cash flow to the firm after SBC, modeled acquisitions and customer prepayments, with Applied Compute valued separately. Its fiscal projections extend through 2038, with case-specific fades after FY2029. The explicit discount rate was 10.0%, with terminal rates of 9.6–10.0%, a 4.0% growth endpoint and 858.8 million shares including contemplated issuance. Holding its total equity value fixed and dividing by 838 million gives **$128.07**, a denominator-only diagnostic. Its base case assigns **$0.70 of each incremental sales dollar to customer funding** and earns **15%** on terminal new investment. Our A releases about **$0.24 of net working capital per incremental sales dollar in P2**, after the other operating accounts. Gross customer funding and net working-capital releases have different coverage. The company’s cash-flow history above supports keeping the net working-capital build. The outside base also uses a 37% terminal **non-GAAP** operating margin with SBC applied separately. Those assumptions and horizon explain substantive differences that a share-count conversion leaves intact. [TON618, valuation inputs, backlog and return on new capital](https://ton618capital.com/ton618-research/panw-q1-fy27-update/). [PANW FY2026 10-K, cash-flow statements](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000023/panw-20260731.htm).

- **MCH’s five-year enterprise DCF** uses 9.5% WACC, approximately 823 million shares, a 20× exit case of **$94.04** and a 2.5% Gordon cross-check of **$73.98**. Its note is dated December 2 and discloses older inputs, including April balance-sheet data and a $10.6 billion trailing revenue base. The April 10-Q reproduces that revenue vintage, **$9.221 billion + $8.070 billion − $6.685 billion = $10.606 billion**. October filings settle the current base at $12.451 billion. Normalizing only the denominator gives **$92.36** and **$72.66**, respectively, while leaving the earlier asset bridge, FCFF, SBC treatment and WACC in place. Its separate scenario-weighted target also uses market multiples. I kept the current-period primary inputs and the owner cash-flow valuation. [MCH, DCF and load-bearing inputs](https://www.mchanalysis.com/research/panw-research-2026.html). [PANW April 2026 Form 10-Q, operating statement](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000015/panw-20260430.htm). [PANW October 2026 Form 10-Q, operating statement and liquidity](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm).

- **Aardvark’s capex objection is partly confirmed.** The model text described the less-than-$3 billion FY2027–30 plan as group capital needs. The CFO presented it in the context of capacity for secure post-training and inference. The FY2028 **38%+** adjusted FCF ambition excludes data-center capex, giving it a different basis from the former **40%+** goal. The CFO also confirmed that the FY2027 revenue and margin guidance was standalone. I corrected the scope description. The numerical model already used separate total capex ratios, included the compute build in E and charged the transaction in all going concerns. This clarification has **$0.00** value effect. [Aardvark earnings review, capex and cash-flow comparison](https://research.aardvarklabs.co/research/panw/earnings/2027-fq1/panw-2027-fq1-recap). [PANW November 18 earnings call, CFO remarks, page 10](https://investors.paloaltonetworks.com/static-files/ba371128-3ec5-4f39-be80-d2ec1fc99254#page=10).

**Consensus rebasing.** P1 uses MarketScreener’s quarterly estimates for Q2–Q4 FY2027 and Q1 FY2028, plus **34/92 of the difference between Q2 FY2028 and Q2 FY2027**. Quarterly estimates provide the required time slices even where the provider's independently aggregated annual figures differ. P2 uses Q2–Q4 FY2028 and Q1 FY2029. The source stops at Q1 FY2029. For a separately labeled **P2 diagnostic**, I imputed Q2 FY2029 using the provider’s FY2029/FY2028 annual growth ratios for revenue and net income. That gives an imputed stub quarter of **$4.653 billion revenue** and **$694 million net income**. All EPS in the comparison divides the matched-period income by 838 million. The weighted model uses the published probabilities, and F contributes zero because it has a recovery schedule and no operating forecast. [MarketScreener, annual and quarterly projected income statements](https://www.marketscreener.com/quote/stock/PALO-ALTO-NETWORKS-INC-11067980/finances/). [Consensus calculation script](C:/Users/Dylan/projects/company-reports/PANW/PANW-20261204T205445Z-15fa/workings/03-refute-consensus.ps1).

**Income-gap limits.** The P1 outside income exceeds A by **$1.119 billion**. The revenue difference at A’s net margin contributes **−$4 million**, leaving **$1.123 billion** in basis and margin combined. One observable diagnostic is the difference between the provider’s separately aggregated pretax and net-income rows. Those rows imply a **$65.7 million P1 tax benefit**, whereas A forecasts a **$41.9 million tax expense**, an apparent contribution of **+$107.7 million**. It is an arithmetic implication of the published rows. The provider does not establish that the same analysts contributed to both rows or report a matched future interest-income, tax or adjustment bridge. Its historic EBIT row uses adjusted operating income, as shown by the **$1.059 billion** October quarter entry versus filed GAAP EBIT of **$96 million**. Full basis and the remaining pure margin effect are therefore not computable. If the apparent tax contribution were attributed entirely to basis, **$1.015 billion** would still be unexplained after scale. P2 carries the additional missing-quarter limitation. The forecast earnings differences remain diagnostics and leave the DCF intact. [MarketScreener, quarterly projected income statement](https://www.marketscreener.com/quote/stock/PALO-ALTO-NETWORKS-INC-11067980/finances/). [PANW Q1 FY2027 10-Q, GAAP income statement and Notes 14 and 17](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm). [PANW Q1 earnings release, GAAP reconciliation](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000030/ex991q127earningsrelease.htm).

## Corrections and recheck

The tax correction lowers opening operating assets to **$40.633 billion** and invested capital to **$22.415 billion**. Opening operating liabilities remain $18.218 billion and principal remains $1.097 billion, giving operating equity of **$21.318 billion**. The same debt-share rule gives **`L = 0.048940441669…`**. The net equity bridge rises to **$7.347 billion**. I reran A–E from the drivers, including the small resulting changes in annual borrowing, interest and terminal cash flow. F retains zero common recovery. The compute-capex scope correction affects the interpretation of management guidance and leaves the numerical schedules intact. [Recomputed schedules](C:/Users/Dylan/projects/company-reports/PANW/PANW-20261204T205445Z-15fa/workings/03-refute-changed-schedules.md). [Independent verification script](C:/Users/Dylan/projects/company-reports/PANW/PANW-20261204T205445Z-15fa/workings/03-refute-verify.ps1).

### Changed operating balance and owner cash-flow schedules

USD billions. Each cell is **operating assets / financing debt / operating equity / FCFE**. Operating liabilities and the operating drivers retain their prior schedule values. Display rounding can affect the balance identity by a million dollars.

| Period | A | B | C | D | E |
| ---: | --- | --- | --- | --- | --- |
| 1 | 44.898/1.261/24.498/−2.969 | 44.898/1.261/24.498/−2.969 | 44.898/1.261/24.498/−2.969 | 44.898/1.261/24.498/−2.969 | 45.055/1.268/24.633/−3.183 |
| 2 | 45.613/1.195/23.224/2.290 | 45.228/1.205/23.417/1.868 | 44.629/1.216/23.636/1.128 | 44.833/1.215/23.611/1.134 | 46.022/1.211/23.535/1.602 |
| 3 | 46.671/1.127/21.899/3.360 | 45.716/1.152/22.380/2.484 | 44.335/1.174/22.819/1.169 | 42.596/1.230/23.908/−1.096 | 47.457/1.158/22.497/1.992 |
| 4 | 48.091/1.056/20.513/4.748 | 46.350/1.101/21.397/3.223 | 44.008/1.135/22.048/1.212 | 41.629/1.198/23.272/0.099 | 49.412/1.109/21.547/2.427 |
| 5 | 50.016/0.987/19.185/6.509 | 47.249/1.061/20.611/4.076 | 43.778/1.104/21.457/1.212 | 41.168/1.170/22.732/0.401 | 52.056/1.073/20.854/2.945 |
| 6 | 52.069/0.931/18.088/7.209 | 48.178/1.029/19.993/4.350 | 43.620/1.080/20.992/1.263 | 41.010/1.146/22.263/0.864 | 55.002/1.051/20.421/3.520 |
| 7 | 54.525/0.886/17.222/7.922 | 49.421/1.005/19.535/4.612 | 43.773/1.063/20.661/1.243 | 41.087/1.128/21.913/1.039 | 58.554/1.042/20.251/4.164 |
| 8 | 57.017/0.857/16.651/8.596 | 50.735/0.990/19.235/4.934 | 44.093/1.052/20.446/1.344 | 41.283/1.115/21.663/1.247 | 62.356/1.050/20.397/4.927 |
| 9 | 59.424/0.847/16.460/9.074 | 52.107/0.985/19.132/5.183 | 44.613/1.048/20.366/1.433 | 41.615/1.108/21.526/1.313 | 66.271/1.077/20.934/5.675 |
| 10 | 61.280/0.861/16.737/9.168 | 53.263/0.990/19.238/5.288 | 45.172/1.049/20.384/1.522 | 41.960/1.104/21.456/1.536 | 70.026/1.123/21.832/6.436 |
| 11 | — | — | — | — | 74.079/1.181/22.950/6.663 |
| 12 | — | — | — | — | 78.426/1.251/24.302/6.878 |
| 13 | — | — | — | — | 83.047/1.332/25.888/7.090 |
| 14 | — | — | — | — | 87.904/1.425/27.697/7.315 |
| 15 | — | — | — | — | 92.939/1.528/29.699/7.572 |
| 16 | — | — | — | — | 98.093/1.640/31.867/7.878 |
| 17 | — | — | — | — | 103.272/1.757/34.143/8.259 |
| 18 | — | — | — | — | 108.398/1.877/36.484/8.730 |
| 19 | — | — | — | — | 113.390/1.999/38.846/9.306 |
| 20 | — | — | — | — | 118.167/2.119/41.181/9.997 |

| ID | Terminal FCFE, USD bn | PV of explicit FCFE, USD bn | PV of terminal value, USD bn | Net equity bridge, USD bn |
| --- | ---: | ---: | ---: | ---: |
| A | 7.2625 | 29.0737 | 46.4119 | 7.347 |
| B | 3.9545 | 17.1277 | 25.2719 | 7.347 |
| C | 1.0312 | 3.9582 | 6.5901 | 7.347 |
| D | 0.9799 | 0.5405 | 6.2622 | 7.347 |
| E | 8.3477 | 34.0447 | 21.1369 | 7.347 |

## Final tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
| --- | --- | --- | --- | ---: |
| F1 | Assumption | The fixed operating asset schedule omitted recovery of the $73 million historical income-tax receivable disclosed in [PANW Q1 10-Q Note 14](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm). | Confirmed, applied | **+$0.09** |
| F2 | Calculation error | The [independent rebuild](C:/Users/Dylan/projects/company-reports/PANW/PANW-20261204T205445Z-15fa/workings/03-refute-recompute.ps1) reproduced original timing, cash flows, balance sheets, discounting, terminal investment and values. | Rejected | — |
| F3 | Assumption | The [paid consolidation and renewal records](https://sbcera.legistar.com/LegislationDetail.aspx?FullText=1&GUID=4D626C45-3C94-447B-946B-16ECA36B8821&ID=8086462&Options=&Search=) support distinct procurement outcomes, and the [NSA transition guidance](https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/) supports a refresh condition. | Rejected | — |
| F4 | Assumption | [IBM cutover terms](https://www.ibm.com/new/announcements/palo-alto-networks-ibm-qradar-saas) show both migration work and potential subsidies, supporting conditional captivity and the reduced terminal returns in A and B. | Rejected | — |
| F5 | Assumption | The reported deferred tax and Israeli R&D incentive assets lack support for immediate cash-equivalent treatment under [PANW Notes 14–15](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm). | Rejected | — |
| F6 | Outside discrepancy | The [Aardvark analyst review, secondary](https://research.aardvarklabs.co/research/panw/earnings/2027-fq1/panw-2027-fq1-recap), correctly identified compute-specific capex scope verified in the [CFO’s remarks](https://investors.paloaltonetworks.com/static-files/ba371128-3ec5-4f39-be80-d2ec1fc99254#page=10). | Partly confirmed, scope correction applied | $0.00 |
| F7 | Outside discrepancy | [TON618, independent valuation research](https://ton618capital.com/ton618-research/panw-q1-fy27-update/), assumes greater prepayment funding and higher marginal returns than the current filing evidence establishes for this run. | Rejected | — |
| F8 | Outside discrepancy | [MCH, secondary research using older inputs](https://www.mchanalysis.com/research/panw-research-2026.html), uses a trailing revenue and cash bridge from an earlier reporting window than the [October 10-Q](https://www.sec.gov/Archives/edgar/data/1327567/000132756726000033/panw-20261031.htm). | Rejected | — |
| F9 | Outside discrepancy | [MarketScreener, estimate aggregator](https://www.marketscreener.com/quote/stock/PALO-ALTO-NETWORKS-INC-11067980/finances/), projects materially higher income on a public data series that lacks a matched GAAP operating and nonoperating bridge. | Rejected | — |

### Workings

The independent values in this table are the original model on its original inputs. The change log and final outcome table show the result of the correction.

| Outcome | Modeled value | Your recomputed value |
| --- | ---: | ---: |
| A · Independent Platform | $98.76 | $98.76 |
| B · Segmented Procurement | $59.27 | $59.27 |
| C · Suite Displacement | $21.27 | $21.27 |
| D · Trust Rupture | $16.80 | $16.80 |
| E · Compute Breakout | $74.53 | $74.53 |
| F · Financial Restructuring | $0.00 | $0.00 |

### Consensus

Revenue and net income in USD billions. EPS in USD on 838 million shares.

| Period | Series | Revenue | Net income | EPS |
| --- | --- | ---: | ---: | ---: |
| P1 | MarketScreener, quarterly estimates rebased | $15.240 | $1.330 | $1.587 |
| P1 | Probability-weighted model | $15.383 | $0.205 | $0.245 |
| P1 | A · Independent Platform | $15.530 | $0.211 | $0.252 |
| P2 | MarketScreener, exact window | Not computable | Not computable | Not computable |
| P2 | MarketScreener diagnostic with imputed Q2 FY2029 stub | $17.413 | $2.119 | $2.528 |
| P2 | Probability-weighted model | $17.765 | $0.742 | $0.886 |
| P2 | A · Independent Platform | $18.614 | $1.016 | $1.213 |

### Gaps

USD billions, outside income less outcome A. The P2 diagnostic uses the imputed stub.

| Period | Net income gap | Basis | Scale | Margin |
| --- | ---: | --- | ---: | --- |
| P1 | +$1.119 | Not computable in full. The apparent tax difference is +$0.108 before reconciling estimate pools | −$0.004 | Not computable separately. Basis and margin together are +$1.123 |
| P2 exact | Not computable | Not computable | Not computable | Not computable |
| P2 imputed diagnostic | +$1.103 | Not computable | −$0.066 | Not computable separately. Basis and margin together are +$1.168 |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
| --- | ---: | ---: | ---: | ---: |
| A | $118.10 | $84.91 | $97.90 | $96.20 |
| B | $69.96 | $51.67 | $58.73 | $57.17 |
| C | $23.51 | $19.63 | $21.13 | $17.10 |
| D | $18.80 | $15.37 | $16.65 | $6.59 |
| E | $87.98 | $64.31 | $73.82 | $83.94 |

### Outcome table

| ID | Name | Probability | Per-share value |
| --- | --- | ---: | ---: |
| A | Independent Platform | 0.45 | $98.85 |
| B | Segmented Procurement | 0.25 | $59.36 |
| C | Suite Displacement | 0.20 | $21.35 |
| D | Trust Rupture | 0.04 | $16.89 |
| E | Compute Breakout | 0.05 | $74.62 |
| F | Financial Restructuring | 0.01 | $0.00 |

**Weighted fair value: $68.00 per share.** The probabilities sum to **1.000000000** and the weighted sum from the printed values is **$67.9991**. The JSON was checked against the table and the change log.

### Change log

| Finding | ID | Probability before → after | Value before → after |
| --- | --- | --- | --- |
| F1 | A | 0.45 → 0.45 | $98.76 → $98.85 |
| F1 | B | 0.25 → 0.25 | $59.27 → $59.36 |
| F1 | C | 0.20 → 0.20 | $21.27 → $21.35 |
| F1 | D | 0.04 → 0.04 | $16.80 → $16.89 |
| F1 | E | 0.05 → 0.05 | $74.53 → $74.62 |

```json
[
  {"name": "Independent Platform", "probability": 0.45, "fair_value": 98.85},
  {"name": "Segmented Procurement", "probability": 0.25, "fair_value": 59.36},
  {"name": "Suite Displacement", "probability": 0.20, "fair_value": 21.35},
  {"name": "Trust Rupture", "probability": 0.04, "fair_value": 16.89},
  {"name": "Compute Breakout", "probability": 0.05, "fair_value": 74.62},
  {"name": "Financial Restructuring", "probability": 0.01, "fair_value": 0.00}
]
```