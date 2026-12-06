# CRM model stage — Salesforce, Inc.

**Valuation date:** 2026-10-27. **Units:** USD millions except per-share amounts. **Discount rate:** 9.19%. **Diluted shares:** 824 million, held constant. No market quote, consensus estimate, analyst target or reverse DCF entered the model.

## Findings

The probability-weighted scenario value is **$206.43 per share**. This is a scenario value, not a statistical expectation.

| Outcome | Probability | Per-share value |
|---|---:|---:|
| O1 Agentic Platform | 28% | **$320.16** |
| O2 Installed Compounder | 44% | **$184.21** |
| O3 Acquisition Treadmill | 16% | **$168.94** |
| O4 Workflow Displacement | 11% | **$76.63** |
| O5 Solvency Break | 1% | **$26.91** |

No outcome or probability changed. Three model findings require emphasis:

1. Once strategic-investment gains are removed, working capital is normalized, Braze is counted as reinvestment and acquired-intangible amortization fades, modeled owner-cash margins are below the broad ranges assigned in the weigh stage. I kept the outcomes and probabilities and used the explicit schedules.

2. O1’s partition rule requires at least 7% acquisition-adjusted growth through P10. To bring P10 growth within two percentage points of terminal growth, O1 therefore uses a high **5% terminal growth rate**. It lies near the upper end of CBO’s 2.7%–5.1% 2036 nominal-GDP uncertainty interval and creates substantial terminal-value sensitivity.

3. Accounting-derived terminal returns on incremental capital are much higher than Salesforce’s approximately 15.6% FY2025–FY2026 incremental return. The structural switching-cost moat is the only research-stage moat supporting returns above `r`; the difference is a major limitation, especially because internally developed software, R&D and customer acquisition are largely expensed rather than capitalized.

The reproducible PowerShell model is [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CRM-20261028T021547Z-b6b8/model_calc.ps1). Its decimal test returned `1.2 + 3.4 = 4.6`; probabilities summed to `1.000000000`.

## Timing and period-1 construction

Each period ends on the following date:

| Period | End date |
|---|---|
| P1 | 2027-10-27 |
| P2 | 2028-10-27 |
| P3 | 2029-10-27 |
| P4 | 2030-10-27 |
| P5 | 2031-10-27 |
| P6 | 2032-10-27 |
| P7 | 2033-10-27 |
| P8 | 2034-10-27 |
| P9 | 2035-10-27 |
| P10 | 2036-10-27 |

Only cash flows after 2026-10-27 are valued. P1 contains:

- Four remaining days of Q3 FY2027, using 4/92 of the $11.46 billion guidance midpoint.
- Guided Q4 FY2027 revenue of $12.312 billion, derived as $46.250 billion full-year guidance less $22.478 billion reported H1 revenue and $11.460 billion Q3 guidance.
- Outcome-specific estimates for Q1, Q2 and 88/92 of Q3 FY2028.

| ID | Remaining Q3 FY27 | Q4 FY27 | Q1 FY28 | Q2 FY28 | Q3 FY28 through 10/27 | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 498.3 | 12,312.0 | 11,679.5 | 11,859.2 | 12,398.2 | **48,747.1** |
| O2 | 498.3 | 12,312.0 | 11,083.9 | 11,254.4 | 11,766.0 | **46,914.5** |
| O3 | 498.3 | 12,312.0 | 11,283.5 | 11,457.1 | 11,977.8 | **47,528.6** |
| O4 | 498.3 | 12,312.0 | 10,561.1 | 10,723.6 | 11,211.0 | **45,306.0** |
| O5 | 498.3 | 12,312.0 | 10,334.7 | 10,493.7 | 10,970.7 | **44,609.4** |

The FY2028 quarterly allocation is a `J`: 32.5%, 33.0% and 34.5% of the remaining P1 revenue were assigned to Q1, Q2 and the included portion of Q3, respectively, reflecting Salesforce’s historical back-end seasonality.

## Valuation-date assets and financing

The latest filed balance sheet is 2026-07-31. Cash flows from August 1 through October 27 are already past and are included in the valuation-date asset bridge rather than P1.

| Valuation-date excess-asset bridge | Amount | Classification |
|---|---:|---|
| July cash and marketable securities | 11,403 | Sourced fact [M2] |
| Estimated Aug. 1–Oct. 27 FCF | 2,500 | Judgment; FY2027 implied H2 FCF was $7,396 |
| Contentful and Fin cash consideration | (5,100) | Sourced commitments subsequently closed [M2][M7] |
| Estimated dividend paid | (364) | Derived from latest quarterly payment |
| Estimated liquid assets at valuation date | **8,439** | Derived |
| Minimum operating cash | (5,000) | Judgment from historical liquidity and current scale |
| Excess liquid assets | **3,439** | Derived |
| Strategic investments at July carrying amount | 11,324 | Sourced fact; measurement-alternative valuation uncertainty remains [M2] |
| Total excess assets added to equity | **14,763** | Derived |

Consideration for Loops, Listen Labs, m3ter and other small post-July acquisitions was not disclosed. Their omission may overstate excess assets.

Debt remains **$39.5 billion** with zero net borrowing in O1–O4. Contractual coupon-weighting produces approximately **$1.825 billion annual interest expense**. Because owner cash is after interest, debt is not separately subtracted from equity value. All operating outcomes assume refinancing at the existing aggregate cost without changing principal. [M2, Note 8]

Braze’s approximately $5.66 billion enterprise value is deducted as P1 “other reinvestment” in every path on the judgment that the signed transaction closes during FY2028. O3 then continues acquisitions at 5% of revenue. Acquisition spending is not financed separately in the model; it reduces owner cash. No operating outcome requires incremental owner funding because modeled owner cash remains positive.

The 824 million research-stage diluted share count is held constant. Q3 guidance used 827 million diluted shares and excluded final ASR settlement effects, so the unresolved settlement remains a limitation. [M3, guidance footnote 5]

## Historical assumption basis

Working-capital investment is the negative of the combined cash-flow-statement changes in receivables, capitalized contract costs, prepaid/other assets, payables/other liabilities, leases and unearned revenue.

