# PayPal Holdings, Inc. — Refute Stage

The corrected probability-weighted scenario value is **$96.41 per share**, down from **$96.58**. Probabilities and outcome definitions remain unchanged.

Three valuation corrections were applied:

- O5 double-counted the consumption of excess assets: **+$0.0190 weighted**.
- O3/O4 terminal capex could not sustain the modeled asset base: **−$0.1649 weighted**.
- Interest on a stated fixed $5 billion operating-liquidity balance was incorrectly allowed to grow with revenue: **−$0.0237 weighted**.

The combined exact change is **−$0.1696 per share**. All online sources were retrieved November 15, 2026 between 10:04 and 10:18 CST unless otherwise stated. Dollar amounts below are USD millions except per-share figures.

## Findings and corrections

### R1 — O5 counted the same funding shortfall twice

The model deducted O5’s negative owner cash—$3,993.65 in period 1 and $4,292.45 in period 2—while also declaring all $8,815 of separately valued excess assets consumed. Under the policy, owners fund the modeled shortfalls, and excess assets enter equity value once in every outcome. Deducting the negative flows and withholding the assets therefore charges owners twice.

The independent calculation is:

- PV of period 1–2 owner cash: **$(7,221.20)**
- Separately valued assets: **$8,815.00**
- Equity value before floor: **$1,593.80**
- Diluted shares: **839.658298**
- Corrected O5 value: **$1.89815 per share**, rounded to **$1.90**

The equity floor no longer binds. This does not imply a positive post-restructuring recovery: terminal common recovery remains zero. It values only the excess assets present at the valuation date before charging all forecast shortfalls to owners.

