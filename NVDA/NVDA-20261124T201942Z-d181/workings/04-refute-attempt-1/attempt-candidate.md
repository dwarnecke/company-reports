# NVDA refutation

## Conclusion

The corrected probability-weighted fair value is **$125.80 per share**, down from **$125.87**. Outcomes and probabilities are unchanged.

The independent reconstruction found two valuation corrections:

- Exclude a **$1.4 billion trapped-cash floor** from excess assets: **−$0.06** per weighted share.
- Reclassify **$3.471 billion of convertible securities** from safe to risky investments before applying outcome recoveries: **−$0.02** per weighted share.

It also found two presentation errors that do not change value:

- TTM working-capital investment was **$39.094 billion**, not $55.482 billion.
- O4’s $90 billion of modeled commitment/guarantee losses should not create operating assets.

The discount rate, outcome structure, probabilities, operating forecasts, terminal formulas, and moat gates otherwise hold.

“S” means sourced, “D” derived, and “J” judgment. Calculations are in [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261124T201942Z-d181/workings/04-refute-audit.ps1).

## Findings

### R1 — TTM working capital was overstated

The research stage treated the cash-flow caption “prepaid expenses and other assets” entirely as working capital even though it combines current and non-current assets, while excluding the corresponding change in long-term liabilities.

Using the disclosed current operating balance sheets:

- October 25, 2026 NWC = $81.033B A/R + $39.724B inventory + $3.506B prepaids − $21.074B A/P − $33.287B accrued liabilities = **$69.902B D**.
- October 26, 2025 NWC = $33.391B + $19.784B + $2.709B − $8.624B − $16.452B = **$30.808B D**.
- TTM investment = $69.902B − $30.808B = **$39.094B D**, not $55.482B.

The balance-sheet measure includes any working capital acquired with businesses because NVIDIA does not disclose that component separately. It is nevertheless the clean disclosed current-only measure. The error does not affect valuation because the model starts period 1 from the correct $69.902 billion ending balance rather than the erroneous TTM flow. [S3, S4]

### R2 — Trapped cash was not excluded

NVIDIA disclosed that it intended to keep approximately **$1.4 billion of cumulative undistributed subsidiary earnings indefinitely reinvested** and did not provide the related unrecognized deferred-tax liability. The model added all financial assets above minimum operating cash to equity value. [S5]

The disclosure is dated January 25 rather than October 25, so $1.4 billion is applied as a conservative floor, not an estimate of the current amount. Deducting it from safe excess assets reduces every going-concern value by **$0.0579 per share** and the weighted value by **$0.0573**, rounded to **−$0.06**.

### R3 — Convertible securities were treated as safe debt

Of the reported $24.423 billion of marketable debt securities, **$3.471 billion was debt convertible into publicly held equity securities**. The model included the entire debt-security balance in safe excess assets, even while applying outcome-dependent recoveries to public and private equity investments. [S2]

The $3.471 billion is now included in the risky pool. This leaves O1 unchanged because it assumes 100% recovery, but reduces O2 by $0.007 per share, O3 and O5 by $0.036, and O4 by $0.086. Weighted effect: **−$0.02 per share**.

### R4 — O4 cash losses improperly created assets

O4’s periods 2 and 3 include $60 billion and $30 billion of modeled commitment, guarantee, and impairment cash losses. The operating balance-sheet roll capitalized every dollar of “other reinvestment,” creating $90 billion of long-lived assets from those losses.

The corrected O4 schedule reduces period-10 invested capital and owner capital by **$90 billion** and continues to balance exactly. Value is unchanged because the cash losses were already deducted from owner cash flow, O4 assumes no new borrowing, and terminal reinvestment is calculated directly from period-11 NOPAT rather than the balance-sheet capital base. NVIDIA’s actual guarantees are contingent, become effective in phases, and had generated no payments as of October 25; the modeled losses remain an O4 judgment rather than reported liabilities. [S6]

### R5 — The margin benchmark mixed pre-tax and after-tax figures

The model compared pre-tax period-10 operating margins with Damodaran’s **34.66% after-tax** semiconductor margin. That comparison is not like-for-like. [S8]

Replacing it with sourced pre-tax observations does not disprove the margins:

- NVIDIA FY2026 consolidated operating margin: **60.4% S**.
- AMD Q3 2026 Data Center segment margin: $2.882B ÷ $8.546B = **33.72% D**.
- AMD consolidated operating margin: $2.832B ÷ $13.377B = **21.17% D**. [S5, S7]

The modeled period-10 margins of 45%, 30%, 17%, 33%, and 36% span rather than exceed that historical and peer range. No values change.

### Challenges rejected