| Period | Revenue | GAAP op. margin | NI margin | D&A/revenue | Capex/revenue | WC investment | WC/revenue | WC/incremental revenue | SBC/revenue |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| FY2022 | 26,492 | 2.1% | 5.5% | 12.4% | 2.7% | 1,658 | 6.3% | 31.6% | 10.5% |
| FY2023 | 31,352 | 3.3% | 0.7% | 12.1% | 2.5% | 2,069 | 6.6% | 42.6% | 10.5% |
| FY2024 | 34,857 | 14.4% | 11.9% | 11.4% | 2.1% | 2,850 | 8.2% | 81.3% | 8.0% |
| FY2025 | 37,895 | 19.0% | 16.4% | 9.2% | 1.7% | 1,981 | 5.2% | 65.2% | 8.4% |
| FY2026 | 41,525 | 20.1% | 18.0% | 8.7% | 1.4% | 781 | 1.9% | 21.5% | 8.5% |
| TTM July 2026 | 43,938 | 19.9% | 22.0% | 8.9% | 1.4% | **(465)** | (1.1%) | (19.3%) | 8.3% |

The TTM NI margin includes the strategic-investment gain and is not used directly. Normalized TTM owner cash remains:

`($9,662 − $4,245 × (1 − 23.5%)) + $3,922 − $596 − (−$465) = $10,205.575`

or 23.23% of revenue. The forecast instead sets investment gains and income on excess assets to zero.

## Assumption register

| Assumption | Definition and period | Value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Segment baseline | TTM revenue allocated using Q2 product mix | Apps $27,880; Data/headless $14,022; services $2,036 | All | Q2 Apps $7,193, Data/headless $3,618 and services $525; derived scaling to $43,938 TTM [M2, MD&A “Subscription and Support Revenues by Service Offering”] |
| FY2027 revenue | Company guidance | $46.1–$46.4B | P1 anchor | Includes over three Informatica points and $200M Contentful/Fin [M3] |
| Latest annualized revenue | Q2 revenue × 4 | $45.380B | P1 comparison | Q2 revenue $11.345B [M2] |
| Operating margin | GAAP after SBC and amortization | Scenario schedules | All | FY2026 20.1%, Q2 FY2027 20.5%, FY2027 guidance 20.1% [M1][M2][M3] |
| SBC | Expense memorandum; never added back | 7%–9.5% of revenue | All | FY2027 guidance 9.0%; FY2022–FY2026 8.0%–10.5% [M1][M3][M4] |
| Tax | Tax on operating income less interest | 22.3% P1; 22% thereafter | O1–O4 | FY2027 guidance 22.3%; Q2 effective rate 23% [M2][M3] |
| Interest | Constant debt × current weighted coupons | $1,825 annually | All pre-default | $39.5B debt and filed coupon schedule [M2, Note 8] |
| D&A | Acquired amortization fades through P10 | 8%–9% P1; 2.2%–7% P10 | All | Filed intangible-amortization schedule declines from $1.499B in FY2028 to $497M in FY2031, plus $1.354B thereafter [M2, Note 7] |
| Capex | Cash capital expenditures/revenue | 1.0%–1.8% | All | FY2027 guidance approximately 1.5%; FY2022–FY2026 1.4%–2.7% [M1][M3][M4] |
| Working capital | Coefficient × annual revenue change | 45% O1/O2; 50% O3; 30% O4/O5 | All | Historical incremental-revenue ratios 21.5%–81.3%; TTM release is not perpetuated |
| Braze | P1 other reinvestment | $5,660 | All | Signed transaction at approximately $5.66B enterprise value; exact net cash consideration unavailable [M6] |
| Continuing M&A | Cash acquisitions/revenue | 5% from P2 | O3 | Required to represent the treadmill mechanism; historical FY2026 acquisition outflow was $9.268B [M1] |
| Minimum operating cash | Cash retained inside operations | $5,000 | All | Judgment from $9.6B–$14.0B historical liquid balances and current scale |
| Excess assets | Excess liquid assets plus strategic investments | $14,763 | All | Derived valuation-date bridge; privately held carrying values and unfiled post-July spending create uncertainty |
| Terminal growth | P11 perpetual growth | O1 5%; O2 3%; O3 2.5%; O4 0% | O1–O4 | CBO 2036 nominal-GDP uncertainty interval 2.7%–5.1%; Fed long-run real GDP and inflation medians are each 2% [M8] |
| Terminal recovery | Common recovery after P4 default | $0 | O5 | Judgment: $39.5B debt has priority; common recovery is unsupported |
| Hurdle | Common-equity discount rate | 9.19% | All | Research-stage Treasury plus implied ERP |
| Shares | Constant diluted count | 824 million | All | Research count; no buyback accretion and no new shares |
| Structural moat | Barrier supporting terminal excess returns | Switching costs only | O1/O2 | Research-stage competitive-advantage conclusion |

## Period-1 comparisons

The “target or contract” column records the Braze agreement because it is the only signed item expected to affect P1 cash materially. It supplied no period-1 revenue target.

### O1 Agentic Platform

| Metric | O1 P1 | FY2027 guidance | Q2 annualized run rate | P1 target or contract |
|---|---:|---:|---:|---|
| Revenue | **48,747** | 46,100–46,400 | 45,380 | Braze: $5,660 reinvestment; no revenue target |
| GAAP operating margin | 20.8% | 20.1% | 20.5% | None |
| Capex | 829 / 1.7% | About 1.5% | 684 / 1.5% | None |
| D&A | 3,997 / 8.2% | Not given | 3,864 / 8.5% | None |
| Tax rate | 22.3% | 22.3% | 23.0% | None |

Revenue is 5.4% above the FY2027 midpoint because P1 extends almost nine months beyond that fiscal year and assumes the agentic mechanism begins scaling. It is only 7.4% above the Q2 annualized run rate. Capex is 13% above guidance as AI/data infrastructure investment increases.

### O2 Installed Compounder