The $8,815 bridge remains supported: September proprietary liquidity of $13,337 less the $5,000 operating minimum and $1,250 October maturity, plus $1,728 of strategic investments. PayPal’s Q3 balance sheet and Note 8 report $7,160 cash, $3,120 short-term investments, $4,785 long-term investments and $1.7 billion of strategic investments; Note 12 identifies the October 1 maturity. [PayPal, Q3 2026 Form 10-Q, balance sheet p. 4, Note 8 pp. 18–25, Note 12 pp. 36–38](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

### R2 — O3 and O4 had an unsustainable terminal capital fade

The model held terminal D&A above capex indefinitely:

| Outcome | Period-10 D&A/revenue | Period-10 capex/revenue | Consequence |
|---|---:|---:|---|
| O3 | 2.50% | 2.40% | Productive-asset balance declines indefinitely |
| O4 | 2.50% | 2.20% | Productive-asset balance falls below zero shortly after period 11 |

That contradicts the terminal assumption that the same D&A and capex ratios continue perpetually. PayPal’s D&A includes internally developed software depreciation and amortization; it cannot remain a constant percentage of growing revenue indefinitely while the capital supporting it is allowed to become negative. [PayPal, Q3 2026 Form 10-Q, cash-flow statement p. 9 and MD&A technology expense discussion p. 56](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

I applied the minimum sustainable correction: capex fades to the modeled 2.50% D&A ratio by period 10.

| Period | O3 corrected capex/revenue | O4 corrected capex/revenue |
|---:|---:|---:|
| 5 | 2.40% | 2.20% |
| 6 | 2.42% | 2.26% |
| 7 | 2.44% | 2.32% |
| 8 | 2.46% | 2.38% |
| 9 | 2.48% | 2.44% |
| 10 and terminal | 2.50% | 2.50% |

This is a labeled conservative estimate: alternatively, terminal D&A could fade downward, but removing the unsustainable positive `D&A − capex` contribution produces the same directional owner-cash correction.

Effects:

- O3: **−$0.1928 per share**
- O4: **−$0.4110 per share**
- Weighted: **−$0.1649 per share**

O1 and O2 already end with capex equal to D&A and need no correction.

### R3 — Fixed operating cash was modeled as a growing balance

The model stated that only the fixed **$5,000** minimum operating-liquidity balance earns forecast interest at 3.5%. That requires annual interest income of:

`$5,000 × 3.5% = $175`

Instead, the schedule converted $175 into a percentage of baseline revenue and multiplied it by each future year’s revenue. This implicitly grows operating cash without recording the additional cash as reinvestment.

PayPal reported Q3 interest income of $125 and nine-month interest income of $336 across its actual cash and investment portfolio; the model’s $175 is already a judgment after separating excess assets. [PayPal, Q3 2026 Form 10-Q, other income table p. 18 and Note 8](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

Holding interest income at $175 changes explicit-period net income by zero because net-income margins were direct outcome inputs, but it reduces terminal income slightly:

| Outcome | Signed per-share effect |
|---|---:|
| O1 | (0.0306) |
| O2 | (0.0306) |
| O3 | (0.0237) |
| O4 | (0.0125) |
| O5 | 0.0000 |
| Probability weighted | **(0.0237)** |

### R4 — Terminal returns were calculated on levered net income, not NOPAT

The model reported returns from `g ÷ equity-reinvestment rate`, using net income and reinvestment after net borrowing. The required operating return test is based on NOPAT and total operating reinvestment.

After the sustainable-capital correction:

| Outcome | Total reinvestment/NOPAT | `g ÷ reinvestment rate` | Incremental NOPAT/incremental invested capital | `r` |
|---|---:|---:|---:|---:|
| O1 | 5.910% | **50.765%** | **49.286%** | 9.560% |
| O2 | 12.111% | **24.770%** | **24.049%** | 9.560% |
| O3 | 7.593% | **32.924%** | **32.121%** | 9.560% |
| O4 | 13.512% | **11.101%** | **10.937%** | 9.560% |

These replace the previously reported 104.280%, 50.209%, 72.953% and 27.357% figures. This is a reporting/calculation correction with no DCF effect.

Every continuing outcome still assumes returns above `r`. O4 now exceeds it by only about 1.54 percentage points; O1–O3 remain highly dependent on the structural network and proprietary-data moats surviving beyond period 10. Product-level invested capital is not disclosed, so those excess returns remain material judgments rather than directly observed facts.

### R5 — Held-for-sale loans are not a funded-share measure

The model labeled `3,687 HFS loans ÷ 9,305 total loan assets = 39.624%` as an “asset-linked funding share.” HFS is an accounting classification for assets expected to be sold, not the portion of credit investment funded by an operating liability.

PayPal derecognized $24.0 billion of loans and received $23.8 billion of sale proceeds during the first nine months of 2026—many times the period-end HFS balance. The filing also says the company’s objective of expanding external funding is not assured. [PayPal, Q3 2026 Form 10-Q, Note 11 pp. 33–36 and Liquidity and Capital Resources pp. 58–60](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

The proxy is removed from the assumption register. It did not enter owner cash, net borrowing or valuation—the schedule directly forecast net “other reinvestment”—so its signed value effect is exactly zero.

### R6 — Brand was classified as a moat without a measured brand benefit

PayPal’s published standard pricing is higher for PayPal/Venmo payments than for advanced card processing: 3.49% plus $0.49 versus 2.89% plus $0.29. That establishes a list-price difference, but not that brand, rather than protection, conversion, product mix or contract terms, causes a realized premium. [PayPal, “Fees—Merchant and Business,” commercial transaction tables](https://www.paypal.com/us/business/paypal-business-fees).

The Research stage itself said the isolated brand premium was not measurable. The policy requires a measured price premium or preference before brand supports a terminal return. “PayPal/Venmo consumer trust and brand” is therefore moved to **Not moats—result or product merit not isolated from other checkout benefits**. It continues to affect O1/O3/O4 probabilities and trust-event risk in O5.

No valuation input changes: the continuing outcomes also rely on the installed two-sided network, proprietary transaction data and, where relevant, customer-balance funding. Signed effect: **$0.00 per outcome and weighted**, labeled an estimate because the terminal returns were not decomposed by moat.

PayPal’s filing confirms both significant brand recognition and strong competing wallets, networks, banks and processors, but does not quantify an attributable price premium. [PayPal, 2025 Form 10-K, Business—Intellectual Property and Competition, pp. 6–8](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm).

### R7 — Regulatory licences were assigned the wrong durability class

The licences are current barriers: U.S. money-transmitter licences, the New York BitLicense, Luxembourg credit-institution status and UK e-money status are already granted. [PayPal, 2025 Form 10-K, Government Regulation, pp. 8–12](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm).

However, “time-boxed to an event” did not name an end date or event expected inside the forecast. The correct durability class is **outcome-dependent**:

- Holds in O1–O4 while licences remain in force.
- Can end in O5 through suspension, revocation or a trust/regulatory failure.

The model explicitly did not use these licences to support terminal excess returns, so this classification correction has zero value effect.

### R8 — Period 1 was labeled component-built but was only allocated by days

The period-1 tables split each annual outcome forecast across five calendar pieces using day counts. They did not independently forecast the remaining 46 days of Q4 2026, each 2027 quarter and the first 46 days of Q4 2027.

This is confirmed as a construction weakness, but not applied. PayPal supplied only FY2026 and Q4 EPS guidance, with no revenue, margin, capex, D&A or tax guidance for the required period. [PayPal, Q3 2026 earnings release, “2026 Guidance,” pp. 2–3](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000086/pypl3q-26earningsrelease.htm). A corrected quarterly schedule cannot be sourced without inventing seasonality or future-quarter estimates; consequently, its signed effect cannot be established.

The annual period-1 amounts remain reasonably close to Q3 annualized revenue of $34,336 for O1–O4; O5’s larger departure is the defined trust/funding shock.

## Independent checks that held

### Rate and probability total

The common rate is correctly calculated:

`r = 5.1500% + 4.4100% = 9.5600%`

- 5.15% is the November 13, 2026 nominal 10-year Treasury par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).
- 4.41% is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. [Aswath Damodaran, “Equity Risk Premiums,” November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

The probabilities independently sum to exactly **1.000000000**. No rescaling was used.

### Trailing-twelve-month baseline

Each TTM amount was independently reconstructed as FY2025 plus 9M2026 less 9M2025:

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 33,172 | 25,619 | 24,496 | **34,295** |
| Net income | 5,233 | 3,290 | 3,796 | **4,727** |
| D&A | 963 | 735 | 729 | **969** |
| Capex | 852 | 600 | 658 | **794** |
| Working-capital investment | (256) | (177) | 408 | **(841)** |
| Net borrowing | 482 | 1,824 | 283 | **2,023** |

The first three columns are sourced or derived from filed statement components; TTM is derived. Sources are [PayPal, 2025 Form 10-K, Consolidated Statements of Income and Cash Flows](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm) and [PayPal, Q3 2026 Form 10-Q, statements pp. 4–9 and loan-allowance tables in Note 11](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

The five-year margin, D&A, capex, working-capital and SBC history also reproduced from PayPal’s filed [2021](https://www.sec.gov/Archives/edgar/data/1633917/000163391722000027/pypl-20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1633917/000163391723000033/pypl-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1633917/000163391724000024/pypl-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/1633917/000163391725000019/pypl-20241231.htm) and [2025](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000024/pypl-20251231.htm) Forms 10-K, Consolidated Statements of Income and Cash Flows.

### Shares, leverage and balance sheet

The **839.658298 million** diluted count remains supported by 830.658298 million shares outstanding on October 21 plus the latest quarter’s 9 million incremental dilutive awards. [PayPal, Q3 2026 Form 10-Q, cover page and Note 4 EPS table](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm).

The leverage calculation also reproduces:

- Pro forma debt: `13,472 − 1,250 = 12,222`
- Operating equity: `19,483 − 8,815 = 10,668`
- Operating invested capital: `12,222 + 10,668 = 22,890`
- `L = 12,222 ÷ 22,890 = 53.3944954%`

The debt-rate objection did not hold. The 5.00% terminal assumption lies within PayPal’s mix of long-dated effective note rates, including 3.33%, 4.53%, 5.14%, 5.34%, 5.35%, 5.66% and the 5.66% effective rate on the 2036 note, plus lower-cost yen borrowing. [PayPal, Q3 2026 Form 10-Q, Note 12 debt table pp. 36–38](https://www.sec.gov/Archives/edgar/data/1633917/000163391726000088/pypl-20260930.htm). It remains uncertain, but the filing does not establish that 5.00% is wrong.

Every operating schedule balances exactly: invested capital equals debt plus operating equity, with maximum reproduced residual zero. The owner-cash bridges also reproduce, with only a `1×10^-25` decimal residual in one O4 line.

### Outcome structure and probabilities

No outcome or probability correction is supported.

- O1 requires broad branded-checkout recovery.
- O2 expressly retains low branded growth and depends on financial services, Venmo and value-added services.
- O3 is the offsetting mixed path.
- O4 is solvent competitive and regulatory erosion.
- O5 is a distinct restructuring tail.

Thus O1 and O2 are alternatives, not overlapping upside tails. Macro, regulation, cyber risk and credit conditions remain conditions inside the outcomes. The 15%/20%/45%/19%/1% probabilities have evidence and contrary evidence stated and do not contradict the primary record.

Because the valuation date is November 15, 2026—the current date—there is no post-valuation-date interval to search. The latest financial filing available by the cutoff remained the October 27 Q3 Form 10-Q. [SEC, PayPal EDGAR company filings](https://www.sec.gov/edgar/browse/?CIK=1633917).

### Fade and discount checks

The independent calculation reproduces the original DCF values to the cent and also reproduces the original “period-5 ratios held” sensitivities:

| Outcome | Original modeled value | Independent recomputation | Period-5 ratios held |
|---|---:|---:|---:|
| O1 | 131.18 | **131.18** | 148.75 |
| O2 | 121.81 | **121.81** | 137.44 |
| O3 | 94.20 | **94.20** | 99.81 |
| O4 | 53.42 | **53.42** | 55.09 |
| O5 | 0.00 | **0.00 under original treatment** | N/A |

The large O1/O2 pre-fade increases confirm that much of their terminal restraint comes from the modeled post-period-5 revenue and margin fades. No arithmetic error was found in those sensitivities.

## Corrected valuation bridge

| Outcome | Independently reproduced value | Fixed-cash-interest correction | Sustainable-capital correction | Excess-assets correction | Corrected value |
|---|---:|---:|---:|---:|---:|
| O1 Checkout Recovery | 131.18 | (0.03) | — | — | **131.15** |
| O2 Finance Flywheel | 121.81 | (0.03) | — | — | **121.78** |
| O3 Managed Rebalance | 94.20 | (0.02) | (0.19) | — | **93.99** |
| O4 Margin Erosion | 53.42 | (0.01) | (0.41) | — | **52.99** |
| O5 Funding Failure | 0.00 | — | — | 1.90 | **1.90** |
| **Probability weighted** | **96.58** | **(0.0237)** | **(0.1649)** | **0.0190** | **96.41** |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | O5 deducted all pre-event negative owner cash while also withholding $8,815 of separately valued assets as “consumed.” Owners already fund the modeled shortfalls, so this counted the same use of cash twice. Add the assets once while retaining zero terminal common recovery. | Confirmed | Yes | O1–O4 $0.0000; **O5 +$1.8981**; **weighted +$0.0190**, exact calculation effect. |
| **R2** | Assumption | O3/O4 held terminal D&A above capex forever, eventually making the modeled productive-asset balance negative. Fade capex to the 2.5% D&A ratio by period 10. | Confirmed | Yes | O1/O2/O5 $0.0000; **O3 −$0.1928; O4 −$0.4110; weighted −$0.1649**, estimate based on the minimum sustainable fade. |
| **R3** | Calculation error | Interest on the stated fixed $5,000 operating-liquidity balance was modeled as a revenue percentage and therefore grew without corresponding cash reinvestment. Hold it at `$5,000 × 3.5% = $175`. | Confirmed | Yes | **O1 −$0.0306; O2 −$0.0306; O3 −$0.0237; O4 −$0.0125; O5 $0.0000; weighted −$0.0237**, exact formula effect. |
| **R4** | Calculation error | Terminal returns used levered net income and equity reinvestment rather than NOPAT and total reinvestment. Correct returns are 50.765%, 24.770%, 32.924% and 11.101% for O1–O4. | Confirmed | Yes | O1–O5 and weighted **$0.0000**, exact; reporting metric only. |
| **R5** | Assumption | HFS loans divided by total loans is not an asset-linked funded share. HFS is an accounting classification, while $23.8bn of nine-month sale proceeds demonstrates substantial turnover. Remove the proxy. | Confirmed | Yes | O1–O5 and weighted **$0.0000**, exact; the proxy never entered owner cash or valuation. |
| **R6** | Assumption | Brand/trust lacked a measured realized brand premium or preference. Published list-price differences do not isolate brand from protection, conversion and product terms. Reclassify it as not a moat. | Confirmed | Yes | O1–O5 and weighted **$0.0000**, estimate; remaining named network/data/funding moats support the unchanged terminal assumptions. |
| **R7** | Assumption | Existing licences were labeled time-boxed without an end date or in-forecast event. Reclassify as outcome-dependent: effective in O1–O4 and potentially lost in O5. | Confirmed | Yes | O1–O5 and weighted **$0.0000**, exact; licences were not used to justify terminal returns. |
| **R8** | Assumption | Period 1 was split into calendar components but not independently forecast by component. Only day-weighted annual values were used. | Confirmed | No | Cannot be computed: PayPal gave no revenue, margin, capex or D&A guidance for the relevant November-to-November period, and no primary source supplies 2027 quarterly values. |

## Workings

| Outcome | Modeled value | Independent recomputed value |
|---|---:|---:|
| O1 Checkout Recovery | 131.18 | **131.18** |
| O2 Finance Flywheel | 121.81 | **121.81** |
| O3 Managed Rebalance | 94.20 | **94.20** |
| O4 Margin Erosion | 53.42 | **53.42** |
| O5 Funding Failure | 0.00 | **0.00 under the original treatment** |
| **Probability weighted** | **96.58** | **96.58** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Checkout Recovery | 15% | **$131.15** |
| O2 | Finance Flywheel | 20% | **$121.78** |
| O3 | Managed Rebalance | 45% | **$93.99** |
| O4 | Margin Erosion | 19% | **$52.99** |
| O5 | Funding Failure | 1% | **$1.90** |
| — | **Probability-weighted scenario value** | **100%** | **$96.41** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R3 | O1 | 15% → 15% | $131.18 → **$131.15** |
| R3 | O2 | 20% → 20% | $121.81 → **$121.78** |
| R3 | O3 | 45% → 45% | $94.20 → **$94.18** |
| R3 | O4 | 19% → 19% | $53.42 → **$53.41** |
| R2 | O3 | 45% → 45% | $94.18 → **$93.99** |
| R2 | O4 | 19% → 19% | $53.41 → **$52.99** |
| R1 | O5 | 1% → 1% | $0.00 → **$1.90** |
| R4 | All | Unchanged | No value change; return metric corrected |
| R5 | All | Unchanged | No value change; assumption register corrected |
| R6 | All | Unchanged | No value change; brand reclassified |
| R7 | All | Unchanged | No value change; licence durability reclassified |