# HUM refutation

The corrected probability-weighted fair value is **$346.92 per share**, down **$13.20** from the model stage’s $360.12. Four findings are applied: the period-1 bridge, the reinvestment fade, terminal treatment of O3’s finite tax-loss carryforward, and post-tender debt measurement. Outcomes and probabilities are unchanged.

Valuation date is **November 24, 2026**, read from the shell. All external sources below were retrieved November 24, 2026. **S** means sourced, **D** derived, and **J** judgment. The independent calculation is reproducible in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/HUM/HUM-20261124T202004Z-d2c4/workings/04-refute-recompute.ps1).

## Findings

### R1 — Period 1 did not use the remaining fiscal-year earnings

The model blended revenue using 37 days of FY2026 and 328 days of FY2027 but applied each outcome’s forward margin to all 365 days. That does not incorporate the sharply weaker guided remainder of 2026.

At September 30, Humana had reported $1.952 billion of nine-month Insurance operating income and $998 million of CenterWell operating income. Full-year guidance was approximately breakeven for Insurance and $1.3–$1.8 billion for CenterWell. Thus, the implied full fourth quarter is approximately negative $1.952 billion for Insurance and $302–$802 million for CenterWell; I use the $552 million midpoint. Eliminations/corporate lacks full-year guidance, so the latest quarterly $135 million result is the explicit judgment. [Humana, *3Q26 Detailed Earnings Release*, guidance p. 13 and segment schedules S-7/S-9](https://www.sec.gov/Archives/edgar/data/49071/000004907126000064/hum-2026q3xex99x2detailedx.htm).

The corrected period ending November 24, 2027 is:

| ID | Revenue before | Revenue corrected | Operating income before | Operating income corrected | Corrected owner cash flow |
|---|---:|---:|---:|---:|---:|
| O1 | $164,133.7m | $163,329.8m | $3,436.0m | $2,594.2m | $595.7m |
| O2 | $159,505.8m | $158,701.9m | $2,510.9m | $1,752.7m | $447.9m |
| O3 | $154,383.6m | $153,579.7m | $(436.0)m | $(893.0)m | $(2,156.9)m |

Revenue is calculated as `37/92 × remaining FY2026 guidance + 328/365 × FY2027 outcome revenue`. Earnings use the same structure. The CenterWell midpoint and latest quarterly corporate result are **J**; the remainder is **D from S/J**.

### R2 — O1 and O2 reinvestment did not fade toward their terminal economics

The original schedules reduced period-10 net investment to 15.3% of NOPAT in O1 and 16.7% in O2, followed immediately by terminal requirements of 25.0% and 33.33%. That contradicts the stated requirement that reinvestment fade toward its settled level.

I retain periods 1–5 and linearly fade `net investment / NOPAT` from period 5 to `g/R` in period 11. Other reinvestment is the balancing category.

| ID | Original P10 net investment/NOPAT | Corrected P5 | Corrected P10 | P11 `g/R` | Corrected P10 net investment |
|---|---:|---:|---:|---:|---:|
| O1 | 15.3% | 21.4% | 24.4% | 25.0% | $2,161.5m |
| O2 | 16.7% | 15.0% | 30.3% | 33.33% | $1,714.2m |
| O3 | 39.3% | — | 39.3% | 37.51% | $682.3m |

O3 was already close to its terminal requirement and is unchanged by this finding.

### R3 — A finite O3 tax shield would otherwise be capitalized forever

After correcting period 1, O3 reaches period 10 with a $526.8 million tax-loss carryforward. Applying it in period 11 and then capitalizing that period’s cash flow forever incorrectly makes a temporary tax benefit permanent.

I instead:

- calculate terminal value using fully taxed, steady-state period-11 net income;
- value the finite NOL separately as it is used;
- add its $48.4 million present value to equity.

O3’s normalized period-11 owner cash flow is $645.3 million, versus $774.3 million if the temporary shield were embedded in perpetuity. Its terminal-value PV becomes $4,536.2 million.

### R4 — The tender reduced carrying debt by less than accepted principal

The model began with reported carrying debt of $12.504 billion but subtracted $1.566 billion of accepted principal. Applying each note’s September 30 carrying-value-to-principal ratio to the accepted amount produces an estimated **$1.556 billion carrying-value reduction**, making post-tender opening debt **$10.948 billion**, not $10.938 billion.

Humana’s filing reports the individual carrying amounts in Note 12; the tender release reports accepted principal and consideration by issue. [Humana, *Q3 2026 Form 10-Q*, Note 12, pp. 24–25](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm); [Humana, *Final Results of Offers to Purchase Certain Debt Securities*, table and settlement paragraph](https://humana.gcs-web.com/news-releases/news-release-details/humana-announces-final-results-offers-purchase-cash-certain-its).

This is approximate because filing carrying values are rounded to millions and certain notes have fair-value hedge adjustments. The release also says accrued coupons were paid, but they are not separately deducted here because September 30 accruals were already within liabilities and the release does not quantify the payment.

## Corrections and checks

### Baseline and constants

The trailing baseline independently reproduces the research stage:

| Line | Research baseline | Recomputed | Status |
|---|---:|---:|---|
| Revenue | $154,185m | $154,185m | Holds |
| Operating income | $2,381m | $2,381m | Holds |
| Net income attributable to Humana | $1,246m | $1,246m | Holds |
| D&A | $763m | $763m | Holds |
| Capex | $592m | $592m | Holds |
| Working-capital investment | $(1,040)m | $(1,040)m | Holds |
| SBC | $231m | $231m | Holds |
| Acquisitions | $1,083m | $1,083m | Holds |

These equal FY2025 plus nine months 2026 minus nine months 2025. Sources are Humana’s FY2025 statements and 2026 interim income and cash-flow statements. [Humana, *2025 Form 10-K*, consolidated statements pp. 58–61 and SBC Note pp. 100–101](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm); [Humana, *Q3 2026 Form 10-Q*, statements pp. 3–8](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).

Other checks:

- `r = 4.92% + 4.41% = 9.33%` without intermediate rounding. The 4.92% is the November 23, 2026 nominal ten-year par yield. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, November 23 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% is the November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP. [Aswath Damodaran, *Equity Risk Premiums*, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text).
- Probabilities independently sum to exactly 1.00.
- Diluted shares remain 121.828 million under the mandated constant-share convention. [Humana, Q3 2026 Form 10-Q, EPS Note 9, p. 23](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).
- `L = 12,504 / (12,504 + 18,888) = 39.831804%`. Both inputs are reported September 30 carrying amounts. [Humana, Q3 2026 Form 10-Q, balance sheet p. 3](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm).
- Decimal arithmetic and repeated discount-factor multiplication checks pass: `0.10 + 0.20 = 0.30` and `1.10 × 1.10 = 1.2100`.
- Every annual operating balance sheet balances exactly in unrounded decimal arithmetic.

### Final economics

| ID | P10 operating margin | Explicit-period PV | P11 NOPAT | R | P11 reinvestment share / amount | P11 owner cash flow | PV of terminal value | Separate NOL shield PV | Equity value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4.43% | $33,550.8m | $9,165.7m | 14.00% | 25.00% / $2,291.4m | $6,946.3m | $48,830.5m | — | $83,281.3m |
| O2 | 3.33% | $23,454.3m | $5,858.1m | 10.50% | 33.33% / $1,952.7m | $3,971.0m | $27,915.1m | — | $52,269.4m |
| O3 | 1.43% | $(3,694.4)m | $1,776.1m | 9.33% | 37.51% / $666.3m | $645.3m | $4,536.2m | $48.4m | $1,790.2m |

Equity includes the unchanged $900 million gross Gentiva excess asset. Tax leakage remains unknown because the sale announcement did not disclose tax basis or transaction taxes; therefore $900 million remains a **J** limitation, not a provable correction.

Example period-10 balance checks are:

| ID | Invested capital | Debt | Common capital | Check |
|---|---:|---:|---:|---|
| O1 | $49,043.3m | $18,558.8m | $30,484.5m | $49,043.3m |
| O2 | $40,340.5m | $15,092.3m | $25,248.2m | $40,340.5m |
| O3 | $34,814.7m | $12,891.3m | $21,923.5m | $34,814.7m |

SBC remains an expense and is never added back. Owner cash flow is recomputed as `net income − net investment + net borrowing`, algebraically equivalent to the required expanded formula.

### Moat, margins and R

The challenge to O1’s and O2’s terminal return premiums is rejected.

- O1’s integrated-care platform is a whole-company strategic position, while O2’s asserted scale and operating-know-how moat is in Insurance, the dominant earnings segment. They are large enough to carry terminal economics if the respective outcome’s barrier holds.
- The barriers are outcome-dependent, not certain: O1 requires observable enterprise cost and quality benefits, while O2 requires local scale and Medicare know-how to survive despite weak customer captivity.
- Humana’s own counterevidence is strong—it says industry entry barriers are not substantial and members can move during annual enrollment—but this was already the basis for separating O3 from O1/O2. [Humana, *2025 Form 10-K*, Item 1A “Competition,” pp. 20–21](https://www.sec.gov/Archives/edgar/data/49071/000004907126000009/hum-20251231.htm).
- Recomputing the cited UnitedHealth comparison with average rather than ending invested capital gives **14.76%**:  
  `(32,287 × (1 − 4,829 / 20,071)) / average(156,958, 175,172)`. This supports, rather than refutes, O1’s 14.0% terminal `R`. [UnitedHealth Group, *2024 Form 10-K*, balance sheet pp. 40–41 and income statement p. 41](https://www.sec.gov/Archives/edgar/data/731766/000073176625000063/unh-20241231.htm).
- O2’s 10.5% remains a judgment only 1.17 percentage points above `r`, benchmarked below UnitedHealth. It is not proven wrong.
- The final period-10 margins of 4.43%, 3.33% and 1.43% remain within the cited benchmarks. Humana’s stated objective is a sustainable pretax margin of at least 3% in 2028. [Humana, *Q3 2026 Prepared Management Remarks*, p. 1](https://humana.gcs-web.com/static-files/87a928cc-8abf-4636-9e85-370745b2ac58).

### Outcomes and O4

The outcome set remains compliant:

- O1 depends on economically successful integration.
- O2 depends on ordinary underwriting and portfolio repair without an integrated-care moat.
- O3 depends on scale and know-how failing to protect returns.
- O4 depends on a separate legal, regulatory or reserve-driven capital shock.

Therefore O1 and O2 are not merely different numerical tails of the same cause, and O4 is not a macroeconomic condition embedded in the operating outcomes. Each probability has evidence on both sides, so none is changed.

O4’s $5.0 billion shock and $2.0 billion restructuring costs remain unsupported judgments. Humana says no possible loss or range can currently be estimated for the relevant legal matters. [Humana, Q3 2026 Form 10-Q, legal proceedings pp. 28–32](https://www.sec.gov/Archives/edgar/data/49071/000004907126000066/hum-20260930.htm). However, the objection to zero common recovery is rejected because the stated recovery calculation remains negative $5,705.1 million after the tender correction—and negative $3,705.1 million even if the $2 billion restructuring-cost judgment is removed. Evidence does not establish a different middle-case common recovery.

No filing or release after the November 24, 2026 valuation date existed at retrieval. The November 16 tender was the latest subsequent balance-sheet event found and is incorporated.

### Remaining limitations

- The corporate/eliminations component of the 37-day FY2026 remainder uses the latest $135 million quarterly result because management provided no corresponding full-year guidance.
- Ordinary October–November operating balance-sheet movements cannot be established from public filings; only the disclosed tender and clinic-JV changes are reflected after September 30.
- The tender carrying-value correction is estimated from rounded filing values and assumes proportional carrying adjustments within each note series.
- Gentiva is included at gross announced consideration without a disclosed tax adjustment.
- O4’s shock size and recovery haircuts remain judgments; public evidence supplies no reliable loss range.
- Constant shares, marginal borrowing at `L`, owners funding shortfalls without issuance, and refinancing existing debt are required policy conventions rather than evidenced forecasts.

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Period 1 blended revenue across the fiscal-year boundary but applied forward margins to the full period, omitting the guided weak FY2026 remainder; Humana 3Q26 Detailed Release, guidance p. 13 and S-7/S-9 | Confirmed; applied | **−$4.53/share** |
| R2 | Assumption | O1 and O2 period-10 reinvestment ratios fell away from, rather than faded toward, their stated `g/R` terminal requirements; model schedules and terminal formula | Confirmed; applied | **−$6.53/share** |
| R3 | Calculation error | After R1, O3’s finite $526.8m NOL would be included in period-11 cash flow and capitalized forever instead of being valued as a finite shield | Confirmed; applied | **−$2.08/share** |
| R4 | Calculation error | The model subtracted accepted principal from reported carrying debt; Note 12 carrying values and the tender’s accepted principal imply an approximately $10.9m smaller carrying-value reduction | Confirmed; applied | **−$0.06/share** |
| R5 | Assumption | The O1/O2 returns above `r` were challenged as unsupported by a current, sufficiently large moat; Humana 2025 10-K competition disclosure and UnitedHealth 2024 Form 10-K | Rejected | $0.00 |
| R6 | Assumption | The four outcomes were challenged as overlapping or missing a distinct alternative; the weigh-stage causes remain mutually distinct and probabilities have stated rationales | Rejected | $0.00 |
| R7 | Assumption | O4’s zero recovery was challenged as inconsistent with a recapitalization middle case; the loss range is unknowable, but the stated recovery remains below zero even without restructuring costs | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated Compounding | $704.87 | **$683.60** |
| O2 Insurance Repair | $445.31 | **$429.04** |
| O3 Structural Squeeze | $19.26 | **$14.69** |
| O4 Capital Restructuring | $0.00 | **$0.00** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $828.23 | $581.09 | $618.68 | $831.88 |
| O2 | $513.06 | $369.18 | $378.81 | $520.98 |
| O3 | $23.04 | $8.27 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Compounding | 0.25 | **$683.60** |
| O2 | Insurance Repair | 0.40 | **$429.04** |
| O3 | Structural Squeeze | 0.30 | **$14.69** |
| O4 | Capital Restructuring | 0.05 | **$0.00** |
|  | **Probability-weighted value** | **1.00** | **$346.92** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.25 → 0.25 | $704.87 → $695.39 |
| R1 | O2 | 0.40 → 0.40 | $445.31 → $438.09 |
| R1 | O3 | 0.30 → 0.30 | $19.26 → $21.71 |
| R2 | O1 | 0.25 → 0.25 | $695.39 → $683.65 |
| R2 | O2 | 0.40 → 0.40 | $438.09 → $429.10 |
| R3 | O3 | 0.30 → 0.30 | $21.71 → $14.77 |
| R4 | O1 | 0.25 → 0.25 | $683.65 → $683.60 |
| R4 | O2 | 0.40 → 0.40 | $429.10 → $429.04 |
| R4 | O3 | 0.30 → 0.30 | $14.77 → $14.69 |