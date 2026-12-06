**Constants —** `r = 5.15% Treasury (2026-11-13) + 4.41% implied ERP (2026-11-01) = 9.56%`; valuation date **2026-11-14**; diluted shares **14,592.305 million**; excess assets **$114.435 billion**; `L = $80.111bn latest-balance-sheet carrying debt / $85.269bn operating invested capital = 93.95090830%`; schedules are **USD billions except per-share amounts and ratios**.

# Apple Inc. model — AAPL

## Conclusion

The probability-weighted scenario value is **$150.00 per AAPL share**. Outcome values range from **$48.05** in Franchise fracture to **$230.01** in Agentic expansion.

No new evidence contradicts the five Weigh-stage outcomes or probabilities. Period-1 growth differs from the simple Weigh-stage annual rates because this model counts only cash flows after November 14, 2026: 42 remaining days of the guided December quarter, three complete intervening fiscal quarters, and 50 days of the following December quarter.

The largest modeling limitation is still licensed-intangible reinvestment. Apple added $13.521 billion of gross licensed intangible assets in FY2026, but the statements do not establish the cash-flow line or timing. I therefore leave “other identified reinvestment” at zero rather than invent a cash amount. If future license payments are not already captured in margins or working capital, owner cash and terminal returns are overstated.

All cited sources were retrieved November 14, 2026, at approximately 22:57 Central Time. Facts, derived amounts and judgments are identified below. The unrounded decimal calculations are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/AAPL/AAPL-20261115T041722Z-8441/workings/03-model-dcf.ps1).

## Rate and common construction

The newest Treasury observation available before the valuation date is the November 13, 2026 nominal 10-year par yield of 5.15%. [U.S. Treasury, “Daily Treasury Par Yield Curve Rates,” November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve).

Damodaran’s newest monthly trailing-12-month adjusted-payout U.S. ERP is 4.41% on November 1, 2026. [Aswath Damodaran, implied ERP panel, November 1, 2026 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444).

The PowerShell decimal calculation is:

\[
r=0.0515+0.0441=\mathbf{0.0956}.
\]

The decimal-arithmetic check `2 + 3 = 5` passed, and the five probabilities sum to exactly `1.0000000000`.

### Timing and period 1

Apple’s FY2026 quarterly revenue was:

- December 2025 quarter: $143.756 billion;
- March 2026 quarter: $111.184 billion;
- June 2026 quarter: $109.417 billion;
- September 2026 quarter: $114.477 billion.