| Metric | O2 P1 | FY2027 guidance | Q2 annualized run rate | P1 target or contract |
|---|---:|---:|---:|---|
| Revenue | **46,915** | 46,100–46,400 | 45,380 | Braze: $5,660 reinvestment; no revenue target |
| GAAP operating margin | 20.5% | 20.1% | 20.5% | None |
| Capex | 704 / 1.5% | About 1.5% | 684 / 1.5% | None |
| D&A | 3,847 / 8.2% | Not given | 3,864 / 8.5% | None |
| Tax rate | 22.3% | 22.3% | 23.0% | None |

All P1 operating metrics are close to guidance or the latest run rate.

### O3 Acquisition Treadmill

| Metric | O3 P1 | FY2027 guidance | Q2 annualized run rate | P1 target or contract |
|---|---:|---:|---:|---|
| Revenue | **47,529** | 46,100–46,400 | 45,380 | Braze: $5,660 reinvestment; no revenue target |
| GAAP operating margin | 19.0% | 20.1% | 20.5% | None |
| Capex | 713 / 1.5% | About 1.5% | 684 / 1.5% | None |
| D&A | 4,278 / 9.0% | Not given | 3,864 / 8.5% | None |
| Tax rate | 22.3% | 22.3% | 23.0% | None |

Revenue is 2.8% above the FY2027 midpoint because P1 includes almost nine months of FY2028 and acquired contribution. Margin is lower because integration and acquired-intangible costs precede scale.

### O4 Workflow Displacement

| Metric | O4 P1 | FY2027 guidance | Q2 annualized run rate | P1 target or contract |
|---|---:|---:|---:|---|
| Revenue | **45,306** | 46,100–46,400 | 45,380 | Braze: $5,660 reinvestment; no revenue target |
| GAAP operating margin | 18.0% | 20.1% | 20.5% | None |
| Capex | 544 / 1.2% | About 1.5% | 684 / 1.5% | None |
| D&A | 3,715 / 8.2% | Not given | 3,864 / 8.5% | None |
| Tax rate | 22.3% | 22.3% | 23.0% | None |

The 18% margin is more than 10% below the run rate because pricing pressure, retention spending and stranded sales capacity begin before revenue declines. Capex is 20% below the guidance ratio as expansion is curtailed.

### O5 Solvency Break

| Metric | O5 P1 | FY2027 guidance | Q2 annualized run rate | P1 target or contract |
|---|---:|---:|---:|---|
| Revenue | **44,609** | 46,100–46,400 | 45,380 | Braze: $5,660 reinvestment; no revenue target |
| GAAP operating margin | 15.0% | 20.1% | 20.5% | None |
| Capex | 446 / 1.0% | About 1.5% | 684 / 1.5% | None |
| D&A | 3,569 / 8.0% | Not given | 3,864 / 8.5% | None |
| Tax rate | 22.3% | 22.3% | 23.0% | None |

The margin and capex deviations reflect the operating shock and liquidity preservation preceding default.

## Operating-balance-sheet method

The model begins with:

- Operating cash: $5,000.
- Net operating working capital: $(12,827).
- Net long-lived and acquisition assets: $67,766.
- Starting invested capital: **$59,939**.

Each period rolls as follows:

`NWC_t = NWC_(t−1) + working-capital investment_t`

`Net long assets_t = prior net long assets + capex + acquisition reinvestment − D&A`

`Invested capital_t = operating cash + NWC_t + net long assets_t`

The starting balance reconciles to filed assets and liabilities after removing excess liquid assets, strategic investments and debt. It is an aggregate operating balance sheet, not a forecast of every GAAP caption.

## O1 — Agentic Platform

Apps grow through premium editions and modest seat/price expansion; Data/headless grows through consumption and usage. Acquisition-adjusted growth remains at least 7% at P8–P10, agentic/data reaches 28%–32% of revenue, and attrition remains below 10%.

### Revenue, income and owner cash

| Period/end | Apps | Data/headless | Services | Revenue | Growth | Op. margin | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-10-27 | 29,865 | 16,826 | 2,056 | 48,747 | 10.9% | 20.8% | 6,460 | 3,997 | 829 | 2,164 | 5,660 | **1,805** |
| P2 2028-10-27 | 31,991 | 19,843 | 2,077 | 53,912 | 10.6% | 21.5% | 7,618 | 4,043 | 970 | 2,324 | 0 | **8,366** |
| P3 2029-10-27 | 34,105 | 23,024 | 2,098 | 59,227 | 9.9% | 22.2% | 8,832 | 4,027 | 1,066 | 2,392 | 0 | **9,402** |
| P4 2030-10-27 | 36,181 | 26,243 | 2,119 | 64,542 | 9.0% | 23.0% | 10,155 | 3,873 | 1,162 | 2,392 | 0 | **10,474** |
| P5 2031-10-27 | 38,198 | 29,391 | 2,150 | 69,739 | 8.1% | 23.8% | 11,523 | 3,696 | 1,255 | 2,339 | 0 | **11,625** |
| P6 2032-10-27 | 40,325 | 32,617 | 2,183 | 75,125 | 7.7% | 24.5% | 12,933 | 3,531 | 1,352 | 2,424 | 0 | **12,688** |
| P7 2033-10-27 | 42,571 | 36,031 | 2,215 | 80,818 | 7.6% | 25.0% | 14,336 | 3,314 | 1,455 | 2,562 | 0 | **13,633** |
| P8 2034-10-27 | 44,943 | 39,618 | 2,249 | 86,809 | 7.4% | 25.5% | 15,843 | 3,038 | 1,563 | 2,696 | 0 | **14,622** |
| P9 2035-10-27 | 47,446 | 43,361 | 2,294 | 93,100 | 7.2% | 25.8% | 17,312 | 2,793 | 1,676 | 2,831 | 0 | **15,598** |
| P10 2036-10-27 | 50,089 | 47,235 | 2,340 | 99,663 | 7.0% | 26.0% | 18,788 | 2,591 | 1,794 | 2,954 | 0 | **16,632** |

P1 bridge:

`6,460.3 + 3,997.3 − 828.7 − 2,164.1 − 5,660.0 = 1,804.7`

