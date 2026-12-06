# MSCI — Compare

## Conclusion

The corrected probability-weighted fair value is **$371.35 per share**, versus $370.69 after Refute. The **+$0.66** change is entirely due to Treasury publishing the November 24 valuation-date yield after the earlier stages: the 10-year nominal par yield is now 4.91%, making `r = 4.91% + 4.41% = 9.32%`, rather than 9.33%.

Outside research did not provide primary evidence for changing the outcomes, their probabilities, operating assumptions, terminal moats or share count. The $610 outside DCFs chiefly reflect different discount rates, cash-flow definitions and forecast conventions; they are not valuation inputs.

All amounts below are USD millions except EPS and per-share values.

## Findings

### Source ranking

1. **Primary:** MSCI’s 2026 third-quarter 10-Q and earnings release for reported financial facts; Treasury and Damodaran for the discount rate.
2. **Named independent analyst:** Morningstar’s Rajiv Bhatia. Useful for a documented competitive thesis, but its underlying valuation model is inaccessible.
3. **Sell-side, second-hand:** UBS forecasts reported by MoneyWeek. The original model and assumptions were unavailable, and the view predates two subsequent reported quarters.
4. **Consensus aggregators:** QDD Research and comparable aggregators. Useful for a dated consensus snapshot, but not for defining intrinsic value or probability.
5. **Automated research:** Fundamentalytics. It discloses more valuation conventions than most aggregators, but its cash-flow reconciliation and annual schedules are incomplete.
6. **Blogs, forums and AI summaries:** reviewed only as leads and not relied upon.

### Primary-fact alignment

- Treasury’s valuation-date curve now reports **4.91% for the 10-year maturity on November 24, 2026**. Damodaran’s latest trailing-12-month adjusted-payout ERP remains **4.41% as of November 1, 2026**. Both are sourced, and their unrounded sum is the corrected 9.32% discount rate. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, 11/24/2026 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Aswath Damodaran, *Equity Risk Premiums*, November 1, 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 24, 2026.

- Aggregators report 71.5 million outstanding shares. That is a basic count, not the policy’s diluted count: MSCI reported **71.5 million actual shares on October 13** and a **0.2 million Q3 dilutive-security effect**. The Refute-stage **71.7 million diluted count therefore remains appropriate**. MSCI also reported $261.0 million cash, including $3.6 million restricted cash, and $6,716.9 million debt carrying value; these support the existing cash and debt treatment after accounting for identified post-balance-sheet uses. [MSCI, *Form 10-Q for the quarter ended September 30, 2026*, cover at lines 66–66, statement of financial condition at lines 147–194, Note 4 at lines 701–719, and Note 7 at lines 833–855](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm). Retrieved November 24, 2026.

### Consensus comparison

