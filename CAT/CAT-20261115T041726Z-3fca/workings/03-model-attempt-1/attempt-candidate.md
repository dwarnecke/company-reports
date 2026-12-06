**Constants —** `r = 0.095600 = 0.051500` nominal 10-year Treasury par yield on November 13, 2026 ([U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve)) `+ 0.044100` November 1, 2026 trailing-12-month adjusted-payout implied U.S. ERP ([Damodaran, “Implied ERP,” 11/1/2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?lfrom=202213444)); valuation date November 14, 2026; diluted shares **459.394174 million**; excess assets **$3,529 million**; `L = $10,650 / ($21,482 + $10,650 − $3,529) = 0.37233857`; schedules are **USD millions except per-share values**.

# Caterpillar Inc. — Model stage

All external links were retrieved November 14, 2026 at approximately 22:58 CST. “Sourced” identifies a reported amount, “derived” identifies arithmetic, and “judgment” identifies a forecast assumption. No market quote, consensus estimate, price target, or reverse DCF entered the model.

The reproducible model is [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/CAT/CAT-20261115T041726Z-3fca/workings/03-model-dcf.ps1). It uses decimal arithmetic, repeated-multiplication discount factors, and prints every outcome schedule. Its decimal test returns `0.1 + 0.2 = 0.3`; probabilities return exactly `1.000000000`.

## Result

| ID | Outcome | Probability | Per-share value | Value with net borrowing zero | PV of years 1–10 | PV of terminal value |
|---|---|---:|---:|---:|---:|---:|
| O1 | Power-led expansion | 36% | **$469.10** | $441.08 | $88,160 | $123,811 |
| O2 | Synchronized buildout | 20% | **$558.99** | $524.66 | $101,938 | $151,330 |
| O3 | Machine-cycle reset | 25% | **$382.96** | $366.57 | $70,692 | $101,710 |
| O4 | Capacity overhang | 13% | **$213.68** | $203.35 | $33,774 | $60,860 |
| O5 | Aftermarket erosion | 5% | **$270.44** | $254.26 | $62,638 | $58,073 |
| O6 | Funding break | 1% | **$0.00** | $0.00 | $(3,726) owner funding | $0 recovery |
|  | **Probability-weighted scenario value** | **100%** | **$417.71** |  |  |  |

The weighted amount is a probability-weighted scenario value, not a statistical expectation or a market-price forecast. No new evidence contradicted or changed the six outcomes or their probabilities.

## Rate, opening capital and financing

The equity hurdle is exactly the two required terms:

\[
r=5.15\%+4.41\%=9.56\%.
\]

No beta, size premium, company spread, or debt cost is added to `r`.

At September 30, 2026, Caterpillar reported $21.482 billion of equity, $10.650 billion of MP&E debt, and $34.551 billion of Financial Products debt. [Caterpillar Q3 2026 earnings release, supplemental financial position, pp. 22–23](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm).

Financial Products debt exists to fund finance receivables, leased equipment, and related assets. It is therefore treated as an asset-linked operating liability rather than valuation debt. Opening invested capital is:

\[
21{,}482+10{,}650-3{,}529=28{,}603.
\]

MP&E debt as a share of invested capital is:

\[
L=10{,}650/28{,}603=37.233857\%.
\]

Financial Products had $45.029 billion of assets and $827 million of cash. Its modeled asset-linked funded share is:

\[
34{,}551/(45{,}029-827)=78.166146\%.
\]

Accordingly:

- 78.166146% of finance-asset growth is matched by an operating funding liability.
- The remaining 21.833854% is other identified reinvestment funded by owners and MP&E borrowing at `L`.
- Financial Products interest remains inside operating profit.
- MP&E interest is charged on opening MP&E debt each year.
- O1–O5 use the same `L`. The different outcome economics do not provide primary evidence that lenders would offer a different long-run capital share.
- O6 is the exception because its defining mechanism is loss of ordinary financing access.

Opening operating invested capital reconciles as follows:

| Opening operating balance, September 30, 2026 | Amount |
|---|---:|
| Required operating liquidity | 6,000 |
| Nonfinance operating working capital | 11,223 |
| Net PP&E, including leased assets | 16,011 |
| Goodwill and intangibles | 6,314 |
| Other net operating assets and liabilities, excluding the liquid securities included in excess assets | (1,847) |
| Finance receivables | 25,453 |
| Financial Products asset-linked funding | (34,551) |
| **Invested capital** | **28,603** |

The $3.529 billion excess-asset estimate is added once to O1–O5. Its investment income is removed by forecasting zero nonoperating income. O6 consumes those assets in funding support, so they are not separately recovered by common owners.

## Period 1 construction

Period 1 runs from **November 15, 2026 through November 14, 2027**. Cash through the valuation date is not a future receipt.

The September 30 balance sheet is the latest filed balance sheet. Caterpillar did not disclose enough information to construct an exact November 14 roll-forward: the Fabick purchase price and funding remain undisclosed, while commercial-paper repayments following the November 13 note issuance are unknown. Consequently:

- Cash generated or spent from October 1 through November 14 is excluded from forecast receipts.
- September 30 operating balances are retained as the latest supported opening proxy.
- The November 2 Fabick acquisition and November 13 note proceeds are not invented as net cash, debt, goodwill, or earnings adjustments.
- This timing mismatch is a model limitation, particularly for opening cash, debt, and goodwill.

Management’s “mid-to-high teens” 2026 revenue guidance is interpreted as 15%–19%, giving a midpoint of:

\[
67{,}589 \times 1.17=79{,}079.
\]

Nine-month revenue was $58.640 billion, so the midpoint implies Q4 revenue of $20.439 billion. The model assigns 47/92 of that quarter, or **$10.438 billion**, to the future portion of Q4 and builds the remaining 318 days from each outcome’s 2027 segment drivers.

| Outcome | Remaining guided Q4 revenue | Outcome-specific 2027 portion | Period-1 revenue |
|---|---:|---:|---:|
| O1 | 10,438 | 75,282 | 85,720 |
| O2 | 10,438 | 78,702 | 89,140 |
| O3 | 10,438 | 68,442 | 78,880 |
| O4 | 10,438 | 69,002 | 79,440 |
| O5 | 10,438 | 73,802 | 84,240 |
| O6 | 10,438 | Approximately 27,562 before the funding event | Approximately 38,000 operating envelope |

