# Sandisk Corporation (SNDK) — Refute

**Result:** the original DCF arithmetic reproduces, but three calculation errors change the probability-weighted value from **$1,201.69 to $1,205.11 per pre-split share**. The outcome definitions and probabilities remain unchanged.

The corrected values are:

| Outcome | Modeled value | Corrected value | Change |
|---|---:|---:|---:|
| O1 HBF Platform | $2,107.16 | **$2,113.45** | +$6.29 |
| O2 Contracted Reset | $1,778.78 | **$1,784.02** | +$5.24 |
| O3 Capacity Rebalance | $693.27 | **$695.04** | +$1.77 |
| O4 Contract Unwind | $202.18 | **$202.53** | +$0.36 |
| O5 Execution Fracture | $331.98 | **$332.67** | +$0.70 |
| **Weighted** | **$1,201.69** | **$1,205.11** | **+$3.42** |

All figures are USD millions except per-share amounts. Sources were retrieved November 15, 2026 at approximately 02:51 CST. “Fact” means a primary-source disclosure, “derived” means reproduced arithmetic, and “judgment” means an assumption.

## Findings first

### R1 — Period 1 omitted one day

The model says period 1 covers November 15, 2026 through November 15, 2027, but its fiscal-quarter components total only 364 days:

\[
47+91+91+91+44=364.
\]

Sandisk states that FY2027 contains four 13-week quarters and ends July 2, 2027. Q1 ended October 2, 2026. Therefore:

- November 15, 2026 to January 1, 2027: 47 future days.
- FY2027 Q3 and Q4 plus FY2028 Q1: \(3\times91=273\) days.
- October 2 through November 15, 2027 inclusive: 45 days.

