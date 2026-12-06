# MSCI Inc. — refutation

**Valuation date:** November 24, 2026  
**Corrected probability-weighted value:** **$370.69 per share**, versus $367.61 previously.

The only correction to the base outcome values is the share denominator. The model used a 72.3 million quarterly weighted-average diluted count even though MSCI subsequently reported 71.5 million actual shares outstanding. A 71.7 million current diluted estimate—71.5 million actual plus the quarter’s 0.2 million dilutive effect—is more consistent with the research-stage requirement to measure diluted shares “today.” This increases weighted value by **$3.08 per share**.

The outcomes, probabilities, operating forecasts, terminal margins, terminal returns and base DCF arithmetic survive the audit. Separate errors in the two non-base sensitivities and the historical working-capital definition are corrected below.

The independent decimal reconstruction is in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/MSCI/MSCI-20261124T210012Z-23cc/workings/04-refute-audit.ps1).

## Findings and evidence

### Evidence cut-off

The SEC company page showed no financial filing after the October 20, 2026 Q3 Form 10-Q and earnings 8-K; its latest subsequent non-insider filing was an October 22 Form 144. Because the valuation date and retrieval date are both November 24, there is no post-valuation evidence to incorporate. ([SEC, “MSCI Inc.—EDGAR Entity Landing Page,” latest-filings section](https://www.sec.gov/edgar/browse/index.html?cik=1408198), retrieved November 24, 2026.)

### Trailing baseline

I reconstructed each TTM figure as FY2025 plus nine-month 2026 less nine-month 2025. Except for working capital, the earlier baseline reproduces exactly. All figures below are derived from MSCI’s reported statements. ([MSCI, 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), consolidated income and cash-flow statements, pp. 64 and 67; [MSCI, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), income and cash-flow statements, pp. 5 and 9; retrieved November 24, 2026.)

| TTM line | Earlier baseline | Refute-stage result | Status |
|---|---:|---:|---|
| Revenue | 3,432.359 | 3,432.359 | Confirmed [D] |
| Operating income | 1,910.167 | 1,910.167 | Confirmed [D] |
| Net income | 1,383.705 | 1,383.705 | Confirmed [D] |
| D&A | 197.885 | 197.885 | Confirmed [D] |
| PP&E capex | 39.619 | 39.619 | Confirmed [D] |
| Working-capital investment | 41.231 | **55.071** | Corrected [D] |
| SBC | 126.143 | 126.143 | Confirmed [D] |
| Capitalized software | 120.542 | 120.542 | Confirmed [D] |
| Acquisitions | 174.700 | 174.700 | Confirmed [D] |
| Other reinvestment | 295.242 | 295.242 | Confirmed [D] |

The earlier working-capital definition excluded prepaid income taxes and income taxes payable. That is inconsistent with using accrual-tax net income while asserting that cash-tax timing is captured through working capital. The filings report the omitted current-tax movements separately: FY2025 prepaid tax used $20.849 million and tax payable supplied $28.609 million; nine-month 2026 used $21.6 million and $15.2 million respectively; and nine-month 2025 used $47.1 million while tax payable supplied $31.9 million. Including them produces TTM investment of **$55.071 million**, rather than $41.231 million. ([MSCI 2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000011/msci-20251231.htm), cash-flow statement p. 67; [MSCI Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), cash-flow statement p. 9; retrieved November 24, 2026.) [S/D]

Using the research stage’s normalized TTM net income of $1,344.8434 million:

`pre-financing owner cash flow = 1,344.8434 + 197.885 − 39.619 − 55.071 − 295.242 = 1,152.7964`

TTM net borrowing was $1,209.088 million, derived from reported debt proceeds less repayments. Therefore policy-defined owner cash flow including net borrowing was **$2,361.8844 million**. SBC remains an expense and is not added back. This historical correction does not alter the forecast because the model uses independently specified forward NWC ratios. [D/J]

### Current diluted shares

The 72.3 million figure is a quarterly weighted average, not a valuation-date count. MSCI reported:

- 71.5 million actual common shares outstanding on October 13, 2026;
- Q3 basic weighted-average shares of 72.1 million;
- Q3 diluted weighted-average shares of 72.3 million, implying a 0.2 million period-average dilutive effect; and
- additional repurchases through October 19.

([MSCI Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), cover p. 2 and Note 4, “Earnings Per Common Share,” p. 13; [MSCI Q3 2026 earnings release, Exhibit 99.1](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm), highlights p. 1 and capital-allocation table p. 5; retrieved November 24, 2026.) [S]

The corrected denominator is therefore:

`71.5 actual shares + 0.2 estimated dilution = 71.7 million diluted shares`

This is derived and remains an estimate because MSCI did not report a valuation-date treasury-stock dilution calculation, and both disclosed inputs are rounded. It is nevertheless better aligned with the requested current diluted count than the 72.3 million quarterly average. The constant-share convention is retained after setting this corrected opening count. [D/J]

### Outcomes and probabilities

No outcome needs to be added, merged or redefined.

- O1 and O2 require the existing Index and Analytics barriers to endure; O2 additionally requires a private-data network to emerge.
- O3 requires those existing barriers to weaken, so it is causally distinct from ordinary low growth within O1.
- O4 requires a discrete trust or regulatory failure rather than ordinary competitive erosion.
- O5 is the separately required restructuring/default state.

Current evidence remains genuinely two-sided. Q3 total retention was 95.0%, Index retention was 97.1%, Analytics retention was 94.3%, and Index organic run-rate growth was 16.3%; meanwhile, Sustainability retention was only 91.0%, Private Assets EBITDA declined year over year, and asset-linked revenue remains exposed to markets and client bargaining. ([MSCI Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), run-rate tables pp. 36–38 and segment MD&A pp. 31–35; retrieved November 24, 2026.) [S]

The BlackRock agreement remains a particularly useful discriminator: it runs through March 31, 2035 and then auto-renews in three-year periods absent termination, while the negotiated fee changes demonstrate customer bargaining power. That supports O1 against abrupt displacement but also supports O3 if similar concessions become widespread. ([MSCI, Form 8-K dated January 27, 2026](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000008/msci-20260127.htm), Item 1.01; retrieved November 24, 2026.) [S]

O2 remains conditional rather than assumed: UBS is an early adopter and standardization partner, while current Private Assets profitability and competing platforms leave the barrier unproven. ([UBS, “MSCI and UBS announce strategic partnership to bring greater transparency to private markets,”](https://www.ubs.com/global/en/media/display-page-ndp/en-20260709-msci.html), July 9, 2026, partnership description; retrieved November 24, 2026.) [S/J]

These facts support the existing probability rationales without establishing a better probability allocation. Probabilities remain 0.55, 0.20, 0.20, 0.04 and 0.01, summing to 1.00 without rescaling.

### Moats, terminal margins and `R`

The above-`r` returns in O1 and O2 pass the policy gate. They do not depend solely on the unproven Private Assets barrier: the schedules retain the much larger Index coordination barrier and Analytics workflow captivity. Current retention, the BlackRock contract and the continued profitability of comparable index franchises support those barriers, although none proves their indefinite duration.

S&P Global’s Indices segment reported a 70% operating margin for both Q3 and nine-month 2026, supporting the possibility of a persistently high-margin benchmark franchise. MSCI’s own Q3 consolidated operating margin was 56.3%. Those benchmarks do not contradict period-10 margins of 57.20% in O1, 57.93% in O2, 45.20% in O3 and 40.98% in O4. ([S&P Global, Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/64040/000006404026000058/spgi-20260930.htm), Indices segment review p. 49; [MSCI Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm), consolidated results pp. 1–2; retrieved November 24, 2026.) [S/J]

FactSet’s cited 18.226% ROIC also recomputes from $699.957 million operating income, a 17.9% effective tax rate, and average debt-plus-equity-less-cash-and-investments. ([FactSet, 2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1013237/000162828026066391/fds-20260831.htm), operating income and margin pp. 32–33, income taxes p. 33, balance sheet p. 53 and debt Note 10 p. 77; retrieved November 24, 2026.) [S/D]

The limitation remains: FactSet’s total-company historical ROIC is not a direct observation of MSCI’s future incremental returns. That makes O1’s 15% and O2’s 18% judgments, but not assumptions disproved by the evidence. O3 and O4 correctly use `R=r`.

### Discount rate, period 1 and DCF arithmetic

The discount rate is confirmed:

`r = 4.9200% + 4.4100% = 9.3300%`

The Treasury source reports 4.92% in the November 23, 2026 10-year par-yield column. Damodaran reports a November 1, 2026 trailing-12-month adjusted-payout implied US premium of 4.41%. ([U.S. Treasury, “Daily Treasury Par Yield Curve Rates,”](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve) November 23 row; [Aswath Damodaran, “Equity Risk Premiums,”](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) “Implied ERP on November 1, 2026”; retrieved November 24, 2026.) [S/D]

MSCI issued no revenue guidance. Period 1 appropriately combines 37 days at September run rate with 328 days at each outcome’s causal path. The starting $3,571.9 million total run rate, 95.0% retention, FY2026 D&A guidance of $195–$205 million, capex guidance of $160–$170 million and tax-rate guidance of 18.0%–19.5% support the model’s starting scale. ([MSCI Q3 2026 earnings release](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm), run rate pp. 1–4 and guidance p. 5; retrieved November 24, 2026.) [S/J]

The independent outcome reconstruction produced:

| ID | Period-1 revenue | Period-1 owner cash flow | PV, periods 1–10 | Period-11 NOPAT | Period-11 net investment | Period-11 owner cash flow | Terminal value | PV terminal | Equity value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3,804.265 | 1,488.236 | 12,629.457 | 3,083.207 | 781.079 | 2,364.794 | 42,762.999 | 17,525.672 | 30,155.129 |
| O2 | 3,860.042 | 1,445.796 | 13,430.136 | 3,513.469 | 741.732 | 2,800.117 | 50,635.031 | 20,751.887 | 34,182.024 |
| O3 | 3,608.218 | 932.009 | 6,059.451 | 1,708.303 | 695.772 | 1,118.867 | 20,232.672 | 8,292.009 | 14,351.460 |
| O4 | 3,084.646 | 158.260 | 2,290.212 | 1,298.214 | 528.747 | 656.457 | 11,870.837 | 4,865.056 | 7,155.268 |

All figures are derived from the stated drivers. At the old 72.3 million denominator, these equity values reproduce the modeled values to less than one cent. Every annual balance-sheet identity and equity roll checked within $0.000001 million. Discount factors use repeated decimal division, and every terminal net investment independently equals `(g/R) × period-11 NOPAT`.

O5’s tangible-recovery calculation also reproduces:

`(5,595.3 assets − 3,047.8 goodwill − 899.1 intangibles − 151.4 ROU assets) − 8,611.7 liabilities = −7,114.7`

That is negative $99.23 per corrected diluted share and remains floored at zero. Balance-sheet inputs come from the MSCI Q3 Form 10-Q, statement of financial condition p. 4 and goodwill/intangibles and lease notes pp. 14–18. [S/D]

### Cash, working-capital normalization and financing limitations

The challenge to restricted-cash treatment is rejected. The balance-sheet line explicitly says the reported $261.0 million cash and cash equivalents **includes** $3.6 million restricted cash. Thus reported cash available above the $250 million modeled operating minimum is correctly:

`261.0 − 3.6 − 250.0 = 7.4`

([MSCI Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm), statement of financial condition p. 4 and liquidity discussion p. 40; retrieved November 24, 2026.) [S/D/J]

The normalized opening NWC assumption is not disproved. Filed tax-inclusive operating NWC was negative $537.0 million, or negative 15.03% of September run rate, at September 2026; at December 2025 it was negative $700.3 million, or negative 22.34% of FY2025 revenue. The model’s negative 20% ratio lies between those seasonal ratios. Its exact November value is nevertheless unreported, and the model deliberately gives no credit for undisclosed October–November operating cash. This is conservative and material, but evidence does not establish a replacement value. [D/J]

`L=46.6526%` also remains a policy convention rather than an observable lender commitment: it adds treasury-stock cost back to book equity to avoid a nonsensical debt share caused by accumulated repurchases. The filing cannot prove lenders would finance every future investment at that ratio. Per the stage rules, this evidence limitation is disclosed but is not treated as an error.

## Corrections applied

1. **Current diluted shares:** replace 72.3 million with **71.7 million** and hold that count constant. This changes every positive outcome value and the weighted result.

2. **Historical working capital:** include prepaid income taxes and income taxes payable. TTM investment becomes **$55.071 million**. Forecast values do not change because forward NWC ratios were specified independently.

3. **“Without new borrowing” sensitivity:** the earlier implementation set all net borrowing to zero, including negative net borrowing. Negative net borrowing is debt repayment, not new borrowing. The corrected sensitivity permits scheduled repayment while setting only positive borrowing and terminal borrowing to zero.

4. **“Ratios held” sensitivity:** the earlier implementation held period-3 segment adjusted-EBITDA margins, allowing consolidated operating margin to change with segment mix. The instruction calls for the margin itself to be held. The corrected sensitivity holds each outcome’s period-3 consolidated operating margin, plus period-3 capex, D&A and NWC ratios, through period 10 and the terminal period. Other reinvestment and interest-rate paths remain unchanged.

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The historical working-capital definition omitted filed prepaid-tax and tax-payable movements despite using accrual-tax net income; MSCI 2025 10-K p. 67 and Q3 2026 10-Q p. 9. | Confirmed and applied | +$0.00; baseline only |
| R2 | Assumption | The model used the 72.3 million Q3 weighted-average diluted count instead of a current count; MSCI reported 71.5 million actual shares and a 0.2 million Q3 dilutive effect in its Q3 10-Q cover and Note 4. | Partly confirmed and applied | **+$3.08** |
| R3 | Calculation error | “Without new borrowing” incorrectly eliminated negative net borrowing even though it represents repayment, not borrowing; reproduced from the sensitivity formula. | Confirmed and applied | +$0.00; sensitivity only |
| R4 | Calculation error | “Ratios held” preserved segment EBITDA margins rather than the specified consolidated operating margin; reproduced from the sensitivity formula. | Confirmed and applied | +$0.00; sensitivity only |
| R5 | Assumption | No sourced alternative requires the five outcomes to be merged, split or reweighted; Q3 retention, segment results, BlackRock’s 2035 term and current leverage support the existing two-sided rationales. | Rejected | $0.00 |
| R6 | Assumption | The objection that O1/O2 fail the terminal-moat gate is not supported because enduring Index and Analytics barriers remain large under both outcomes and S&P Global demonstrates durable index economics. | Rejected | $0.00 |
| R7 | Calculation error | The proposed cash-classification objection is false because MSCI’s $261.0 million cash line explicitly includes $3.6 million restricted cash; Q3 10-Q p. 4. | Rejected | $0.00 |
| R8 | Assumption | The negative 20% normalized opening NWC is unreported but lies between the filed September and December seasonal ratios, so the evidence does not establish that it is wrong. | Rejected | $0.00 |
| R9 | Calculation error | Independent decimal recomputation reproduced the base owner cash flows, discounting, terminal reinvestment, terminal values and balanced annual rolls at the stated inputs. | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Durable core | $417.08 | **$420.57** |
| O2 Data platform | $472.78 | **$476.74** |
| O3 Moat erosion | $198.50 | **$200.16** |
| O4 Trust fracture | $98.97 | **$99.79** |
| O5 Financial restructuring | $0.00 | **$0.00** |
| **Probability-weighted** | **$367.61** | **$370.69** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $512.13 | $356.86 | $382.91 | $413.48 |
| O2 | $584.32 | $402.08 | $440.80 | $459.76 |
| O3 | $237.14 | $173.04 | $166.61 | $199.81 |
| O4 | $119.96 | $84.83 | $74.30 | $46.69 |
| O5 | $0.00 | $0.00 | $0.00 | $0.00 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable core | 0.55 | **$420.57** |
| O2 | Data platform | 0.20 | **$476.74** |
| O3 | Moat erosion | 0.20 | **$200.16** |
| O4 | Trust fracture | 0.04 | **$99.79** |
| O5 | Financial restructuring | 0.01 | **$0.00** |
| **Probability-weighted** |  | **1.00** | **$370.69** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---:|
| R2 | O1 | 0.55 → 0.55 | $417.08 → **$420.57** |
| R2 | O2 | 0.20 → 0.20 | $472.78 → **$476.74** |
| R2 | O3 | 0.20 → 0.20 | $198.50 → **$200.16** |
| R2 | O4 | 0.04 → 0.04 | $98.97 → **$99.79** |
| R2 | O5 | 0.01 → 0.01 | $0.00 → **$0.00** |