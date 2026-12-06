Constants — `r = 9.29% = 4.88%` U.S. nominal 10-year Treasury par yield (November 9, 2026) `+ 4.41%` Damodaran implied U.S. ERP, trailing-12-month adjusted payout (November 1, 2026); valuation date November 9, 2026; security JPMorgan Chase & Co. NYSE-listed common stock (`JPM`); diluted shares 2,660.009509 million; excess assets $0 million; `L = $531,499 debt / $903,867 invested capital = 58.802788%`; schedules are USD millions except per-share values.

**[F]** sourced fact; **[D]** derived amount; **[J]** judgment. Sources were retrieved November 9, 2026 at approximately 4:22 p.m. CST. Forecast rows are [D/J]. Exact calculations are reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/JPM/JPM-20261109T213927Z-192f/workings/03-model-dcf.ps1).

## Rate

The newest available Damodaran observation is **November 1, 2026 at 4.41%**, not the preceding month’s 4.20%. This corrects the preliminary rate noted while the model was being built.

\[
r=0.0488+0.0441=\mathbf{0.0929}
\]

No intermediate rounding was used.

- **4.88% [F]:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 9, 2026 row, 10-year column.
- **4.41% [F]:** Aswath Damodaran, [Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026,” trailing 12 month with adjusted payout.
- Rate sensitivities use only `r ± 100 bp`: 8.29% and 10.29%. No market quotation, consensus estimate, target price, or reverse DCF entered the model.

## Starting point and model mechanics

The research baseline through September 30, 2026 was:

| Line | TTM [F/D] |
|---|---:|
| GAAP net revenue | 203,153 |
| Net income attributable to common | 64,527 |
| D&A | 9,896 |
| Fixed-asset investment proxy | 10,306.5 |
| Mechanical working-capital investment proxy | 175,139 |
| Long-term net borrowing | 40,280 |

The mechanical working-capital figure is not used directly because it treats volatile trading/intermediation flows as owner-funded while omitting deposits and repos that fund those assets. The DCF instead rolls an operating balance sheet.

At September 30, 2026, JPM reported $5,091,545 of assets, $2,177,516 of standardized RWA, $372,368 of equity, $71,339 of other short-term borrowings and $460,160 of long-term debt. [F] Deposits, repos, trading liabilities and VIE interests are operating liabilities, not model debt. [J] Source: [JPMorgan Chase 2026 Q3 Form 10-Q, consolidated balance sheet p. 94 and capital pp. 50–57](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm).

Thus:

\[
\begin{aligned}
Debt &=71{,}339+460{,}160=531{,}499\\
Invested\ capital &=531{,}499+372{,}368=903{,}867\\
L&=531{,}499/903{,}867=58.802788\%\\
IC/RWA&=903{,}867/2{,}177{,}516=41.5091\%\\
Operating\ funding\ share&=1-903{,}867/5{,}091{,}545=82.2477\%.
\end{aligned}
\]

Each period’s net investment equals `41.5091% × change in RWA`; capex less D&A, working capital and other reinvestment reconcile to that amount. O1–O4 fund 58.802788% through net borrowing and the remainder through common equity. This preserves the opening invested-capital/RWA relationship while deposits and other operating liabilities fund 82.2477% of gross operating assets.

The owner-cash bridge is:

\[
\text{Common NI}+\text{D\&A}-\text{capex}-\text{WC investment}
-\text{other reinvestment}+\text{net borrowing}.
\]

SBC remains in expense and is never added back. Acquisitions, dividends and repurchases are not separate forecast lines. Shares remain constant.

Because bank revenue is already reported after funding interest, the income schedules explicitly gross up reported net revenue by modeled debt interest and then subtract that same interest. This exposes the required interest charge without double-counting it. Deposit and other operating-funding costs remain embedded in segment net revenue and deposit margins.

## Assumption register

| Assumption | Definition and values | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Starting segment run rate | Q3 annualized managed revenue excluding the $658 million securities loss: CCB 84,684; CIB 90,936; AWM 27,636; normalized Corporate 3,004. Annualized FTE adjustment 2,940 gives GAAP-equivalent revenue of about 203,320. | All | [Q3 presentation slides 2–8](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/2b5b9a7e-a968-4985-94ad-5fa949a08d1c.pdf) and [Q3 supplement, segment tables](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/c89c7479-82df-4c9f-a7be-957956430abd.pdf). |
| CCB drivers | Starting average deposits $1.079T, 2.78% deposit margin; card loans $252.7B, 10.76% revenue rate. O1 deposit growth fades 4.0%→2.8%; O2 3.0%→2.5%; O3 is negative; O4 contracts then recovers. | O1–O4 | [2026 Q3 Form 10-Q, CCB tables](https://www.sec.gov/Archives/edgar/data/19617/000162828026069523/jpm-20260930.htm). Deposit beta and Apple economics remain uncertain. |
| CIB driver | Revenue growth is 35% weighted to wholesale-loan growth and 65% to fee/markets/payments activity. | O1–O4 | Q3 CIB revenue was $22.734B and wholesale loans approximately $938.8B. [Q3 supplement, CIB tables](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/c89c7479-82df-4c9f-a7be-957956430abd.pdf). Weighting is [J]. |
| AWM driver | Revenue equals forecast AUM times a revenue yield fading from approximately 0.532% toward 0.45%–0.51%, depending on outcome. | O1–O4 | Q3 AUM was $5.2T and quarterly revenue $6.9B. [Q3 transcript pp. 1–2](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf). |
| Expense ratio | O1 51.5%→53%; O2 52.8%→55%; O3 57%→63%; O4 66%/65% in stress, then 60%→56%; O5 68%→90%. | As shown | Q3 adjusted overhead ratio was 53%; 2026 adjusted-expense guidance was $108.6B. [Q3 presentation slides 2 and 8](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/2b5b9a7e-a968-4985-94ad-5fa949a08d1c.pdf). |
| Provision and separate losses | Ordinary provision/average-loan rates range from 0.8%–1.3%. O4 uses 3.2% and 3.0% provision rates plus separate losses of 15% and 12% of revenue in P1–P2. | All | Q3 credit costs were $2.7B; the 2026 stress test modeled $95B of provisions. [Federal Reserve 2026 DFAST, Table A.17 p. 44](https://www.federalreserve.gov/publications/files/2026-dfast-results-20260624.pdf). O4 severity is [J]. |
| Tax | O1 20.5%; O2–O3 21%; O4 15% stress then 18%–21%; O5 10%, 5%, then no benefit at resolution. | As shown | Based on five-year filings and normalized full-year rates; Q3’s GAAP rate was 24.0% and managed rate 26.7%. Quarterly discrete and geographic mix make the latest-quarter rate unsuitable as a permanent rate. |
| D&A and capex | D&A generally 4.5%–5.0% of revenue; capex 4.8%–5.3%. | All | Filed 2021–2025 D&A/revenue was 4.47%–6.52%; capex proxy/revenue 3.71%–5.55%. Sources: JPM [2021](https://www.sec.gov/Archives/edgar/data/19617/000001961722000272/jpm-20211231.htm), [2022](https://www.sec.gov/Archives/edgar/data/19617/000001961723000231/jpm-20221231.htm), [2023](https://www.sec.gov/Archives/edgar/data/19617/000001961724000225/jpm-20231231.htm), [2024](https://www.sec.gov/Archives/edgar/data/19617/000001961725000270/jpm-20241231.htm) and [2025](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm) Forms 10-K. |
| Conventional WC | 5% of the change in net revenue; negative revenue growth releases WC. | All | [J] Traditional WC is small relative to bank intermediation assets; RWA-linked other reinvestment captures the capital-intensive portion. |
| Debt rate | O1/O2 4.8%–5.0%, fading to 4.75%; O3 5.3%–5.8%; O4 6.0%–6.5% in stress, fading to 4.8%; O5 7%, 10%, 15%. | As shown | Existing long-term debt’s modified average rate was 4.75%; maturity and call profile in [2025 Form 10-K, Note 20](https://www.sec.gov/Archives/edgar/data/19617/000162828026008131/jpm-20251231.htm). Current holding-company ratings and October issuance are shown on JPM’s [Fixed Income Information](https://www.jpmorganchase.com/ir/fixed-income). Outcome spreads are [J]. |
| Financing share | O1–O4 use `L=58.802788%`. O5 lenders fund 25% of P1 net investment and zero thereafter. | All | No facility or covenant evidence supports changing O1–O4’s share. O5 reflects loss of ordinary market access near non-viability; parent debt and equity absorb resolution losses. [JPM Fixed Income, “TLAC: Resolution Related Considerations”](https://www.jpmorganchase.com/ir/fixed-income). |
| Preferred dividends | $1,452 in P1, growing 2% annually. Preferred equity stays $21,008. | O1–O4 and pre-event O5 | TTM difference between consolidated and common NI; Q3 balance sheet. |
| Terminal growth | O1 3.0%; O2 2.8%; O3 1.0%; O4 2.0%; none for O5. | As shown | September 2026 FOMC longer-run medians were 2.0% real GDP growth and 2.0% PCE inflation. Model growth rates are deliberately below their approximate nominal combination. [Federal Reserve SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm). |
| Excess assets | Zero. All cash, securities and liquidity resources support regulated operations and liabilities. | All | [J] No income is removed because no asset is separately valued. |
| O5 recovery | Zero recovery for existing common at P3 resolution. | O5 | [J] JPM’s resolution materials state that parent debt and equity absorb losses at resolution. [2025 Resolution Plan, TLAC and preferred strategy sections](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/events/2025/2025-resolution-plan-public-filing/resolution-plan-public-filing.pdf). |

## Period 1

P1 runs from November 9, 2026 through November 9, 2027. Revenue is constructed from 52 remaining days of Q4 2026 at the normalized latest-quarter rate, nine months of 2027, and 40 days of Q4 2027:

| Outcome | Remaining Q4 2026 | 1Q–3Q 2027 | 40 days Q4 2027 | Implied 2027 annual rate | P1 revenue |
|---|---:|---:|---:|---:|---:|
| O1 | 28,966 | 165,384 | 24,232 | 221,118 | **218,583** |
| O2 | 28,966 | 161,121 | 23,608 | 215,419 | **213,695** |
| O3 | 28,966 | 150,750 | 22,088 | 201,552 | **201,803** |
| O4 | 28,966 | 141,231 | 20,693 | 188,826 | **190,890** |
| O5 | 28,966 | 132,998 | 19,487 | 177,818 | **181,451** |

Management guided to approximately $28B of Q4 2026 total NII, $25.5B of Q4 NII excluding Markets and approximately $107B of 2027 NII excluding Markets; it gave no total-revenue guidance. [F] [Q3 transcript pp. 1–2](https://www.jpmorganchase.com/content/dam/jpmc/jpmorgan-chase-and-co/investor-relations/documents/quarterly-earnings/2026/3rd-quarter/3q26-earnings-transcript.pdf).

| Outcome | Line | Forecast | Guidance | Latest-quarter annualized, excluding securities loss | Management target or signed contract |
|---|---|---:|---|---:|---|
| O1 | Revenue | 218,583 | No total-revenue guide; NII ex Markets ≈107,000 for 2027 | 203,320 | Apple transition expected around January 2028; no P1 balance transfer |
| O1 | Common-NI margin | 33.12% | None | ≈30.3% | None |
| O1 | Capex | 11,366 / 5.20% | None | 10,083 / 4.96% | Branch, technology and adviser investment continues |
| O1 | D&A | 10,711 / 4.90% | None | 10,112 / 4.97% | None |
| O1 | Tax rate | 20.5% | None | 24.0% GAAP | None |
| O2 | Revenue | 213,695 | Same | 203,320 | Apple not included in P1 |
| O2 | Common-NI margin | 31.51% | None | ≈30.3% | None |
| O2 | Capex | 11,112 / 5.20% | None | 10,083 / 4.96% | Continuing investment |
| O2 | D&A | 10,471 / 4.90% | None | 10,112 / 4.97% | None |
| O2 | Tax rate | 21.0% | None | 24.0% | None |
| O3 | Revenue | 201,803 | Same | 203,320 | No signed target |
| O3 | Common-NI margin | 26.62% | None | ≈30.3% | None |
| O3 | Capex | 10,696 / 5.30% | None | 10,083 / 4.96% | Defensive technology spending |
| O3 | D&A | 10,090 / 5.00% | None | 10,112 / 4.97% | None |
| O3 | Tax rate | 21.0% | None | 24.0% | None |
| O4 | Revenue | 190,890 | Same | 203,320 | No signed target |
| O4 | Common-NI margin | (6.88%) | None | ≈30.3% | Capital-reset mechanism |
| O4 | Capex | 9,926 / 5.20% | None | 10,083 / 4.96% | None |
| O4 | D&A | 9,163 / 4.80% | None | 10,112 / 4.97% | None |
| O4 | Tax rate | 15.0% | None | 24.0% | Stress-year benefit realization constrained |
| O5 | Revenue | 181,451 | Same | 203,320 | No signed target |
| O5 | Common-NI margin | (18.57%) | None | ≈30.3% | Resolution path |
| O5 | Capex | 9,073 / 5.00% | None | 10,083 / 4.96% | Investment contracts rapidly |
| O5 | D&A | 8,528 / 4.70% | None | 10,112 / 4.97% | Asset contraction |
| O5 | Tax rate | 10.0% | None | 24.0% | Benefits become unusable approaching resolution |

The Apple agreement is expected to transfer more than $20B of card balances approximately 24 months after January 7, 2026, subject to approvals. [F] [JPMorgan Chase, “Chase to become new issuer of Apple Card,” agreement terms](https://www.jpmorganchase.com/ir/news/2026/chase-to-become-new-issuer-of-apple-card).

Material deviations from the run rate are deliberate:

- O1 and O2 capex is respectively 12.7% and 10.2% above the latest annualized proxy because branch, adviser and technology investment remains elevated.
- O3’s margin decline reflects competitive pricing and defensive spending.
- O4’s negative margin and lower tax rate are consequences of the defined loss event.
- O5 revenue is 10.8% below the run rate, D&A is 15.7% lower and the tax rate falls to 10% because acute contraction begins during P1.
- The 20.5%–21% ordinary tax assumptions are more than 10% below Q3’s 24% rate but are anchored to normalized multi-year rates; Q3’s geographic and discrete mix is not extrapolated.

The latest balance sheet predates valuation by 40 days. No October 1–November 8 receipt is included in DCF cash flow, and no unreported cash is added to excess assets. The September 30 balances are used as the closest available opening operating balances; any intervening earnings are assumed offset by operating-balance growth or distributions. [J] This timing approximation matters less than treating the 40-day interval as a future receipt, which would overvalue the shares.

# Outcome schedules

Segment columns are managed-basis amounts; net revenue includes the modeled FTE adjustment. Preferred equity remains $21,008 in the operating outcomes.

## O1 — Investment flywheel

Deposit and relationship growth, Apple/card maturation, adviser flows and wholesale/technology productivity produce four qualifying investment tests by P6. Revenue grows from $218.6B to $316.1B, while common-NI margin fades from 33.1% to 31.3%.

### Income statement

| P/date | CCB | CIB | AWM | Corp. | Net revenue | Debt interest | Expense | Provision | Other loss | Pretax | Tax | Preferred | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 90,890 | 97,620 | 30,154 | 3,079 | 218,583 | 25,512 | 112,570 | 13,121 | 0 | 92,891 | 19,043 | 1,452 | 72,397 |
| P2 2028-11-09 | 96,866 | 104,136 | 32,717 | 3,156 | 233,499 | 28,127 | 120,252 | 14,024 | 0 | 99,223 | 20,341 | 1,481 | 77,401 |
| P3 2029-11-09 | 101,079 | 110,384 | 35,201 | 3,235 | 246,338 | 30,710 | 126,864 | 15,264 | 0 | 104,210 | 21,363 | 1,511 | 81,337 |
| P4 2030-11-09 | 104,922 | 116,455 | 37,523 | 3,316 | 258,479 | 32,553 | 133,117 | 16,673 | 0 | 108,689 | 22,281 | 1,541 | 84,867 |
| P5 2031-11-09 | 108,287 | 122,278 | 39,735 | 3,399 | 269,799 | 33,656 | 140,295 | 17,893 | 0 | 111,610 | 22,880 | 1,572 | 87,158 |
| P6 2032-11-09 | 111,397 | 127,780 | 41,879 | 3,484 | 280,485 | 34,618 | 147,255 | 19,320 | 0 | 113,911 | 23,352 | 1,603 | 88,956 |
| P7 2033-11-09 | 114,416 | 132,892 | 43,636 | 3,571 | 290,317 | 36,176 | 153,868 | 20,086 | 0 | 116,363 | 23,854 | 1,635 | 90,873 |
| P8 2034-11-09 | 117,207 | 137,543 | 45,335 | 3,660 | 299,417 | 37,231 | 158,691 | 20,801 | 0 | 119,925 | 24,585 | 1,668 | 93,672 |
| P9 2035-11-09 | 119,706 | 141,944 | 46,874 | 3,752 | 307,826 | 38,534 | 163,148 | 21,468 | 0 | 123,210 | 25,258 | 1,701 | 96,251 |
| P10 2036-11-09 | 122,254 | 146,203 | 48,325 | 3,845 | 316,058 | 39,767 | 167,511 | 22,116 | 0 | 126,431 | 25,918 | 1,735 | 98,777 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC | Other reinvest. | Net investment | Net borrowing | Owner cash | Assets | Operating liabilities | RWA | Debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 72,397 | 10,711 | 11,366 | 763 | 70,891 | 72,309 | 42,520 | 42,607 | 5,498,869 | 4,522,692 | 2,351,717 | 574,019 | 381,149 |
| P2 | 77,401 | 11,441 | 12,142 | 746 | 66,886 | 68,332 | 40,181 | 49,250 | 5,883,789 | 4,839,281 | 2,516,337 | 614,200 | 409,300 |
| P3 | 81,337 | 11,947 | 12,686 | 642 | 61,290 | 62,671 | 36,852 | 55,518 | 6,236,817 | 5,129,638 | 2,667,318 | 651,052 | 435,119 |
| P4 | 84,867 | 12,407 | 13,182 | 607 | 59,512 | 60,895 | 35,808 | 59,780 | 6,579,842 | 5,411,768 | 2,814,020 | 686,860 | 460,206 |
| P5 | 87,158 | 12,815 | 13,625 | 566 | 57,028 | 58,404 | 34,343 | 63,098 | 6,908,834 | 5,682,356 | 2,954,721 | 721,203 | 484,267 |
| P6 | 88,956 | 13,183 | 14,024 | 534 | 53,816 | 55,192 | 32,454 | 66,218 | 7,219,731 | 5,938,062 | 3,087,684 | 753,657 | 507,004 |
| P7 | 90,873 | 13,500 | 14,371 | 492 | 49,904 | 51,267 | 30,146 | 69,753 | 7,508,521 | 6,175,584 | 3,211,191 | 783,804 | 528,124 |
| P8 | 93,672 | 13,773 | 14,671 | 455 | 45,300 | 46,653 | 27,433 | 74,453 | 7,771,319 | 6,391,730 | 3,323,583 | 811,237 | 547,344 |
| P9 | 96,251 | 14,006 | 14,930 | 420 | 42,803 | 44,147 | 25,960 | 78,063 | 8,020,001 | 6,596,265 | 3,429,937 | 837,196 | 565,531 |
| P10 | 98,777 | 14,223 | 15,171 | 412 | 41,352 | 42,712 | 25,116 | 81,181 | 8,260,601 | 6,794,153 | 3,532,835 | 862,312 | 583,128 |

**Valuation:** PV of P1–P10 owner cash $386,497; PV of terminal value $546,950; equity value $933,447; **$350.92 per share**. With net borrowing set to zero: **$205.13**.

## O2 — Franchise compounding

Existing funding, switching costs and scale persist, but only adviser and later technology tests mature. Revenue reaches $279.7B and terminal common-NI margin is approximately 29%.

### Income statement

| P/date | CCB | CIB | AWM | Corp. | Net revenue | Debt interest | Expense | Provision | Other loss | Pretax | Tax | Preferred | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 88,932 | 95,187 | 29,600 | 3,064 | 213,695 | 25,512 | 112,831 | 13,784 | 0 | 87,081 | 18,287 | 1,452 | 67,342 |
| P2 2028-11-09 | 92,112 | 99,285 | 31,406 | 3,125 | 222,709 | 27,476 | 119,149 | 14,757 | 0 | 88,803 | 18,649 | 1,481 | 68,673 |
| P3 2029-11-09 | 94,616 | 103,326 | 33,165 | 3,188 | 230,956 | 29,438 | 124,716 | 15,916 | 0 | 90,324 | 18,968 | 1,511 | 69,845 |
| P4 2030-11-09 | 96,914 | 107,325 | 34,790 | 3,252 | 238,828 | 30,763 | 130,161 | 16,903 | 0 | 91,763 | 19,270 | 1,541 | 70,952 |
| P5 2031-11-09 | 99,043 | 111,194 | 36,321 | 3,317 | 246,314 | 31,354 | 135,473 | 18,095 | 0 | 92,746 | 19,477 | 1,572 | 71,697 |
| P6 2032-11-09 | 101,050 | 114,869 | 37,664 | 3,383 | 253,305 | 31,820 | 139,317 | 18,712 | 0 | 95,275 | 20,008 | 1,603 | 73,664 |
| P7 2033-11-09 | 103,098 | 118,395 | 38,944 | 3,451 | 260,127 | 32,870 | 143,070 | 19,301 | 0 | 97,756 | 20,529 | 1,635 | 75,592 |
| P8 2034-11-09 | 105,113 | 121,793 | 40,072 | 3,520 | 266,644 | 33,503 | 146,654 | 19,873 | 0 | 100,117 | 21,025 | 1,668 | 77,425 |
| P9 2035-11-09 | 107,092 | 125,203 | 41,193 | 3,590 | 273,130 | 34,508 | 150,222 | 20,430 | 0 | 102,478 | 21,520 | 1,701 | 79,257 |
| P10 2036-11-09 | 109,104 | 128,709 | 42,262 | 3,662 | 279,694 | 35,474 | 153,832 | 20,988 | 0 | 104,874 | 22,024 | 1,735 | 81,115 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC | Other reinvest. | Net investment | Net borrowing | Owner cash | Assets | Operating liabilities | RWA | Debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 67,342 | 10,471 | 11,112 | 519 | 48,553 | 49,713 | 29,232 | 46,861 | 5,371,580 | 4,418,000 | 2,297,279 | 560,731 | 371,840 |
| P2 | 68,673 | 10,913 | 11,581 | 451 | 46,560 | 47,679 | 28,037 | 49,031 | 5,640,159 | 4,638,900 | 2,412,143 | 588,768 | 391,483 |
| P3 | 69,845 | 11,201 | 11,894 | 412 | 43,951 | 45,057 | 26,495 | 51,283 | 5,893,966 | 4,847,651 | 2,520,690 | 615,263 | 410,045 |
| P4 | 70,952 | 11,464 | 12,180 | 394 | 40,743 | 41,853 | 24,611 | 53,710 | 6,129,725 | 5,041,557 | 2,621,517 | 639,873 | 427,287 |
| P5 | 71,697 | 11,700 | 12,439 | 374 | 38,061 | 39,174 | 23,035 | 55,559 | 6,350,395 | 5,223,053 | 2,715,892 | 662,909 | 443,425 |
| P6 | 73,664 | 11,905 | 12,665 | 350 | 36,093 | 37,202 | 21,876 | 58,338 | 6,559,958 | 5,395,414 | 2,805,516 | 684,784 | 458,752 |
| P7 | 75,592 | 12,096 | 12,876 | 341 | 33,815 | 34,936 | 20,544 | 61,199 | 6,756,757 | 5,557,276 | 2,889,682 | 705,328 | 473,145 |
| P8 | 77,425 | 12,266 | 13,066 | 326 | 34,859 | 35,984 | 21,160 | 62,600 | 6,959,459 | 5,723,994 | 2,976,372 | 726,488 | 487,969 |
| P9 | 79,257 | 12,427 | 13,247 | 324 | 33,449 | 34,593 | 20,342 | 65,005 | 7,154,324 | 5,884,266 | 3,059,711 | 746,830 | 502,220 |
| P10 | 81,115 | 12,586 | 13,425 | 328 | 34,394 | 35,562 | 20,911 | 66,465 | 7,354,645 | 6,049,026 | 3,145,383 | 767,741 | 516,871 |

**Valuation:** PV of explicit owner cash $350,908; PV of terminal value $433,171; equity value $784,079; **$294.77 per share**. With net borrowing set to zero: **$185.44**.

## O3 — Moat erosion

Retail-deposit share falls to 9.0%, checking relationships contract, at least two wholesale/AWM captivity measures weaken and scale economics fail. Defensive spending leaves terminal common-NI margin at 18.4%.

### Income statement

| P/date | CCB | CIB | AWM | Corp. | Net revenue | Debt interest | Expense | Provision | Other loss | Pretax | Tax | Preferred | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 82,611 | 91,254 | 27,851 | 3,004 | 201,803 | 28,169 | 115,028 | 15,938 | 1,009 | 69,828 | 14,664 | 1,452 | 53,712 |
| P2 2028-11-09 | 80,743 | 90,661 | 27,589 | 3,004 | 199,119 | 29,275 | 115,489 | 16,859 | 996 | 65,775 | 13,813 | 1,481 | 50,482 |
| P3 2029-11-09 | 78,314 | 89,460 | 27,048 | 3,004 | 195,006 | 30,115 | 115,054 | 17,616 | 1,463 | 60,874 | 12,784 | 1,511 | 46,580 |
| P4 2030-11-09 | 75,458 | 87,827 | 26,242 | 3,004 | 189,787 | 30,663 | 113,872 | 18,221 | 1,423 | 56,271 | 11,817 | 1,541 | 42,913 |
| P5 2031-11-09 | 72,663 | 86,224 | 25,449 | 3,004 | 184,671 | 30,898 | 112,649 | 18,767 | 1,847 | 51,408 | 10,796 | 1,572 | 39,041 |
| P6 2032-11-09 | 70,261 | 85,022 | 24,794 | 3,004 | 180,472 | 31,126 | 111,893 | 19,325 | 1,805 | 47,450 | 9,964 | 1,603 | 35,882 |
| P7 2033-11-09 | 68,248 | 84,171 | 24,531 | 3,004 | 177,390 | 30,970 | 110,869 | 19,939 | 1,774 | 44,808 | 9,410 | 1,635 | 33,763 |
| P8 2034-11-09 | 66,798 | 83,750 | 24,388 | 3,004 | 175,405 | 30,436 | 110,505 | 19,860 | 1,754 | 43,286 | 9,090 | 1,668 | 32,528 |
| P9 2035-11-09 | 65,604 | 83,750 | 24,364 | 3,004 | 174,205 | 30,052 | 109,749 | 19,868 | 1,742 | 42,845 | 8,998 | 1,701 | 32,147 |
| P10 2036-11-09 | 65,162 | 84,588 | 24,338 | 3,004 | 174,568 | 29,810 | 109,978 | 19,997 | 1,746 | 42,848 | 8,998 | 1,735 | 32,114 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC | Other reinvest. | Net investment | Net borrowing | Owner cash | Assets | Operating liabilities | RWA | Debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 53,712 | 10,090 | 10,696 | (76) | 17,548 | 18,077 | 10,630 | 46,265 | 5,193,376 | 4,271,432 | 2,221,066 | 542,129 | 358,807 |
| P2 | 50,482 | 9,956 | 10,553 | (134) | 8,756 | 9,219 | 5,421 | 46,683 | 5,245,310 | 4,314,146 | 2,243,277 | 547,550 | 362,606 |
| P3 | 46,580 | 9,750 | 10,335 | (206) | (379) | 0 | 0 | 46,580 | 5,245,310 | 4,314,146 | 2,243,277 | 547,550 | 362,606 |
| P4 | 42,913 | 9,489 | 9,964 | (261) | (9,525) | (9,312) | (5,476) | 46,749 | 5,192,857 | 4,271,004 | 2,220,844 | 542,075 | 358,769 |
| P5 | 39,041 | 9,234 | 9,695 | (256) | (9,424) | (9,219) | (5,421) | 42,839 | 5,140,928 | 4,228,294 | 2,198,636 | 536,654 | 354,972 |
| P6 | 35,882 | 9,024 | 9,385 | (210) | (4,714) | (4,563) | (2,683) | 37,762 | 5,115,223 | 4,207,153 | 2,187,643 | 533,971 | 353,092 |
| P7 | 33,763 | 8,870 | 9,224 | (154) | (201) | 0 | 0 | 33,763 | 5,115,223 | 4,207,153 | 2,187,643 | 533,971 | 353,092 |
| P8 | 32,528 | 8,770 | 9,033 | (99) | 4,377 | 4,540 | 2,670 | 30,657 | 5,140,799 | 4,228,189 | 2,198,581 | 536,641 | 354,962 |
| P9 | 32,147 | 8,710 | 8,972 | (60) | 8,925 | 9,126 | 5,366 | 28,387 | 5,192,207 | 4,270,471 | 2,220,567 | 542,007 | 358,722 |
| P10 | 32,114 | 8,728 | 8,903 | 18 | 9,025 | 9,217 | 5,420 | 28,317 | 5,244,130 | 4,313,175 | 2,242,772 | 547,427 | 362,519 |

**Valuation:** PV of explicit owner cash $257,103; PV of terminal value $141,823; equity value $398,926; **$149.97 per share**. With net borrowing set to zero: **$135.50**.

## O4 — Capital reset

Provision plus separately reported losses exceeds the partition threshold, ROTCE is negative and distributions are restricted in P1–P2. The franchise then recapitalizes and recovers without permanent barrier failure.

### Income statement

| P/date | CCB | CIB | AWM | Corp. | Net revenue | Debt interest | Expense | Provision | Other loss | Pretax | Tax | Preferred | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 80,350 | 85,253 | 25,194 | 2,854 | 190,890 | 31,890 | 125,988 | 50,011 | 28,634 | (13,742) | (2,061) | 1,452 | (13,132) |
| P2 2028-11-09 | 76,609 | 78,219 | 22,724 | 2,711 | 177,695 | 36,620 | 115,502 | 45,191 | 21,323 | (4,321) | (648) | 1,481 | (5,154) |
| P3 2029-11-09 | 80,535 | 79,236 | 23,869 | 2,711 | 183,696 | 35,155 | 110,218 | 22,138 | 4,592 | 46,748 | 8,415 | 1,511 | 36,823 |
| P4 2030-11-09 | 84,782 | 83,158 | 26,136 | 2,765 | 194,037 | 31,581 | 112,541 | 16,551 | 1,940 | 63,004 | 12,601 | 1,541 | 48,862 |
| P5 2031-11-09 | 87,839 | 87,025 | 28,130 | 2,821 | 202,881 | 31,650 | 115,642 | 15,601 | 1,014 | 70,624 | 14,478 | 1,572 | 54,574 |
| P6 2032-11-09 | 89,707 | 90,354 | 29,677 | 2,877 | 209,585 | 31,955 | 117,367 | 15,375 | 0 | 76,842 | 16,137 | 1,603 | 59,102 |
| P7 2033-11-09 | 91,611 | 93,358 | 30,831 | 2,935 | 215,619 | 32,568 | 120,746 | 15,873 | 0 | 78,999 | 16,590 | 1,635 | 60,774 |
| P8 2034-11-09 | 93,255 | 96,093 | 31,878 | 2,993 | 221,025 | 33,020 | 123,774 | 16,335 | 0 | 80,916 | 16,992 | 1,668 | 62,256 |
| P9 2035-11-09 | 94,743 | 98,496 | 32,769 | 3,053 | 225,797 | 34,011 | 126,446 | 16,766 | 0 | 82,585 | 17,343 | 1,701 | 63,541 |
| P10 2036-11-09 | 96,247 | 100,958 | 33,488 | 3,114 | 230,475 | 34,861 | 129,066 | 17,185 | 0 | 84,224 | 17,687 | 1,735 | 64,802 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC | Other reinvest. | Net investment | Net borrowing | Owner cash | Assets | Operating liabilities | RWA | Debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (13,132) | 9,163 | 9,926 | (622) | 54,090 | 54,232 | 31,890 | (35,474) | 5,397,038 | 4,438,939 | 2,308,167 | 563,389 | 373,702 |
| P2 | (5,154) | 8,352 | 8,885 | (660) | 38,451 | 38,324 | 22,536 | (20,942) | 5,612,919 | 4,616,496 | 2,400,494 | 585,924 | 389,490 |
| P3 | 36,823 | 8,634 | 9,185 | 300 | (20,780) | (19,928) | (11,718) | 45,033 | 5,500,661 | 4,524,166 | 2,352,484 | 574,206 | 381,281 |
| P4 | 48,862 | 9,314 | 9,896 | 517 | 57,491 | 58,590 | 34,452 | 24,725 | 5,830,700 | 4,795,616 | 2,493,633 | 608,658 | 405,418 |
| P5 | 54,574 | 9,840 | 10,448 | 442 | 50,703 | 51,754 | 30,433 | 33,253 | 6,122,235 | 5,035,397 | 2,618,314 | 639,091 | 426,739 |
| P6 | 59,102 | 10,165 | 10,794 | 335 | 42,510 | 43,474 | 25,564 | 41,192 | 6,367,125 | 5,236,813 | 2,723,047 | 664,655 | 444,649 |
| P7 | 60,774 | 10,350 | 10,997 | 302 | 38,612 | 39,561 | 23,263 | 44,476 | 6,589,974 | 5,420,101 | 2,818,354 | 687,918 | 460,947 |
| P8 | 62,256 | 10,388 | 11,051 | 270 | 34,163 | 35,096 | 20,638 | 47,797 | 6,787,674 | 5,582,704 | 2,902,904 | 708,555 | 475,406 |
| P9 | 63,541 | 10,387 | 11,064 | 239 | 29,208 | 30,124 | 17,714 | 51,130 | 6,957,365 | 5,722,272 | 2,975,477 | 726,269 | 487,816 |
| P10 | 64,802 | 10,371 | 11,063 | 234 | 23,777 | 24,702 | 14,525 | 54,625 | 7,096,513 | 5,836,718 | 3,034,986 | 740,795 | 497,992 |

**Valuation:** PV of explicit owner cash $140,155; PV of terminal value $314,195; equity value $454,351; **$170.81 per share**. With net borrowing set to zero: **$88.89**.

## O5 — Resolution event

The representative path reaches legal non-viability at P3. New lender funding falls to 25% of net investment in P1 and zero thereafter; owners fund the remaining shortfalls at `r` without modeled dilution. Parent common is extinguished at resolution.

### Income statement

| P/date | CCB | CIB | AWM | Corp. | Net revenue | Debt interest | Expense | Provision | Other loss | Pretax | Tax | Preferred | Common NI |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 2027-11-09 | 77,142 | 81,297 | 22,932 | 2,704 | 181,451 | 37,205 | 123,387 | 61,238 | 32,661 | (35,835) | (3,583) | 1,452 | (33,703) |
| P2 2028-11-09 | 62,257 | 66,460 | 16,848 | 2,163 | 145,623 | 54,958 | 109,217 | 110,063 | 43,687 | (117,344) | (5,867) | 1,481 | (112,958) |
| P3 2029-11-09 | 36,701 | 35,556 | 6,552 | 1,081 | 78,753 | 82,436 | 70,877 | 209,294 | 55,127 | (256,546) | 0 | 1,511 | (258,056) |
| P4–P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Owner cash and operating balance sheet

| P | Common NI | D&A | Capex | WC | Other reinvest. | Net investment | Net borrowing | Owner cash | Assets | Operating liabilities | RWA | Debt | Common equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | (33,703) | 8,528 | 9,073 | (1,093) | 72,858 | 72,309 | 18,077 | (87,935) | 5,498,869 | 4,522,693 | 2,351,717 | 549,576 | 405,592 |
| P2 | (112,958) | 6,553 | 6,990 | (1,791) | 118,496 | 117,141 | 0 | (230,099) | 6,158,733 | 5,065,416 | 2,633,923 | 549,576 | 522,733 |
| P3 | (258,056) | 3,150 | 3,308 | (3,344) | 331,181 | 327,995 | 0 | (586,052) | 8,006,353 | 6,585,041 | 3,424,100 | 549,576 | 850,728 |
| P4–P10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

The increasing pre-resolution common-equity balance is the policy-required owners’ funding of modeled shortfalls, not economic value to existing holders; it is extinguished at P3.

**Valuation:** unfloored equity value **$(722,050)**, or **$(271.45) per share**. The common-equity floor binds, so reported value is **$0.00**. The no-borrow value is also $0.00.

## Terminal economics and sensitivities

| Outcome | Terminal revenue | Common NI / margin | D&A | Capex | WC | Other reinvest. | Net borrowing | Owner cash | Reinvestment rate | `g / rate` RONIC | Balance-sheet RONIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 325,539 | 101,762 / 31.26% | 14,649 | 15,626 | 474 | 42,543 | 25,869 | 83,638 | 17.81% | 16.84% | 16.47% |
| O2 | 287,526 | 83,406 / 29.01% | 12,939 | 13,801 | 392 | 35,303 | 21,497 | 68,345 | 18.06% | 15.51% | 15.21% |
| O3 | 176,314 | 32,418 / 18.39% | 8,816 | 8,992 | 87 | 9,046 | 5,474 | 28,583 | 11.83% | 8.45% | 7.92% |
| O4 | 235,084 | 66,064 / 28.10% | 10,579 | 11,284 | 231 | 24,260 | 14,816 | 55,684 | 15.71% | 12.73% | 12.16% |

O1 and O2 returns above `r` rest on the structural deposit-funding advantage, wholesale switching costs and efficient scale identified in research. O4 retains those excess returns because its definition requires recovery without permanent barrier failure; otherwise the path becomes O3 or O5. O3’s terminal return falls below `r`, consistent with barrier erosion.

Growth, expense, provision, capex and D&A ratios have substantially reached terminal levels by P10. Holding P6 operating ratios through P7–terminal gives the requested pre-fade sensitivity:

| Outcome | `r−100 bp` | Base at 9.29% | `r+100 bp` | P6 ratios held | Net borrowing zero |
|---|---:|---:|---:|---:|---:|
| O1 | $420.66 | **$350.92** | $300.44 | $354.95 | $205.13 |
| O2 | 349.34 | **294.77** | 254.79 | 294.77 | 185.44 |
| O3 | 167.06 | **149.97** | 136.40 | 153.41 | 135.50 |
| O4 | 206.86 | **170.81** | 143.73 | 170.81 | 88.89 |
| O5 | 0.00 | **0.00** | 0.00 | 0.00 | 0.00 |

## Partition-rule tests

Abbreviations:

- `Res`: resolution event.
- `DS`: retail-deposit share; `Chk`: checking-relationship growth.
- `F`: funding-barrier failure; `Capt`: number of captivity measures lost; `C`: captivity failure; `S`: scale-economics failure; `E#`: number of failed erosion barriers.
- `Loss`: provision plus separately identified loss divided by average loans.
- `Dist`: distribution restriction; `Cap`: complete capital-reset test.
- `Br`, `Ap`, `Adv`, `Tech`: the four O1 maturation tests; `I#`: number passed.

O3 requires `E# ≥ 2` for three consecutive period ends including P10. O4 requires Loss above 2.5%, ROTCE below 10%, and either a 200-basis-point CET1 decline or distribution restriction. O1 requires `I# ≥ 3` at P6, P9 and P10 plus average P3–P10 ROTCE of at least 18%.

### O1 tests

| P | Res | DS | Chk | F | Capt/C | S | E# | Loss | ROTCE | CET1 | Dist/Cap | Br | Ap | Adv | Tech | I# |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 11.30% | 3.5% | 0 | 0/0 | 0 | 0 | 0.80% | 23.02% | 14.0% | 0/0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 11.55% | 3.5% | 0 | 0/0 | 0 | 0 | 0.80% | 22.53% | 13.8% | 0/0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 0 | 11.80% | 3.2% | 0 | 0/0 | 0 | 0 | 0.82% | 21.95% | 13.7% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 4 | 0 | 12.00% | 3.0% | 0 | 0/0 | 0 | 0 | 0.85% | 21.44% | 13.7% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 5 | 0 | 12.15% | 2.8% | 0 | 0/0 | 0 | 0 | 0.87% | 20.73% | 13.6% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 6 | 0 | 12.30% | 2.5% | 0 | 0/0 | 0 | 0 | 0.90% | 20.04% | 13.6% | 0/0 | 1 | 1 | 1 | 1 | 4 |
| 7 | 0 | 12.45% | 2.5% | 0 | 0/0 | 0 | 0 | 0.90% | 19.51% | 13.5% | 0/0 | 1 | 1 | 1 | 1 | 4 |
| 8 | 0 | 12.55% | 2.3% | 0 | 0/0 | 0 | 0 | 0.90% | 19.27% | 13.5% | 0/0 | 1 | 1 | 1 | 1 | 4 |
| 9 | 0 | 12.65% | 2.2% | 0 | 0/0 | 0 | 0 | 0.90% | 19.07% | 13.5% | 0/0 | 1 | 1 | 1 | 1 | 4 |
| 10 | 0 | 12.75% | 2.2% | 0 | 0/0 | 0 | 0 | 0.90% | 18.90% | 13.5% | 0/0 | 1 | 1 | 1 | 1 | 4 |

P3–P10 average ROTCE is 20.11%; O1 passes.

### O2 tests

| P | Res | DS | Chk | F | Capt/C | S | E# | Loss | ROTCE | CET1 | Dist/Cap | Br | Ap | Adv | Tech | I# |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 11.20% | 2.5% | 0 | 0/0 | 0 | 0 | 0.85% | 21.73% | 14.0% | 0/0 | 0 | 0 | 0 | 0 | 0 |
| 2 | 0 | 11.30% | 2.5% | 0 | 0/0 | 0 | 0 | 0.87% | 20.81% | 13.9% | 0/0 | 0 | 0 | 0 | 0 | 0 |
| 3 | 0 | 11.35% | 2.2% | 0 | 0/0 | 0 | 0 | 0.90% | 20.01% | 13.8% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 4 | 0 | 11.40% | 2.0% | 0 | 0/0 | 0 | 0 | 0.92% | 19.34% | 13.8% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 5 | 0 | 11.45% | 2.0% | 0 | 0/0 | 0 | 0 | 0.95% | 18.69% | 13.7% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 6 | 0 | 11.45% | 1.8% | 0 | 0/0 | 0 | 0 | 0.95% | 18.45% | 13.7% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 7 | 0 | 11.50% | 1.8% | 0 | 0/0 | 0 | 0 | 0.95% | 18.25% | 13.6% | 0/0 | 0 | 0 | 1 | 0 | 1 |
| 8 | 0 | 11.50% | 1.8% | 0 | 0/0 | 0 | 0 | 0.95% | 18.06% | 13.6% | 0/0 | 0 | 0 | 1 | 1 | 2 |
| 9 | 0 | 11.50% | 1.8% | 0 | 0/0 | 0 | 0 | 0.95% | 17.88% | 13.5% | 0/0 | 0 | 0 | 1 | 1 | 2 |
| 10 | 0 | 11.50% | 1.8% | 0 | 0/0 | 0 | 0 | 0.95% | 17.72% | 13.5% | 0/0 | 0 | 0 | 1 | 1 | 2 |

O1 fails because only two investments mature; O2 is the residual.

### O3 tests

| P | Res | DS | Chk | F | Capt/C | S | E# | Loss | ROTCE | CET1 | Dist/Cap |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 11.00% | 1.0% | 0 | 0/0 | 0 | 0 | 1.06% | 17.71% | 13.8% | 0/0 |
| 2 | 0 | 10.70% | 0.5% | 0 | 1/0 | 0 | 0 | 1.11% | 16.34% | 13.7% | 0/0 |
| 3 | 0 | 10.30% | 0.0% | 0 | 1/0 | 0 | 0 | 1.19% | 14.98% | 13.5% | 0/0 |
| 4 | 0 | 9.90% | (0.5%) | 0 | 2/1 | 0 | 1 | 1.24% | 13.89% | 13.3% | 0/0 |
| 5 | 0 | 9.60% | (1.0%) | 1 | 2/1 | 0 | 2 | 1.32% | 12.79% | 13.2% | 0/0 |
| 6 | 0 | 9.40% | (1.0%) | 1 | 2/1 | 0 | 2 | 1.37% | 11.87% | 13.1% | 0/0 |
| 7 | 0 | 9.30% | (1.0%) | 1 | 2/1 | 1 | 3 | 1.42% | 11.20% | 13.0% | 0/0 |
| 8 | 0 | 9.20% | (1.0%) | 1 | 2/1 | 1 | 3 | 1.41% | 10.76% | 13.0% | 0/0 |
| 9 | 0 | 9.10% | (1.0%) | 1 | 2/1 | 1 | 3 | 1.41% | 10.54% | 13.0% | 0/0 |
| 10 | 0 | 9.00% | (1.0%) | 1 | 2/1 | 1 | 3 | 1.41% | 10.40% | 13.0% | 0/0 |

All three erosion barriers fail at P8–P10; O3 passes and O4 does not.

### O4 tests

| P | Res | E# | Loss | ROTCE | CET1 | Dist | Capital pass | Investment tests passed |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 5.03% | (4.23%) | 11.9% | 1 | **1** | 0 |
| 2 | 0 | 0 | 4.42% | (1.56%) | 11.7% | 1 | **1** | 0 |
| 3 | 0 | 0 | 1.81% | 11.04% | 12.0% | 0 | 0 | 0 |
| 4 | 0 | 0 | 1.23% | 14.30% | 12.5% | 0 | 0 | 0 |
| 5 | 0 | 0 | 1.07% | 14.98% | 13.0% | 0 | 0 | 1 |
| 6 | 0 | 0 | 0.95% | 15.39% | 13.2% | 0 | 0 | 1 |
| 7 | 0 | 0 | 0.95% | 15.15% | 13.3% | 0 | 0 | 2 |
| 8 | 0 | 0 | 0.95% | 14.95% | 13.4% | 0 | 0 | 2 |
| 9 | 0 | 0 | 0.95% | 14.78% | 13.5% | 0 | 0 | 2 |
| 10 | 0 | 0 | 0.95% | 14.69% | 13.5% | 0 | 0 | 2 |

O4 passes immediately in P1 and does not develop O3’s permanent failures.

### O5 tests

| P | Resolution | E# | Loss | ROTCE | CET1 | Dist | Capital pass |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 6.13% | (10.32%) | 11.0% | 1 | 1 |
| 2 | 0 | 3 | 11.18% | (27.39%) | 8.0% | 1 | 1 |
| 3 | **1** | 3 | 25.27% | (40.64%) | 0.0% | 1 | 1 |
| 4–P10 | 1 | n.m. | 0 | 0 | 0 | 0 | 0 |

**Overlap finding:** O5 also satisfies O4 before resolution. This is expected and not an outcome mismatch: the ordered partition assigns the complete path to O5 once resolution occurs. O1 satisfies no prior test; O2 is residual; O3 and O4 are mutually separated by permanent barrier failure. The five modeled paths therefore remain mutually exclusive and collectively exhaustive under the weigh-stage rule.

## Preliminary sizing correction

The weigh stage’s normalized owner-cash margins were preliminary heuristic sizing. They used a revenue-based reinvestment allowance because a complete operating balance sheet had not yet been built. This model replaces that heuristic with annual RWA, operating-liability, invested-capital, debt and common-equity rolls.

That correction raises modeled owner cash in the surviving outcomes because deposits and other operating liabilities fund 82.25% of operating assets. It does not change any outcome mechanism or probability. The resulting values are first-time model values, not revisions made in response to the valuation result.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| M1 — Initial integrated DCF using the policy owner-cash bridge and operating-liability netting | O1 | 30% → 30% | Not modeled → **$350.92** |
| M2 — Initial integrated DCF | O2 | 47% → 47% | Not modeled → **$294.77** |
| M3 — Initial integrated DCF | O3 | 12% → 12% | Not modeled → **$149.97** |
| M4 — Initial integrated DCF | O4 | 10% → 10% | Not modeled → **$170.81** |
| M5 — Resolution recovery floored at zero | O5 | 1% → 1% | Not modeled → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Investment flywheel | 30% | **$350.92** |
| O2 | Franchise compounding | 47% | **$294.77** |
| O3 | Moat erosion | 12% | **$149.97** |
| O4 | Capital reset | 10% | **$170.81** |
| O5 | Resolution event | 1% | **$0.00** |
| **Probability-weighted scenario value** |  | **100%** | **$278.89** |