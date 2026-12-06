# GOOGL refute

The corrected probability-weighted scenario value is **$167.26 per share**, down **$3.56** from the modeled $170.82. The independent recomputation reproduced every original outcome value before corrections, so the change is not a discounting or schedule-arithmetic issue.

The material error was the use of **$370.328 billion of gross investments as excess assets** while investment-linked liabilities remained inside operating liabilities. Correcting the broker payable, estimated deferred tax on unrealized equity gains, and omitted income on retained operating cash produces:

- Corrected excess assets: **$340.046 billion**
- Corrected invested capital: **$463.621 billion**
- Corrected debt share `L`: **27.202851%**, down from 29.103773%
- Outcomes and probabilities: unchanged
- Hurdle rate: unchanged at **9.51%**

All amounts below are USD millions except per-share amounts. `SF` denotes a sourced fact, `DA` a derived amount, and `J` a judgment or estimate.

## Findings

### 1. Gross excess assets were not an equity value

The earlier **$370,328** excess-asset figure was explicitly a gross amount before tax and liability adjustments, but the model added it to equity without making those adjustments.

First, Alphabet reported **$3,886** of payables to brokers for unsettled investment trades. The model retained that payable in operating liabilities while separately adding the related investments at gross value. Correcting both sides reduces excess assets by $3,886 and raises operating invested capital by the same amount. This reduces weighted value by **$0.52 per share** through the direct asset adjustment and the resulting lower `L`. [Alphabet Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), Note 13, accrued-expenses table.

Second, Alphabet reported nine-month unrealized equity gains of **$116,316** on nonmarketable securities and **$9,377** on marketable and other equity securities. Management specifically attributed the higher tax rate to unrealized equity gains creating deferred-tax liabilities at statutory rates. Applying the 21% federal statutory rate gives an estimated investment-linked DTL of:

`($116,316 + $9,377) × 21% = $26,395.53` [DA/J]

That closely reconciles to the reported **$26,914** increase in total deferred-tax liabilities, from $919 at year-end 2025 to $27,833 at September 2026. Removing the estimate from excess assets and operating liabilities reduces weighted value another **$3.44 per share**. This is an estimate because the filing does not disclose tax basis by individual security, state tax, or the exact security-related portion of the DTL. [Alphabet Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), balance sheet and Note 3, “Gains and Losses on Equity Securities”; MD&A “Provision for Income Taxes.”

The corrected balance-sheet amounts are:

| Line | Original | Correction | Corrected |
|---|---:|---:|---:|
| Gross separately valued assets | 370,328.00 | — | 370,328.00 |
| Less broker payable | — | (3,886.00) | (3,886.00) |
| Less estimated investment DTL | — | (26,395.53) | (26,395.53) |
| **Excess assets attributable to equity** | **370,328.00** | **(30,281.53)** | **340,046.47** |
| Filed operating invested capital | 433,339.00 | +30,281.53 | **463,620.53** |
| Filed debt | 126,118.00 | — | 126,118.00 |
| **`L`** | **29.103773%** | — | **27.202851%** |

### 2. The model removed income from cash it classified as operating

Research retained a **$30,000** minimum operating-cash balance, but the model removed all interest income. Alphabet reported only **$15,695** as plain cash; therefore at least **$14,305** of the retained operating balance must consist of disclosed interest-bearing cash equivalents.

Using Treasury’s contemporaneous one-month par yield of **4.12%** gives bounded annual pre-tax operating interest of:

`$14,305 × 4.12% = $589.37` [DA/J]