SBC is already expensed and declines from $4,387 in P1 to $6,976 in P10, or 9.0% to 7.0% of revenue.

### Income statement and operating balance sheet

| Period | Gross profit | OpEx | Operating income | Interest | Tax | Net op. WC | Net long assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 37,292 | 27,152 | 10,139 | 1,825 | 1,854 | (10,663) | 70,257 | 64,595 | 39,500 |
| P2 | 41,243 | 29,652 | 11,591 | 1,825 | 2,149 | (8,339) | 67,185 | 63,846 | 39,500 |
| P3 | 45,486 | 32,338 | 13,148 | 1,825 | 2,491 | (5,947) | 64,223 | 63,276 | 39,500 |
| P4 | 49,698 | 34,853 | 14,845 | 1,825 | 2,864 | (3,555) | 61,512 | 62,957 | 39,500 |
| P5 | 53,909 | 37,311 | 16,598 | 1,825 | 3,250 | (1,216) | 59,072 | 62,855 | 39,500 |
| P6 | 58,222 | 39,816 | 18,406 | 1,825 | 3,648 | 1,207 | 56,893 | 63,100 | 39,500 |
| P7 | 62,876 | 42,672 | 20,204 | 1,825 | 4,044 | 3,769 | 55,034 | 63,803 | 39,500 |
| P8 | 67,711 | 45,575 | 22,136 | 1,825 | 4,469 | 6,465 | 53,558 | 65,023 | 39,500 |
| P9 | 72,618 | 48,598 | 24,020 | 1,825 | 4,883 | 9,296 | 52,441 | 66,737 | 39,500 |
| P10 | 77,737 | 51,825 | 25,913 | 1,825 | 5,299 | 12,249 | 51,644 | 68,893 | 39,500 |

### Partition-rule tests

`S/G/R` denotes the separate O1 share, growth and retention pass flags.

| Period | Acquisition-adjusted growth | Agentic/data share | Attrition | O1 S/G/R | O3 pass | O4 pass | Default | Assigned O1 |
|---|---:|---:|---:|---|---:|---:|---:|---:|
| P1 | 10.9% | 12.0% | 8.0% | 0/1/1 | 0 | 0 | 0 | 0 |
| P2 | 10.5% | 15.0% | 8.0% | 0/1/1 | 0 | 0 | 0 | 0 |
| P3 | 9.8% | 18.0% | 8.0% | 0/1/1 | 0 | 0 | 0 | 0 |
| P4 | 9.1% | 20.0% | 8.0% | 1/1/1 | 0 | 0 | 0 | 0 |
| P5 | 8.4% | 22.0% | 8.0% | 1/1/1 | 0 | 0 | 0 | 0 |
| P6 | 8.0% | 24.0% | 8.0% | 1/1/1 | 0 | 0 | 0 | 0 |
| P7 | 7.7% | 26.0% | 8.0% | 1/1/1 | 0 | 0 | 0 | 0 |
| P8 | 7.5% | 28.0% | 8.5% | 1/1/1 | 0 | 0 | 0 | **1** |
| P9 | 7.3% | 30.0% | 8.5% | 1/1/1 | 0 | 0 | 0 | **1** |
| P10 | 7.1% | 32.0% | 9.0% | 1/1/1 | 0 | 0 | 0 | **1** |

P1–P5 acquisition cash averages 2.32% of revenue, below O3’s 5% threshold. P8–P10 acquisition-adjusted growth is cumulatively positive 23.54%. O1 passes its required conditions at P8, P9 and P10.

### O1 valuation

| Component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 66,816.5 |
| P11 revenue | 104,646.5 |
| P11 owner cash | 18,393.6 |
| Terminal value | 438,987.0 |
| PV of terminal value | 182,231.3 |
| Excess assets | 14,763.0 |
| Unfloored and floored equity value | **263,810.8** |
| Per share | **$320.16** |

Rate sensitivity: **$421.99 at 8.19%**, **$320.16 at 9.19%**, and **$257.80 at 10.19%**. Holding P5 growth, margin and capex ratios through P10 produces **$345.34**.

## O2 — Installed Compounder

Core Apps and Data/headless continue growing through retention and cross-selling, but agentic/data remains below 20% through P10 and acquisition-adjusted growth falls below 7%.

### Revenue, income and owner cash

| Period/end | Apps | Data/headless | Services | Revenue | Growth | Op. margin | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 29,575 | 15,304 | 2,036 | 46,915 | 6.8% | 20.5% | 6,055 | 3,847 | 704 | 1,339 | 5,660 | **2,199** |
| P2 | 31,313 | 16,546 | 2,036 | 49,895 | 6.4% | 21.0% | 6,749 | 3,692 | 748 | 1,341 | 0 | **8,352** |
| P3 | 33,057 | 17,805 | 2,046 | 52,908 | 6.0% | 21.5% | 7,449 | 3,492 | 794 | 1,356 | 0 | **8,792** |
| P4 | 34,730 | 19,070 | 2,066 | 55,866 | 5.6% | 22.0% | 8,163 | 3,240 | 838 | 1,331 | 0 | **9,234** |
| P5 | 36,310 | 20,326 | 2,087 | 58,723 | 5.1% | 22.5% | 8,882 | 2,936 | 881 | 1,286 | 0 | **9,652** |
| P6 | 37,777 | 21,520 | 2,108 | 61,404 | 4.6% | 23.0% | 9,592 | 2,640 | 921 | 1,207 | 0 | **10,105** |
| P7 | 39,226 | 22,674 | 2,129 | 64,029 | 4.3% | 23.5% | 10,313 | 2,369 | 960 | 1,181 | 0 | **10,541** |
| P8 | 40,611 | 23,751 | 2,150 | 66,512 | 3.9% | 24.0% | 11,028 | 2,128 | 998 | 1,118 | 0 | **11,041** |
| P9 | 41,921 | 24,807 | 2,172 | 68,899 | 3.6% | 24.3% | 11,636 | 1,860 | 1,034 | 1,074 | 0 | **11,388** |
| P10 | 43,188 | 25,809 | 2,193 | 71,190 | 3.3% | 24.5% | 12,181 | 1,566 | 1,068 | 1,031 | 0 | **11,649** |