**Period 1.** Q4 guidance was $130 billion for a 14-week quarter. Ten remaining weeks contribute $92.857 billion; the modeled following-42-week annualized revenue is:

| ID | Period-1 revenue | Following 42 weeks, annualized | Versus Q4 run rate |
|---|---:|---:|---:|
| O1 | $560.000B | $578.367B | +19.78% |
| O2 | $531.000B | $542.463B | +12.34% |
| O3 | $482.000B | $481.796B | −0.22% |
| O4 | $409.000B | $391.415B | −18.94% |
| O5 | $463.000B | $458.272B | −5.09% |

These are coherent with the outcome-specific operating paths. The October 25 balance sheet is one month older than the valuation date, but no actual November 24 cash, working-capital, repurchase, or investment balance is disclosed. A derived stub would therefore substitute another forecast for missing evidence; no correction is applied. [S1, S6]

**Outcome structure and probability.** O1, O2, and O3 have different causes: continued platform standardization, controlled-workload custom silicon, and broad software-mediated interchangeability. O4 is a financing/capital-cycle failure, O5 is policy-led fragmentation, and O6 is the required restructuring tail. O4 and O6 share exposure but not the same shareholder outcome. Probabilities still sum to exactly 1.00, and no primary evidence contradicts their rationales.

**Moat and terminal returns.** CUDA and the developer ecosystem are present barriers today: NVIDIA reports more than 7.5 million developers, hundreds of software components, broad CSP/server distribution, and a unified full-stack platform. Open frameworks and customer silicon are credible counterforces, but they are already represented by O2 and O3. [S5]

The moat-bearing Compute segment remains **94.47% of O1, 92.76% of O2, and 90.60% of O5 period-10 revenue D**, so it is large enough to carry the terminal return in those outcomes. O1’s 20.53% R equals Damodaran’s normalized ten-year semiconductor ROIC; O2 and O5 use the lower 15%. O3 and O4 correctly set R equal to r. [S8]

**Extra tax haircut on investments.** NVIDIA records deferred-tax liabilities, including liabilities associated with equity investments and unremitted earnings, but the October 25 exhibit does not disaggregate the amount attributable to the securities being recovered. Downside outcomes already haircut those assets. Beyond the specific $1.4 billion trapped amount, an additional adjustment cannot be established and is rejected. [S3, S5]

**Subsequent evidence.** No NVIDIA filing or company announcement dated after the November 24 valuation date was available as of November 24. The November 23 reinstatement of Jensen Huang, continued investigation, and new compliance oversight were already incorporated in O5. [S9]

## Corrections

### Corrected trailing baseline

TTM is FY2026 plus nine months FY2027 less nine months FY2026.

| Line | Corrected TTM | Basis |
|---|---:|---|
| Revenue | $361.808B | D from reported periods |
| Operating income | $239.090B | D |
| Net income | $226.257B | D; includes investment gains |
| D&A | $4.190B | D |
| Capex and purchased intangibles | $10.291B | D |
| Working-capital investment | **$39.094B** | D from current operating balance sheets |
| SBC | $7.675B | D; remains an expense |
| Acquisitions and Groq license | $19.140B | D |
| Equity-security gains in pre-tax income | $30.966B | D; excluded from normalized operating earnings |

A TTM owner-cash-flow check under the model’s conventions is:

- Normalized net income = ($239.090B operating income − $1.619B interest) × (1 − 17%) = **$197.101B D/J**.
- Owner cash flow before borrowing = $197.101B + $4.190B − $10.291B − $39.094B − $19.140B = **$132.766B D**.
- Reported net debt proceeds = $24.896B issuance proceeds − $1.000B repayment = **$23.896B D**.
- Owner cash flow after borrowing = **$156.662B D**.

The 5% interest cost and 17% normalized tax rate are model conventions. Strategic equity purchases are not deducted in this historical check because their carrying value is separately included among financial assets; future model purchases remain deducted conservatively without adding a future terminal investment balance.

### Discount rate and common inputs

Treasury’s November 24 row reports a **4.91%** nominal ten-year par yield, and Damodaran’s November 1 trailing-12-month adjusted-payout ERP is **4.41%**. Thus **r = 0.0491 + 0.0441 = 0.0932**, with no intermediate rounding. [S10, S11]

Other checked inputs:

- Diluted shares: **24.186 billion S**, the latest disclosed quarterly weighted average.
- Debt: **$32.371 billion S**.
- Opening invested capital: **$146.109 billion D**.
- Debt share L: $32.371B ÷ $146.109B = **22.1554% D**.
- Reported excess-asset pool: **$152.928 billion D**.
- Corrected pool after the trapped-cash deduction: **$151.528 billion D**.
- Risky pool after convertible-security reclassification: **$117.887 billion D**.
- Corrected safe pool: **$33.641 billion D**.

