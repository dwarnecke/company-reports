# Boeing (NYSE: BA) — Refute stage

The corrected probability-weighted scenario value is **$85.41 per diluted share**, down **$0.25** from $85.66. Probabilities and outcome definitions remain unchanged.

The only value correction is a terminal-value formula error. Two other errors—an internally inconsistent O2 test and misclassified trailing working capital—are corrected without changing value. Financing support and the 40-day balance-sheet gap remain unresolved rather than being filled with unsupported assumptions.

All calculations are reproduced in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/BA/BA-20261109T213919Z-8894/workings/04-refute-audit.ps1). Its decimal check returned `13 / 8 = 1.625`.

## Findings

### R1 — Terminal growth was not internally consistent

**Confirmed calculation error; applied.**

The model applied a 3% Gordon growth rate to terminal owner cash even though its terminal net investment made invested capital and debt grow at rates ranging from 2.17% to 4.43%. Because:

- ending debt equals `L × invested capital`;
- terminal borrowing equals `L × net investment`; and
- revenue is assumed to grow perpetually at 3%,

a steady-state terminal year requires:

`terminal net investment = 3% × P10 invested capital`.

The reported terminal net investment did not meet that identity:

| Outcome | P10 invested capital | Reported terminal net investment | Implied IC and debt growth | Corrected net investment | Corrected terminal capex |
|---|---:|---:|---:|---:|---:|
| O2 | 54,389.0 | 1,181.8 | 2.173% | 1,631.7 | 3,423.0 |
| O3 | 61,578.7 | 1,746.6 | 2.836% | 1,847.4 | 4,317.2 |
| O4 | 54,953.2 | 1,702.4 | 3.098% | 1,648.6 | 4,428.8 |
| O5 | 53,010.1 | 1,912.8 | 3.608% | 1,590.3 | 4,714.1 |
| O6 | 73,520.8 | 3,257.4 | 4.431% | 2,205.6 | 5,631.8 |

Corrected terminal capex is derived as:

`D&A − working-capital investment − other reinvestment + 3% × P10 invested capital`.

Because `L = 115.394%`, more terminal investment increases owner cash in O2 and O3: borrowing exceeds the investment it finances. That counterintuitive result follows the mandated owner-cash and financing conventions rather than a new assumption.

| Outcome | Terminal owner cash before | Terminal owner cash corrected | Value before | Value corrected | Effect |
|---|---:|---:|---:|---:|---:|
| O2 | 573.3 | 642.5 | $0.46 | **$1.01** | **+$0.55** |
| O3 | 2,087.7 | 2,103.2 | $25.76 | **$25.88** | **+$0.12** |
| O4 | 4,117.3 | 4,109.0 | $65.45 | **$65.39** | **−$0.07** |
| O5 | 9,070.5 | 9,020.8 | $130.10 | **$129.71** | **−$0.39** |
| O6 | 9,348.9 | 9,187.0 | $130.10 | **$128.82** | **−$1.28** |

Weighted effect: **−$0.25/share**.

### R2 — Financing paths conflict with the scenario descriptions

**Partly confirmed; not applied.**

