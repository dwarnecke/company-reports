# IonQ refutation | December 4, 2026

**Corrected probability-weighted fair value is $2.25 per share, down from $2.47.** The audit reproduced all five original values before applying three corrections. Two concern the opening balance sheet and the cash flows it supports. The third removes Compute Platform’s terminal return premium. The five operating paths, probabilities and revenue forecasts retain their original inputs.

## Findings

**F1 — Opening working capital included nonoperating assets and an acquisition payable.** IonQ’s Q3 filing places $71.598 million of traded strategic investments and $14.126 million of accrued interest on securities inside prepaid expenses and other current assets. The model included the strategic holdings in operating working capital while also assigning them value in excess assets. The same roll-forward included securities interest in operating working capital even though the forecast excluded investment income. Note 9 also identifies $3.142 million of current and $0.842 million of noncurrent acquisition consideration liabilities. Separating those amounts reduces September operating working capital by **$82.582 million**, from **$69.905 million to −$12.677 million**. Applying the same classification to the provisional December bridge reduces opening operating working capital from **$86.000 million to $3.418 million**. Crediting accrued interest and deducting both acquisition claims increases net excess assets by **$10.142 million**, from **$3,395.125 million to $3,405.267 million**. This retains the model’s valuation-date cash-use estimate and the $125 million realization estimate for strategic holdings. [IonQ Q3 2026 Form 10-Q, Notes 2, 5 and 9](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

**F2 — The opening balance omitted prepaid research, spares and refundable capex assistance.** Note 9 identifies **$117.354 million** of long-term prepaid research, **$10.431 million** of long-term materials and spares, and a **$19.778 million** noncurrent refundable investment tax credit receivable. Together they add **$147.563 million** to operating capital. The Chicago and Cambridge research agreements were prepaid in shares, and the two arrangements contributed **$3.6 million** of Q3 research expense as services were received. The forecast already expenses research, so the corrected cash-flow schedule releases the long-term prepaid asset at **$14.4 million annually from P2**, capped at its remaining balance. The current prepaid amount stays in working capital. The spares balance remains in use, and I model collection of the capex credit in P2. The recorded assets and Q3 expense are sourced. The release and collection dates are judgments. With F1 and F2, invested capital is **$5,493.951 million** and `L` is **1.73838463%**, using the same **$95.506 million** of funded debt and finance leases. [IonQ Q3 2026 Form 10-Q, Note 2 research arrangements and Section 48D policy, Notes 9, 13 and 20](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

**F3 — Compute Platform’s 14% terminal return lacked a durable moat.** Horizon’s filed contract supports real installation and service work. Horizon owns its inputs and results, the IonQ operating license applies during the contract term, and Horizon’s own platform is designed for portability across hardware. The original PIPE side letter connected financing and a prospective commercial agreement, and the parties later waived entry into that agreement as a financing condition. The $35 million order therefore informs system economics, with limited evidence for recurring dependence on IonQ. Cadence’s illustrative 23.66% historical operating return reproduces from its filings. Its design-tool franchise does not establish that IonQ can protect the returns on new capital beyond P20. Compute Platform can retain repeat sales and its **16.9%** ending operating margin under this evidence. Its terminal return on new capital moves to **9.70%**, lifting reinvestment from **25.00% to 36.08% of terminal NOPAT**. [Horizon Form F-1, commercial relationships and Triple Alpha](https://www.sec.gov/Archives/edgar/data/2088256/000121390026044735/ea0285766-f1_horizon.htm), [Horizon Quantum Systems Agreement, §§3.2–3.4](https://www.sec.gov/Archives/edgar/data/2088256/000121390026043585/ea028503801ex4-15.htm), [Horizon post-effective amendment, PIPE side letter and system agreement](https://www.sec.gov/Archives/edgar/data/2088256/000121390026043627/ea0284873-posam1_horizon.htm), [Cadence FY2025 Form 10-K, balance sheets and operating statements](https://www.sec.gov/Archives/edgar/data/813672/000081367226000016/cdns-20251231.htm)

### Challenges that did not justify a change

- **The outcomes describe distinct causes.** A and B separate successful IonQ commercialization from useful quantum computing with competitive supplier economics. A rival architecture leaving IonQ with a smaller specialist business belongs in B. C and E separate continued ownership of a viable qualified foundry from a solvent exit after anchor or merchant-customer loss. D starts with the failure of financing and ends in a recovery waterfall. DARPA’s competing architectures and SkyWater’s finite Infineon volume protection support these distinctions. The reviewed filings and releases supplied no basis for moving probability between them. I found no post-valuation filing or release affecting an outcome through the audit cutoff, which was on the same date as the valuation. [DARPA, QBI final-stage participants and evaluation objective](https://www.darpa.mil/news/2026/four-more-teams-enter-quantum-benchmarking-initiative-final-stage), [SkyWater FY2025 Form 10-K, Fab 25 supply agreement and customer concentrations](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000009/skyt-20251228.htm), [IonQ EDGAR filing index](https://www.sec.gov/edgar/browse/?CIK=0001824920), [IonQ release archive](https://investors.ionq.com/news/)
- **Margins depend on the operating paths.** From P5 to P10, each added dollar of revenue earns approximately **$0.30 of incremental EBIT in A** and **$0.34 in B**, including fixed-cost absorption and slower growth in overhead. C’s **$0.94** and E’s **$1.13** reflect reductions in existing research and central costs, with E also shedding the foundry. These are transition-period changes in EBIT, distinct from the last-year margins carried forward. The public record supports the availability of those restructuring levers. It leaves their execution and savings uncertain. I kept the operating cost forecasts and reran every pre-fade sensitivity. [IonQ Q3 Form 10-Q, Note 22 and operating expense MD&A](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm), [SkyWater FY2025 Form 10-K, segment results and cost of revenue](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000009/skyt-20251228.htm)
- **Funding and operating risks remain.** The fixed share count and owner funding of shortfalls are valuation conventions. The filing establishes cash balances and financing history, with future capital access still uncertain. The **$114.8 million** of contingent commitments to purchase QCaaS is a cash risk, but exercise timing, expected usage and the amount incremental to forecast service costs were unavailable. The warrant-heavy GAAP results likewise provide no basis for adding back SBC or substituting reported operating cash flow for owner cash flow. [IonQ Q3 Form 10-Q, cash flow statement, Notes 12, 14 and 17, and liquidity MD&A](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

## Corrections and recheck

The calculation rebuilt the forecasts from the unit, price, expense and capital drivers without executing the original DCF or using its schedules as inputs. The latest verifiable official nominal Treasury observation was **5.08% on December 3**, confirmed in the December 4 H.15 release. Damodaran’s December 1 adjusted-payout premium was **4.62%**, so **`r = 9.70%`**. The share bridge independently adds 462.881896 million issued shares, 29.5 million prefunded warrants and 29.658255 million expected employee equivalents to **522.040151 million**. The latest exact exercise and vesting roll-forward remained unavailable. Filed trailing revenue and parent net income also reproduce at **$380.439 million** and **$255.242 million**, respectively. [Federal Reserve H.15, December 4 release, nominal 10-year row and Treasury source note](https://www.federalreserve.gov/releases/h15/), [Damodaran, December 1 implied ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), [IonQ November 13 Form 424B7, S-1 and S-9](https://www.sec.gov/Archives/edgar/data/1824920/000119312526461012/ionq-20261113.htm), [IonQ Q3 Form 10-Q, statements of operations and Notes 17 and 23](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

The P1 rebuild starts from **$191.451 million** for Q4 before applying the model’s usage-yield calibration, calculated as the **$510 million** guidance midpoint less **$318.549 million** filed through September. The latest quarter was **$173.831 million**. The model then uses **27/92** of Q4 plus **338/365** of its separate FY2027 build to reach **$797.124 million**. Six FY2027 system equivalents are a model input. Management gave no FY2027 unit guidance in the November Q&A. P5 and P10 revenue gaps against research are **−1.13% and −5.56% for A**, **−0.53% and −4.25% for B**, **−0.25% and −0.35% for C**, and **−0.24% and −0.09% for E**. Each passes the 25% test. [IonQ Q3 earnings release, FY2026 outlook and financial statements](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449779/ionq-ex99_1.htm), [IonQ November 5 earnings call, FactSet transcript, pp. 17 and 20–21](https://s28.q4cdn.com/828571518/files/content_files/CORRECTED-TRANSCRIPT-IonQ-Inc-IONQ-US-Q3-2026-Earnings-Call-5-November-2026-430-PM-ET.pdf)

Owner cash flow was rebuilt as common net income plus D&A, less investment, plus net borrowing. Discount factors were generated by repeated decimal multiplication. All annual operating balances reconciled before rounding. With `g = 3.50%` and revised `R = 9.70%` for A, terminal investment is **$783.609 million** on **$2,171.717 million** of NOPAT. The same calculation gives **$14.987 million for B**, **$9.369 million for C**, and **$40.054 million for E**. The original A investment of $542.929 million also reproduces using the original 14% return. D’s **$1,100 million** of estimated realizations less **$1,180 million** of claims yields **−$0.1058** per share discounted from P4, and zero for common after the floor.

### Changed cash-flow and financing schedules

Each cell shows **owner cash flow / PV of owner cash flow / ending funded debt / ending book equity** in USD millions. Revenue, EBIT and D&A retain their original forecasts. The [full corrected schedules](C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261204T205444Z-9fd0/workings/03-refute-changed-schedules.md) show net income, capex, working capital, other investment, borrowing and operating assets for each period.

| Period | A | B | C | E |
|---:|---|---|---|---|
| 1 | −1343.6 / −1224.8 / 95.4 / 6430.2 | −1343.6 / −1224.8 / 95.4 / 6430.2 | −1343.6 / −1224.8 / 95.4 / 6430.2 | −1343.6 / −1224.8 / 95.4 / 6430.2 |
| 2 | −1147.4 / −953.5 / 94.8 / 6394.1 | −1039.3 / −863.7 / 94.0 / 6349.4 | −945.4 / −785.6 / 93.6 / 6328.0 | −934.1 / −776.2 / 93.4 / 6315.1 |
| 3 | −1088.5 / −824.6 / 96.4 / 6488.1 | −822.4 / −622.9 / 93.2 / 6308.3 | −593.1 / −449.3 / 91.7 / 6220.9 | −565.3 / −428.2 / 91.0 / 6181.2 |
| 4 | −990.4 / −683.9 / 98.7 / 6618.5 | −597.3 / −412.5 / 92.0 / 6239.6 | −309.1 / −213.4 / 89.0 / 6066.6 | 144.7 / 99.9 / 81.2 / 4138.0 |
| 5 | −915.8 / −576.5 / 103.6 / 6896.6 | −394.6 / −248.4 / 91.4 / 6203.3 | −118.4 / −74.5 / 86.5 / 5927.5 | 49.1 / 30.9 / 79.7 / 4054.2 |
| 6 | −847.1 / −486.1 / 110.7 / 7296.8 | −304.6 / −174.8 / 91.0 / 6182.7 | −56.7 / −32.5 / 84.7 / 5824.2 | 87.8 / 50.4 / 78.4 / 3980.1 |
| 7 | −672.9 / −352.0 / 120.2 / 7832.8 | −220.3 / −115.2 / 91.3 / 6197.8 | −4.7 / −2.5 / 83.2 / 5740.7 | 122.6 / 64.1 / 77.2 / 3915.1 |
| 8 | −489.6 / −233.5 / 132.1 / 8503.7 | −130.2 / −62.1 / 92.0 / 6241.0 | 29.6 / 14.1 / 82.1 / 5679.0 | 143.7 / 68.5 / 76.3 / 3862.2 |
| 9 | −262.3 / −114.0 / 145.1 / 9238.2 | −9.4 / −4.1 / 93.1 / 6302.4 | 46.7 / 20.3 / 81.3 / 5632.4 | 154.6 / 67.2 / 75.5 / 3818.9 |
| 10 | −50.5 / −20.0 / 160.2 / 10091.1 | 21.5 / 8.5 / 93.4 / 6316.6 | 13.6 / 5.4 / 81.4 / 5641.3 | 91.6 / 36.3 / 76.2 / 3856.9 |
| 11 | 204.5 / 73.9 / 174.4 / 10894.5 | — | — | — |
| 12 | 492.6 / 162.2 / 188.4 / 11688.2 | — | — | — |
| 13 | 769.7 / 231.0 / 202.3 / 12470.9 | — | — | — |
| 14 | 987.4 / 270.1 / 215.4 / 13215.9 | — | — | — |
| 15 | 1194.3 / 297.9 / 227.5 / 13900.3 | — | — | — |
| 16 | 1336.9 / 303.9 / 238.7 / 14528.1 | — | — | — |
| 17 | 1450.2 / 300.6 / 248.8 / 15103.7 | — | — | — |
| 18 | 1532.1 / 289.4 / 258.2 / 15633.7 | — | — | — |
| 19 | 1589.8 / 273.8 / 267.0 / 16129.8 | — | — | — |
| 20 | 1315.5 / 206.5 / 280.2 / 16873.8 | — | — | — |

| ID | Terminal NOPAT | Terminal investment | Terminal owner CF | PV explicit CF | PV terminal | Net excess assets | Unfloored equity |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 2,171.72 | 783.61 | 1,334.12 | −3,059.40 | 3,378.09 | 3,405.27 | 3,723.95 |
| B | 41.54 | 14.99 | 12.46 | −3,719.83 | 79.64 | 3,405.27 | −234.93 |
| C | 25.96 | 9.37 | 8.31 | −2,742.71 | 53.12 | 3,405.27 | 715.67 |
| E | 111.01 | 40.05 | 65.20 | −2,011.91 | 416.68 | 3,405.27 | 1,810.04 |

## Outside views and consensus basis

I reviewed outside estimates after recording the independent findings and recomputing the corrected cases. The source ranking, from strongest to weakest for this audit, was:

1. **Primary filings and contracts.** IonQ establishes the accounting and capitalization. The Horizon buyer’s filings establish what the system agreement actually secures. These sources settled the balance-sheet and moat findings. [IonQ Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm), [Horizon systems agreement](https://www.sec.gov/Archives/edgar/data/2088256/000121390026043585/ea028503801ex4-15.htm)
2. **Professional research and first-hand sell-side questions.** Gartner’s November vendor assessment addresses market position. The accessible summary supplies no cash-flow or capital-return forecast. In the November earnings Q&A, Rosenblatt pressed on system price and volume, and StoneX and Craig-Hallum pressed on production capacity and timing. Management discussed demand and production options, with unit guidance still unavailable. Full broker models with cash-flow basis, diluted shares, forecast horizon and discount rate were unavailable for a like-for-like valuation comparison. [Gartner, November 2026 Emerging Market Quadrant summary](https://ionq.com/gartner-quantum-computing), [IonQ Q3 earnings call, FactSet transcript, pp. 17 and 20–21](https://s28.q4cdn.com/828571518/files/content_files/CORRECTED-TRANSCRIPT-IonQ-Inc-IONQ-US-Q3-2026-Earnings-Call-5-November-2026-430-PM-ET.pdf)
3. **Estimate aggregators.** MarketScreener publishes the common-dollar income statement lines needed for a diagnostic. Stock Analysis explicitly labels its published EPS as adjusted, so that EPS series has a different basis from this run’s common net income. The sources do not give a common valuation horizon or discount rate. [MarketScreener, IonQ projected annual and quarterly income statements](https://www.marketscreener.com/quote/stock/IONQ-INC-117182090/finances/), [Stock Analysis, IonQ forecast methodology and adjusted EPS note](https://stockanalysis.com/stocks/ionq/forecast/)
4. **News and AI summaries.** The Cantor coverage recap is secondary reporting of a broker view. Walnut reproduces Yahoo estimates and provides no line-level accounting bridge. They identified questions about foundry mix and the near-term forecast. The filed segment reconciliation and management’s capacity disclosures supplied the evidence used to settle those questions. [Yahoo Finance, November 9 Cantor coverage recap](https://finance.yahoo.com/markets/stocks/articles/cantor-fitzgerald-cut-ionq-target-212131793.html), [Walnut, IonQ forecast and source note](https://walnutinvest.com/stocks/ionq/forecast)

The MarketScreener snapshot retrieved December 4 gives revenue, EBIT, EBT and net income of **$191.9m, −$332.1m, −$388.7m and −$349.2m** for Q4 2026, **$874.1m, −$1,341m, −$1,441m and −$1,380m** for FY2027, and **$1,137m, −$1,297m, −$1,443m and −$1,351m** for FY2028. P1 uses **27/92 of Q4 2026 plus 338/365 of FY2027**. P2 uses **27/365 of FY2027 plus 339/366 of FY2028**. Daily prorating follows the model’s calendar convention. The provider’s quarterly and annual forecasts are separate aggregates, so I used its displayed Q4 2026 estimate and the displayed annual FY2027–28 series. EPS is rebased by dividing the rebased net income by the model’s **522.040151 million shares**. Period earnings on an all-outcome weighted basis are unavailable because D has a recovery waterfall. The weighted comparison conditions on A, B, C and E and divides their weighted earnings by **0.95**. This normalization is confined to the consensus comparison. [MarketScreener, IonQ projected income statements](https://www.marketscreener.com/quote/stock/IONQ-INC-117182090/finances/)

The gap uses **consensus minus C**, the most likely outcome. The aggregate basis bridge is observable from EBIT, EBT and net income. In P1, financing and other pre-tax items are **−$109.21 million** outside versus **−$7.40 million** in C, and tax and NCI effects are **+$68.08 million** versus **−$2.39 million**. In P2 the pairs are **−$142.63 million versus −$7.39 million**, and **+$89.73 million versus −$2.51 million**. Individual forecast warrant marks, investment income, tax and NCI allocations are **not computable** from the aggregate source. Scale applies C’s net margin to the revenue difference. Margin is the balancing residual. The larger P2 revenue and loss estimates identify a different near-term operating path. Published estimates alone give no primary evidence of the additional signed sales or associated spending required to adopt it. [MarketScreener, projected EBIT, EBT and net income rows](https://www.marketscreener.com/quote/stock/IONQ-INC-117182090/finances/), [IonQ Q3 Form 10-Q, Note 16 backlog definitions and operating expense MD&A](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm)

## Findings table

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| F1 | Calculation error | Operating working capital included traded strategic investments, investment interest and acquisition consideration in the account aggregates. [IonQ Q3 Form 10-Q, Notes 2, 5 and 9](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) | Confirmed, applied | −$0.0806 |
| F2 | Calculation error | The opening operating balances omitted long-term prepaid research, spares and refundable capex assistance, with cash timing estimated from the filing. [IonQ Q3 Form 10-Q, Notes 2 and 9](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm) | Confirmed, applied | +$0.1082 |
| F3 | Assumption | Horizon’s licensed system and portable workflow provide insufficient protection for A’s 14% terminal return under the moat rule. [Horizon agreement, §§3.2–3.4, and F-1 product description](https://www.sec.gov/Archives/edgar/data/2088256/000121390026043585/ea028503801ex4-15.htm) | Confirmed, applied | −$0.2434 |
| F4 | Assumption | Rival-led adoption fits B and finite foundry anchor protection supports the existing C/E split, so the proposed missing alternatives add no distinct path. [DARPA QBI](https://www.darpa.mil/news/2026/four-more-teams-enter-quantum-benchmarking-initiative-final-stage), [SkyWater FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1819974/000181997426000009/skyt-20251228.htm) | Rejected | — |
| F5 | Outside discrepancy | The MarketScreener estimate aggregator shows higher rebased revenue and larger losses than C, with no primary support for adopting its near-term operating path. [MarketScreener projected income statements](https://www.marketscreener.com/quote/stock/IONQ-INC-117182090/finances/) | Rejected | — |
| F6 | Outside discrepancy | Direct sell-side questions in the FactSet earnings transcript challenge the delivery assumptions, and management’s answers supply no FY2027 unit count that replaces the forecast. [FactSet transcript, pp. 17 and 20–21](https://s28.q4cdn.com/828571518/files/content_files/CORRECTED-TRANSCRIPT-IonQ-Inc-IONQ-US-Q3-2026-Earnings-Call-5-November-2026-430-PM-ET.pdf) | Rejected | — |
| F7 | Outside discrepancy | Stock Analysis, an estimate aggregator, labels its EPS forecasts adjusted, so those EPS values cannot settle a gap in common-dollar net income. [Stock Analysis forecast and basis note](https://stockanalysis.com/stocks/ionq/forecast/) | Rejected | — |

## Workings

Values are USD per share. The recomputation column reproduces the original inputs first, then shows the corrected result.

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| A — Compute Platform | $8.3075 | $8.3075 before corrections → $7.1335 |
| B — Competitive Compute | $0.0000 | $0.0000 → $0.0000, unfloored −$0.4923 → −$0.4500 |
| C — Specialty Foundry | $1.3286 | $1.3286 → $1.3709 |
| E — Foundry Separation | $3.4250 | $3.4250 → $3.4672 |
| D — Capital Restructuring | $0.0000 | $0.0000 → $0.0000, unfloored −$0.1058 in both runs |

## Consensus

Revenue and net income are USD millions. EPS uses the same share count throughout.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1 | MarketScreener, rebased | 865.76 | −1,380.40 | −$2.6442 |
| P1 | Probability-weighted continuing model | 797.12 | −1,350.08 | −$2.5862 |
| P1 | C — most likely | 797.12 | −1,350.08 | −$2.5862 |
| P2 | MarketScreener, rebased | 1,117.78 | −1,353.42 | −$2.5926 |
| P2 | Probability-weighted continuing model | 917.75 | −1,099.28 | −$2.1057 |
| P2 | C — most likely | 835.99 | −1,047.56 | −$2.0067 |

## Gaps

USD millions. The margin residual absorbs rounding at the displayed precision.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | −30.32 | −31.34 | −116.25 | +117.27 |
| P2 | −305.86 | −43.00 | −353.11 | +90.25 |

## Sensitivities

USD per share after the equity floor. The held ratios use P15 for A and P8 for B, C and E. C’s early funding losses explain why a higher rate increases its value over this interval.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $9.66 | $5.29 | $7.04 | $7.88 |
| B | $0.00 | $0.00 | $0.00 | $0.00 |
| C | $1.29 | $1.45 | $1.37 | $0.94 |
| E | $3.62 | $3.36 | $3.46 | $3.32 |

The [independent valuation check](C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261204T205444Z-9fd0/workings/03-refute-verify.ps1) and [consensus bridge](C:/Users/Dylan/projects/company-reports/IONQ/IONQ-20261204T205444Z-9fd0/workings/03-refute-consensus.ps1) ran successfully. Probabilities sum to **1.00**. Unrounded outcomes give **$2.25323835** and the printed outcomes give **$2.2525**, both **$2.25** to the cent. The JSON parsed with the required fields and matched the printed table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Compute Platform | 0.20 | $7.13 |
| B | Competitive Compute | 0.30 | $0.00 |
| C | Specialty Foundry | 0.35 | $1.37 |
| E | Foundry Separation | 0.10 | $3.47 |
| D | Capital Restructuring | 0.05 | $0.00 |

**Weighted fair value per share is $2.25.**

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1 | A | 0.20 → 0.20 | $8.31 → $8.18 |
| F1 | B | 0.30 → 0.30 | $0.00 → $0.00, unfloored −$0.49 → −$0.62 |
| F1 | C | 0.35 → 0.35 | $1.33 → $1.20 |
| F1 | E | 0.10 → 0.10 | $3.42 → $3.30 |
| F2 | A | 0.20 → 0.20 | $8.18 → $8.35 |
| F2 | B | 0.30 → 0.30 | $0.00 → $0.00, unfloored −$0.62 → −$0.45 |
| F2 | C | 0.35 → 0.35 | $1.20 → $1.37 |
| F2 | E | 0.10 → 0.10 | $3.30 → $3.47 |
| F3 | A | 0.20 → 0.20 | $8.35 → $7.13 |

```json
[
  {"name": "Compute Platform", "probability": 0.20, "fair_value": 7.13},
  {"name": "Competitive Compute", "probability": 0.30, "fair_value": 0.00},
  {"name": "Specialty Foundry", "probability": 0.35, "fair_value": 1.37},
  {"name": "Foundry Separation", "probability": 0.10, "fair_value": 3.47},
  {"name": "Capital Restructuring", "probability": 0.05, "fair_value": 0.00}
]
```