### Independent outcome reconstruction

The audit separately calculated net income, investment, borrowing, owner cash flow, repeated discount factors, terminal reinvestment, and recovered assets. All owner-cash-flow identities, terminal reinvestment identities, and balance checks equal zero to six decimals.

| ID | P1 owner CF | P10 owner CF | P11 NOPAT | P11 net investment | P11 owner CF | Terminal value | PV P1–P10 | PV terminal | Corrected recovered assets |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $233,729M | $420,210M | $466,458M | $79,523M | $399,201M | $6,859,116M | $2,158,582M | $2,813,662M | $151,528M |
| O2 | 214,449 | 193,608 | 218,618 | 51,011 | 175,061 | 3,007,926 | 1,342,513 | 1,233,874 | 145,634 |
| O3 | 186,761 | 67,239 | 76,098 | 28,578 | 51,669 | 887,776 | 701,397 | 364,172 | 122,056 |
| O4 | 80,052 | 85,339 | 95,151 | 35,732 | 58,139 | 998,958 | 294,561 | 409,780 | 80,796 |
| O5 | 168,849 | 147,463 | 167,479 | 39,079 | 133,834 | 2,299,551 | 889,094 | 943,293 | 122,056 |

For every outcome:

\[
\text{P11 net investment}=(g/R)\times\text{P11 NOPAT}
\]

The resulting reinvestment shares are 17.05% for O1, 23.33% for O2 and O5, and 37.55% for O3 and O4. SBC remains inside GAAP operating expense and is never added back.

O6 independently produces recovery assets of $150.956 billion, claims of $249.122 billion, and unfloored equity of negative $98.166 billion, or **−$4.06 per share**. Common equity remains floored at zero.

## Sources