The correction adds after-tax interest in periods 1–10 and values the terminal interest as a level perpetuity—it is not grown at the outcomes’ terminal growth rates. It raises weighted value by **$0.40 per share**. [Alphabet Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), Note 3 cash-equivalent table; [U.S. Treasury Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 12, 2026 row.

### 3. Original DCF arithmetic otherwise reproduced

The independent calculation rebuilt segment revenue, operating income, interest, tax, owner cash, invested capital, debt, discount factors, terminal value and per-share value from the disclosed drivers. Every original per-share result matched within $0.0000001. The probability sum is exactly 1.000000000.

The Treasury and ERP inputs also hold:

`5.10% + 4.41% = 9.51%`

The 5.10% observation is Treasury’s November 12, 2026 nominal ten-year par yield. The 4.41% observation is Damodaran’s November 1, 2026 trailing-12-month adjusted-payout implied ERP. [U.S. Treasury](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 12 row; [Aswath Damodaran, “Equity Risk Premiums”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444), November 1, 2026 update.

### 4. Period-1 capex is weakly supported in O3

Management maintained FY2026 capex guidance of **$195–205 billion** and expected a further significant increase in 2027. Allocating the FY2026 midpoint residual over the 49 post-valuation days of the fourth quarter gives $36,242 of period-1 capex attributable to 2026. The modeled period-1 amounts then imply the following calendar-2027 annualized capex:

| Outcome | Revenue | Operating margin | Capex | D&A | Tax assumption | Implied CY2027 capex |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 608,200 | 30.166% | 225,034 | 45,615 | 19.0% | 218,066 |
| O2 | 577,000 | 27.466% | 225,030 | 43,275 | 19.0% | 218,062 |
| O3 | 557,000 | 22.800% | 211,660 | 44,560 | 19.0% | **202,618** |
| O4 | 565,800 | 26.267% | 237,636 | 45,264 | 19.0% | 232,622 |
| O5 | 482,300 | 12.621% | 192,920 | 40,996 | 19.0% | 180,973 |

O3’s implied $202.6 billion is only 1.3% above the 2026 midpoint despite O3 requiring successful Cloud and TPU deployment. That is not readily consistent with management’s stated direction. The finding is not applied because management did not quantify “significant,” and substituting an arbitrary percentage would not be evidence-based. [Alphabet Q3 2026 earnings call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx), CFO capex, depreciation and 2027 outlook remarks.

The latest-quarter annualized comparisons remain revenue $510,308, normalized operating margin 32.59%, capex $205,600, D&A $34,976 and tax 18.2%. The elevated D&A assumptions remain supported by the $145.3 billion of assets not yet in service and management’s depreciation warning.

### 5. Terminal-return test does not require another correction

Measured as terminal-year incremental NOPAT divided by terminal net investment, the corrected marginal returns are:

| Outcome | Marginal NOPAT return | Compared with `r` |
|---|---:|---|
| O1 | 15.043% | Above |
| O2 | 8.015% | Below |
| O3 | 6.731% | Below |
| O4 | 4.059% | Below |
| O5 | 3.324% | Below |

Only O1 exceeds `r`. Its mechanism retains outcome-dependent Search data and distribution barriers while also carrying YouTube network effects and Cloud switching/scale barriers. Those barriers sit in the Services and Cloud segments that produce substantially all forecast revenue, so the excess return is not being assigned to an immaterial segment.

The Android/Play moat row did, however, improperly combine two buckets. Because the Search/Chrome/Android distribution row already captures installed distribution, the Android/Play developer-user item is corrected to the single **Network effects** bucket. Its durability remains outcome-dependent because the implemented Epic remedies, DMA interoperability and alternative billing attack the network. The classification correction has no modeled value effect. [Alphabet 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), Item 1 and Note 10; [Alphabet Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), Note 10 and segment note.

### 6. The fade remains a disclosed judgment

Holding period-6 growth and operating/reinvestment ratios through period 10 and the terminal year changes the original values by:

- O1: **+$13.37**
- O2: **−$8.96**
- O3: **+$3.33**
- O4: **−$11.89**
- O5: **−$15.62**
- Weighted: **−$2.26**

This does not establish that the modeled fade is wrong: management provides no year-6-to-year-10 targets. It does establish that O2, O4 and O5 benefit materially from declining capital intensity after period 6. The sensitivity remains separate and unapplied.

### 7. The “operating balance sheet” is only an invested-capital roll

The original schedule proves:

- closing invested capital = opening invested capital + net investment;
- closing debt = opening debt + net borrowing; and
- invested capital = debt + owner capital.

Those identities all rechecked exactly. It does not separately forecast operating cash, receivables, inventory, PP&E, intangibles, operating liabilities and deferred revenue. Consequently, it is not possible to verify a full asset-equals-liabilities-plus-equity balance sheet or the individual working-capital assumptions. This omission does not by itself produce a computable per-share correction, but it limits the evidentiary strength of the balance-sheet ROIC figures.

### 8. Outcomes and probabilities withstand challenge

The outcomes remain a causal matrix rather than overlapping bull/base/bear bands:

- O1 requires both Search/AI monetization and Cloud-capital feedback to succeed.
- O2 requires Search retention with incomplete monetization and merely adequate Cloud returns.
- O3 requires Search-interface erosion but successful Cloud replacement economics.
- O4 requires resilient Search but poor Cloud/capacity returns.
- O5 requires both mechanisms to deteriorate.

Default remains separately excluded because the latest filing shows $265.1 billion of cash, cash equivalents and marketable securities, additional nonmarketable investments, profitable consolidated operations and long-dated financing. No post-valuation Alphabet filing or company release was found as of the retrieval time below. [SEC Alphabet filing history](https://www.sec.gov/edgar/browse/?CIK=CIK0001652044); [Alphabet Investor Relations](https://abc.xyz/investor/).

No outcome or probability changes.

## Corrections and verification

### Rechecked trailing baseline

| Line | FY2025 | 9M26 | 9M25 | TTM |
|---|---:|---:|---:|---:|
| Revenue [DA] | 402,836 | 357,269 | 289,007 | **471,098** |
| Net income available to common [DA] | 132,170 | 200,855 | 97,715 | **235,310** |
| P&E depreciation [DA] | 21,136 | 21,955 | 15,096 | **27,995** |
| Total D&A [DA] | 21,511 + undisclosed Q4 amortization | 22,875 | 15,471 | **28,915 + undisclosed Q4 amortization** |
| Capex [DA] | 91,447 | 131,953 | 63,596 | **159,804** |
| Operating working-capital investment [DA] | (3,844) | 35,132 | 797 | **30,491** |
| Debt proceeds [DA] | 64,564 | 85,222 | 38,002 | **111,784** |
| Debt repayments [DA] | 32,427 | 8,879 | 26,094 | **15,212** |
| Net borrowing [DA] | 32,137 | 76,343 | 11,908 | **96,572** |

The mechanical, unnormalized owner-cash floor also rechecks:

`235,310 + (28,915 + undisclosed Q4 amortization) − 159,804 − 30,491 − 34,270 acquisitions + 96,572 = 136,232 + undisclosed Q4 amortization.`

This remains an unnormalized baseline because it includes investment gains and temporary legal, tax and working-capital effects.

### Corrected valuation reconciliation

| Outcome | Original | After broker correction | After DTL correction | Final after operating-cash interest | Final, zero net borrowing | Original no-fade sensitivity |
|---|---:|---:|---:|---:|---:|---:|
| O1 Platform Flywheel | 304.85 | 304.33 | 300.86 | **301.25** | 278.78 | 318.23 |
| O2 Managed Migration | 161.85 | 161.33 | 157.89 | **158.29** | 136.29 | 152.89 |
| O3 Cloud Offset | 128.98 | 128.46 | 125.03 | **125.43** | 103.59 | 132.31 |
| O4 Search Subsidy | 90.57 | 90.01 | 86.30 | **86.70** | 60.36 | 78.68 |
| O5 Dual Erosion | 30.58 | 30.17 | 27.38 | **27.78** | 16.72 | 14.96 |
| **Probability-weighted** | **170.82** | **170.30** | **166.87** | **167.26** | **145.40** | **168.56** |

The reproducible PowerShell calculation is [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261113T000700Z-e10b/workings/04-refute-recompute.ps1), SHA-256 `B6F6C0B0273B861F9503418BE9304B36A79C94C3FD4F779BF5A3735082E47D27`.

## Source register

All web sources were retrieved or rechecked at **2026-11-12 19:07 CST**.

| ID | Primary source and precise locator |
|---|---|
| S1 | SEC/Alphabet, [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm): cover; balance sheet p. 4; cash-flow statement pp. 8–9; Notes 3, 6, 7, 10, 12, 13 and 15; MD&A pp. 44–57. |
| S2 | SEC/Alphabet, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm): Item 1; statements pp. 48–52; Notes 3, 6, 10, 12, 14 and 15. |
| S3 | Alphabet Investor Relations, [Q3 2026 earnings call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx): CFO Cloud backlog, capex, depreciation, cash-flow, margin and 2027 outlook remarks. |
| S4 | U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve): November 12, 2026 row, one-month and ten-year columns. |
| S5 | Aswath Damodaran/NYU Stern, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444): November 1, 2026 trailing-12-month adjusted-payout ERP. |
| S6 | SEC, [Alphabet filing history](https://www.sec.gov/edgar/browse/?CIK=CIK0001652044), and Alphabet, [Investor Relations](https://abc.xyz/investor/): latest filing and release indexes. |

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | The model added investments gross while leaving the $3,886 broker payable for unsettled investment trades in operating liabilities. Remove it from excess assets and operating liabilities; recompute `L`. S1, Note 13. | Confirmed | Yes | O1 **−$0.53**; O2 **−$0.52**; O3 **−$0.52**; O4 **−$0.56**; O5 **−$0.42**; weighted **−$0.52**, exact corrected calculation. |
| **R2** | Assumption | Gross excess assets ignored tax on unrealized equity gains. S1 reports $125,693 of nine-month unrealized gains and says the gains create DTLs at statutory rates. Apply a $26,395.53 federal DTL estimate and recompute `L`. | Confirmed | Yes | O1 **−$3.47**; O2 **−$3.44**; O3 **−$3.43**; O4 **−$3.71**; O5 **−$2.78**; weighted **−$3.44**, estimate. |
| **R3** | Calculation error | The model retained $30,000 of operating cash but excluded all interest income. At least $14,305 is disclosed interest-bearing cash equivalents. Add interest at the 4.12% one-month Treasury yield, after tax, with a level terminal perpetuity. S1 Note 3; S4. | Confirmed | Yes | O1 **+$0.40**; O2 **+$0.40**; O3 **+$0.40**; O4 **+$0.40**; O5 **+$0.40**; weighted **+$0.40**, estimate. |
| **R4** | Assumption | O3 period-1 capex implies only $202.6 billion annualized for calendar 2027, versus management’s expectation of a significant increase from a $200 billion FY2026 midpoint. No numerical target was supplied. S3. | Partly confirmed | No | Negative if capex is raised; cannot compute without inventing a quantitative meaning for “significant.” |
| **R5** | Assumption | Period-6 ratios are treated as the pre-fade sensitivity even though management provides no medium-term ratios. The sensitivity does not establish which fade is correct. | Unresolved | No | O1 **+$13.37**; O2 **−$8.96**; O3 **+$3.33**; O4 **−$11.89**; O5 **−$15.62**; weighted **−$2.26**, separate sensitivity estimate. |
| **R6** | Assumption | The Android/Play item combined network effects and ecosystem control, contrary to the one-bucket rule. Reclassify it to **Network effects**; distribution is already captured by the separate Search/Chrome/Android item. S2 Item 1 and Note 10; S1 Note 10. | Confirmed | Yes | **$0.00** for every outcome and weighted value; classification only. |
| **R7** | Calculation error | The model rolls only invested capital and debt, not a full operating balance sheet. Capital identities check, but individual assets and liabilities cannot be verified. | Confirmed | No | Cannot compute: separate forecast asset and liability assumptions are absent. |
| **R8** | Assumption | The October Waymo loan bears Term SOFR plus 5.25%, while the model applies the common 5.0% first-period rate. The filing does not specify the selected tenor/reset path. S1, Note 6 and subsequent-events disclosure. | Confirmed but immaterial | No | Using the one-month Treasury merely as a Term-SOFR proxy gives approximately **−$0.01** in period 1 for each outcome; full-path effect cannot be established. |
| **R9** | Assumption | $128.2 billion of nonmarketable equity securities uses the measurement alternative and is remeasured only upon observable transactions or impairment; carrying value is not a current exit value for most holdings. S1, Note 3. | Confirmed | No | Direction and amount cannot be computed without a current valuation or transaction for the principal private holding. |

## Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 Platform Flywheel | $304.85 | $304.85 |
| O2 Managed Migration | $161.85 | $161.85 |
| O3 Cloud Offset | $128.98 | $128.98 |
| O4 Search Subsidy | $90.57 | $90.57 |
| O5 Dual Erosion | $30.58 | $30.58 |
| **Probability-weighted** | **$170.82** | **$170.82** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.25 | **$301.25** |
| O2 | Managed Migration | 0.35 | **$158.29** |
| O3 | Cloud Offset | 0.17 | **$125.43** |
| O4 | Search Subsidy | 0.15 | **$86.70** |
| O5 | Dual Erosion | 0.08 | **$27.78** |
| **Weighted** | **Scenario value** | **1.00** | **$167.26** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O1 | 0.25 → 0.25 | $304.85 → $304.33 |
| R1 | O2 | 0.35 → 0.35 | $161.85 → $161.33 |
| R1 | O3 | 0.17 → 0.17 | $128.98 → $128.46 |
| R1 | O4 | 0.15 → 0.15 | $90.57 → $90.01 |
| R1 | O5 | 0.08 → 0.08 | $30.58 → $30.17 |
| R1 | Weighted | 1.00 → 1.00 | $170.82 → $170.30 |
| R2 | O1 | 0.25 → 0.25 | $304.33 → $300.86 |
| R2 | O2 | 0.35 → 0.35 | $161.33 → $157.89 |
| R2 | O3 | 0.17 → 0.17 | $128.46 → $125.03 |
| R2 | O4 | 0.15 → 0.15 | $90.01 → $86.30 |
| R2 | O5 | 0.08 → 0.08 | $30.17 → $27.38 |
| R2 | Weighted | 1.00 → 1.00 | $170.30 → $166.87 |
| R3 | O1 | 0.25 → 0.25 | $300.86 → $301.25 |
| R3 | O2 | 0.35 → 0.35 | $157.89 → $158.29 |
| R3 | O3 | 0.17 → 0.17 | $125.03 → $125.43 |
| R3 | O4 | 0.15 → 0.15 | $86.30 → $86.70 |
| R3 | O5 | 0.08 → 0.08 | $27.38 → $27.78 |
| R3 | Weighted | 1.00 → 1.00 | $166.87 → **$167.26** |
| R6 | O1–O5 | Unchanged | Unchanged; moat-bucket reclassification only |