P1 bridge:

`6,054.8 + 3,847.0 − 703.7 − 1,339.4 − 5,660.0 = 2,198.6`

### Income statement and operating balance sheet

| Period | Gross profit | OpEx | Operating income | Interest | Tax | Net op. WC | Net long assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 35,890 | 26,272 | 9,618 | 1,825 | 1,738 | (11,488) | 70,283 | 63,795 | 39,500 |
| P2 | 38,269 | 27,791 | 10,478 | 1,825 | 1,904 | (10,146) | 67,339 | 62,193 | 39,500 |
| P3 | 40,739 | 29,364 | 11,375 | 1,825 | 2,101 | (8,790) | 64,641 | 60,850 | 39,500 |
| P4 | 43,128 | 30,838 | 12,290 | 1,825 | 2,302 | (7,460) | 62,238 | 59,779 | 39,500 |
| P5 | 45,452 | 32,239 | 13,213 | 1,825 | 2,505 | (6,174) | 60,183 | 59,009 | 39,500 |
| P6 | 47,650 | 33,527 | 14,123 | 1,825 | 2,706 | (4,967) | 58,464 | 58,497 | 39,500 |
| P7 | 49,814 | 34,768 | 15,047 | 1,825 | 2,909 | (3,786) | 57,055 | 58,269 | 39,500 |
| P8 | 51,879 | 35,917 | 15,963 | 1,825 | 3,110 | (2,669) | 55,924 | 58,256 | 39,500 |
| P9 | 53,741 | 36,999 | 16,743 | 1,825 | 3,282 | (1,595) | 55,098 | 58,503 | 39,500 |
| P10 | 55,528 | 38,086 | 17,441 | 1,825 | 3,436 | (564) | 54,599 | 59,036 | 39,500 |

### Partition-rule tests

| Period | Acquisition-adjusted growth | Agentic/data share | Attrition | O1 S/G/R | O3 pass | O4 pass | Default | Assigned O2 |
|---|---:|---:|---:|---|---:|---:|---:|---:|
| P1 | 7.0% | 10.0% | 8.0% | 0/1/1 | 0 | 0 | 0 | 0 |
| P2 | 6.5% | 12.0% | 8.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P3 | 6.0% | 14.0% | 8.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P4 | 5.5% | 15.0% | 8.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P5 | 5.0% | 16.0% | 8.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P6 | 4.6% | 17.0% | 9.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P7 | 4.2% | 18.0% | 9.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P8 | 3.9% | 18.5% | 9.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P9 | 3.6% | 19.0% | 9.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P10 | 3.3% | 19.5% | 9.5% | 0/0/1 | 0 | 0 | 0 | **1** |

P1–P5 acquisition cash averages 2.41% of revenue. P8–P10 acquisition-adjusted growth is cumulatively positive 11.19%. O1, O3, O4 and O5 all fail, leaving O2 as the residual.

### O2 valuation

| Component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 55,607.8 |
| P11 revenue | 73,325.2 |
| P11 owner cash | 12,141.2 |
| Terminal value | 196,141.5 |
| PV of terminal value | 81,421.8 |
| Excess assets | 14,763.0 |
| Unfloored and floored equity value | **151,792.6** |
| Per share | **$184.21** |

Rate sensitivity: **$218.16 at 8.19%**, **$184.21 at 9.19%**, and **$159.76 at 10.19%**. Holding P5 ratios through P10 produces **$200.24**.

## O3 — Acquisition Treadmill

The Data/headless segment includes purchased contribution. Acquisition-adjusted growth remains 3%–5%, while reported growth is supported by Braze and continuing acquisition cash equal to 5% of revenue.

### Revenue, income and owner cash

| Period/end | Apps | Data/headless | Services | Revenue | Growth | Op. margin | Net income | D&A | Capex | WC inv. | Acquisition reinv. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 29,433 | 16,019 | 2,077 | 47,529 | 8.2% | 19.0% | 5,599 | 4,278 | 713 | 1,795 | 5,660 | **1,708** |
| P2 | 31,072 | 18,136 | 2,119 | 51,327 | 8.0% | 19.5% | 6,383 | 4,620 | 770 | 1,899 | 2,566 | **5,767** |
| P3 | 32,645 | 20,349 | 2,161 | 55,155 | 7.5% | 20.0% | 7,181 | 4,854 | 827 | 1,914 | 2,758 | **6,536** |
| P4 | 34,296 | 22,624 | 2,205 | 59,125 | 7.2% | 20.5% | 8,031 | 5,026 | 887 | 1,985 | 2,956 | **7,228** |
| P5 | 35,891 | 24,874 | 2,249 | 63,014 | 6.6% | 21.0% | 8,898 | 5,167 | 945 | 1,945 | 3,151 | **8,025** |
| P6 | 37,451 | 27,094 | 2,294 | 66,839 | 6.1% | 21.5% | 9,785 | 5,347 | 1,003 | 1,913 | 3,342 | **8,876** |
| P7 | 38,963 | 29,179 | 2,340 | 70,483 | 5.5% | 22.0% | 10,671 | 5,498 | 1,057 | 1,822 | 3,524 | **9,766** |
| P8 | 40,418 | 31,098 | 2,387 | 73,903 | 4.9% | 22.2% | 11,374 | 5,543 | 1,109 | 1,710 | 3,695 | **10,403** |
| P9 | 41,845 | 32,985 | 2,435 | 77,264 | 4.5% | 22.4% | 12,076 | 5,563 | 1,159 | 1,681 | 3,863 | **10,936** |
| P10 | 43,237 | 34,819 | 2,484 | 80,540 | 4.2% | 22.5% | 12,711 | 5,638 | 1,208 | 1,638 | 4,027 | **11,476** |

P1 bridge:

`5,598.6 + 4,277.6 − 712.9 − 1,795.3 − 5,660.0 = 1,708.0`

### Income statement and operating balance sheet