Q3 annualized comparators are sourced or derived from Caterpillar’s [Q3 release, pp. 1–5 and 15–18](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm) and [Q2 2026 10-Q cash-flow statement](https://www.sec.gov/Archives/edgar/data/18230/000001823026000046/cat-20260630.htm):

- Revenue: $20.682 billion × 4 = **$82.728 billion**.
- Adjusted operating margin excluding restructuring: **20.6%**.
- Q3 capex: $2.012 billion nine-month less $1.315 billion six-month = $697 million; annualized **$2.788 billion**.
- Q3 D&A: $1.826 billion less $1.211 billion = $615 million; annualized **$2.460 billion**.
- Normalized tax: **23%**.

The signed-contract and management-target column refers to Caterpillar’s nearly threefold large-reciprocating-engine capacity plan, Power Generation sales target above three times 2024 by 2030, 4%–5% MP&E capex target through 2030, and the American Intelligence & Power 2 GW purchase agreement with deliveries scheduled through August 2027. [Caterpillar Q1 2026 deck, p. 6](https://s25.q4cdn.com/358376879/files/doc_financials/2026/q1/1Q-2026-Analyst-Slide-Deck_Final.pdf); [Caterpillar/AIP announcement](https://investors.caterpillar.com/news/news-details/2026/American-Intelligence--Power-Forms-Strategic-Alliance-with-Caterpillar-and-Boyd-CAT-to-Deploy-2-Gigawatts-of-Dedicated-Power-for-Hyperscale-AI-Infrastructure/default.aspx).

### Period-1 comparison

| Outcome | Line | Outcome assumption | 2026 guidance | Q3 annualized run rate excluding identified one-offs | Period-1 target or signed contract |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 85,720 | 77,727–80,431; midpoint 79,079 | 82,728 | Engine capacity and contracted deliveries continue into 2027 |
| O1 | Operating margin | 18.72% | Near bottom of progressive target range | 20.6% | No complete period-1 margin target |
| O1 | Capex | 3,943 | 3,300 | 2,788 | 4%–5% of MP&E sales through 2030 |
| O1 | D&A | 2,572 | Not given | 2,460 | None |
| O1 | Tax | 23% | 23% excluding discrete items | 23% normalized | None |
| O2 | Revenue | 89,140 | 77,727–80,431 | 82,728 | Power capacity plus CI/RI investment |
| O2 | Operating margin | 19.25% | Near bottom of progressive range | 20.6% | No complete period-1 margin target |
| O2 | Capex | 4,457 | 3,300 | 2,788 | 4%–5% MP&E target plus compact-equipment investment |
| O2 | D&A | 2,674 | Not given | 2,460 | None |
| O2 | Tax | 23% | 23% | 23% | None |
| O3 | Revenue | 78,880 | 77,727–80,431 | 82,728 | Power contracts convert while machine volume contracts |
| O3 | Operating margin | 13.07% | Near bottom of progressive range | 20.6% | None |
| O3 | Capex | 2,840 | 3,300 | 2,788 | Capacity commitments continue despite machine weakness |
| O3 | D&A | 2,524 | Not given | 2,460 | None |
| O3 | Tax | 23% | 23% | 23% | None |
| O4 | Revenue | 79,440 | 77,727–80,431 | 82,728 | Contract target exists, but conversion is delayed |
| O4 | Operating margin | 11.40% | Near bottom of progressive range | 20.6% | None |
| O4 | Capex | 3,654 | 3,300 | 2,788 | Already-committed capacity spending continues initially |
| O4 | D&A | 2,701 | Not given | 2,460 | None |
| O4 | Tax | 23% | 23% | 23% | None |
| O5 | Revenue | 84,240 | 77,727–80,431 | 82,728 | Equipment contracts convert, but service capture weakens |
| O5 | Operating margin | 17.02% | Near bottom of progressive range | 20.6% | No service-margin target is disclosed |
| O5 | Capex | 3,454 | 3,300 | 2,788 | Capacity program continues |
| O5 | D&A | 2,611 | Not given | 2,460 | None |
| O5 | Tax | 23% | 23% | 23% | None |
| O6 | Revenue | Approximately 38,000 before event | 77,727–80,431 full year | 82,728 annualized | Operating period truncates after approximately six months |
| O6 | Operating margin | 0%–6% pre-event envelope; not used in valuation | Near bottom of progressive range | 20.6% | Funding failure supersedes operating target |
| O6 | Capex | Approximately 1,500 before suspension | 3,300 | 2,788 annualized | Nonessential capex stops |
| O6 | D&A | Approximately 1,230 before event | Not given | 2,460 annualized | None |
| O6 | Tax | No benefit recognized on stress loss | 23% | 23% normalized | None |

Assumptions exceeding the required comparison thresholds are explained by their outcome mechanisms:

- O1 revenue is 8.4% above the 2026 guidance midpoint because period 1 contains mostly 2027 and assumes contracted P&E delivery growth. Capex is 41% above the Q3 annualized rate but lies within management’s 4%–5% forward MP&E investment plan.
- O2 revenue is 12.7% above the 2026 midpoint and 7.8% above the Q3 run rate because it requires simultaneous P&E, construction, rental, and mining expansion. Capex reflects the engine, turbine, compact-equipment, inventory, and delivery ramp.
- O3 margin is 36.6% below the Q3 run rate because price, utilization, and machine mix reset while fixed costs remain.
- O4 margin is 44.7% below the Q3 run rate because power capacity is underutilized after installation. Capex initially stays above the latest-quarter rate because committed projects cannot be stopped immediately.
- O5 revenue is 6.5% above the 2026 midpoint, supported by original-equipment conversion, but margin is 17.4% below the Q3 run rate because lower service attachment and aftermarket pricing affect profit more than equipment revenue.
- O6 uses approximately six months of pre-event activity rather than a twelve-month run rate. Its valuation is based on owner funding and common recovery, not the operating envelope.

## Model mechanics

For O1–O5, every period uses:

\[
\begin{aligned}
\text{PBT} &= \text{operating profit} - \text{MP\&E interest},\\
\text{common NI} &= \text{PBT} - \text{tax},\\
\text{other reinvestment} &= \text{net leased-fleet investment}\\
&\quad+\text{owner-funded finance-asset growth},\\
\text{net investment} &= \text{capex}-\text{D\&A}+\Delta WC+\text{other reinvestment},\\
\text{net borrowing} &= L\times\text{net investment},\\
\text{owner cash} &= \text{common NI}+\text{D\&A}-\text{capex}\\
&\quad-\Delta WC-\text{other reinvestment}+\text{net borrowing}.
\end{aligned}
\]

SBC remains an operating expense and is never added back. Acquisitions, dividends, and repurchases are not separate forecast lines. Shares remain constant; there is no buyback accretion.

The terminal value is:

\[
TV_{10}=\frac{OCF_{10}(1+g)}{r-g}.
\]

## O1 — Power-led expansion

P&E conversion and service formation drive the result; CI and RI grow near nominal economic activity. P&E growth fades from 16% in period 2 to 3.8% in period 10. The P&E segment margin peaks near 25.5% during the capacity ramp and fades to 24%; consolidated operating margin ends at 19.89%.

**Value: $469.10 per share; zero-net-borrowing value: $441.08.**

### Income and owner-cash schedule

| T | End date | P&E | CI | RI | FP | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 39,000.0 | 31,000.0 | 18,500.0 | 4,300.0 | 85,720.0 | 18.72% | 11,949.2 | 2,571.6 | 3,943.1 | 1,285.8 | 1,025.6 | 1,371.3 | 9,637.6 | 12,021.3 | 20,264.6 | 8,796.7 |
| 2 | 2028-11-14 | 45,240.0 | 31,620.0 | 19,055.0 | 4,472.0 | 92,713.8 | 19.47% | 13,427.2 | 2,874.1 | 4,450.3 | 1,668.8 | 1,159.6 | 1,640.0 | 10,662.6 | 13,661.3 | 23,029.2 | 8,883.0 |
| 3 | 2029-11-14 | 51,573.6 | 32,568.6 | 19,817.2 | 4,650.9 | 100,293.5 | 20.26% | 15,101.7 | 3,209.4 | 4,814.1 | 1,504.4 | 1,244.7 | 1,621.1 | 12,369.0 | 15,282.4 | 25,761.9 | 9,405.4 |
| 4 | 2030-11-14 | 57,246.7 | 33,545.7 | 20,609.9 | 4,836.9 | 107,327.0 | 20.65% | 16,445.1 | 3,649.1 | 5,044.4 | 1,287.9 | 1,217.4 | 1,452.3 | 13,996.9 | 16,734.7 | 28,210.1 | 9,714.6 |
| 5 | 2031-11-14 | 61,826.4 | 34,719.8 | 21,434.3 | 5,030.4 | 113,572.4 | 20.73% | 17,435.1 | 3,975.0 | 5,110.8 | 908.6 | 1,170.1 | 1,196.8 | 15,417.6 | 17,931.5 | 30,227.6 | 9,766.9 |
| 6 | 2032-11-14 | 65,536.0 | 35,934.9 | 22,291.7 | 5,231.6 | 119,093.2 | 20.57% | 18,103.1 | 4,168.3 | 5,240.1 | 833.7 | 1,105.6 | 1,121.1 | 16,213.1 | 19,052.7 | 32,117.6 | 9,374.6 |
| 7 | 2033-11-14 | 68,812.8 | 37,192.7 | 23,138.7 | 5,430.4 | 124,243.1 | 20.39% | 18,698.0 | 4,348.5 | 5,466.7 | 745.5 | 1,138.4 | 1,117.8 | 16,813.7 | 20,170.4 | 34,001.8 | 8,873.6 |
| 8 | 2034-11-14 | 71,909.4 | 38,494.4 | 23,971.7 | 5,625.9 | 129,251.4 | 20.23% | 19,278.3 | 4,523.8 | 5,687.1 | 775.5 | 1,169.0 | 1,157.1 | 17,327.7 | 21,327.6 | 35,952.5 | 8,346.9 |
| 9 | 2035-11-14 | 74,785.8 | 39,841.7 | 24,810.7 | 5,822.8 | 134,106.0 | 20.06% | 19,812.3 | 4,559.6 | 6,034.8 | 804.6 | 1,204.9 | 1,297.5 | 17,625.1 | 22,625.0 | 38,139.6 | 7,749.3 |
| 10 | 2036-11-14 | 77,627.6 | 41,236.2 | 25,679.1 | 6,026.6 | 139,006.1 | 19.89% | 20,330.8 | 4,726.2 | 6,255.3 | 834.0 | 1,248.5 | 1,344.7 | 18,063.9 | 23,969.8 | 40,406.5 | 7,249.2 |

### Operating-balance roll

Constant balances are $6.000 billion required liquidity, $6.314 billion goodwill/intangibles and negative $1.847 billion other net operating assets. The changing balances are:

| T | NWC | Net PP&E | Finance receivables | Asset-linked funding | MP&E debt | Owner IC |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,508.8 | 18,154.0 | 26,616.7 | (35,460.6) | 12,021.3 | 20,264.6 |
| 2 | 14,177.6 | 20,657.3 | 27,681.4 | (36,292.8) | 13,661.3 | 23,029.2 |
| 3 | 15,682.1 | 23,264.9 | 28,788.6 | (37,158.3) | 15,282.4 | 25,761.9 |
| 4 | 16,970.0 | 25,626.1 | 29,940.2 | (38,058.5) | 16,734.7 | 28,210.1 |
| 5 | 17,878.6 | 27,670.4 | 31,137.8 | (38,994.6) | 17,931.5 | 30,227.6 |
| 6 | 18,712.2 | 29,575.9 | 32,383.3 | (39,968.1) | 19,052.7 | 32,117.6 |
| 7 | 19,457.7 | 31,563.8 | 33,613.9 | (40,930.0) | 20,170.4 | 34,001.8 |
| 8 | 20,233.2 | 33,631.8 | 34,824.0 | (41,875.9) | 21,327.6 | 35,952.5 |
| 9 | 21,037.8 | 36,045.7 | 36,042.8 | (42,828.6) | 22,625.0 | 38,139.6 |
| 10 | 21,871.8 | 38,547.8 | 37,304.3 | (43,814.7) | 23,969.8 | 40,406.5 |

## O2 — Synchronized buildout

This outcome combines the O1 P&E conversion with infrastructure, rental, compact-equipment, mining replacement, rebuild, and autonomy investment. CI growth starts at 8% and RI at 10% in period 2 before fading. Working capital and capex absorb more early cash than in O1; higher utilization later supports a 21.33% terminal operating margin.

**Value: $558.99 per share; zero-net-borrowing value: $524.66.**

### Income and owner-cash schedule

| T | End date | P&E | CI | RI | FP | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 39,000.0 | 33,000.0 | 20,000.0 | 4,500.0 | 89,140.0 | 19.25% | 12,803.2 | 2,674.2 | 4,457.0 | 1,961.1 | 1,504.9 | 1,954.3 | 9,508.7 | 12,604.3 | 21,247.5 | 8,679.0 |
| 2 | 2028-11-14 | 45,240.0 | 35,640.0 | 22,000.0 | 4,815.0 | 99,464.6 | 20.45% | 15,168.5 | 3,083.4 | 5,172.2 | 2,486.6 | 1,619.3 | 2,306.5 | 11,280.4 | 14,910.8 | 25,135.6 | 9,397.6 |
| 3 | 2029-11-14 | 51,573.6 | 38,134.8 | 23,980.0 | 5,152.1 | 109,745.4 | 21.48% | 17,558.0 | 3,511.9 | 5,706.8 | 2,194.9 | 1,772.5 | 2,294.5 | 13,690.2 | 17,205.3 | 29,003.5 | 10,410.1 |
| 4 | 2030-11-14 | 57,246.7 | 40,422.9 | 25,898.4 | 5,461.2 | 119,143.7 | 22.15% | 19,620.8 | 4,050.9 | 5,957.2 | 1,787.2 | 1,728.4 | 2,018.8 | 16,217.8 | 19,224.1 | 32,406.5 | 11,256.0 |
| 5 | 2031-11-14 | 61,826.4 | 42,444.0 | 27,711.3 | 5,734.2 | 127,157.4 | 22.37% | 21,100.3 | 4,450.5 | 5,976.4 | 1,525.9 | 1,640.6 | 1,747.2 | 18,155.0 | 20,971.2 | 35,351.8 | 11,501.0 |
| 6 | 2032-11-14 | 65,536.0 | 44,354.0 | 29,374.0 | 5,992.3 | 134,115.1 | 22.20% | 22,040.5 | 4,828.1 | 6,035.2 | 1,207.0 | 1,555.8 | 1,478.1 | 19,548.8 | 22,449.3 | 37,843.5 | 11,303.3 |
| 7 | 2033-11-14 | 68,812.8 | 46,128.2 | 30,842.7 | 6,232.0 | 140,352.9 | 22.02% | 22,842.0 | 5,052.7 | 6,175.5 | 1,122.8 | 1,446.8 | 1,374.8 | 20,524.5 | 23,824.2 | 40,161.1 | 10,832.0 |
| 8 | 2034-11-14 | 71,909.4 | 47,881.0 | 32,230.6 | 6,468.8 | 146,328.1 | 21.78% | 23,529.5 | 5,267.8 | 6,438.4 | 1,024.3 | 1,490.7 | 1,372.3 | 21,216.2 | 25,196.5 | 42,474.4 | 10,220.0 |
| 9 | 2035-11-14 | 74,785.8 | 49,604.8 | 33,519.8 | 6,701.7 | 151,979.2 | 21.54% | 24,140.4 | 5,319.3 | 6,839.1 | 1,063.9 | 1,530.6 | 1,531.9 | 21,558.0 | 26,728.3 | 45,056.7 | 9,478.5 |
| 10 | 2036-11-14 | 77,627.6 | 51,340.9 | 34,793.6 | 6,936.2 | 157,597.4 | 21.33% | 24,750.8 | 5,515.9 | 7,091.9 | 1,103.2 | 1,577.8 | 1,585.0 | 22,078.9 | 28,313.4 | 47,728.6 | 8,860.5 |

### Operating-balance roll

| T | NWC | Net PP&E | Finance receivables | Asset-linked funding | MP&E debt | Owner IC |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 13,184.1 | 18,774.3 | 27,854.7 | (36,428.3) | 12,604.3 | 21,247.5 |
| 2 | 15,670.7 | 22,056.7 | 29,804.5 | (37,952.4) | 14,910.8 | 25,135.6 |
| 3 | 17,865.6 | 25,568.5 | 31,890.8 | (39,583.2) | 17,205.3 | 29,003.5 |
| 4 | 19,652.8 | 28,785.4 | 33,804.3 | (41,078.9) | 19,224.1 | 32,406.5 |
| 5 | 21,178.6 | 31,582.9 | 35,494.5 | (42,400.1) | 20,971.2 | 35,351.8 |
| 6 | 22,385.7 | 33,996.9 | 37,091.8 | (43,648.6) | 22,449.3 | 37,843.5 |
| 7 | 23,508.5 | 36,242.6 | 38,575.4 | (44,808.3) | 23,824.2 | 40,161.1 |
| 8 | 24,532.8 | 38,583.8 | 40,041.3 | (45,954.1) | 25,196.5 | 42,474.4 |
| 9 | 25,596.7 | 41,319.5 | 41,482.8 | (47,080.9) | 26,728.3 | 45,056.7 |
| 10 | 26,699.8 | 44,156.2 | 42,934.7 | (48,215.8) | 28,313.4 | 47,728.6 |

## O3 — Machine-cycle reset

P&E continues to convert, but construction, rental, dealer, and mining-equipment demand contract. CI falls 8% in period 2 and RI 5%; both recover later. Dealer inventory and finance-asset contraction release owner capital, causing negative net borrowing in the first three periods.

**Value: $382.96 per share; zero-net-borrowing value: $366.57.**

### Income and owner-cash schedule

| T | End date | P&E | CI | RI | FP | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 38,500.0 | 27,000.0 | 16,000.0 | 3,900.0 | 78,880.0 | 13.07% | 7,489.2 | 2,524.2 | 2,839.7 | (788.8) | (128.8) | (224.2) | 7,867.1 | 10,425.8 | 17,575.1 | 7,180.6 |
| 2 | 2028-11-14 | 43,890.0 | 24,840.0 | 15,200.0 | 3,744.0 | 80,959.6 | 11.73% | 6,830.4 | 2,671.7 | 2,428.8 | (1,214.4) | (372.8) | (681.4) | 7,979.0 | 9,744.4 | 16,426.5 | 6,647.3 |
| 3 | 2029-11-14 | 49,156.8 | 24,094.8 | 15,200.0 | 3,669.1 | 85,044.6 | 13.32% | 8,272.5 | 2,806.5 | 2,381.2 | (425.2) | (271.3) | (417.7) | 8,976.5 | 9,326.8 | 15,722.4 | 6,825.8 |
| 4 | 2030-11-14 | 54,072.5 | 25,058.6 | 15,656.0 | 3,742.5 | 90,946.6 | 16.01% | 10,792.0 | 2,910.3 | 2,910.3 | 454.7 | 372.0 | 307.8 | 10,273.1 | 9,634.6 | 16,241.3 | 7,130.0 |
| 5 | 2031-11-14 | 57,857.6 | 26,562.1 | 16,595.4 | 3,892.2 | 96,826.0 | 18.34% | 13,254.0 | 3,098.4 | 3,679.4 | 774.6 | 783.3 | 796.4 | 11,911.6 | 10,431.0 | 17,583.8 | 7,545.9 |
| 6 | 2032-11-14 | 61,039.7 | 27,890.2 | 17,425.1 | 4,047.9 | 101,894.5 | 19.61% | 14,935.7 | 3,362.5 | 4,177.7 | 611.4 | 821.8 | 837.1 | 13,524.5 | 11,268.1 | 18,995.0 | 7,820.0 |
| 7 | 2033-11-14 | 63,786.5 | 29,145.3 | 18,209.3 | 4,209.8 | 106,459.6 | 19.87% | 15,807.1 | 3,619.6 | 4,364.8 | 532.3 | 857.6 | 795.0 | 14,467.0 | 12,063.1 | 20,335.1 | 7,635.1 |
| 8 | 2034-11-14 | 66,338.0 | 30,311.1 | 18,937.6 | 4,369.8 | 110,709.5 | 19.72% | 16,301.8 | 3,764.1 | 4,649.8 | 553.5 | 991.2 | 904.9 | 14,776.3 | 12,968.0 | 21,860.6 | 7,117.9 |
| 9 | 2035-11-14 | 68,792.5 | 31,432.6 | 19,638.3 | 4,527.1 | 114,801.4 | 19.53% | 16,715.7 | 3,903.2 | 4,936.5 | 574.0 | 1,016.2 | 976.8 | 15,069.1 | 13,944.8 | 23,507.2 | 6,625.5 |
| 10 | 2036-11-14 | 71,200.2 | 32,532.7 | 20,325.7 | 4,685.5 | 118,819.5 | 19.29% | 17,059.4 | 4,039.9 | 5,109.2 | 594.1 | 1,045.9 | 1,008.8 | 15,358.8 | 14,953.6 | 25,207.7 | 6,163.6 |

### Operating-balance roll

| T | NWC | Net PP&E | Finance receivables | Asset-linked funding | MP&E debt | Owner IC |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10,434.2 | 16,484.3 | 24,140.7 | (33,525.3) | 10,425.8 | 17,575.1 |
| 2 | 9,219.8 | 16,079.5 | 23,175.1 | (32,770.5) | 9,744.4 | 16,426.5 |
| 3 | 8,794.6 | 15,484.2 | 22,711.6 | (32,408.2) | 9,326.8 | 15,722.4 |
| 4 | 9,249.3 | 15,757.0 | 23,165.8 | (32,763.2) | 9,634.6 | 16,241.3 |
| 5 | 10,023.9 | 16,918.9 | 24,092.5 | (33,487.5) | 10,431.0 | 17,583.8 |
| 6 | 10,635.3 | 18,345.4 | 25,056.2 | (34,240.8) | 11,268.1 | 18,995.0 |
| 7 | 11,167.6 | 19,729.4 | 26,058.4 | (35,024.2) | 12,063.1 | 20,335.1 |
| 8 | 11,721.1 | 21,390.1 | 27,048.6 | (35,798.2) | 12,968.0 | 21,860.6 |
| 9 | 12,295.1 | 23,226.9 | 28,022.4 | (36,559.4) | 13,944.8 | 23,507.2 |
| 10 | 12,889.2 | 25,128.0 | 29,003.2 | (37,326.0) | 14,953.6 | 25,207.7 |

## O4 — Capacity overhang

P&E deliveries and margins fall after capacity is committed. P&E revenue declines 15% in period 2 and 10% in period 3. Capex is cut, working capital unwinds, and installed capacity is gradually redeployed. No Cat Financial default occurs.

**Value: $213.68 per share; zero-net-borrowing value: $203.35.**

### Income and owner-cash schedule

| T | End date | P&E | CI | RI | FP | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 34,000.0 | 30,000.0 | 18,000.0 | 4,000.0 | 79,440.0 | 11.40% | 6,484.2 | 2,701.0 | 3,654.2 | 397.2 | 87.0 | 535.2 | 5,581.9 | 11,185.2 | 18,855.2 | 5,094.9 |
| 2 | 2028-11-14 | 28,900.0 | 28,500.0 | 17,460.0 | 3,840.0 | 72,711.2 | 1.93% | 479.4 | 2,763.0 | 2,326.8 | (1,454.2) | (579.8) | (919.8) | 2,029.9 | 10,265.4 | 17,304.7 | 1,691.1 |
| 3 | 2029-11-14 | 26,010.0 | 28,500.0 | 17,460.0 | 3,724.8 | 69,937.2 | 1.19% | 86.4 | 2,797.5 | 1,748.4 | (699.4) | (505.4) | (839.2) | 1,501.1 | 9,426.2 | 15,890.1 | 1,141.4 |
| 4 | 2030-11-14 | 26,010.0 | 29,355.0 | 17,983.8 | 3,724.8 | 71,205.7 | 5.52% | 2,531.2 | 2,777.0 | 1,708.9 | 0.0 | 0.0 | (397.7) | 3,201.6 | 9,028.6 | 15,219.7 | 2,222.1 |
| 5 | 2031-11-14 | 27,050.4 | 30,529.2 | 18,703.2 | 3,836.5 | 74,016.7 | 9.85% | 5,163.5 | 2,738.6 | 2,220.5 | 222.1 | 373.1 | 28.7 | 5,115.1 | 9,057.2 | 15,268.0 | 3,240.4 |
| 6 | 2032-11-14 | 28,402.9 | 31,750.4 | 19,451.3 | 3,970.8 | 77,207.0 | 13.13% | 7,374.7 | 2,702.2 | 2,625.0 | 308.8 | 490.3 | 268.8 | 6,921.6 | 9,326.0 | 15,721.2 | 4,002.2 |
| 7 | 2033-11-14 | 29,681.1 | 32,956.9 | 20,190.4 | 4,109.8 | 80,311.9 | 14.89% | 8,779.5 | 2,730.6 | 3,051.9 | 321.2 | 589.4 | 458.7 | 8,006.3 | 9,784.7 | 16,494.4 | 4,225.4 |
| 8 | 2034-11-14 | 30,868.3 | 34,110.4 | 20,897.1 | 4,245.4 | 83,251.1 | 15.86% | 9,729.0 | 2,830.5 | 3,330.0 | 416.3 | 682.8 | 595.2 | 8,725.7 | 10,379.9 | 17,497.7 | 4,203.2 |
| 9 | 2035-11-14 | 31,948.7 | 35,201.9 | 21,565.8 | 4,377.0 | 85,996.1 | 16.40% | 10,410.7 | 2,923.9 | 3,611.8 | 430.0 | 693.8 | 674.6 | 9,273.5 | 11,054.5 | 18,634.9 | 4,077.3 |
| 10 | 2036-11-14 | 32,907.1 | 36,258.0 | 22,212.8 | 4,508.3 | 88,576.0 | 16.64% | 10,882.0 | 3,011.6 | 3,808.8 | 442.9 | 708.9 | 725.7 | 9,658.7 | 11,780.2 | 19,858.2 | 3,876.1 |

### Operating-balance roll

| T | NWC | Net PP&E | Finance receivables | Asset-linked funding | MP&E debt | Owner IC |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 11,620.2 | 17,202.6 | 24,759.7 | (34,009.1) | 11,185.2 | 18,855.2 |
| 2 | 10,166.0 | 16,402.8 | 23,769.3 | (33,234.9) | 10,265.4 | 17,304.7 |
| 3 | 9,466.6 | 15,004.0 | 23,056.3 | (32,677.6) | 9,426.2 | 15,890.1 |
| 4 | 9,466.6 | 13,935.9 | 23,056.3 | (32,677.6) | 9,028.6 | 15,219.7 |
| 5 | 9,688.7 | 13,639.9 | 23,747.9 | (33,218.2) | 9,057.2 | 15,268.0 |
| 6 | 9,997.5 | 13,871.5 | 24,579.1 | (33,867.9) | 9,326.0 | 15,721.2 |
| 7 | 10,318.7 | 14,594.3 | 25,439.4 | (34,540.4) | 9,784.7 | 16,494.4 |
| 8 | 10,735.0 | 15,593.3 | 26,278.9 | (35,196.6) | 10,379.9 | 17,497.7 |
| 9 | 11,165.0 | 16,797.3 | 27,093.5 | (35,833.3) | 11,054.5 | 18,634.9 |
| 10 | 11,607.8 | 18,125.9 | 27,906.3 | (36,468.7) | 11,780.2 | 19,858.2 |

## O5 — Aftermarket erosion

Original-equipment demand remains positive, but service attachment, data control, parts realization, and dealer economics erode. P&E’s margin falls from 22% to 17.4%; CI falls from 18% to 14.7%. The year-10 consolidated operating margin stabilizes at 12.90%.

**Value: $270.44 per share; zero-net-borrowing value: $254.26.**

### Income and owner-cash schedule

| T | End date | P&E | CI | RI | FP | Revenue | Op. margin | Common NI | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Debt | Owner IC | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-14 | 38,000.0 | 31,000.0 | 18,000.0 | 4,200.0 | 84,240.0 | 17.02% | 10,587.7 | 2,611.4 | 3,453.8 | 1,010.9 | 708.6 | 953.9 | 8,979.7 | 11,603.9 | 19,561.0 | 8,196.1 |
| 2 | 2028-11-14 | 42,560.0 | 32,085.0 | 18,720.0 | 4,326.0 | 90,221.8 | 17.00% | 11,302.0 | 2,887.1 | 3,789.3 | 902.2 | 801.8 | 970.4 | 9,666.2 | 12,574.3 | 21,196.9 | 8,052.8 |
| 3 | 2029-11-14 | 46,816.0 | 33,208.0 | 19,468.8 | 4,455.8 | 95,989.1 | 16.63% | 11,729.4 | 3,167.6 | 3,935.6 | 767.9 | 751.3 | 851.6 | 10,293.9 | 13,425.9 | 22,632.4 | 7,827.5 |
| 4 | 2030-11-14 | 50,561.3 | 34,370.3 | 20,208.6 | 4,589.5 | 101,318.4 | 15.76% | 11,684.4 | 3,343.5 | 3,951.4 | 607.9 | 788.6 | 746.3 | 10,426.3 | 14,172.2 | 23,890.5 | 7,236.4 |
| 5 | 2031-11-14 | 53,595.0 | 35,470.1 | 20,915.9 | 4,727.1 | 105,909.6 | 14.98% | 11,564.0 | 3,495.0 | 3,918.7 | 529.5 | 715.6 | 621.4 | 10,516.6 | 14,793.6 | 24,938.0 | 6,662.2 |
| 6 | 2032-11-14 | 56,274.7 | 36,534.2 | 21,585.2 | 4,859.5 | 110,102.1 | 14.28% | 11,419.7 | 3,633.4 | 3,963.7 | 440.4 | 729.4 | 558.5 | 10,478.1 | 15,352.1 | 25,879.5 | 6,058.6 |
| 7 | 2033-11-14 | 58,525.7 | 37,557.2 | 22,232.8 | 4,990.7 | 113,841.1 | 13.77% | 11,358.1 | 3,756.8 | 4,212.1 | 455.4 | 746.5 | 617.1 | 10,317.9 | 15,969.2 | 26,919.7 | 5,445.4 |
| 8 | 2034-11-14 | 60,574.1 | 38,571.2 | 22,855.3 | 5,120.5 | 117,361.0 | 13.28% | 11,267.3 | 3,755.6 | 4,459.7 | 469.4 | 762.2 | 720.8 | 10,052.3 | 16,690.0 | 28,134.7 | 4,842.3 |
| 9 | 2035-11-14 | 62,391.3 | 39,574.1 | 23,449.5 | 5,248.5 | 120,630.2 | 12.90% | 11,214.2 | 3,860.2 | 4,704.6 | 603.2 | 776.2 | 828.0 | 9,818.4 | 17,517.9 | 29,530.5 | 4,316.9 |
| 10 | 2036-11-14 | 63,951.1 | 40,563.4 | 24,035.8 | 5,379.7 | 123,645.9 | 12.90% | 11,475.5 | 3,956.7 | 4,945.8 | 618.2 | 795.6 | 894.7 | 9,967.3 | 18,412.7 | 31,038.7 | 4,000.0 |

### Operating-balance roll

| T | NWC | Net PP&E | Finance receivables | Asset-linked funding | MP&E debt | Owner IC |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12,233.9 | 17,443.1 | 25,997.7 | (34,976.8) | 11,603.9 | 19,561.0 |
| 2 | 13,136.1 | 18,976.9 | 26,777.6 | (35,586.4) | 12,574.3 | 21,196.9 |
| 3 | 13,904.0 | 20,320.7 | 27,581.0 | (36,214.4) | 13,425.9 | 22,632.4 |
| 4 | 14,511.9 | 21,536.5 | 28,408.4 | (36,861.1) | 14,172.2 | 23,890.5 |
| 5 | 15,041.5 | 22,489.7 | 29,260.7 | (37,527.3) | 14,793.6 | 24,938.0 |
| 6 | 15,481.9 | 23,370.5 | 30,080.0 | (38,167.7) | 15,352.1 | 25,879.5 |
| 7 | 15,937.2 | 24,395.1 | 30,892.1 | (38,802.5) | 15,969.2 | 26,919.7 |
| 8 | 16,406.7 | 25,686.1 | 31,695.3 | (39,430.4) | 16,690.0 | 28,134.7 |
| 9 | 17,009.8 | 27,133.6 | 32,487.7 | (40,049.7) | 17,517.9 | 29,530.5 |
| 10 | 17,628.1 | 28,741.0 | 33,299.9 | (40,684.6) | 18,412.7 | 31,038.7 |

## O6 — Funding break

This outcome is valued on its financing mechanism rather than on a ten-year operating statement.

The representative path assumes:

- Ordinary wholesale funding remains available for approximately six months.
- A credit-loss and collateral shock then closes ordinary market access.
- Common owners fund $1.8 billion in period 1 and another $2.5 billion in period 2.
- The $3.529 billion otherwise classified as excess assets is consumed by liquidity and collateral support.
- No tax benefit is recognized on the stress losses.
- Debt and restructuring claims exhaust common recovery; **common recovery is zero**, a judgment.
- Owner shortfalls are discounted at `r`, with no change in share count.

| T | End date | Owner receipt/(funding) | Discount factor | Present value |
|---:|---|---:|---:|---:|
| 1 | 2027-11-14 | (1,800.0) | 1.095600 | (1,642.9) |
| 2 | 2028-11-14 | (2,500.0) | 1.200339 | (2,082.7) |
| Recovery | Event resolution | 0.0 | — | 0.0 |
|  | **Total** |  |  | **(3,725.7)** |

Unfloored value is **negative $8.11 per share**. The common-equity floor produces the reported **$0.00**. Setting ordinary net borrowing to zero does not change the result because unavailable borrowing is already the outcome’s defining condition.

Current evidence makes this a low-probability tail: Cat Financial reported 1.31% past dues, a 0.91% allowance, unused bank facilities, and covenant compliance. [Cat Financial Q3 2026 10-Q, liquidity and covenant discussion, pp. 29–30](https://www.sec.gov/Archives/edgar/data/764764/000076476426000030/cfsc-20260930.htm). The common-recovery assumption would be too severe for an ordinary machine downturn; such a path belongs in O3 or O4.

## Assumption register

| ID | Definition and units | Period and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|---|
| A1 | Equity hurdle | 9.56% throughout | All | Treasury 5.15% on 11/13/26 plus Damodaran ERP 4.41% on 11/1/26 | Sensitive to both market inputs; no company adjustment permitted |
| A2 | Diluted shares | 459.394174 million, constant | All | 457.594174 million cover shares plus 1.8 million Q3 treasury-stock dilution | Spot dilution may change; no buyback accretion |
| A3 | Excess assets | $3.529 billion | O1–O5 | $7.929 billion cash plus $1.6 billion liquid securities less $6 billion operating minimum | Fabick price and post-quarter debt movements unresolved; consumed in O6 |
| A4 | Debt share `L` | 37.233857% of net investment | O1–O5 | $10.650 billion MP&E debt divided by $28.603 billion invested capital | Book-based; held constant because no outcome-specific lender commitment supports another share |
| A5 | FP asset-linked funded share | 78.166146% | O1–O5 | $34.551 billion debt divided by $44.202 billion noncash FP assets | Aggregate balance-sheet proxy; funding by asset class is not disclosed |
| A6 | Intersegment/corporate revenue elimination | Negative 8% of gross P&E, CI and RI sales | O1–O5 | Q3 annualized other/eliminations of about negative $6.912 billion versus $85.528 billion gross primary-segment sales | Product mix can change the ratio |
| A7 | Tax | 23% of positive PBT; no benefit on losses | O1–O5; no O6 loss benefit | Management 2026 normalized tax guidance and Q3 normalized rate | International mix and future law may change it |
| A8 | SBC | Embedded in segment and corporate margins; no add-back | O1–O5 | FY2021–FY2025 SBC was 0.31%–0.39% of revenue | Award mix may change |
| A9 | Nonoperating income | Zero | O1–O5 | Removes returns on separately added excess assets and avoids forecasting pension/hedge gains | Ordinary affiliate income and hedges can create deviations |
| A10 | MP&E interest rates | O1/O2: 5.0% rising to 5.5%; O3: 5.5%–6.0% then 5.5%; O4: 6.0%–7.0% then 5.5%; O5: 5.5%–6.0% | Periods 1–10 | Nine-month MP&E interest annualizes near 5% of opening debt; Cat Financial issued 4.950% and floating-rate notes on 11/13/26. [Cat Financial Form 8-K](https://www.sec.gov/Archives/edgar/data/764764/000110465926126947/tm2629723d1_8k.htm) | Debt mix, maturity, spreads and floating rates are uncertain |
| A11 | P&E revenue growth | O1/O2: 16% falling to 3.8%; O3: 14% falling to 3.5%; O4: negative 15%, negative 10%, then recovery to 3%; O5: 12% falling to 2.5% | Periods 2–10 | $78 billion backlog, orders through 2029–2030, capacity plan, signed customer agreements | Customer concentration, deposits and cancellation protection undisclosed |
| A12 | CI and RI growth | O1 mixed-cycle 2%–4%; O2 CI 8% and RI 10% fading; O3 contraction then recovery; O4 mild contraction/redeployment; O5 2.5%–4% | Periods 2–10 | Current retail growth, mining utilization/fleet age, construction weakness, inventory risk | Unit shipments and product-level price/volume are not disclosed |
| A13 | Segment margins | Explicit in each schedule; consolidated terminal margins 19.89%, 21.33%, 19.29%, 16.64%, 12.90% | O1–O5 | Q3 segment margins: P&E 24.4%, CI 22.9%, RI 13.5%; five-year consolidated operating margin 13.30%–20.17%. [Q3 release, segment tables](https://www.sec.gov/Archives/edgar/data/18230/000001823026000052/ex991toformcat3q2026earnin.htm); [2025 10-K, Statements 1 and 5](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm) | Tariffs, manufacturing ramp, price realization and service mix are decisive |
| A14 | Capex/revenue | Period-1 range 3.6%–5.0%; terminal 4.0%–4.5% | O1–O5 | Historical 2.14%–4.17%; management 4%–5% MP&E through 2030 | Gross leased-equipment expenditure is separate and disposal proceeds are combined |
| A15 | D&A/revenue | Approximately 3.0%–4.0%, ending 3.2%–3.5% | O1–O5 | Historical 3.20%–4.61%; Q3 annualized $2.460 billion | Capacity lives and leased-asset depreciation not separately forecast |
| A16 | WC investment/revenue | O1/O2 positive during buildout; O3/O4 negative during contraction; terminal 0.5%–0.7% | O1–O5 | Historical range negative 0.23% to positive 3.03%; TTM 1.57% | Customer advances and dealer inventory can reverse sharply |
| A17 | Net leased-fleet investment | Negative 0.5% to positive 1.2% of revenue depending on cycle; terminal 0.5%–0.8% | O1–O5 | TTM mixed lower measure $721 million, or 0.93% of revenue | Filing combines leased-asset and ordinary PP&E disposal proceeds |
| A18 | Terminal growth | O1/O2 3.5%; O3 3.3%; O4 3.0%; O5 2.5% | After period 10 | CBO projects nominal GDP from $45.431 trillion in 2035 to $47.147 trillion in 2036, about 3.8%. [CBO 2026–2036 outlook, Table D-1 data](https://www.cbo.gov/publication/62105/) | Caterpillar’s geographic mix and equipment cyclicality can diverge from U.S. nominal GDP |
| A19 | Required liquidity | $6.0 billion, constant | O1–O5 | Research-stage judgment based on scale and historical cash troughs | True minimum depends on seasonality, dealer support and Cat Financial liquidity |
| A20 | O6 timing and funding | $(1.8) billion period 1; $(2.5) billion period 2; zero common recovery | O6 | Current balance-sheet scale and covenant structure establish the mechanism; amounts and recovery are judgments | No current default exists; timing and recovery cannot be sourced prospectively |

## Terminal economics and sensitivities

| ID | Terminal revenue | Op. margin | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | `g` | Terminal owner reinvestment rate | `g / rate` implied return | Balance-sheet incremental return | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 139,006 | 19.89% | 4,726 | 6,255 | 834 | 1,248 | 1,345 | 18,064 | 3.5% | 11.15% | 31.39% | 22.87% | 308,518 |
| O2 | 157,597 | 21.33% | 5,516 | 7,092 | 1,103 | 1,578 | 1,585 | 22,079 | 3.5% | 10.80% | 32.42% | 22.85% | 377,090 |
| O3 | 118,819 | 19.29% | 4,040 | 5,109 | 594 | 1,046 | 1,009 | 15,359 | 3.3% | 9.97% | 33.10% | 20.21% | 253,445 |
| O4 | 88,576 | 16.64% | 3,012 | 3,809 | 443 | 709 | 726 | 9,659 | 3.0% | 11.24% | 26.69% | 38.52% | 151,653 |
| O5 | 123,646 | 12.90% | 3,957 | 4,946 | 618 | 796 | 895 | 9,967 | 2.5% | 13.14% | 19.02% | 17.33% | 144,709 |

The owner reinvestment rate is:

\[
(\text{net investment}-\text{net borrowing})/\text{common NI}.
\]

The balance-sheet return is the period-9-to-period-10 increase in common net income divided by the corresponding increase in owner invested capital. O4’s 38.52% balance-sheet measure is inflated by continuing margin recovery from its overhang trough; its 26.69% steady-state reinvestment calculation is more representative.

All terminal implied returns exceed `r`. The support is limited to the two structural moats accepted in research:

- **Worldwide dealer, parts and service distribution**, which sustains parts availability, equipment support and repeated customer contact.
- **Installed-fleet workflow switching costs**, including fleet-specific parts, technician training, diagnostics, telematics and service arrangements.

These mechanisms span the company and can support returns above the hurdle after period 10. No excess terminal return is attributed to backlog, temporary capacity scarcity, market growth, or customer project reservations.

Individual-machine switching costs end when that machine or fleet is replaced. Terminal durability therefore depends on continuously overlapping installed-fleet cohorts, not perpetual lock-in of one customer. O5 assumes these moats are weakened but not eliminated; complete loss would require a terminal return nearer `r`.

A crude historical-cost comparison is normalized TTM common income of $11.701 billion divided by $28.603 billion opening invested capital, or approximately **40.9%**. It is not a clean incremental return because PP&E is carried at historical cost and the finance book is aggregated, but the modeled 19%–33% terminal returns remain below it.

### Sensitivities

| ID | `r − 100 bp` | Base 9.56% | `r + 100 bp` | Pre-fade ratios held through period 10 |
|---|---:|---:|---:|---:|
| O1 | $563.03 | **$469.10** | $401.82 | $519.70 |
| O2 | $673.53 | **$558.99** | $477.03 | $611.95 |
| O3 | $458.31 | **$382.96** | $328.49 | $402.21 |
| O4 | $256.64 | **$213.68** | $182.35 | $203.15 |
| O5 | $311.66 | **$270.44** | $239.34 | $323.04 |
| O6, floored | $0.00 | **$0.00** | $0.00 | Not applicable |
| O6, unfloored | $(8.23) | **$(8.11)** | $(8.00) | Not applicable |

The mechanical pre-fade sensitivity holds growth, segment margins, capex, D&A, working-capital investment and leased-investment ratios at:

- O1 and O2: period 5, ending November 14, 2031.
- O3: period 6, ending November 14, 2032.
- O4: period 7, ending November 14, 2033.
- O5: period 5, ending November 14, 2031.

It retains each outcome’s terminal `g`; it is not an alternative probability or outcome.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Power-led expansion | 36% | **$469.10** |
| O2 | Synchronized buildout | 20% | **$558.99** |
| O3 | Machine-cycle reset | 25% | **$382.96** |
| O4 | Capacity overhang | 13% | **$213.68** |
| O5 | Aftermarket erosion | 5% | **$270.44** |
| O6 | Funding break | 1% | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$417.71** |