QDD’s November 23 snapshot reports fiscal-year revenue of **$3,526 million, $3,842 million and $4,172 million** for 2026–2028, with normalized/adjusted EPS of **$19.68, $22.39 and $25.75**. Its historical 2025 EPS of $17.28 is explicitly normalized rather than GAAP, so comparing it directly with modeled GAAP net income would overstate the operating gap. [QDD Research, *MSCI Inc. Quant Stock Report*, report date at line 8 and consensus estimates at lines 92–111](https://www.qddresearch.com/us/msci/). Retrieved November 24, 2026.

The rebase uses:

- Period 1: `37/365 × FY2026 + 328/365 × FY2027`
- Period 2: `37/365 × FY2027 + 329/366 × FY2028`
- Consensus net income: rebased adjusted EPS × the run’s 71.7 million diluted shares.

This is a derived approximation because annual consensus is not supplied by month.

The consensus-minus-O1 adjusted-net-income gap is $130.34 in period 1 and $241.27 in period 2. The latest relatively clean quarter provides an observable basis proxy: Q3 adjusted net income was $369.0 million versus $351.0 million GAAP, a difference of $18.0 million or $72.0 million annualized. The principal adjustment was acquired-intangible amortization. The exact forward basis is not published, so $72.0 million is a derived proxy rather than a sourced forecast. [MSCI, *Third Quarter and Nine Months 2026 Earnings Release*, Table 10, lines 730–757](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm). Retrieved November 24, 2026.

After that basis and the revenue-scale effect, the unexplained margin residual is $56.16 in period 1 and $152.21 in period 2. This is a disagreement about future profitability, not evidence of an error. It remains represented by the probabilities assigned to O1/O2 versus the erosion outcomes; consensus itself cannot justify moving those probabilities or changing O1’s middle case.

### Outside operating views

Morningstar describes Index as MSCI’s “crown jewel,” attributes its position to benchmarked assets, retention and pricing power, and places most of the company’s operating profit in that segment. That supports the existing decision to gate the terminal excess return to the structural Index moat in O1 and O2; it does not establish a whole-company moat or support an excess terminal return in O3 or O4. Morningstar’s recent public article stated a **$610 fair value**, but the accessible material does not disclose its discount rate, cash-flow basis, explicit horizon, terminal reinvestment or share count, so no reproducible bridge is possible. [Morningstar, *MSCI’s Crown Jewel Is Its Wide-Moat Index Business*, “Business Strategy and Outlook”](https://www.morningstar.com/company-reports/1488949-mscis-crown-jewel-is-its-wide-moat-index-business); [Morningstar, *10 Best Growth Stocks to Buy for the Long Term*, MSCI entry](https://www.morningstar.com/stocks/10-best-growth-stocks-buy-long-term). Retrieved November 24, 2026.

MoneyWeek reported that UBS expected adjusted EBITDA margins of 62.5% in FY2026 and 63.2% in FY2027 and net income of $2.4 billion by 2030, based on passive-investing growth, private markets and scale. This February view is second-hand and does not disclose whether net income is GAAP, adjusted, or based on a shrinking share count. Its upside drivers are already contained in O2; the figures are a more optimistic tail of those drivers, not a separate outcome. MSCI subsequently reported a 62.2% Q3 adjusted EBITDA margin while cautioning that adjusted measures exclude amortization and certain acquisition costs. No primary evidence establishes UBS’s 2030 margin or earnings path. [MoneyWeek, *Profit from MSCI—the backbone of finance*, “MSCI is a profit engine,” lines 160–167](https://moneyweek.com/investments/stocks-and-shares/msci-the-backbone-of-finance); [MSCI, Q3 2026 earnings release, highlights and non-GAAP definitions at lines 13–24 and 308–340](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000054/exhibit991earningsrelease-.htm). Retrieved November 24, 2026.

### Outside valuation bridge

Fundamentalytics’ November 11 automated DCF gives approximately **$610 per share** using five explicit years, a 2.5% terminal growth rate, an 8.5% firm discount rate and approximately $1.7 billion of TTM FCFF after stock pay and an after-tax interest add-back. It separately states a 9.1% cost of equity. [Fundamentalytics, *MSCI Stock: Fair Value, Revenue & Market Cap*, model v1.6 and valuation-model sections, lines 295–341](https://fundamentalytics.com/stocks/msci/). Retrieved November 24, 2026.

The rounded $1.7 billion starting cash flow can be approximately reproduced as:

- TTM CFO of $1,614.846, less $39.619 PP&E capex and $120.542 capitalized software = **$1,454.685 company-defined FCF**.
- Add $226.272 after-tax interest = **$1,680.957 FCFF**.
- Deduct the separately reported $174.700 of acquisitions = **$1,506.257** before addressing other normalization and working-capital differences.
- The run’s pre-financing owner cash flow is **$1,152.796**, because it expenses SBC, includes acquisitions and other reinvestment, and uses normalized earnings and the corrected working-capital definition.

MSCI directly reported $96.7 million of nine-month capitalized software, $27.2 million of PP&E capex and $174.7 million of acquisitions; therefore these are real reinvestment cash flows, not valuation plug items. [MSCI 2026 Q3 10-Q, cash-flow statement, lines 489–538](https://www.sec.gov/Archives/edgar/data/1408198/000140819826000056/msci-20260930.htm). Retrieved November 24, 2026.

Changing one model convention at a time does not reproduce $610:

- Changing only `r` from 9.32% to 8.50% adds $63.45 per share.
- Changing only terminal growth from 3.80% to 2.50% subtracts $33.05.
- Ending the explicit period after year 5 and immediately perpetuating period-5 economics subtracts $41.76.
- The remaining cash-flow, debt-claim, annual-growth and reinvestment differences cannot be recomputed from the outside model’s disclosure.

These diagnostics are not applied to the valuation.

## Corrections

C1 is applied. The corrected rate is 9.32%, increasing the weighted value by $0.66 to $371.35. For non-moat O3 and O4, terminal return on new capital also changes to 9.32% under the model policy; O1 and O2 retain their supported 15% and 18% terminal returns.

No outcome, probability, operating assumption, terminal moat, diluted share count, debt treatment or excess-asset amount changes. The outside upside views remain tails of O1/O2 rather than new causes; AI or pricing disruption remains represented by O3, and an integrity or benchmark failure remains represented by O4. Probabilities continue to sum to 1.00.

The calculations are derived with decimal arithmetic and repeated-multiplication discounting in `05-compare-external.ps1`. The $72 million forward adjusted-basis estimate and the five-year bridge are explicitly judgmental diagnostics; all other classifications are identified below.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| C1 | Outside discrepancy | **Primary government source:** Treasury’s newly posted 11/24/2026 curve gives a 4.91% 10-year yield, not the prior-day 4.92%; with Damodaran’s 4.41% ERP, `r` is 9.32%. | Confirmed | **+$0.66** |
| C2 | Outside discrepancy | **Aggregator, medium-low quality:** QDD/StockAnalysis report 71.5 million outstanding shares, but MSCI’s 10-Q shows 71.5 million actual shares plus a 0.2 million Q3 dilutive effect; 71.7 million remains the policy-consistent diluted count. | Rejected | $0.00 |
| C3 | Outside discrepancy | **Aggregator, medium-low quality:** QDD’s rebased adjusted consensus net income exceeds O1 by $130.34 in P1 and $241.27 in P2; MSCI’s reconciliation explains only a derived $72.00 annual basis proxy, while no primary evidence establishes the remaining future margin difference. | Rejected | $0.00 |
| C4 | Outside discrepancy | **Sell-side view reported second-hand, medium-low quality:** MoneyWeek reports UBS’s 63.2% FY2027 adjusted EBITDA margin and $2.4 billion 2030 net income; the basis and original model are unavailable and its causes are already O2 drivers. | Rejected | $0.00 |
| C5 | Outside discrepancy | **Named analyst, high outside quality but proprietary model:** Morningstar’s Index-wide-moat thesis supports the existing segment-specific moat, while its public $610 fair value discloses too few conventions to prove an input wrong. | Rejected | $0.00 |
| C6 | Outside discrepancy | **Transparent automated model, lower quality:** Fundamentalytics’ approximately $610 DCF uses an 8.5% firm rate, five years and about $1.7 billion FCFF; the primary filing confirms material acquisition and software reinvestment and the outside annual schedules are incomplete. | Rejected | $0.00 |

## Consensus

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| P1: 11/25/2026–11/24/2027 | Consensus, adjusted and date-rebased | 3,809.97 | 1,585.67 | 22.12 |
| P1: 11/25/2026–11/24/2027 | Probability-weighted model, GAAP | 3,709.38 | 1,344.61 | 18.75 |
| P1: 11/25/2026–11/24/2027 | Most likely O1, GAAP | 3,804.27 | 1,455.33 | 20.30 |
| P2: 11/25/2027–11/24/2028 | Consensus, adjusted and date-rebased | 4,139.70 | 1,822.37 | 25.42 |
| P2: 11/25/2027–11/24/2028 | Probability-weighted model, GAAP | 3,933.00 | 1,423.47 | 19.85 |
| P2: 11/25/2027–11/24/2028 | Most likely O1, GAAP | 4,095.53 | 1,581.10 | 22.05 |

The probability-weighted model gives O5 zero operating figures because it has no going-concern schedule; its 1% probability is not rescaled away.

## Gaps

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---:|---:|---:|
| P1 | +130.34 | +72.00 annualized Q3 adjusted-to-GAAP proxy; exact forward amount not computable | +2.18 = revenue difference × O1 38.2551% net margin | +56.16 residual |
| P2 | +241.27 | +72.00 annualized Q3 adjusted-to-GAAP proxy; exact forward amount not computable | +17.05 = revenue difference × O1 38.6055% net margin | +152.21 residual |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable (name it) |
|---|---|---:|---|
| Fundamentalytics DCF, approximately $610 | Discount rate: 9.32% → 8.50%; resulting diagnostic value $434.80 | **+$63.45** | Its 8.5% is a firm rate whereas this run discounts levered owner cash flow |
| Fundamentalytics DCF, approximately $610 | Terminal growth: 3.80% → 2.50%; resulting diagnostic value $338.29 | **−$33.05** | Outside return on new capital and terminal reinvestment ratio |
| Fundamentalytics DCF, approximately $610 | Explicit horizon: 10 years → 5 years, immediately perpetuating period-5 model economics; diagnostic value $329.59 | **−$41.76** | Outside years 3–5 annual FCFF path and exact fade mechanics |
| Fundamentalytics DCF, approximately $610 | Owner cash flow → disclosed approximately $1.7 billion starting FCFF | — | Full annual FCFF schedule, SBC reconciliation, acquisition reinvestment, debt/other-claim schedule and share count |
| Morningstar fair value, $610 | No convention changed because the public MSCI entry does not state the valuation method’s inputs | — | Discount rate, cash-flow basis, horizon, terminal growth, reinvestment, moat life and share count |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | 513.25 | 357.40 | 383.56 | 414.21 |
| O2 | 585.63 | 402.71 | 441.58 | 460.60 |
| O3 | 237.58 | 173.28 | 166.79 | 200.12 |
| O4 | 120.19 | 84.96 | 74.37 | 46.75 |
| O5 | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Durable core | 0.55 | **$421.33** |
| O2 | Data platform | 0.20 | **$477.62** |
| O3 | Moat erosion | 0.20 | **$200.47** |
| O4 | Trust fracture | 0.04 | **$99.97** |
| O5 | Financial restructuring | 0.01 | **$0.00** |
| **Probability-weighted** |  | **1.00** | **$371.35** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| C1 | O1 | 0.55 → 0.55 | $420.57 → **$421.33** |
| C1 | O2 | 0.20 → 0.20 | $476.74 → **$477.62** |
| C1 | O3 | 0.20 → 0.20 | $200.16 → **$200.47** |
| C1 | O4 | 0.04 → 0.04 | $99.79 → **$99.97** |