| Period | Gross profit | OpEx | Operating income | Interest | Tax | Net op. WC | Net long assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 35,646 | 26,616 | 9,030 | 1,825 | 1,607 | (11,032) | 69,861 | 63,830 | 39,500 |
| P2 | 38,752 | 28,743 | 10,009 | 1,825 | 1,800 | (9,132) | 68,578 | 64,446 | 39,500 |
| P3 | 41,918 | 30,887 | 11,031 | 1,825 | 2,025 | (7,219) | 67,310 | 65,091 | 39,500 |
| P4 | 45,053 | 32,933 | 12,121 | 1,825 | 2,265 | (5,233) | 66,127 | 65,894 | 39,500 |
| P5 | 48,206 | 34,973 | 13,233 | 1,825 | 2,510 | (3,289) | 65,056 | 66,767 | 39,500 |
| P6 | 51,266 | 36,895 | 14,370 | 1,825 | 2,760 | (1,377) | 64,053 | 67,677 | 39,500 |
| P7 | 54,272 | 38,766 | 15,506 | 1,825 | 3,010 | 445 | 63,137 | 68,582 | 39,500 |
| P8 | 56,905 | 40,499 | 16,406 | 1,825 | 3,208 | 2,155 | 62,398 | 69,553 | 39,500 |
| P9 | 59,494 | 42,186 | 17,307 | 1,825 | 3,406 | 3,836 | 61,857 | 70,693 | 39,500 |
| P10 | 62,015 | 43,894 | 18,121 | 1,825 | 3,585 | 5,474 | 61,454 | 71,928 | 39,500 |

### Partition-rule tests

| Period | Acquisition-adjusted growth | Agentic/data share | Attrition | O1 S/G/R | O3 pass | O4 pass | Default | Assigned O3 |
|---|---:|---:|---:|---|---:|---:|---:|---:|
| P1 | 3.0% | 11.0% | 8.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P2 | 3.0% | 13.0% | 8.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P3 | 3.5% | 15.0% | 9.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P4 | 3.5% | 17.0% | 9.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P5 | 4.0% | 18.0% | 9.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P6 | 4.0% | 19.0% | 9.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P7 | 4.0% | 19.5% | 9.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P8 | 4.0% | 20.0% | 9.5% | 1/0/1 | 0 | 0 | 0 | 0 |
| P9 | 4.5% | 20.5% | 10.0% | 1/0/1 | 0 | 0 | 0 | 0 |
| P10 | 5.0% | 21.0% | 10.0% | 1/0/1 | **1** | 0 | 0 | **1** |

P1–P5 acquisition cash averages **6.38% of revenue**, above the 5% threshold. P6–P10 acquisition-adjusted growth averages **4.30%**, below the 5% threshold. O1 fails its growth test despite passing the share and retention tests; O3 therefore applies.

### O3 valuation

| Component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 47,061.3 |
| P11 revenue | 82,553.0 |
| P11 owner cash | 12,470.6 |
| Terminal value | 186,406.1 |
| PV of terminal value | 77,380.5 |
| Excess assets | 14,763.0 |
| Unfloored and floored equity value | **139,204.8** |
| Per share | **$168.94** |

Rate sensitivity: **$199.25 at 8.19%**, **$168.94 at 9.19%**, and **$146.67 at 10.19%**. Holding P5 ratios through P10 produces **$177.38**.

## O4 — Workflow Displacement

Apps seat volume begins declining, Data/headless growth fails to offset it, and acquisition-adjusted subscription revenue declines at P8–P10. Attrition reaches 14%.

### Revenue, income and owner cash

| Period/end | Apps | Data/headless | Services | Revenue | Growth | Op. margin | Net income | D&A | Capex | WC inv. | Other reinv. | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 28,440 | 14,870 | 1,995 | 45,306 | 3.1% | 18.0% | 4,919 | 3,715 | 544 | 410 | 5,660 | **2,020** |
| P2 | 28,725 | 15,620 | 1,955 | 46,300 | 2.2% | 18.0% | 5,077 | 3,426 | 556 | 298 | 0 | **7,649** |
| P3 | 28,724 | 16,249 | 1,916 | 46,890 | 1.3% | 17.5% | 4,977 | 3,095 | 563 | 177 | 0 | **7,332** |
| P4 | 28,435 | 16,657 | 1,878 | 46,970 | 0.2% | 17.0% | 4,805 | 2,724 | 517 | 24 | 0 | **6,988** |
| P5 | 27,866 | 16,992 | 1,840 | 46,698 | (0.6%) | 16.5% | 4,587 | 2,335 | 514 | (82) | 0 | **6,489** |
| P6 | 27,309 | 17,161 | 1,804 | 46,274 | (0.9%) | 15.5% | 4,171 | 2,082 | 509 | (127) | 0 | **5,872** |
| P7 | 26,763 | 17,161 | 1,768 | 45,691 | (1.3%) | 14.5% | 3,744 | 1,828 | 457 | (175) | 0 | **5,290** |
| P8 | 26,227 | 17,076 | 1,732 | 45,035 | (1.4%) | 13.5% | 3,319 | 1,621 | 450 | (197) | 0 | **4,687** |
| P9 | 25,703 | 16,905 | 1,698 | 44,305 | (1.6%) | 12.0% | 2,724 | 1,462 | 443 | (219) | 0 | **3,962** |
| P10 | 25,189 | 16,651 | 1,664 | 43,504 | (1.8%) | 10.5% | 2,139 | 1,305 | 435 | (241) | 0 | **3,250** |

P1 bridge:

`4,918.5 + 3,715.1 − 543.7 − 410.4 − 5,660.0 = 2,019.5`

### Income statement and operating balance sheet