The correct final stub is **45/91**, not 44/91, giving 365 days. [Sandisk FY2027 Q1 Form 10-Q, Note 1 “Fiscal Year,” p. 11](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

This error scales period-1 revenue and the calibrated segment bases, so it affects all later revenue and cash flows. Exact weighted effect: **+$3.42/share**.

### R2 — The undrawn revolver is not costless

The model set all interest expense to zero. Funded debt is zero, but Sandisk must pay a **0.175% annual commitment fee** on its undrawn $1.5 billion revolver. The facility expires September 9, 2031. [Sandisk FY2027 Q1 Form 10-Q, Note 8, pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

The correction charges:

- Periods 1–4: \(1{,}500\times0.175\%=\$2.625\) million annually.
- Period 5: \(2.625\times298/365=\$2.143\) million.
- Thereafter: zero; no unsubstantiated renewal is assumed.

The after-tax weighted effect is **−$0.05/share**.

### R3 — The $70 million time deposit was in both excess assets and operating NWC

The $70 million short-term time deposit is presented within “Other current assets.” Research correctly treated it as excess liquidity, but the model also left the entire $574 million of other current assets inside operating NWC. [Sandisk FY2027 Q1 Form 10-Q, Note 6 “Short-term investments,” p. 17 and cash-flow statement p. 8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

This did not double-count opening equity value because residual operating capital absorbed the classification, but it caused the terminal working-capital formula to grow the excess deposit at 2%. Corrected opening balances are:

\[
\text{NWC}=6{,}585-70=6{,}515
\]

\[
\text{other operating capital}=13{,}736-6{,}515-705=6{,}516.
\]

Exact effect: **+$0.049/share for every outcome**, or **+$0.05 weighted**.

### R4 — The “normalized” TTM owner-cash check retained NBM cash receipts

The previous $15.834 billion check removed the Nanya gain and debt repayment but retained customer NBM prepayments and refundable deposits. Sandisk itself excludes these payments from adjusted free cash flow because they do not represent underlying operating cash generation.

The TTM NBM receipts were:

\[
2{,}476+465-0=2{,}941.
\]

Therefore:

\[
15{,}834-2{,}941=\mathbf{12{,}893}
\]

is the comparable owner-cash check after also removing NBM cash receipts. The correction does **not** alter the DCF because the schedules were anchored to outcome-specific reinvestment and management’s adjusted cash-conversion framework, not directly to the $15.834 billion diagnostic. [Sandisk FY2026 results, cash-flow reconciliation](https://investor.sandisk.com/news-releases/news-release-details/sandisk-reports-fiscal-fourth-quarter-2026-financial-results); [Sandisk FY2027 Q1 results, cash-flow reconciliation](https://investor.sandisk.com/news-releases/news-release-details/sandisk-reports-fiscal-first-quarter-2027-financial-results).

### R5 — Flash Ventures is not an evidenced comparative cost advantage

The filing demonstrates installed manufacturing access, approximately 50% output rights, shared capital funding, and restrictions on alternative manufacturing. It does not disclose lower cost per bit or better yield than Samsung, SK hynix, Micron or YMTC.

The existing barrier is therefore better classified as **Efficient scale and entry deterrence**, rather than “Cost advantage”:

- **Benefit:** cost-based access to installed wafer capacity and avoidance of greenfield entry investment.
- **Barrier:** sunk jointly funded fabs, contractual output rights and restrictions on third-party manufacturing.
- **End condition:** December 31, 2034, earlier dissolution/default, adverse renegotiation or process obsolescence.
- **Durability:** time-boxed.

[Sandisk FY2026 Form 10-K, Risk Factors pp. 18–21 and Note 10 pp. 82–89](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); [FY2027 Q1 Form 10-Q, Note 10 pp. 20–22](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

This has **zero valuation effect**: the model already ends the Flash Ventures benefit after 2034, and every terminal marginal return is below \(r\).

### R6 — Patent durability was too broadly labeled

Approximately 8,000 issued patents and process trade secrets remain legitimate protected-IP barriers, but combining them into one “outcome-dependent” item without naming the relevant outcomes or expiry ladder was imprecise.

The corrected classification is:

- Issued patents: **time-boxed**, ending at individual expiry, invalidation or design-around; the portfolio expiry ladder is not disclosed.
- Process trade secrets: protection ends at leakage, independent discovery or process obsolescence.
- Neither supports terminal returns because no patent or trade-secret evidence establishes protection beyond period 10.

The valuation effect is **$0**.

### R7 — Downside period-1 margins conceal a sharper post-guidance assumption

O4 and O5 assume the remaining guided Q2 stub is delivered before the adverse mechanism. Combining that stub at the guided 79.17% operating margin with the modeled full-period margins implies:

| Outcome | Full-period operating margin | Implied margin after guided Q2 stub |
|---|---:|---:|
| O4 Contract Unwind | 9.00% | **(10.31%)** |
| O5 Execution Fracture | 15.00% | **1.17%** |

Those implied post-stub margins are arithmetically consistent with the schedules, but were not disclosed. No primary evidence can set a better breach date or post-event margin because the outcomes are hypothetical. The finding is therefore not applied.

### R8 — The October 2 to November 15 balance-sheet gap remains unresolved

The model uses the October 2 balance sheet at the November 15 valuation date and assumes zero intervening net cash change. Q2 guidance indicates substantial operating profit, but there is no filed information for working capital, Flash Ventures funding, capex, repurchases or the exact valuation-date diluted share count.

The effect cannot be signed. With shares held constant, each $151 million of undisclosed net cash would equal approximately $1/share, but actual repurchases would change both cash and shares. The zero-change proxy remains disclosed rather than silently estimated.

### Rejected challenge — Other reinvestment is not demonstrably overstated

The model’s “other reinvestment” is large, but an uplift is not supported. Management’s FY2028–FY2030 framework pairs approximately 75% non-GAAP operating margin with only approximately 50% adjusted free-cash-flow margin, while separately describing capital intensity as mid-single digits. That leaves a substantial cash-conversion gap for taxes, working capital and Flash Ventures funding. [Sandisk Investor Day, “Sustainable Value Creation,” Long-Term Sustainable Model table](https://investor.sandisk.com/static-files/9023ed3e-9baf-44f1-944d-dbe81121ea31).

The exact classification between working capital, Flash Ventures funding and other manufacturing investment remains uncertain, but primary evidence does not support reducing aggregate reinvestment.

## Reverification and corrections

### Rate and security

The common hurdle remains correct:

\[
r=5.15\%+4.41\%=\mathbf{9.56\%}.
\]

- Treasury 10-year nominal par yield: **5.15% on November 13, 2026**, the latest observation before the Sunday valuation date. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Damodaran trailing-12-month adjusted-payout implied ERP: **4.41% on November 1, 2026**. [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Valuation date: **November 15, 2026 CST**.
- Security: Sandisk Corporation common stock, Nasdaq Global Select Market, ticker SNDK.
- Diluted count: **151 million pre-split shares**. The eight-for-one split does not become effective until November 19, so pre-split presentation is correct. [Sandisk October 29, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndk-20261029.htm).
- Excess assets: **$4,398 million**.
- Opening funded debt: zero.
- Corrected opening operating invested capital: **$13,736 million**.
- \(L=0\%\); net borrowing remains zero in every outcome.

No issuer financial release or operating filing later than the valuation date was available. The November 6 Schedule 13G/A is an ownership filing and does not change an outcome mechanism.

### Independently rederived TTM baseline

\[
\text{TTM}=\text{FY2026}+\text{Q1 FY2027}-\text{Q1 FY2026}.
\]

| Line | FY2026 | Q1 FY2027 | Q1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 20,248 | 11,031 | 2,308 | **28,971** |
| Net income | 11,433 | 8,101 | 112 | **19,422** |
| D&A | 149 | 43 | 36 | **156** |
| PP&E capex | 177 | 54 | 50 | **181** |
| Working-capital investment | 212 | 1,347 | (250) | **1,809** |
| SBC, memo only | 232 | 91 | 53 | **270** |

Sources: [Sandisk FY2026 Form 10-K, consolidated statements and cash flows](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm); [Sandisk FY2027 Q1 Form 10-Q, statements pp. 5–8](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

Owner-cash checks:

\[
19{,}422+156-181-1{,}809-433-1{,}400
=\mathbf{15{,}755}
\]

reported owner cash including debt repayment, and:

\[
(19{,}422-1{,}321)+156-181-1{,}809-433
=\mathbf{15{,}834}
\]

after removing the Nanya gain and debt repayment. Excluding $2.941 billion of TTM NBM receipts gives:

\[
\mathbf{12{,}893}.
\]

The last figure is a corrected diagnostic, not a DCF input.

### Corrected period-1 test

Guidance benchmarks are $49.6 billion annualized revenue, 79.17% implied GAAP operating margin and 14.3% non-GAAP tax. Latest-quarter annualized benchmarks are $44.124 billion revenue, 79.59% operating margin, $216 million PP&E capex and $172 million D&A. [Sandisk FY2027 Q1 presentation, pp. 5–7 and 15](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f).

| Outcome | Revenue | Operating margin | PP&E capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| O1 HBF Platform | **50,662.0** | 76.50% | 304.0 | 405.3 | 14.30% |
| O2 Contracted Reset | **50,478.1** | 75.70% | 302.9 | 403.8 | 14.30% |
| O3 Capacity Rebalance | **44,399.6** | 55.00% | 310.8 | 444.0 | 15.00% |
| O4 Contract Unwind | **29,673.6** | 9.00% | 445.1 | 445.1 | 10.00% |
| O5 Execution Fracture | **36,113.2** | 15.00% | 722.3 | 541.7 | 15.00% |

O1 and O2 remain within 2% of the annualized guidance benchmark. Their divergence from the Q1 run rate is mostly already contained in Q2 guidance. O3–O5 differ because their defining mechanisms occur after the guided Q2 stub.

Corrected period-1 owner-cash bridges:

| ID | Net income | + D&A | − Capex | − WC investment | − Other reinvestment | Owner cash |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 33,212.0 | 405.3 | (304.0) | (2,533.1) | (5,572.8) | **25,207.4** |
| O2 | 32,745.4 | 403.8 | (302.9) | (2,523.9) | (5,047.8) | **25,274.6** |
| O3 | 20,754.6 | 444.0 | (310.8) | (1,332.0) | (3,552.0) | **16,003.8** |
| O4 | 2,401.2 | 445.1 | (445.1) | **+1,186.9 release** | (1,335.3) | **2,252.8** |
| O5 | 4,602.2 | 541.7 | (722.3) | **+722.3 release** | (1,625.1) | **3,518.8** |

SBC remains expensed inside net income and is not added back.

### Corrected annual schedules

Each cell is **revenue / owner cash**. Discount factors use repeated decimal multiplication by 1.0956.

| T / end date | DF | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|---:|
| 1 / 2027-11-15 | 1.095600 | 50,662.0 / 25,207.4 | 50,478.1 / 25,274.6 | 44,399.6 / 16,003.8 | 29,673.6 / 2,252.8 | 36,113.2 / 3,518.8 |
| 2 / 2028-11-15 | 1.200339 | 59,538.9 / 28,844.3 | 59,003.4 / 28,053.9 | 47,190.3 / 11,793.6 | 25,423.4 / (638.2) | 32,592.2 / 808.6 |
| 3 / 2029-11-15 | 1.315092 | 72,286.4 / 33,856.7 | 68,464.6 / 32,052.9 | 50,731.0 / 12,678.6 | 30,613.6 / (79.0) | 36,889.9 / 1,630.1 |
| 4 / 2030-11-15 | 1.440815 | 87,775.9 / 39,716.4 | 79,481.4 / 36,630.8 | 54,554.5 / 13,634.3 | 36,191.9 / 2,241.5 | 42,515.3 / 3,998.5 |
| 5 / 2031-11-15 | 1.578556 | 98,857.4 / 42,220.2 | 85,612.5 / 36,777.4 | 55,813.8 / 12,612.2 | 39,760.9 / 3,735.7 | 47,189.4 / 5,918.2 |
| 6 / 2032-11-15 | 1.729466 | 106,339.0 / 41,833.8 | 90,567.6 / 35,606.6 | 56,680.2 / 10,794.7 | 42,472.9 / 4,629.5 | 50,933.1 / 7,283.4 |
| 7 / 2033-11-15 | 1.894803 | 112,210.2 / 39,610.2 | 94,519.0 / 31,474.8 | 57,375.1 / 8,901.7 | 44,543.7 / 4,008.9 | 53,432.7 / 6,975.6 |
| 8 / 2034-11-15 | 2.075947 | 116,724.3 / 41,051.9 | 97,727.2 / 29,440.3 | 58,140.4 / 7,023.4 | 46,275.0 / 3,584.0 | 55,014.3 / 5,501.4 |
| 9 / 2035-11-15 | 2.274407 | 119,650.2 / 24,953.0 | 100,096.1 / 19,198.4 | 58,954.5 / 6,019.3 | 47,623.2 / 2,609.7 | 56,098.1 / 4,117.6 |
| 10 / 2036-11-15 | 2.491840 | 122,322.1 / 18,996.6 | 102,288.4 / 14,576.1 | 59,946.4 / 5,473.1 | 48,653.2 / 2,189.4 | 57,185.2 / 3,637.0 |

### Terminal and balance-sheet tests

Terminal cash flow is period 11, calculated from period 10. NOPAT equals after-tax operating income because there is no terminal debt, interest or excess-asset income.

| Item | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| Terminal revenue | 124,768.5 | 104,334.2 | 61,145.3 | 49,626.2 | 58,328.9 |
| NOPAT | 26,613.1 | 20,606.0 | 8,211.8 | 3,920.5 | 6,451.2 |
| D&A | 2,869.7 | 2,399.7 | 1,589.8 | 1,389.5 | 1,633.2 |
| Capex | 3,743.1 | 3,338.7 | 2,017.8 | 1,637.7 | 2,041.5 |
| Terminal NWC | 25,509.5 | 23,668.1 | 16,523.0 | 6,295.6 | 8,330.1 |
| WC investment | 500.2 | 464.1 | 324.0 | 123.4 | 163.3 |
| Other reinvestment | 5,614.6 | 4,173.4 | 1,834.4 | 1,240.7 | 2,041.5 |
| Net investment | 6,988.1 | 5,576.5 | 2,586.4 | 1,612.2 | 2,613.2 |
| Terminal owner cash | **19,625.0** | **15,029.5** | **5,625.5** | **2,308.2** | **3,838.0** |
| Terminal invested capital | 127,962.4 | 104,823.6 | 67,913.7 | 31,695.5 | 42,857.9 |
| \(g/\) reinvestment rate | **7.62%** | **7.39%** | **6.35%** | **4.86%** | **4.94%** |
| Balance-sheet marginal return | **7.47%** | **7.25%** | **6.23%** | **4.77%** | **4.84%** |
| Whole-capital ROIC | 21.38% | 20.19% | 12.33% | 12.69% | 15.53% |

Every marginal return remains below the 9.56% hurdle. No perpetual value-creating reinvestment therefore depends on a moat.

For every period and outcome:

\[
IC_t=IC_{t-1}+\text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment}.
\]

The maximum reproduced balance-sheet roll difference was **$0.000000**. The schedule is an invested-capital roll, not a complete projected GAAP balance sheet; tax, cash and individual liability accounts cannot be independently reconciled without additional assumptions.

### Fade and rate tests

| Outcome | Corrected value | \(r-100\) bp | \(r+100\) bp | Period-8 ratios held |
|---|---:|---:|---:|---:|
| O1 | $2,113.45 | $2,358.51 | $1,920.42 | $2,966.16 |
| O2 | $1,784.02 | $1,976.02 | $1,632.04 | $2,360.59 |
| O3 | $695.04 | $764.79 | $640.10 | $756.95 |
| O4 | $202.53 | $229.07 | $182.01 | $256.51 |
| O5 | $332.67 | $377.02 | $298.32 | $402.80 |

The post-2034 fade remains material, particularly for O1 and O2, and should remain. Holding period-8 ratios indefinitely would contradict the finite NBM terms, December 2034 Flash Ventures expiration and absence of a demonstrated structural moat.

### Corrected valuation arithmetic

| Item | O1 | O2 | O3 | O4 | O5 |
|---|---:|---:|---:|---:|---:|
| PV of periods 1–10 | 210,557.4 | 185,207.4 | 70,691.8 | 13,931.9 | 25,462.2 |
| Terminal value at period 10 | 259,589.6 | 198,803.5 | 74,410.8 | 30,532.3 | 50,767.6 |
| PV of terminal value | 104,175.8 | 79,781.8 | 29,861.8 | 12,252.9 | 20,373.5 |
| Excess assets | 4,398.0 | 4,398.0 | 4,398.0 | 4,398.0 | 4,398.0 |
| Equity value | 319,131.3 | 269,387.1 | 104,951.6 | 30,582.8 | 50,233.7 |
| Shares | 151 | 151 | 151 | 151 | 151 |
| Per-share value | **$2,113.45** | **$1,784.02** | **$695.04** | **$202.53** | **$332.67** |

Net borrowing is zero, so every value with net borrowing set to zero is identical.

## Outcome and probability challenge

The outcome hierarchy remains mutually exclusive:

1. O5 applies first for a material Sandisk/Kioxia execution failure.
2. Otherwise O4 applies for a material customer-contract unwind.
3. Otherwise O1 applies if HBF obtains multiple qualifications and becomes a material profit pool.
4. Without material HBF, O3 applies if contracts perform but competitive supply restores compression.
5. O2 is the remaining contracted-reset path.

HBF success and industry capacity response can coexist, but the hierarchy assigns the path to O1 only when HBF becomes the distinct material mechanism; the O1 margin fade already includes later competitive erosion. Ordinary macroeconomic, tax, regulatory and geopolitical shocks remain conditions inside the five outcomes.

No separate default or restructuring outcome is supported. Sandisk had $5.136 billion cash, no funded debt and $1.5 billion undrawn revolving capacity. Customer breach and execution impairment are already captured in O4 and O5. [Sandisk FY2027 Q1 Form 10-Q, balance sheet p. 5 and Note 8 pp. 18–19](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

The probability rationales remain supported and sum to exactly 1.000000000. No probability changes are warranted.

## Competitive-advantage correction

| Item | Segment | Corrected bucket | Benefit | Barrier | End condition | Durability |
|---|---|---|---|---|---|---|
| Flash Ventures manufacturing platform | Whole company | **Efficient scale and entry deterrence** | Cost-based access to installed capacity and avoidance of greenfield entry investment | Sunk jointly funded fabs, contractual output rights and restrictions on alternative manufacturing | December 31, 2034, dissolution/default, adverse renegotiation or technological obsolescence | Time-boxed |
| Multi-year NBMs | Whole company | Switching costs and lock-in | Captive stated-volume demand and improved production planning | Enforceable purchase commitments, deposits, collateral and financial guarantees | Contract expiry, breach, termination or adverse renewal | Time-boxed |
| Issued patents | Whole company | Protected IP | Copying deterrence and prospective protection of process/product economics | Issued patent rights | Individual expiry, invalidation or design-around; expiry ladder undisclosed | Time-boxed; no terminal support |
| Process trade secrets | Whole company | Protected IP | Prospective protection of process know-how | Confidentiality controls and secrecy | Leakage, independent discovery or process obsolescence | No terminal support established |

Current margins, market share, RPO, product quality, HBF’s open standard, AI demand and the size of the patent portfolio remain results, opportunities or product merits rather than separate moats.

## Required closing tables

### Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Period 1 used 47/91 + three full 13-week quarters + 44/91 = 364 days although November 15, 2026 to November 15, 2027 is 365 days. Sandisk states FY2027 has 13-week quarters. Correct final stub is 45/91. | Confirmed | Yes | Exact: O1 **+$6.30**; O2 **+$5.25**; O3 **+$1.78**; O4 **+$0.37**; O5 **+$0.70**; weighted **+$3.42**. |
| **R2** | Calculation error | The schedule set interest expense to zero but omitted the contractual 0.175% fee on the undrawn $1.5 billion revolver through September 9, 2031. | Confirmed | Yes | Exact: O1 **−$0.05**; O2 **−$0.05**; O3 **−$0.05**; O4 **−$0.06**; O5 **−$0.05**; weighted **−$0.05**. |
| **R3** | Calculation error | The $70 million time deposit was classified as excess but remained in operating NWC, causing it to grow in the terminal WC formula. | Confirmed | Yes | Exact: **+$0.05** for each outcome and weighted value. |
| **R4** | Assumption | The $15.834 billion “normalized” TTM owner-cash check retained $2.941 billion of NBM prepayments/deposits that the company excludes from underlying adjusted FCF. Corrected diagnostic is $12.893 billion. | Confirmed | No; diagnostic was not a DCF input | Exact valuation effect: **$0** for all outcomes and weighted value. |
| **R5** | Assumption | Flash Ventures has installed, contracted access and entry barriers, but no disclosed comparative cost/bit or yield advantage over actual NAND rivals. Reclassify from Cost advantage to Efficient scale and entry deterrence. | Partly confirmed | Yes | Exact: **$0** for all outcomes and weighted value because the model already ends the advantage after 2034 and terminal marginal returns remain below \(r\). |
| **R6** | Assumption | Patents and trade secrets were combined under an outcome-dependent durability label without named outcomes or an expiry ladder. Separate them and prevent either from supporting terminal excess returns. | Partly confirmed | Yes | Exact: **$0** for all outcomes and weighted value; no terminal excess return relied on them. |
| **R7** | Assumption | Delivering the guided Q2 stub before O4/O5 implies post-stub operating margins of (10.31%)/1.17%, respectively. Those assumptions were not disclosed, although they are arithmetically consistent. | Confirmed as disclosure weakness | No | Cannot compute: no sourced alternative event date or post-event margin exists. |
| **R8** | Assumption | October 2 balances were used at November 15 with zero intervening net cash change. Guidance suggests positive operations, but capex, WC, repurchases and valuation-date shares are unavailable. | Unresolved | No | Cannot sign or bound reliably; holding shares constant, $151 million of net cash equals approximately $1/share. |
| **R9** | Outside discrepancy | Large other reinvestment appeared potentially conservative, but the Investor Day framework’s 75% operating margin and 50% adjusted-FCF margin supports a substantial aggregate cash-conversion gap. No lower reinvestment path is evidenced. | Rejected | No | Not computed because primary evidence supports no alternative input. |

### Workings

| Outcome | Modeled value | Independently recomputed value |
|---|---:|---:|
| O1 HBF Platform | $2,107.16 | **$2,113.45** |
| O2 Contracted Reset | $1,778.78 | **$1,784.02** |
| O3 Capacity Rebalance | $693.27 | **$695.04** |
| O4 Contract Unwind | $202.18 | **$202.53** |
| O5 Execution Fracture | $331.98 | **$332.67** |
| **Weighted** | **$1,201.69** | **$1,205.11** |

The reproduced calculations and inputs are also preserved in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/SNDK/SNDK-20261115T074405Z-3539/workings/04-refute-recompute.ps1).

### Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | HBF Platform | 10% | **$2,113.45** |
| O2 | Contracted Reset | 40% | **$1,784.02** |
| O3 | Capacity Rebalance | 35% | **$695.04** |
| O4 | Contract Unwind | 10% | **$202.53** |
| O5 | Execution Fracture | 5% | **$332.67** |
| **Weighted** | **Scenario value** | **100%** | **$1,205.11** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R1 | O1 | 10% → 10% | $2,107.16 → $2,113.46 |
| R1 | O2 | 40% → 40% | $1,778.78 → $1,784.03 |
| R1 | O3 | 35% → 35% | $693.27 → $695.05 |
| R1 | O4 | 10% → 10% | $202.18 → $202.55 |
| R1 | O5 | 5% → 5% | $331.98 → $332.68 |
| R1 | Weighted | 100% → 100% | $1,201.69 → $1,205.11 |
| R2 | O1 | 10% → 10% | $2,113.46 → $2,113.40 |
| R2 | O2 | 40% → 40% | $1,784.03 → $1,783.97 |
| R2 | O3 | 35% → 35% | $695.05 → $694.99 |
| R2 | O4 | 10% → 10% | $202.55 → $202.49 |
| R2 | O5 | 5% → 5% | $332.68 → $332.62 |
| R2 | Weighted | 100% → 100% | $1,205.11 → $1,205.06 |
| R3 | O1 | 10% → 10% | $2,113.40 → $2,113.45 |
| R3 | O2 | 40% → 40% | $1,783.97 → $1,784.02 |
| R3 | O3 | 35% → 35% | $694.99 → $695.04 |
| R3 | O4 | 10% → 10% | $202.49 → $202.53 |
| R3 | O5 | 5% → 5% | $332.62 → $332.67 |
| R3 | Weighted | 100% → 100% | $1,205.06 → $1,205.11 |
| R5 | O1–O5 | Unchanged | Unchanged; moat-bucket correction only |
| R6 | O1–O5 | Unchanged | Unchanged; durability-class correction only |