Every operating outcome uses current `L = 115.394%`, causing debt to grow whenever net investment is positive. This conflicts most visibly with O5, whose weigh-stage path said cash would fund material debt repayment. Boeing’s presentation also described its liquidity focus as “repaying debt,” after $8.415 billion of repayments during 9M26. [Boeing, *Third Quarter 2026 Earnings Review*, pp. 8 and 11](https://s2.q4cdn.com/661678649/files/doc_financials/2026/q3/Presentation.pdf).

The evidence nevertheless does not establish the exact debt share lenders would provide in each outcome. Boeing reported investment-grade ratings, $10 billion of undrawn facilities, covenant compliance and substantial borrowing capacity. [Boeing, September 2026 Form 10-Q, “Capital Resources,” pp. 48–49](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm). Under the modeling policy, that absence of an evidenced alternative requires retaining `L`.

The standalone zero-borrowing sensitivity is therefore not applied:

| Outcome | Modeled value | Zero-borrow value | Standalone effect |
|---|---:|---:|---:|
| O2 | $0.46 | $0.00 | −$0.46 |
| O3 | $25.76 | $1.17 | −$24.59 |
| O4 | $65.45 | $44.06 | −$21.39 |
| O5 | $130.10 | $107.80 | −$22.30 |
| O6 | $130.10 | $89.44 | −$40.66 |
| **Weighted** | **$85.66** | **$63.45** | **−$22.21** |

This is a financing sensitivity, not a second corrected valuation and is not combined with R1.

### R3 — O2 claimed an interruption incompatible with its deliveries

**Confirmed assumption inconsistency; corrected with no value effect.**

O2 claimed both a twelve-month global family delivery interruption and twelve months without Boeing certificate authority, while forecasting 300 737 and 50 787 deliveries in P1. A family cannot be globally delivery-interrupted for the entire period and still record those deliveries.

The twelve-month ODA/certificate-authority branch independently qualifies O2. FAA evidence establishes that deliveries can continue while the FAA, rather than Boeing, issues airworthiness certificates: the FAA issued certificates for years before restoring Boeing’s authority in July 2026. [FAA, *After Months of Safety Review, FAA Allows Boeing to Resume Issuing Certificates for New Airplanes*, July 17, 2026, paragraphs 1–3 and “Additional information”](https://www.faa.gov/newsroom/after-months-safety-review-faa-allows-boeing-resume-issuing-certificates-new-airplanes).

The representative O2 path is corrected to:

- global family delivery interruption: **0 months**;
- relevant ODA/certificate-authority suspension: **12 months**;
- FAA direct certification permits the modeled reduced deliveries.

O2’s probability, economics and $1.01 corrected value are unchanged.

### R4 — The TTM “working capital” figure included non-working-capital items

**Confirmed calculation/classification error; applied with no value effect.**

The research stage treated Boeing’s entire “changes in assets and liabilities” subtotal as working capital. That subtotal also contains income taxes, other long-term liabilities, pensions, financing receivables and “other.” [Boeing, September 2026 Form 10-Q, Condensed Consolidated Statement of Cash Flows, p. 4](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm).

Reclassification gives:

- strict operating working-capital investment: **negative $1,538 million**, a cash source;
- other identified reinvestment: **positive $282 million**;
- combined reinvestment: `−1,538 + 282 = −1,256`, unchanged;
- owner cash: **negative $4,383 million**, unchanged.

The historical “working-capital ratios” should consequently be read as broad asset-and-liability investment ratios unless similarly reclassified. This weakens their precision as forecast anchors but does not alter the modeled schedules, which explicitly forecast operational working capital.

### R5 — Forty days of balance-sheet activity remain unmeasured

**Unresolved assumption; not applied.**

The valuation date is November 9, 2026, but debt, investments and excess assets come from September 30. The model correctly excludes October 1–November 9 cash flow from future P1 receipts, but it also leaves that activity out of the valuation-date balance sheet. Therefore those 40 days are absent rather than estimated.

No filing discloses the intervening cash generation, debt movement, investment maturities or working-capital changes. Prorating annual guidance would impose unsupported seasonality. The effect cannot be computed from primary evidence and remains a limitation.

### R6 — Competitive-advantage challenge did not establish a misclassification

**Rejected; no change.**

The model’s terminal excess returns use the research-stage structural barriers: existing certifications, large-aircraft efficient scale and installed-fleet switching costs. It did not rely on backlog, market growth, brand, management quality or product merit as moats.

After R1, terminal returns on new capital reconcile closely with the operating balance sheet:

| Outcome | `g / reinvestment rate` | Incremental NOPAT / incremental IC | Relation to 9.27% hurdle |
|---|---:|---:|---|
| O2 | 5.73% | 5.57% | Below |
| O3 | 7.97% | 7.74% | Below |
| O4 | 12.03% | 11.68% | Above |
| O5 | 21.57% | 20.94% | Above |
| O6 | 17.05% | 16.55% | Above |

O5 remains demanding, but the evidence does not establish it as wrong. Boeing’s 2018 peak produced an approximately 78.9% operating return under the same net-invested-capital convention, largely because customer advances made invested capital unusually small. That is a diagnostic upper anchor, not a sustainable forecast. [Boeing, 2018 Form 10-K, Consolidated Statements of Operations and Financial Position](https://www.sec.gov/Archives/edgar/data/12927/000001292719000010/a201812dec3110k.htm).

Customer advances affect funding and measured capital but remain classified as “support rivals can obtain,” not as a moat.

### R7 — Outcome partition and probabilities survived challenge

**Rejected; no change.**

The sequential rule still makes the outcomes exclusive:

`O1 → O2 → O3 → O4 → O6 → O5 residual`.

O2’s forecast also satisfies O3’s lower-priority factory test, but the rule correctly assigns it to O2. O5 assigns every remaining future, including cross-cutting shocks that do not satisfy a higher test, so coverage is complete. No primary evidence established a missing business mechanism sufficiently distinct to justify another outcome.

Probability arithmetic independently returns exactly:

`3% + 7% + 19% + 18% + 43% + 10% = 100%`.

The rationales remain aligned with the filing evidence: production and supplier risk, fixed-price program exposure, restored but continuing FAA oversight, backlog, liquidity and management’s conditional cash-flow targets.

## Independent recomputation

Sources below were re-retrieved on **November 9, 2026, between 16:31 and 16:41 CST**.

### Rate

- Treasury nominal 10-year par yield: **4.86%**, November 6, 2026. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/06/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Implied U.S. ERP: **4.41%**, November 1, 2026, trailing twelve months with adjusted payout. [Aswath Damodaran, *Equity Risk Premiums*, November 1, 2026 entry](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm).
- Derived hurdle: `0.0486 + 0.0441 = 0.0927`, or **9.27%**.

The rate was correct and remains common to all outcomes.

### TTM baseline

Facts come from Boeing’s 2025 Form 10-K and September 2026 Form 10-Q; results are derived.

| Line | FY 2025 | 9M 2026 | 9M 2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 89,463 | 70,965 | 65,515 | **94,913** |
| Common-attributable income | 1,889 | (823) | (6,244) | **7,310** |
| D&A | 1,953 | 1,753 | 1,417 | **2,289** |
| Capex | 2,942 | 3,040 | 1,986 | **3,996** |
| Broad asset/liability investment | 1,002 | 285 | 2,543 | **(1,256)** |
| Net borrowing | (3,456) | (8,369) | (583) | **(11,242)** |

Recomputed unnormalized owner cash:

`7,310 + 2,289 − 3,996 − (−1,256) − 11,242 = −$4,383 million`.

After R4’s classification correction:

`7,310 + 2,289 − 3,996 − (−1,538 WC) − 282 other reinvestment − 11,242 = −$4,383 million`.

Sources: [Boeing, 2025 Form 10-K, consolidated statements](https://www.sec.gov/Archives/edgar/data/12927/000162828026004357/ba-20251231.htm); [Boeing, September 2026 Form 10-Q, statements of operations and cash flows, pp. 1 and 4](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm).

### Shares, assets, debt and `L`

The following were rechecked against the September 2026 balance sheet and EPS note:

- Cover shares: 792.449940 million at October 20, 2026.
- Excluded potential common shares: 36.9 million.
- Diluted count: **829.349940 million**.
- Excess assets: `(9,498 cash − 8,000 operating minimum) + 10,660 time deposits + 530 AFS debt = $12,688 million`.
- Debt: `4,569 current + 41,351 long-term = $45,920 million`.
- Invested capital: `170,739 assets − 12,688 excess assets − 118,257 non-debt operating liabilities = $39,794 million`.
- `L = 45,920 / 39,794 = 1.1539428054480575`.

Sources: [Form 10-Q, cover; balance sheet p. 3; Notes 4 and 10](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm).

### Period 1 tests

The filing’s Q3 annualized reference is revenue $96,752 million, adjusted operating margin 0.422% after removing the $252 million disposition gain, capex $4,128 million and D&A $2,336 million. Blended 2026–27 capex guidance is $4,857.5 million. [Boeing, Q3 presentation, pp. 4–7 and 11](https://s2.q4cdn.com/661678649/files/doc_financials/2026/q3/Presentation.pdf).

| Outcome | Revenue | Operating margin | Capex | D&A | Result |
|---|---:|---:|---:|---:|---|
| O2 | 72,175 | (2.945%) | 5,000 | 2,400 | Regulatory path explains revenue and margin break |
| O3 | 90,100 | (0.467%) | 5,000 | 2,400 | Factory-stall mechanism explains shortfall |
| O4 | 99,500 | 0.782% | 4,900 | 2,400 | Within 7% of revenue run rate |
| O5 | 102,425 | 1.590% | 4,858 | 2,400 | Capex matches blended guidance |
| O6 | 103,125 | 1.945% | 5,000 | 2,400 | Higher capex tied to platform investment |

The deviations were disclosed and are consistent with each outcome mechanism. No P1 value correction was reproduced.

### Schedule, bridge and balance-sheet checks

Every explicit-period revenue, income, interest, tax, owner-cash and discounting figure reproduced from the stated drivers. P10 bridges independently returned:

- O2: `346.7 + 1,979.4 − 2,800 − 100 + 1,062.4 = 488.4`.
- O3: `1,739.7 + 2,729.1 − 3,800 − 200 + 1,466.6 = 1,935.3`.
- O4: `3,724.3 + 3,072.0 − 4,100 − 200 + 1,417.0 = 3,913.3`.
- O5: `8,520.6 + 3,451.7 − 4,800 − 200 + 1,786.7 = 8,759.0`.
- O6: `8,638.2 + 3,893.3 − 6,500 − 500 + 3,584.9 = 9,116.4`.

Other reinvestment is zero. Every operating balance-sheet identity had a zero residual. This confirms the arithmetic roll-forward, not the financing assumption challenged in R2.

### Corrected rate sensitivities

| Outcome | `r − 100bp` | 9.27% | `r + 100bp` |
|---|---:|---:|---:|
| O2 | $2.09 | **$1.01** | $0.39 |
| O3 | $30.98 | **$25.88** | $22.32 |
| O4 | $76.40 | **$65.39** | $57.43 |
| O5 | $153.98 | **$129.71** | $112.17 |
| O6 | $153.34 | **$128.82** | $111.14 |

### Pre-fade tests

The published sensitivity values reproduced under the original formula. Holding the P8 ratios indefinitely, however, requires rolling debt explicitly because owner cash contains both a growing revenue component and a level debt component. The corrected fixed-ratio sensitivities are:

| Outcome | P8 growth | Published formula | Exact fixed-ratio result |
|---|---:|---:|---:|
| O2 | 2.542% | $0.00 | **$0.00** |
| O3 | 3.505% | $19.48 | **$28.06** |
| O4 | 1.874% | $59.84 | **$58.51** |
| O5 | 2.301% | $121.50 | **$120.03** |
| O6 | 3.163% | $122.09 | **$110.56** |

These remain sensitivities and do not enter the corrected outcome values.

## Limitations retained

- September 30 balances remain a 40-day proxy for November 9.
- Aircraft-level unit revenue and cash margin are not disclosed.
- The exact lender-supplied share in each outcome is unavailable.
- The tax-rate fade depends on Boeing’s valuation allowance and future taxable-income mix.
- O1’s liquidation haircuts and wind-down cost remain judgments; the common-equity floor is robust because modeled claims exceed proceeds by $75.0 billion.
- The 36.9 million potential-share figure is the best filing-supported diluted count but not a contractual maximum.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | Terminal net investment produced IC/debt growth of 2.17%–4.43% while Gordon owner cash grew at 3%. Correct net investment to `3% × P10 IC` and derive capex. | Confirmed | Yes | O1 $0.00; O2 **+$0.55**; O3 **+$0.12**; O4 **−$0.07**; O5 **−$0.39**; O6 **−$1.28**; weighted **−$0.25**, exact from stated inputs |
| R2 | Outside discrepancy | `L=115.394%` makes debt rise, conflicting with Boeing’s stated debt-repayment focus and the weigh-stage O5 financing path; filings do not establish an alternative lender share. Retain policy default. | Partly confirmed | No | Standalone zero-borrow estimate: O2 −$0.46; O3 −$24.59; O4 −$21.39; O5 −$22.30; O6 −$40.66; weighted −$22.21; not combined with corrected value |
| R3 | Assumption | O2 claimed a twelve-month global family delivery interruption while forecasting deliveries. Correct the qualifying branch to twelve months of ODA/certificate-authority suspension with FAA direct certification. | Confirmed | Yes | O2 $0.00; weighted $0.00 |
| R4 | Calculation error | TTM “working capital” included tax, pension, long-term liability and financing-receivable changes. Reclassify to −$1,538m WC and +$282m other reinvestment; total reinvestment and owner cash are unchanged. | Confirmed | Yes | O1–O6 and weighted $0.00 |
| R5 | Assumption | September 30 balances omit unreported activity through the November 9 valuation date. No primary source quantifies the gap. | Unresolved | No | Cannot compute; October cash flow, debt and investment movements are missing |
| R6 | Assumption | Challenge that terminal excess returns relied on non-moats. Existing certification, efficient scale and installed-fleet switching barriers were explicitly used; no unsupported item was found to drive margin or growth. | Rejected | No | O1–O6 and weighted $0.00 |
| R7 | Assumption | Challenge that the outcomes overlap or omit a supported alternative. Sequential precedence resolves overlap and O5 is exhaustive; no sourced omission justified another outcome or probability change. | Rejected | No | O1–O6 and weighted $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 — Capital reset | $0.00 | **$0.00** |
| O2 — Regulatory rupture | $0.46 | **$1.01** |
| O3 — Factory stall | $25.76 | **$25.88** |
| O4 — Legacy cost trap | $65.45 | **$65.39** |
| O5 — Disciplined recovery | $130.10 | **$129.71** |
| O6 — Franchise renewal | $130.10 | **$128.82** |
| **Probability-weighted** | **$85.66** | **$85.41** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital reset | 3% | **$0.00** |
| O2 | Regulatory rupture | 7% | **$1.01** |
| O3 | Factory stall | 19% | **$25.88** |
| O4 | Legacy cost trap | 18% | **$65.39** |
| O5 | Disciplined recovery | 43% | **$129.71** |
| O6 | Franchise renewal | 10% | **$128.82** |
|  | **Probability-weighted scenario value** | **100%** | **$85.41** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| R1 | O2 | 7% → 7% | $0.46 → **$1.01** |
| R1 | O3 | 19% → 19% | $25.76 → **$25.88** |
| R1 | O4 | 18% → 18% | $65.45 → **$65.39** |
| R1 | O5 | 43% → 43% | $130.10 → **$129.71** |
| R1 | O6 | 10% → 10% | $130.10 → **$128.82** |
| R1 | Weighted | 100% → 100% | $85.66 → **$85.41** |
| R3 | O2 | 7% → 7% | $1.01 → $1.01; qualifying branch corrected |
| R4 | All | Unchanged | Unchanged; baseline reinvestment reclassified |