- **S1 — NVIDIA/SEC, “NVIDIA Announces Financial Results for Third Quarter Fiscal 2027,” November 17, 2026.** Locations: Q3 summary, operating results, diluted shares, and Outlook paragraphs reporting $130 billion revenue, 71%–72% gross margin, $11 billion GAAP operating expense, and 16%–18% tax. Retrieved November 24, 2026. [Release](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/default.aspx)
- **S2 — NVIDIA/SEC, “Supplemental Financial Information for the Quarter Ended October 25, 2026,” Exhibit 99.3.** Locations: Condensed Consolidated Balance Sheets; Cash Equivalents and Marketable Securities table, particularly the $3.471 billion convertible debt security; Non-marketable Securities; and cash-flow statement. Retrieved November 24, 2026. [Exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm)
- **S3 — NVIDIA/SEC, same Exhibit 99.3.** Locations: balance sheet lines for A/R, inventory, prepaids, A/P, accrued liabilities, debt and equity; cash-flow lines for D&A, SBC, acquisitions, capex, equity purchases, debt issuance and repayment. Retrieved November 24, 2026. [Exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/supplementalfinancialinfor.htm)
- **S4 — U.S. SEC, NVIDIA Form 10-Q for quarter ended October 26, 2025.** Location: Condensed Consolidated Balance Sheets, current operating assets and liabilities as of October 26, 2025. Retrieved November 24, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000230/nvda-20251026.htm)
- **S5 — U.S. SEC, NVIDIA Form 10-K for year ended January 25, 2026.** Locations: Item 1, CUDA, software stack, co-design and developer ecosystem; Item 7 operating margins; Note 13, deferred-tax liabilities and approximately $1.4 billion of indefinitely reinvested subsidiary earnings; Note 16 segment information. Retrieved November 24, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm)
- **S6 — NVIDIA/SEC, “CFO Commentary on Third Quarter Fiscal 2027 Results,” Exhibit 99.2.** Locations: Commitments, Additional Commitments, Guarantees, Balance Sheet and Cash Flow, and Outlook. Retrieved November 24, 2026. [Exhibit](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000088/q3fy27cfocommentary.htm)
- **S7 — U.S. SEC, AMD Form 10-Q for quarter ended September 26, 2026.** Location: Note 4 segment table, Data Center revenue $8.546 billion and operating income $2.882 billion; consolidated revenue $13.377 billion and operating income $2.832 billion. Retrieved November 24, 2026. [Filing](https://www.sec.gov/Archives/edgar/data/2488/000000248826000191/amd-20260926.htm)
- **S8 — Aswath Damodaran, “Margin/ROIC by Sector” and “Return on Capital by Sector,” January 2026 data.** Locations: Semiconductor rows showing 34.66% after-tax operating margin and 20.53% normalized ROIC. Retrieved November 24, 2026. [Margins](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html), [ROIC](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/roc.html)
- **S9 — NVIDIA, “NVIDIA Board Reinstates Jensen Huang as President, CEO and Board Director,” November 23, 2026.** Locations: reinstatement, continuing independent investigation, National Security and Export Control Committee, and Chief Compliance Officer search. Retrieved November 24, 2026. [Announcement](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Board-Reinstates-Jensen-Huang-as-President-CEO-and-Board-Director/default.aspx)
- **S10 — U.S. Department of the Treasury, “Daily Treasury Par Yield Curve Rates.”** Exact location: November 24, 2026 row, 10-year column, 4.91%; methodology notes beneath the table. Retrieved November 24, 2026. [Treasury table](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- **S11 — Aswath Damodaran, “Damodaran Online Home Page.”** Exact location: “Implied ERP on November 1, 2026 = 4.41% (Trailing 12 month, with adjusted payout).” Retrieved November 24, 2026. [Source](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)

## Required ending tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | TTM working-capital investment used a mixed current/non-current cash-flow caption; current balance sheets give $39.094B, not $55.482B. [S3–S4] | Confirmed — applied | +$0.00 |
| R2 | Assumption | The excess-asset pool did not exclude NVIDIA’s latest disclosed $1.4B indefinitely reinvested subsidiary earnings. [S5] | Partly confirmed — applied as a floor | **−$0.06** |
| R3 | Assumption | $3.471B of convertible securities was treated as safe debt rather than receiving the model’s risky-investment recovery. [S2] | Confirmed — applied | **−$0.02** |
| R4 | Calculation error | O4 capitalized $90B of modeled commitment/guarantee losses as operating assets. [Model schedule; S6] | Confirmed — applied | +$0.00 |
| R5 | Assumption | The persistence discussion compared pre-tax modeled margins with Damodaran’s after-tax sector margin. [S7–S8] | Partly confirmed — benchmark corrected | +$0.00 |
| R6 | Assumption | O1/O2/O5 R might rest on a moat too small to carry terminal economics; Compute remains 90.60%–94.47% of P10 revenue and CUDA is a present whole-company barrier. [S5, S8] | Rejected | — |
| R7 | Assumption | The one-month balance-sheet lag might require a cash addition, but no actual stub-period cash, repurchase or investment balance exists. [S1–S3] | Rejected | — |
| R8 | Assumption | Outcomes might overlap or omit a distinct cause; their causal structures remain separate and restructuring is already isolated. [S5–S6, S9] | Rejected | — |
| R9 | Calculation error | Discounting, owner cash flow, terminal reinvestment, terminal value, balance sheets and probability totals might not reproduce. | Rejected; all identities reproduced | — |
| R10 | Assumption | Information after the valuation date might alter the outcome set; none was available as of the valuation date. [S9] | Rejected | — |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $211.91 | **$211.85** |
| O2 | 112.61 | **112.55** |
| O3 | 49.20 | **49.10** |
| O4 | 32.61 | **32.46** |
| O5 | 80.90 | **80.81** |
| O6 | 0.00 | **0.00** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $253.95 | $182.01 | $205.52 | $270.04 |
| O2 | 131.49 | 99.00 | 108.46 | 185.20 |
| O3 | 53.99 | 45.28 | 46.94 | 105.35 |
| O4 | 37.00 | 28.85 | 32.46 | 10.70 |
| O5 | 95.08 | 70.65 | 77.66 | 113.50 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform standard | 0.35 | **$211.85** |
| O2 | Workload bifurcation | 0.30 | **112.55** |
| O3 | Open-stack displacement | 0.15 | **49.10** |
| O4 | Capital-cycle reset | 0.10 | **32.46** |
| O5 | Regulatory fragmentation | 0.09 | **80.81** |
| O6 | Commitment restructuring | 0.01 | **0.00** |
|  | **Probability-weighted fair value** | **1.00** | **$125.80** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R2 | O1 | 0.35 → 0.35 | $211.91 → $211.85 |
| R2 | O2 | 0.30 → 0.30 | $112.61 → $112.55 |
| R2 | O3 | 0.15 → 0.15 | $49.20 → $49.14 |
| R2 | O4 | 0.10 → 0.10 | $32.61 → $32.55 |
| R2 | O5 | 0.09 → 0.09 | $80.90 → $80.84 |
| R3 | O2 | 0.30 → 0.30 | $112.55 → $112.55 (−$0.01 unrounded effect) |
| R3 | O3 | 0.15 → 0.15 | $49.14 → $49.10 |
| R3 | O4 | 0.10 → 0.10 | $32.55 → $32.46 |
| R3 | O5 | 0.09 → 0.09 | $80.84 → $80.81 |