| Period | Gross profit | OpEx | Operating income | Interest | Tax | Net op. WC | Net long assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 33,980 | 25,824 | 8,155 | 1,825 | 1,412 | (12,417) | 70,255 | 62,838 | 39,500 |
| P2 | 34,494 | 26,160 | 8,334 | 1,825 | 1,432 | (12,118) | 67,384 | 60,266 | 39,500 |
| P3 | 34,605 | 26,399 | 8,206 | 1,825 | 1,404 | (11,942) | 64,852 | 57,910 | 39,500 |
| P4 | 34,288 | 26,303 | 7,985 | 1,825 | 1,355 | (11,918) | 62,644 | 55,727 | 39,500 |
| P5 | 33,623 | 25,917 | 7,705 | 1,825 | 1,294 | (11,999) | 60,823 | 53,824 | 39,500 |
| P6 | 32,854 | 25,682 | 7,172 | 1,825 | 1,176 | (12,126) | 59,250 | 52,124 | 39,500 |
| P7 | 31,984 | 25,359 | 6,625 | 1,825 | 1,056 | (12,301) | 57,879 | 50,578 | 39,500 |
| P8 | 31,074 | 24,994 | 6,080 | 1,825 | 936 | (12,498) | 56,708 | 49,210 | 39,500 |
| P9 | 30,128 | 24,811 | 5,317 | 1,825 | 768 | (12,717) | 55,689 | 47,972 | 39,500 |
| P10 | 29,582 | 25,015 | 4,568 | 1,825 | 603 | (12,957) | 54,819 | 46,862 | 39,500 |

### Partition-rule tests

| Period | Acquisition-adjusted growth | Agentic/data share | Attrition | O1 S/G/R | O3 pass | O4 pass | Default | Assigned O4 |
|---|---:|---:|---:|---|---:|---:|---:|---:|
| P1 | 3.2% | 10.0% | 9.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P2 | 1.9% | 11.5% | 9.5% | 0/0/1 | 0 | 0 | 0 | 0 |
| P3 | 0.9% | 12.5% | 10.0% | 0/0/1 | 0 | 0 | 0 | 0 |
| P4 | (0.2%) | 13.0% | 10.5% | 0/0/0 | 0 | 0 | 0 | 0 |
| P5 | (0.9%) | 13.5% | 11.0% | 0/0/0 | 0 | 0 | 0 | 0 |
| P6 | (1.2%) | 13.5% | 11.5% | 0/0/0 | 0 | 0 | 0 | 0 |
| P7 | (1.5%) | 13.0% | 12.0% | 0/0/0 | 0 | 0 | 0 | 0 |
| P8 | (1.8%) | 12.5% | 12.5% | 0/0/0 | 0 | 0 | 0 | 0 |
| P9 | (1.9%) | 12.0% | 13.0% | 0/0/0 | 0 | 0 | 0 | 0 |
| P10 | (2.0%) | 11.5% | 14.0% | 0/0/0 | 0 | **1** | 0 | **1** |

P1–P5 acquisition cash averages 2.50% of revenue. Acquisition-adjusted subscription revenue declines cumulatively by approximately **5.59% across P8–P10**, and P10 attrition exceeds 12%. O4 therefore passes.

### O4 valuation

| Component | Amount |
|---|---:|
| PV of P1–P10 owner cash | 34,782.3 |
| P11 revenue | 43,503.5 |
| P11 owner cash | 3,009.5 |
| Terminal value | 32,747.6 |
| PV of terminal value | 13,594.1 |
| Excess assets | 14,763.0 |
| Unfloored and floored equity value | **63,139.5** |
| Per share | **$76.63** |

Rate sensitivity: **$82.27 at 8.19%**, **$76.63 at 9.19%**, and **$71.97 at 10.19%**. Holding P5 ratios through P10 produces **$99.22**.

## O5 — Solvency Break

The representative path deteriorates for three periods and defaults during P4. Operations after default are not valued as a going concern. Common recovery is zero as a labeled judgment.

### Pre-event schedule and receipts

| Period/end | Revenue | Growth | Op. margin | Net income | D&A | Capex | WC investment | Braze reinvestment | Pre-event owner receipt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 44,609 | 1.5% | 15.0% | 3,781 | 3,569 | 446 | 201 | 5,660 | **1,042** |
| P2 | 43,334 | (2.9%) | 10.0% | 1,957 | 3,033 | 347 | (383) | 0 | **5,026** |
| P3 | 40,271 | (7.1%) | 4.0% | (214) | 2,416 | 201 | (919) | 0 | **2,920** |
| P4 | Default/restructuring | — | — | — | — | — | — | — | **0** |
| P5–P10 | Absorbing default state | — | — | — | — | — | — | — | **0** |

P1 bridge:

`3,781.2 + 3,568.8 − 446.1 − 201.4 − 5,660.0 = 1,042.4`

### Partition-rule tests

| Period | Acquisition-adjusted growth | Agentic/data share | Attrition | Default flag | Assigned O5 |
|---|---:|---:|---:|---:|---:|
| P1 | 1.5% | 9.5% | 10.0% | 0 | 0 |
| P2 | (2.5%) | 10.0% | 12.0% | 0 | 0 |
| P3 | (7.0%) | 9.5% | 16.0% | 0 | 0 |
| P4 | (10.0%) | 8.0% | 25.0% | **1** | **1** |
| P5 | — | — | — | 1 | 1 |
| P6 | — | — | — | 1 | 1 |
| P7 | — | — | — | 1 | 1 |
| P8 | — | — | — | 1 | 1 |
| P9 | — | — | — | 1 | 1 |
| P10 | — | — | — | 1 | 1 |

O5 is tested first, so the later operating-displacement conditions cannot reassign the path.

### O5 valuation

| Component | Amount |
|---|---:|
| PV of P1–P3 pre-event owner receipts | 7,412.9 |
| Common recovery | **0** |
| Excess assets added under the common policy | 14,763.0 |
| Terminal value | 0 |
| Unfloored and floored equity value | **22,175.9** |
| Per share | **$26.91** |

Rate sensitivity is limited because there is no terminal value: **$27.09 at 8.19%**, **$26.91 at 9.19%**, and **$26.74 at 10.19%**. The zero floor does not bind.

## Terminal economics and valuation formula

For O1–O4:

`Equity value = Σ(Owner cash_t / (1+r)^t) + Owner cash_11 / ((r−g) × (1+r)^10) + excess assets`

The period-10 fade and terminal results are:

| ID | P10 growth | `g` | P11 revenue | P11 owner cash | Net terminal reinvestment | Reinvestment rate | `g / rate` | Balance-sheet incremental return | PV(TV)/equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 7.0% | 5.0% | 104,647 | 18,394 | 1,405 | 7.1% | **70.4%** | **71.9%** | 69.1% |
| O2 | 3.3% | 3.0% | 73,325 | 12,141 | 448 | 3.6% | **84.3%** | **91.1%** | 53.6% |
| O3 | 4.2% | 2.5% | 82,553 | 12,471 | 594 | 4.5% | **55.0%** | **59.5%** | 55.6% |
| O4 | (1.8%) | 0.0% | 43,504 | 3,010 | (870) | N/M | 0% | 0% | 21.5% |

Net terminal reinvestment is `capex − D&A + working-capital investment + other reinvestment`. The O4 negative amount represents run-off rather than a sustainable negative investment rate.

For comparison:

- FY2025 invested capital: $55,789.
- FY2026 invested capital: $61,425.
- FY2025–FY2026 normalized incremental NOPAT: $878.
- Historical incremental return: **15.58%**.
- TTM normalized NOPAT/start invested capital: approximately **11.37%**.

The terminal returns are therefore much higher than history. The structural switching-cost moat permits returns above `r`, but does not by itself prove returns of 55%–91%. Expensed R&D and sales investment make accounting invested capital incomplete, which inflates both cash-derived and balance-sheet incremental-return measures. O1’s value is particularly fragile because terminal value supplies 69% of equity value.

## Source register

Sources were retrieved **2026-10-27, approximately 21:43 CDT**.

- **[M1] SEC, Salesforce Form 10-K for FY2026.** [Filing, accession 0001108524-26-000060](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm). Locators: pp. 57–61 financial statements; Item 7 “Results of Operations” and “Liquidity and Capital Resources”; Notes “Business Combinations,” “Property and Equipment,” “Debt,” “Income Taxes” and “Stockholders’ Equity.”

- **[M2] SEC, Salesforce Form 10-Q for the quarter ended July 31, 2026.** [Filing, accession 0001108524-26-000190](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm). Locators: pp. 3–7 financial statements; Note 3 “Investments”; Note 7 “Business Combinations and Intangible Assets”; Note 8 “Debt”; MD&A “Subscription and Support Revenues by Service Offering,” “Provision for Income Taxes” and “Liquidity and Capital Resources.”

- **[M3] Salesforce/SEC, “Salesforce Delivers Record Second Quarter Fiscal 2027 Results,” August 26, 2026.** [SEC-filed Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000187/crm-q2fy27xexhibit991.htm). Locators: “Guidance”; Q3 and FY2027 guidance tables; GAAP/non-GAAP operating-margin reconciliation; EPS reconciliation footnotes 1–5.

- **[M4] SEC, Salesforce Form 10-K for FY2024.** [Filing, accession 0001108524-24-000005](https://www.sec.gov/Archives/edgar/data/1108524/000110852424000005/crm-20240131.htm). Locators: pp. 61–65 Statements of Operations and Cash Flows for FY2022–FY2024; Item 7 “Operating Activities” and “Investing Activities.”

- **[M5] Salesforce/SEC, Investor Day 2026, September 16, 2026.** [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000210/investorday2026.htm). Locators: “Financial Framework for the Agentic Enterprise,” “Consumption flywheel,” adoption scenarios and FY2030 target footnote.

- **[M6] Salesforce/SEC, Braze transaction announcement, October 20, 2026.** [Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000119312526425881/d516983dex991.htm). Locator: “Transaction Details,” including approximately $5.66 billion enterprise value and anticipated FY2028 closing.

- **[M7] Salesforce acquisition-closing announcements.** [Contentful announcement with September 1 completion note](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-contentful/) and [“Salesforce Completes Acquisition of Fin,” September 10, 2026](https://www.salesforce.com/uk/news/press-releases/2026/09/10/salesforce-completes-acquisition-of-fin/). Consideration comes from M2’s “Other Future Obligations.”

- **[M8] Government terminal-growth evidence.** Congressional Budget Office, [“The Budget and Economic Outlook: 2026 to 2036”](https://www.cbo.gov/publication/62105), “Quantifying the Uncertainty of CBO’s Projections” and Figure 2-8; Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1 longer-run real-GDP and PCE-inflation medians.

- **[M9] Salesforce/SEC, accelerated share repurchase.** [March 11, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1108524/000119312526104282/d887348d8k.htm), Item 1.01 “ASR Agreements”; [March 16, 2026 Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1108524/000119312526107403/d887663dex991.htm), initial delivery and settlement mechanics.

- **[M10] Salesforce, Agentforce pricing.** [Official pricing page](https://www.salesforce.com/agentforce/pricing/), Flex Credits, per-user, conversation, flat-fee and outcome pricing. These live prices support the mechanisms but do not determine the forecast by themselves.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| First explicit DCF; organic agentic growth passes P8–P10 tests, but 5% terminal growth and high incremental returns make terminal value unusually sensitive | O1 | 0.28 → 0.28 | Not previously modeled → **$320.16** |
| Explicit working-capital reinvestment and fading acquired amortization reduce owner-cash margin below the weigh-stage range | O2 | 0.44 → 0.44 | Not previously modeled → **$184.21** |
| Repeated acquisition cash is deducted as other reinvestment rather than treated as free growth | O3 | 0.16 → 0.16 | Not previously modeled → **$168.94** |
| Persistent subscription decline and margin compression satisfy O4 at P10 | O4 | 0.11 → 0.11 | Not previously modeled → **$76.63** |
| P4 default; zero common recovery, with only pre-event receipts and policy-required excess assets valued | O5 | 0.01 → 0.01 | Not previously modeled → **$26.91** |

Outcome table: ID | Name | Probability | Per-share value
---|---|---:|---:
O1 | Agentic Platform | 0.28 | **$320.16**
O2 | Installed Compounder | 0.44 | **$184.21**
O3 | Acquisition Treadmill | 0.16 | **$168.94**
O4 | Workflow Displacement | 0.11 | **$76.63**
O5 | Solvency Break | 0.01 | **$26.91**
**Probability-weighted scenario value** |  | **1.00** | **$206.43**