The total rechecks to $478.834 billion. The first-quarter fact comes from [Apple’s Q1 FY2026 10-Q, Statement of Operations, p. 4](https://www.sec.gov/Archives/edgar/data/320193/000032019326000006/aapl-20251227.htm); the annual and latest-quarter facts come from [Apple’s Q4 FY2026 earnings exhibit, Statements of Operations and Cash Flows](https://www.sec.gov/Archives/edgar/data/320193/000032019326000024/a8-kex991q4202609262026.htm).

For each outcome:

\[
\begin{aligned}
R_1={}&Q1_{FY27}\times \frac{42}{91}\\
&+(Q2_{FY26}+Q3_{FY26}+Q4_{FY26})(1+g_1)\\
&+Q1_{FY27}(1+g_1)\times\frac{50}{91}.
\end{aligned}
\]

Management guided the full December 2026 quarter to 7%–10% revenue growth, 8%–9% Services growth, 45%–46% gross margin, $20.4–$20.8 billion of operating expense, about $300 million of other income and expense, and a 17% tax rate. [Apple Q4 FY2026 call, CFO outlook, lines 181–183](https://stockanalysis.com/stocks/aapl/transcripts/702819-q4-2026/).

Applied to the $143.756 billion comparison quarter, total-revenue guidance is a derived **$153.819–$158.132 billion**, midpoint $155.975 billion.

### Owner cash and financing

Each period uses:

\[
Owner\ cash=NI_{common}+D\&A-capex-WC\ investment-other\ reinvestment+net\ borrowing.
\]

SBC remains an expense in net income and is not added back.

Operating invested capital starts at:

\[
112.093+80.111-106.935=\mathbf{85.269\ billion},
\]

where the inputs are FY2026 shareholders’ equity, carrying debt and fiscal-year-end excess assets. Thus:

\[
L=\frac{80.111}{85.269}=\mathbf{93.95090830\%}.
\]

Apple’s November 9 issuance occurred before the valuation date. Its $7.5 billion proceeds are included in excess assets and its principal in opening debt; neither is a future receipt. Opening valuation-date principal debt is therefore $88.175 billion. [Apple FY2026 10-K, balance sheet pp. 34–35 and Debt Note pp. 48–49](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm); [Apple November 9, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/320193/000114036126042798/ef20085077_8k.htm).

The model uses a 5.0% sustainable refinancing rate. This is a judgment anchored by Apple’s November fixed-rate issuance at 4.65%–5.35%, its outstanding-note effective-rate range of 0.56%–5.13%, and the 5.15% Treasury rate. Interest is charged on opening debt.

Because these are equity cash flows after interest and net borrowing, existing debt is not subtracted again from the DCF. It is counted through opening debt, interest and refinancing. Gross excess assets are added once.

Investment income on excess cash and securities is excluded: the model starts from operating income, subtracts modeled debt interest, and includes none of FY2026’s $1.174 billion net other income. Dividends, acquisitions and repurchases are not separate forecast items. Shares remain fixed at 14,592.305 million.

Apple’s unreported operating cash generated or spent from September 27 through November 14 is not added to excess assets because no post-quarter balance sheet exists. The elapsed 49 days are also excluded from forecast receipts. This is a conservative but unquantifiable stub-date limitation.

## Assumption register

| ID | Assumption | Value and outcomes | Evidence and classification | Main uncertainty |
|---|---|---|---|---|
| A1 | Equity hurdle | 9.56%, all outcomes | Treasury 5.15% plus Damodaran ERP 4.41%; sourced facts and derived sum | Market inputs change after valuation date |
| A2 | Tax rate | 17%, all periods and outcomes | Management guidance and FY2026 effective rate; sourced fact/judgment | Future tax legislation and geographic mix |
| A3 | Refinancing rate | 5.0%, all outcomes | November issuance and Note 10 rate range; judgment | Future term premium and currency mix |
| A4 | Financing share | `L=93.95090830%` of net investment | Derived from filing balances under the required policy | High ratio reflects Apple’s small net operating-capital base |
| A5 | Other reinvestment | Zero | Judgment: cash classification of licensed-intangible additions is unestablished | Potentially material overstatement of owner cash |
| A6 | Working-capital investment | 25% of incremental revenue O1/O2/O4; 35% O3; 20% O5 | Judgment informed by FY2026’s $14.858bn investment versus $62.673bn revenue increase and volatile five-year history | Supplier terms, inventory cycles and taxes |
| A7 | Terminal growth | O1 4.0%; O2 3.8%; O3 3.0%; O4 2.0%; O5 0% | Judgment. Macro anchor is about 3.8% from 1.8% real growth and 2% inflation | Company growth need not track U.S. nominal GDP |
| A8 | Terminal operating margin | Period-10 operating margin held constant | Judgment; prevents terminal reinvestment from mechanically changing profit | Competitive economics may keep changing after year 10 |
| A9 | Shares | 14,592.305m, constant | Research-stage derived diluted count | Future awards are represented by SBC expense, not new shares |
| A10 | Excess assets | $114.435bn | Research-stage derived pro forma amount | Post-balance-sheet operating cash is unavailable |
| A11 | Investment income | Zero | Required removal of separately valued asset income | OI&E also contains non-investment items Apple does not separate |

Apple reported FY2026 capex of 1.89% of revenue, D&A of 2.80%, and working-capital investment of 3.10%. Five-year capex ranged from 1.89% to 3.06%, D&A from 2.80% to 3.01%, and working-capital investment from negative 0.93% to positive 6.01%. These facts come from the audited cash-flow statements in [Apple FY2026 10-K, pp. 32–36](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm), [FY2024 10-K, pp. 29 and 33](https://www.sec.gov/Archives/edgar/data/320193/000032019324000123/aapl-20240928.htm), and [FY2023 10-K, pp. 29–32](https://www.sec.gov/Archives/edgar/data/320193/000032019323000106/aapl-20230930.htm).

Outcome anchors are judgments inherited from Weigh for debt-neutral owner-cash margins and developed here for the statement and reinvestment schedules:

| Outcome | Revenue growth years 2–5 / 6–10 | Debt-neutral owner-cash margin, years 1 / 5 / 10 | Gross margin, years 1 / 5 / 10 | Capex/revenue, years 1 / 5 / 10 | D&A/revenue, years 1 / 5 / 10 |
|---|---:|---:|---:|---:|---:|
| O1 | 8.0% / 5.0% | 23.5% / 27.5% / 28.0% | 46.0% / 51.0% / 52.0% | 2.6% / 3.2% / 3.0% | 3.0% / 3.0% / 2.8% |
| O2 | 5.0% / 3.0% | 23.0% / 25.5% / 25.0% | 45.5% / 49.0% / 49.0% | 2.3% / 2.7% / 2.6% | 3.0% / 2.8% / 2.6% |
| O3 | 4.0% / 2.5% | 21.5% / 19.5% / 20.5% | 43.5% / 42.0% / 44.0% | 2.2% / 2.5% / 2.5% | 3.0% / 2.8% / 2.6% |
| O4 | 1.5% / 1.0% | 22.0% / 17.5% / 17.0% | 44.5% / 42.0% / 41.0% | 2.0% / 2.2% / 2.2% | 3.0% / 2.6% / 2.4% |
| O5 | –3.5% / –1.0% | 20.0% / 14.0% / 12.0% | 43.0% / 38.0% / 34.0% | 1.8% / 1.6% / 2.0% | 3.0% / 2.4% / 2.0% |

D&A starts near 3% because Apple disclosed $6.617 billion of FY2027 licensed-intangible amortization versus $4.9 billion in FY2026, in addition to $8.7 billion of FY2026 PP&E depreciation. [Apple FY2026 10-K, Notes 5–6, pp. 42–43](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

Product-category growth is calculated as total outcome growth plus the following differential, less the current revenue-weighted average differential so categories always sum to the outcome total:

| Outcome | iPhone | Mac | iPad | Wearables, Home and Accessories | Services |
|---|---:|---:|---:|---:|---:|
| O1 | –1.0% | 0% | 0% | +2.0% | +3.0% |
| O2 | 0% | 0% | –0.5% | 0% | +2.0% |
| O3 | +0.5% | +0.5% | 0% | 0% | –1.0% |
| O4 | +1.0% | +0.5% | +0.5% | +0.5% | –3.0% |
| O5 | –1.0% | –0.5% | 0% | 0% | +1.0% |

These are judgments that express the outcome mechanisms, not sourced company forecasts. Apple’s FY2026 category facts were iPhone $254.098 billion, Mac $37.929 billion, iPad $27.929 billion, Wearables/Home/Accessories $35.577 billion and Services $123.301 billion. [Apple FY2026 10-K, Products and Services Performance, pp. 25–26](https://www.sec.gov/Archives/edgar/data/320193/000032019326000026/aapl-20260926.htm).

The terminal macro anchor uses CBO’s 1.8% average real GDP growth for 2027–2036 and 2% inflation from 2030 onward. [CBO, “The Budget and Economic Outlook: 2026 to 2036,” Growth and Inflation sections](https://www.cbo.gov/publication/62105). The inflation assumption also matches the FOMC’s reaffirmed 2% longer-run goal. [Federal Reserve, “Statement on Longer-Run Goals,” p. 1](https://www.federalreserve.gov/monetarypolicy/files/FOMC_LongerRunGoals.pdf).

## Period-1 comparison

“Margin” below is gross margin because that is the margin management guided. Guidance applies only to the December quarter; model figures cover the full twelve months ending November 14, 2027.

| Outcome | Line | Outcome model | Management guidance | Latest-quarter annualized run rate, excluding tariff refund | Period-1 target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | $528.7bn | Dec. quarter $153.819–$158.132bn; O1 uses 10% high end | $457.908bn | Multi-year Google/Gemini collaboration; no price or minimum disclosed |
| O1 | Gross margin | 46.0% | 45%–46% | 46.887% | No quantified target |
| O1 | Capex | $13.7bn | None | $8.968bn | No contracted capex disclosed |
| O1 | D&A | $15.9bn | None | $13.800bn | FY2027 intangible amortization $6.617bn |
| O1 | Tax rate | 17.0% | About 17% | 14.320% | No separate target |
| O2 | Revenue | $513.8bn | Dec. quarter range; O2 uses 8.5% midpoint | $457.908bn | No quantified annual target |
| O2 | Gross margin | 45.5% | 45%–46% | 46.887% | No quantified target |
| O2 | Capex | $11.8bn | None | $8.968bn | None |
| O2 | D&A | $15.4bn | None | $13.800bn | FY2027 amortization schedule |
| O2 | Tax rate | 17.0% | About 17% | 14.320% | None |
| O3 | Revenue | $509.6bn | Dec. quarter range; O3 uses 8.5% midpoint | $457.908bn | $82.7bn of manufacturing purchase obligations due within twelve months, not all period expense |
| O3 | Gross margin | 43.5% | 45%–46% | 46.887% | Memory and Siri costs included in guidance |
| O3 | Capex | $11.2bn | None | $8.968bn | None |
| O3 | D&A | $15.3bn | None | $13.800bn | FY2027 amortization schedule |
| O3 | Tax rate | 17.0% | About 17% | 14.320% | None |
| O4 | Revenue | $496.9bn | Dec. quarter range; O4 uses 7% low end | $457.908bn | No quantified remedy-related target |
| O4 | Gross margin | 44.5% | 45%–46% | 46.887% | No quantified target |
| O4 | Capex | $9.9bn | None | $8.968bn | None |
| O4 | D&A | $14.9bn | None | $13.800bn | FY2027 amortization schedule |
| O4 | Tax rate | 17.0% | About 17% | 14.320% | None |
| O5 | Revenue | $475.9bn | Dec. quarter range; O5 uses 7% low end before deterioration | $457.908bn | No quantified target |
| O5 | Gross margin | 43.0% | 45%–46% | 46.887% | No quantified target |
| O5 | Capex | $8.6bn | None | $8.968bn | None |
| O5 | D&A | $14.3bn | None | $13.800bn | FY2027 amortization schedule |
| O5 | Tax rate | 17.0% | About 17% | 14.320% | None |

The Q4 run rate removes the estimated $1.145 billion pretax tariff refund from gross and operating income. Q4 capex and D&A are FY2026 less nine-month FY2026 amounts. The Q4 tax rate removes the estimated tax effect of the refund. These are derived amounts based on [Apple’s Q4 earnings exhibit](https://www.sec.gov/Archives/edgar/data/320193/000032019326000024/a8-kex991q4202609262026.htm), [Q3 FY2026 10-Q, cash-flow statement p. 5](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm), and management’s statement that the refund added about one percentage point to Q4 gross margin.

O1–O3 period-1 revenue is more than 10% above the annualized September-quarter run rate because the period includes a complete holiday-season equivalent, while the September quarter is seasonally smaller, and current December-quarter guidance itself calls for 7%–10% growth. O1–O4 capex exceeds the Q4 annualized run rate because their ratios revert toward Apple’s five-year capex range and fund AI, internal infrastructure and product transitions. O1–O3 D&A is more than 10% above the run rate because disclosed intangible amortization rises in FY2027. The 17% modeled tax rate is above the ex-refund Q4 rate but matches current guidance and the full-year effective rate.

# Outcome schedules

Rounding in the displayed schedules may make a bridge differ by $0.1 billion. Calculations use unrounded decimals.

## O1 — Agentic expansion

Services and new-device categories outgrow iPhone as paid AI, household devices and developer integration expand. Period-1 revenue is 10.4% above FY2026 because it uses the high end of current guidance and includes 50 days of the following holiday quarter.

### Revenue drivers

| t | End | iPhone | Mac | iPad | WHA | Services | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 277.0 | 41.7 | 30.7 | 39.9 | 139.4 | 528.7 | 10.4% |
| 2 | 2028-11-14 | 295.3 | 44.9 | 33.1 | 43.7 | 154.1 | 571.0 | 8.0% |
| 3 | 2029-11-14 | 314.6 | 48.3 | 35.6 | 47.8 | 170.4 | 616.7 | 8.0% |
| 4 | 2030-11-14 | 335.1 | 51.9 | 38.2 | 52.4 | 188.3 | 666.0 | 8.0% |
| 5 | 2031-11-14 | 356.9 | 55.8 | 41.1 | 57.4 | 208.1 | 719.3 | 8.0% |
| 6 | 2032-11-14 | 369.3 | 58.3 | 42.9 | 61.1 | 223.6 | 755.3 | 5.0% |
| 7 | 2033-11-14 | 382.0 | 60.9 | 44.8 | 65.0 | 240.3 | 793.0 | 5.0% |
| 8 | 2034-11-14 | 395.0 | 63.6 | 46.8 | 69.2 | 258.1 | 832.7 | 5.0% |
| 9 | 2035-11-14 | 408.4 | 66.4 | 48.9 | 73.6 | 277.1 | 874.3 | 5.0% |
| 10 | 2036-11-14 | 422.0 | 69.3 | 51.0 | 78.3 | 297.5 | 918.0 | 5.0% |

### Income and owner cash

| t | Revenue | Gross profit | OpEx | Operating income | Interest | Tax | Net income | D&A | Capex | WC inv. | Net borrow | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 528.7 | 243.2 | 76.6 | 166.6 | 4.4 | 27.6 | 134.6 | 15.9 | 13.7 | 12.5 | 9.7 | 134.0 |
| 2 | 571.0 | 269.8 | 85.3 | 184.5 | 4.9 | 30.5 | 149.0 | 17.1 | 15.7 | 10.6 | 8.6 | 148.5 |
| 3 | 616.7 | 299.1 | 91.3 | 207.8 | 5.3 | 34.4 | 168.1 | 18.5 | 17.9 | 11.4 | 10.1 | 167.4 |
| 4 | 666.0 | 331.3 | 97.6 | 233.7 | 5.8 | 38.7 | 189.2 | 20.0 | 20.3 | 12.3 | 11.9 | 188.4 |
| 5 | 719.3 | 366.8 | 104.3 | 262.5 | 6.4 | 43.5 | 212.6 | 21.6 | 23.0 | 13.3 | 13.9 | 211.7 |
| 6 | 755.3 | 386.7 | 115.8 | 270.9 | 7.1 | 44.8 | 219.0 | 22.4 | 23.9 | 9.0 | 9.9 | 218.3 |
| 7 | 793.0 | 407.6 | 122.1 | 285.6 | 7.6 | 47.3 | 230.7 | 23.2 | 24.7 | 9.4 | 10.4 | 230.0 |
| 8 | 832.7 | 429.7 | 128.7 | 301.0 | 8.1 | 49.8 | 243.1 | 24.0 | 25.6 | 9.9 | 10.9 | 242.4 |
| 9 | 874.3 | 452.9 | 135.7 | 317.2 | 8.7 | 52.5 | 256.1 | 24.8 | 26.6 | 10.4 | 11.4 | 255.4 |
| 10 | 918.0 | 477.4 | 143.1 | 334.3 | 9.2 | 55.3 | 269.8 | 25.7 | 27.5 | 10.9 | 12.0 | 269.0 |

Period-1 bridge:

\[
134.6+15.9-13.7-12.5-0+9.7=\mathbf{134.0}.
\]

### Operating balance sheet and discounting

| t | GM | OM | Owner-cash margin | Invested capital | Debt | Owner capital | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 46.0% | 31.5% | 25.3% | 95.6 | 97.9 | –2.3 | 1.096 | 122.3 |
| 2 | 47.3% | 32.3% | 26.0% | 104.8 | 106.5 | –1.7 | 1.200 | 123.7 |
| 3 | 48.5% | 33.7% | 27.1% | 115.6 | 116.6 | –1.1 | 1.315 | 127.3 |
| 4 | 49.8% | 35.1% | 28.3% | 128.2 | 128.5 | –0.3 | 1.441 | 130.8 |
| 5 | 51.0% | 36.5% | 29.4% | 143.0 | 142.4 | 0.6 | 1.579 | 134.1 |
| 6 | 51.2% | 35.9% | 28.9% | 153.5 | 152.3 | 1.2 | 1.729 | 126.2 |
| 7 | 51.4% | 36.0% | 29.0% | 164.5 | 162.6 | 1.9 | 1.895 | 121.4 |
| 8 | 51.6% | 36.1% | 29.1% | 176.1 | 173.5 | 2.6 | 2.076 | 116.7 |
| 9 | 51.8% | 36.3% | 29.2% | 188.3 | 184.9 | 3.3 | 2.274 | 112.3 |
| 10 | 52.0% | 36.4% | 29.3% | 201.0 | 196.9 | 4.1 | 2.492 | 108.0 |

Terminal revenue is $954.746 billion at 4.0% growth. Terminal operating margin is 36.417%; D&A $26.733 billion, capex $28.642 billion, working-capital investment $9.180 billion, net investment $11.090 billion, net borrowing $10.419 billion and owner cash $279.743 billion.

Terminal reinvestment is 3.843% of NOPAT. `g/reinvestment rate` implies 104.09% return on new capital; change in NOPAT divided by change in invested capital gives 100.09%. Both exceed `r`. The supporting beyond-year-10 moats are cross-device and household switching costs, premium brand and trust, issued IP, and—only in this outcome—a demonstrated consumer-agent network and distribution position.

Valuation:

- explicit owner-cash PV: $1,222.752 billion;
- terminal-value PV: $2,019.128 billion;
- excess assets: $114.435 billion;
- equity value: $3,356.315 billion;
- **per share: $230.01**;
- net borrowing set to zero: **$220.26**;
- `r – 100 bp`: $280.82;
- `r + 100 bp`: $194.76;
- years 6–10 held at year-5 pre-fade ratios: $255.63.

## O2 — Ecosystem renewal

Installed-base renewal and existing Services categories compound without a separate large AI revenue engine.

### Revenue drivers

| t | End | iPhone | Mac | iPad | WHA | Services | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 271.4 | 40.5 | 29.7 | 38.0 | 134.2 | 513.8 | 7.3% |
| 2 | 2028-11-14 | 283.7 | 42.3 | 30.9 | 39.7 | 142.9 | 539.5 | 5.0% |
| 3 | 2029-11-14 | 296.4 | 44.2 | 32.1 | 41.5 | 152.2 | 566.5 | 5.0% |
| 4 | 2030-11-14 | 309.7 | 46.2 | 33.4 | 43.4 | 162.1 | 594.8 | 5.0% |
| 5 | 2031-11-14 | 323.6 | 48.3 | 34.7 | 45.3 | 172.6 | 624.5 | 5.0% |
| 6 | 2032-11-14 | 331.6 | 49.5 | 35.4 | 46.4 | 180.3 | 643.3 | 3.0% |
| 7 | 2033-11-14 | 339.8 | 50.7 | 36.1 | 47.6 | 188.4 | 662.6 | 3.0% |
| 8 | 2034-11-14 | 348.2 | 52.0 | 36.8 | 48.7 | 196.8 | 682.4 | 3.0% |
| 9 | 2035-11-14 | 356.7 | 53.2 | 37.5 | 49.9 | 205.5 | 702.9 | 3.0% |
| 10 | 2036-11-14 | 365.4 | 54.5 | 38.3 | 51.2 | 214.6 | 724.0 | 3.0% |

### Income and owner cash

| t | Revenue | Gross profit | OpEx | Operating income | Interest | Tax | Net income | D&A | Capex | WC inv. | Net borrow | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 513.8 | 233.8 | 80.8 | 153.0 | 4.4 | 25.3 | 123.3 | 15.4 | 11.8 | 8.7 | 4.8 | 123.0 |
| 2 | 539.5 | 250.2 | 87.8 | 162.4 | 4.7 | 26.8 | 130.9 | 15.9 | 12.9 | 6.4 | 3.2 | 130.7 |
| 3 | 566.5 | 267.7 | 91.9 | 175.7 | 4.8 | 29.1 | 141.8 | 16.4 | 14.2 | 6.7 | 4.2 | 141.6 |
| 4 | 594.8 | 286.2 | 96.2 | 190.0 | 5.0 | 31.4 | 153.5 | 17.0 | 15.5 | 7.1 | 5.3 | 153.2 |
| 5 | 624.5 | 306.0 | 100.7 | 205.4 | 5.3 | 34.0 | 166.1 | 17.5 | 16.9 | 7.4 | 6.4 | 165.7 |
| 6 | 643.3 | 315.2 | 107.7 | 207.5 | 5.6 | 34.3 | 167.6 | 17.8 | 17.2 | 4.7 | 3.9 | 167.3 |
| 7 | 662.6 | 324.7 | 111.6 | 213.1 | 5.8 | 35.2 | 172.1 | 18.0 | 17.6 | 4.8 | 4.2 | 171.8 |
| 8 | 682.4 | 334.4 | 115.5 | 218.9 | 6.0 | 36.2 | 176.7 | 18.3 | 18.0 | 5.0 | 4.4 | 176.4 |
| 9 | 702.9 | 344.4 | 119.6 | 224.8 | 6.2 | 37.2 | 181.4 | 18.6 | 18.4 | 5.1 | 4.7 | 181.1 |
| 10 | 724.0 | 354.8 | 123.9 | 230.9 | 6.5 | 38.2 | 186.3 | 18.8 | 18.8 | 5.3 | 5.0 | 186.0 |

Period-1 bridge:

\[
123.3+15.4-11.8-8.7-0+4.8=\mathbf{123.0}.
\]

### Operating balance sheet and discounting

| t | GM | OM | Owner-cash margin | Invested capital | Debt | Owner capital | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 45.5% | 29.8% | 23.9% | 90.4 | 93.0 | –2.6 | 1.096 | 112.3 |
| 2 | 46.4% | 30.1% | 24.2% | 93.9 | 96.3 | –2.4 | 1.200 | 108.9 |
| 3 | 47.3% | 31.0% | 25.0% | 98.3 | 100.5 | –2.1 | 1.315 | 107.7 |
| 4 | 48.1% | 31.9% | 25.8% | 103.9 | 105.7 | –1.8 | 1.441 | 106.3 |
| 5 | 49.0% | 32.9% | 26.5% | 110.8 | 112.1 | –1.4 | 1.579 | 104.9 |
| 6 | 49.0% | 32.3% | 26.0% | 114.9 | 116.0 | –1.1 | 1.729 | 96.7 |
| 7 | 49.0% | 32.2% | 25.9% | 119.3 | 120.2 | –0.8 | 1.895 | 90.7 |
| 8 | 49.0% | 32.1% | 25.8% | 124.0 | 124.6 | –0.6 | 2.076 | 85.0 |
| 9 | 49.0% | 32.0% | 25.8% | 129.0 | 129.3 | –0.3 | 2.274 | 79.6 |
| 10 | 49.0% | 31.9% | 25.7% | 134.3 | 134.2 | 0.1 | 2.492 | 74.6 |

Terminal revenue is $751.519 billion at 3.8% growth. Terminal operating margin is 31.891%; D&A and capex are each $19.540 billion, working-capital investment $6.878 billion, net investment $6.878 billion, net borrowing $6.462 billion and owner cash $192.934 billion.

Terminal reinvestment is 3.458% of NOPAT. Formula RONIC is 109.90%; balance-sheet RONIC is 105.88%. Cross-device switching costs, premium brand/trust and issued IP are the named structural moats supporting continued returns above `r`. No network-effect or distribution moat is required.

Valuation:

- explicit PV: $966.722 billion;
- terminal PV: $1,344.209 billion;
- excess assets: $114.435 billion;
- equity value: $2,425.366 billion;
- **per share: $166.21**;
- zero net borrowing: **$161.16**;
- `r – 100 bp`: $199.48;
- `r + 100 bp`: $142.77;
- pre-fade ratios held: $181.35.

## O3 — Supplier capture

Device demand continues, but memory, cloud-compute and licensed-technology suppliers capture more of the economics. The 35% working-capital factor and lower gross margins express that bargaining-power change.

### Revenue drivers

| t | End | iPhone | Mac | iPad | WHA | Services | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 271.6 | 40.5 | 29.7 | 37.8 | 129.9 | 509.6 | 6.4% |
| 2 | 2028-11-14 | 283.7 | 42.3 | 30.9 | 39.3 | 133.8 | 530.0 | 4.0% |
| 3 | 2029-11-14 | 296.3 | 44.2 | 32.1 | 40.9 | 137.7 | 551.2 | 4.0% |
| 4 | 2030-11-14 | 309.4 | 46.2 | 33.4 | 42.5 | 141.8 | 573.2 | 4.0% |
| 5 | 2031-11-14 | 323.1 | 48.2 | 34.7 | 44.2 | 145.9 | 596.2 | 4.0% |
| 6 | 2032-11-14 | 332.6 | 49.7 | 35.5 | 45.3 | 148.0 | 611.1 | 2.5% |
| 7 | 2033-11-14 | 342.4 | 51.1 | 36.4 | 46.4 | 150.1 | 626.3 | 2.5% |
| 8 | 2034-11-14 | 352.4 | 52.6 | 37.3 | 47.5 | 152.3 | 642.0 | 2.5% |
| 9 | 2035-11-14 | 362.7 | 54.1 | 38.2 | 48.6 | 154.4 | 658.0 | 2.5% |
| 10 | 2036-11-14 | 373.3 | 55.7 | 39.1 | 49.8 | 156.6 | 674.5 | 2.5% |

### Income and owner cash

| t | Revenue | Gross profit | OpEx | Operating income | Interest | Tax | Net income | D&A | Capex | WC inv. | Net borrow | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 509.6 | 221.7 | 77.2 | 144.5 | 4.4 | 23.8 | 116.3 | 15.3 | 11.2 | 10.8 | 6.3 | 115.8 |
| 2 | 530.0 | 228.6 | 85.5 | 143.1 | 4.7 | 23.5 | 114.9 | 15.6 | 12.1 | 7.1 | 3.3 | 114.6 |
| 3 | 551.2 | 235.6 | 89.3 | 146.3 | 4.9 | 24.0 | 117.4 | 16.0 | 13.0 | 7.4 | 4.1 | 117.1 |
| 4 | 573.2 | 242.9 | 93.3 | 149.6 | 5.1 | 24.6 | 119.9 | 16.3 | 13.9 | 7.7 | 5.0 | 119.6 |
| 5 | 596.2 | 250.4 | 97.5 | 152.9 | 5.3 | 25.1 | 122.5 | 16.7 | 14.9 | 8.0 | 5.9 | 122.1 |
| 6 | 611.1 | 259.1 | 104.0 | 155.0 | 5.6 | 25.4 | 124.0 | 16.9 | 15.3 | 5.2 | 3.4 | 123.8 |
| 7 | 626.3 | 268.1 | 107.3 | 160.8 | 5.8 | 26.3 | 128.6 | 17.0 | 15.7 | 5.3 | 3.7 | 128.4 |
| 8 | 642.0 | 277.3 | 110.7 | 166.7 | 6.0 | 27.3 | 133.4 | 17.2 | 16.0 | 5.5 | 4.1 | 133.1 |
| 9 | 658.0 | 286.9 | 114.1 | 172.8 | 6.2 | 28.3 | 138.3 | 17.4 | 16.5 | 5.6 | 4.4 | 138.0 |
| 10 | 674.5 | 296.8 | 117.6 | 179.1 | 6.4 | 29.4 | 143.4 | 17.5 | 16.9 | 5.8 | 4.8 | 143.0 |

Period-1 bridge:

\[
116.3+15.3-11.2-10.8-0+6.3=\mathbf{115.8}.
\]

### Operating balance sheet and discounting

| t | GM | OM | Owner-cash margin | Invested capital | Debt | Owner capital | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 43.5% | 28.4% | 22.7% | 92.0 | 94.5 | –2.5 | 1.096 | 105.7 |
| 2 | 43.1% | 27.0% | 21.6% | 95.5 | 97.8 | –2.3 | 1.200 | 95.5 |
| 3 | 42.8% | 26.5% | 21.2% | 99.9 | 101.9 | –2.0 | 1.315 | 89.1 |
| 4 | 42.4% | 26.1% | 20.9% | 105.2 | 106.9 | –1.7 | 1.441 | 83.0 |
| 5 | 42.0% | 25.7% | 20.5% | 111.4 | 112.7 | –1.3 | 1.579 | 77.4 |
| 6 | 42.4% | 25.4% | 20.3% | 115.0 | 116.2 | –1.1 | 1.729 | 71.6 |
| 7 | 42.8% | 25.7% | 20.5% | 119.0 | 119.9 | –0.9 | 1.895 | 67.7 |
| 8 | 43.2% | 26.0% | 20.7% | 123.3 | 123.9 | –0.6 | 2.076 | 64.1 |
| 9 | 43.6% | 26.3% | 21.0% | 128.0 | 128.4 | –0.3 | 2.274 | 60.7 |
| 10 | 44.0% | 26.6% | 21.2% | 133.1 | 133.1 | 0.0 | 2.492 | 57.4 |

Terminal revenue is $694.733 billion at 3.0% growth. Terminal operating margin is 26.558%; D&A $18.063 billion, capex $17.368 billion, working-capital investment $7.082 billion, net investment $6.388 billion, net borrowing $6.001 billion and owner cash $147.231 billion.

Terminal reinvestment is 4.171% of NOPAT. Formula RONIC is 71.93%; balance-sheet RONIC is 69.83%. The excess return is supported only by the surviving switching-cost, brand and issued-IP moats; supplier bargaining power prevents the O1/O2 margin path.

Valuation:

- explicit PV: $772.191 billion;
- terminal PV: $900.692 billion;
- excess assets: $114.435 billion;
- equity value: $1,787.318 billion;
- **per share: $122.48**;
- zero net borrowing: **$118.01**;
- `r – 100 bp`: $143.05;
- `r + 100 bp`: $107.36;
- pre-fade ratios held: $125.62.

## O4 — Platform dilution

Hardware remains viable, but Services falls in absolute dollars as search, App Store, payment and agent-interface economics leak away.

### Revenue drivers

| t | End | iPhone | Mac | iPad | WHA | Services | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 266.6 | 39.6 | 29.2 | 37.1 | 124.4 | 496.9 | 3.8% |
| 2 | 2028-11-14 | 273.5 | 40.4 | 29.8 | 37.9 | 122.7 | 504.3 | 1.5% |
| 3 | 2029-11-14 | 280.6 | 41.3 | 30.4 | 38.7 | 120.9 | 511.9 | 1.5% |
| 4 | 2030-11-14 | 287.7 | 42.1 | 31.0 | 39.5 | 119.2 | 519.6 | 1.5% |
| 5 | 2031-11-14 | 295.0 | 43.0 | 31.6 | 40.3 | 117.4 | 527.4 | 1.5% |
| 6 | 2032-11-14 | 300.9 | 43.6 | 32.1 | 40.9 | 115.1 | 532.6 | 1.0% |
| 7 | 2033-11-14 | 306.8 | 44.3 | 32.6 | 41.5 | 112.8 | 538.0 | 1.0% |
| 8 | 2034-11-14 | 312.8 | 44.9 | 33.1 | 42.1 | 110.4 | 543.4 | 1.0% |
| 9 | 2035-11-14 | 318.8 | 45.5 | 33.5 | 42.7 | 108.1 | 548.8 | 1.0% |
| 10 | 2036-11-14 | 324.9 | 46.2 | 34.0 | 43.3 | 105.9 | 554.3 | 1.0% |

### Income and owner cash

| t | Revenue | Gross profit | OpEx | Operating income | Interest | Tax | Net income | D&A | Capex | WC inv. | Net borrow | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 496.9 | 221.1 | 85.6 | 135.6 | 4.4 | 22.3 | 108.9 | 14.9 | 9.9 | 4.5 | –0.4 | 108.9 |
| 2 | 504.3 | 221.3 | 93.0 | 128.3 | 4.4 | 21.1 | 102.9 | 14.6 | 10.3 | 1.9 | –2.3 | 103.0 |
| 3 | 511.9 | 221.4 | 97.4 | 124.0 | 4.3 | 20.4 | 99.4 | 14.3 | 10.7 | 1.9 | –1.6 | 99.5 |
| 4 | 519.6 | 221.5 | 101.8 | 119.7 | 4.2 | 19.6 | 95.8 | 14.0 | 11.2 | 1.9 | –0.9 | 95.9 |
| 5 | 527.4 | 221.5 | 106.3 | 115.1 | 4.1 | 18.9 | 92.1 | 13.7 | 11.6 | 1.9 | –0.2 | 92.1 |
| 6 | 532.6 | 222.6 | 107.6 | 115.1 | 4.1 | 18.9 | 92.1 | 13.6 | 11.7 | 1.3 | –0.6 | 92.1 |
| 7 | 538.0 | 223.8 | 108.0 | 115.8 | 4.1 | 19.0 | 92.7 | 13.6 | 11.8 | 1.3 | –0.4 | 92.7 |
| 8 | 543.4 | 224.9 | 108.5 | 116.5 | 4.1 | 19.1 | 93.3 | 13.5 | 12.0 | 1.3 | –0.2 | 93.3 |
| 9 | 548.8 | 226.1 | 108.9 | 117.2 | 4.1 | 19.2 | 93.9 | 13.4 | 12.1 | 1.4 | 0.0 | 93.9 |
| 10 | 554.3 | 227.3 | 109.3 | 117.9 | 4.1 | 19.4 | 94.5 | 13.3 | 12.2 | 1.4 | 0.2 | 94.5 |

Period-1 bridge:

\[
108.9+14.9-9.9-4.5-0-0.4=\mathbf{108.9}.
\]

### Operating balance sheet and discounting

| t | GM | OM | Owner-cash margin | Invested capital | Debt | Owner capital | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 44.5% | 27.3% | 21.9% | 84.8 | 87.7 | –2.9 | 1.096 | 99.4 |
| 2 | 43.9% | 25.4% | 20.4% | 82.4 | 85.5 | –3.1 | 1.200 | 85.8 |
| 3 | 43.3% | 24.2% | 19.4% | 80.7 | 83.9 | –3.2 | 1.315 | 75.7 |
| 4 | 42.6% | 23.0% | 18.5% | 79.8 | 83.0 | –3.2 | 1.441 | 66.6 |
| 5 | 42.0% | 21.8% | 17.5% | 79.6 | 82.8 | –3.2 | 1.579 | 58.4 |
| 6 | 41.8% | 21.6% | 17.3% | 79.0 | 82.3 | –3.3 | 1.729 | 53.3 |
| 7 | 41.6% | 21.5% | 17.2% | 78.6 | 81.9 | –3.3 | 1.895 | 48.9 |
| 8 | 41.4% | 21.4% | 17.2% | 78.4 | 81.8 | –3.3 | 2.076 | 44.9 |
| 9 | 41.2% | 21.4% | 17.1% | 78.5 | 81.8 | –3.3 | 2.274 | 41.3 |
| 10 | 41.0% | 21.3% | 17.0% | 78.7 | 82.0 | –3.3 | 2.492 | 37.9 |

Terminal revenue is $565.358 billion at 2.0% growth. Terminal operating margin is 21.277%; D&A $13.569 billion, capex $12.438 billion, working-capital investment $2.771 billion, net investment $1.641 billion, net borrowing $1.541 billion and owner cash $96.338 billion.

Terminal reinvestment is 1.643% of NOPAT. Formula RONIC is 121.71%; balance-sheet RONIC is 119.32%. These high figures arise from the low tangible-capital denominator. Only the structural switching-cost, brand/trust and issued-IP moats support the excess return. Distribution control and network effects are explicitly not invoked because this outcome erodes them. The unquantified licensed-intangible issue makes this outcome’s terminal return particularly uncertain.

Valuation:

- explicit PV: $612.102 billion;
- terminal PV: $511.394 billion;
- excess assets: $114.435 billion;
- equity value: $1,237.931 billion;
- **per share: $84.83**;
- zero net borrowing: **$84.59**;
- `r – 100 bp`: $95.89;
- `r + 100 bp`: $76.34;
- pre-fade ratios held: $87.12.

## O5 — Franchise fracture

Current December guidance delays the initial decline, but subsequent device contraction, weaker scale and lower gross margins drive the outcome. Services is more resilient than devices but no longer grows enough to offset the installed-base loss.

### Revenue drivers

| t | End | iPhone | Mac | iPad | WHA | Services | Revenue | Growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 250.8 | 37.6 | 27.8 | 35.5 | 124.2 | 475.9 | –0.6% |
| 2 | 2028-11-14 | 240.3 | 36.2 | 27.0 | 34.3 | 121.4 | 459.2 | –3.5% |
| 3 | 2029-11-14 | 230.2 | 34.9 | 26.1 | 33.2 | 118.8 | 443.2 | –3.5% |
| 4 | 2030-11-14 | 220.5 | 33.6 | 25.3 | 32.2 | 116.1 | 427.7 | –3.5% |
| 5 | 2031-11-14 | 211.2 | 32.4 | 24.4 | 31.1 | 113.6 | 412.7 | –3.5% |
| 6 | 2032-11-14 | 207.6 | 32.0 | 24.3 | 30.9 | 113.9 | 408.6 | –1.0% |
| 7 | 2033-11-14 | 204.0 | 31.6 | 24.1 | 30.7 | 114.2 | 404.5 | –1.0% |
| 8 | 2034-11-14 | 200.4 | 31.2 | 23.9 | 30.5 | 114.5 | 400.4 | –1.0% |
| 9 | 2035-11-14 | 196.9 | 30.8 | 23.7 | 30.2 | 114.8 | 396.4 | –1.0% |
| 10 | 2036-11-14 | 193.5 | 30.4 | 23.6 | 30.0 | 115.1 | 392.5 | –1.0% |

### Income and owner cash

| t | Revenue | Gross profit | OpEx | Operating income | Interest | Tax | Net income | D&A | Capex | WC inv. | Net borrow | Owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 475.9 | 204.6 | 93.1 | 111.5 | 4.4 | 18.2 | 88.9 | 14.3 | 8.6 | –0.6 | –5.9 | 89.3 |
| 2 | 459.2 | 191.7 | 95.4 | 96.4 | 4.1 | 15.7 | 76.6 | 13.1 | 8.0 | –3.3 | –7.9 | 77.1 |
| 3 | 443.2 | 179.5 | 94.2 | 85.3 | 3.7 | 13.9 | 67.7 | 12.0 | 7.5 | –3.2 | –7.2 | 68.2 |
| 4 | 427.7 | 167.9 | 93.0 | 74.8 | 3.4 | 12.2 | 59.3 | 10.9 | 7.1 | –3.1 | –6.5 | 59.8 |
| 5 | 412.7 | 156.8 | 91.8 | 65.1 | 3.0 | 10.5 | 51.5 | 9.9 | 6.6 | –3.0 | –5.9 | 51.9 |
| 6 | 408.6 | 152.0 | 86.4 | 65.5 | 2.7 | 10.7 | 52.1 | 9.5 | 6.9 | –0.8 | –3.2 | 52.3 |
| 7 | 404.5 | 147.2 | 83.7 | 63.6 | 2.6 | 10.4 | 50.6 | 9.1 | 7.1 | –0.8 | –2.6 | 50.8 |
| 8 | 400.4 | 142.6 | 80.9 | 61.7 | 2.4 | 10.1 | 49.2 | 8.6 | 7.4 | –0.8 | –2.0 | 49.3 |
| 9 | 396.4 | 138.0 | 78.1 | 59.8 | 2.3 | 9.8 | 47.7 | 8.2 | 7.6 | –0.8 | –1.3 | 47.8 |
| 10 | 392.5 | 133.4 | 75.4 | 58.1 | 2.3 | 9.5 | 46.3 | 7.8 | 7.8 | –0.8 | –0.7 | 46.4 |

Period-1 bridge:

\[
88.9+14.3-8.6-(-0.6)-0-5.9=\mathbf{89.3}.
\]

### Operating balance sheet and discounting

| t | GM | OM | Owner-cash margin | Invested capital | Debt | Owner capital | Discount factor | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 43.0% | 23.4% | 18.8% | 79.0 | 82.3 | –3.3 | 1.096 | 81.5 |
| 2 | 41.8% | 21.0% | 16.8% | 70.6 | 74.4 | –3.8 | 1.200 | 64.2 |
| 3 | 40.5% | 19.2% | 15.4% | 62.9 | 67.2 | –4.3 | 1.315 | 51.8 |
| 4 | 39.3% | 17.5% | 14.0% | 56.0 | 60.7 | –4.7 | 1.441 | 41.5 |
| 5 | 38.0% | 15.8% | 12.6% | 49.7 | 54.8 | –5.1 | 1.579 | 32.9 |
| 6 | 37.2% | 16.0% | 12.8% | 46.3 | 51.5 | –5.3 | 1.729 | 30.3 |
| 7 | 36.4% | 15.7% | 12.6% | 43.5 | 48.9 | –5.4 | 1.895 | 26.8 |
| 8 | 35.6% | 15.4% | 12.3% | 41.4 | 47.0 | –5.6 | 2.076 | 23.7 |
| 9 | 34.8% | 15.1% | 12.1% | 40.0 | 45.6 | –5.6 | 2.274 | 21.0 |
| 10 | 34.0% | 14.8% | 11.8% | 39.2 | 44.9 | –5.7 | 2.492 | 18.6 |

Terminal revenue is $392.466 billion with zero perpetual growth. Terminal operating margin is 14.796%; D&A and capex are each $7.849 billion, working-capital investment and net investment are zero, net borrowing is zero, and owner cash is $46.334 billion.

With zero growth and zero net reinvestment, terminal RONIC is not meaningful. No moat-based excess terminal return is assumed.

Valuation:

- explicit PV: $392.283 billion;
- terminal PV: $194.501 billion;
- excess assets: $114.435 billion;
- equity value: $701.219 billion;
- **per share: $48.05**;
- zero net borrowing: **$50.16**;
- `r – 100 bp`: $52.09;
- `r + 100 bp`: $44.76;
- pre-fade ratios held: $46.79.

The policy value is below the zero-borrowing value because declining invested capital causes repayment of `L` times the released capital. No common-equity floor binds; unfloored and reported values are identical in all five outcomes.

## Cross-outcome terminal and valuation checks

| ID | Terminal revenue | g | Terminal GM | Terminal OM | Net reinvestment | Reinvestment/NOPAT | RONIC `g/reinvestment` | Balance-sheet RONIC | Per share | Zero-borrow per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | $954.746bn | 4.0% | 52.0% | 36.417% | $11.090bn | 3.843% | 104.09% | 100.09% | $230.01 | $220.26 |
| O2 | 751.519 | 3.8% | 49.0% | 31.891% | 6.878 | 3.458% | 109.90% | 105.88% | 166.21 | 161.16 |
| O3 | 694.733 | 3.0% | 44.0% | 26.558% | 6.388 | 4.171% | 71.93% | 69.83% | 122.48 | 118.01 |
| O4 | 565.358 | 2.0% | 41.0% | 21.277% | 1.641 | 1.643% | 121.71% | 119.32% | 84.83 | 84.59 |
| O5 | 392.466 | 0% | 34.0% | 14.796% | 0 | 0% | n/m | n/m | 48.05 | 50.16 |

The very high O1–O4 returns should not be read as conventional factory economics. Apple expenses R&D, outsources substantial manufacturing investment, benefits from supplier financing and has an unresolved licensed-intangible cash-flow classification. Those features compress invested capital. Historical normalized ROIC was about 165%, so the terminal figures are below the historical proxy, but the denominator remains unusually judgment-sensitive.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 | O1 | 20% → 20% | Not yet modeled → $230.01 |
| M2 | O2 | 42% → 42% | Not yet modeled → $166.21 |
| M3 | O3 | 13% → 13% | Not yet modeled → $122.48 |
| M4 | O4 | 17% → 17% | Not yet modeled → $84.83 |
| M5 | O5 | 8% → 8% | Not yet modeled → $48.05 |

The exact unrounded probability-weighted calculation is **$149.997800 per share**, reported as **$150.00**.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic expansion | 20% | **$230.01** |
| O2 | Ecosystem renewal | 42% | **$166.21** |
| O3 | Supplier capture | 13% | **$122.48** |
| O4 | Platform dilution | 17% | **$84.83** |
| O5 | Franchise fracture | 8% | **$48.05** |