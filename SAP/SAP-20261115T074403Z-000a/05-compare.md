# SAP SE — Compare Stage

One discrepancy warranted correction. O1 assumed 10.0% FY2027 growth after a 10.6% FY2026 proxy, contradicting SAP’s statement that constant-currency total-revenue growth should accelerate in 2027. I changed O1 FY2027 growth to 11.0%, the smallest whole-percentage acceleration consistent with the model’s existing assumption grid.

This raises:

- O1 from **€169.24 to €170.52 per share**.
- The probability-weighted scenario value from **€153.89 to €154.49 per share**.
- No outcome probability changes.

No consensus estimate, price target, market quote, or outside fair value entered the correction. SAP’s primary-source directional statement did; outside consensus merely exposed the inconsistency.

The valuation date remains **2026-11-15**. Ticker SAP identifies SAP SE’s NYSE ADS, with one ADS representing one ordinary share. The model retains `r = 9.56%`, **1,151.677 million** diluted shares, **€12,838.494 million** excess assets, and corrected `L = €10,285m / €43,770m = 23.497830%`. [SAP 2025 Form 20-F, cover page](https://www.sec.gov/Archives/edgar/data/1000184/000110465926020058/sap-20251231x20f.htm).

All new sources were retrieved on **2026-11-15 between 02:55 and 03:01 CST**. Calculations reproduce in [05-compare-diagnostics.ps1](</C:/Users/Dylan/projects/company-reports/SAP/SAP-20261115T074403Z-000a/workings/05-compare-diagnostics.ps1>).

## Evidence hierarchy and alignment

| Source | Quality and use | Alignment and limitation |
|---|---|---|
| SAP filings, statements and partner releases | Primary evidence; highest weight | Used to settle actual results, management’s 2027 direction, Q3 earnings quality and new commercial announcements |
| SAP-hosted Visible Alpha consensus | High-fidelity consensus aggregation, but not SAP’s forecast | Revenue medians only; SAP explicitly disclaims the estimates as management views |
| Morningstar equity research | Independent fundamental research | Public fair value and moat judgment available; SAP-specific forecasts, WACC, share count and fade schedule unavailable |
| Sell-side summaries | Professional research, but secondary | Full Oppenheimer, BofA and KeyBanc reports were inaccessible; only dated news summaries and call questions were used as leads |
| MarketScreener | Data aggregator | Used only for net-income consensus unavailable from SAP; its projected statement mixes accounting bases |
| FinanceCharts | Automated historical-data model | Useful only to isolate method conventions; unsuitable as evidence for SAP’s operating assumptions |
| Forums and practitioner discussion | Lowest evidentiary weight | Topic leads only; no probability or model input adopted |

## Applied correction

SAP stated that constant-currency total-revenue growth in 2026 should remain around 2025’s 10.6% and **accelerate in 2027**. The former O1 input instead used 10.0% FY2027 growth. [SAP, Q3 2026 Quarterly Statement, p. 4, “Financial Outlook”](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

The latest SAP-hosted consensus reinforced the need to inspect this assumption—its medians are €40,454 million for FY2026 and €45,226 million for FY2027—but those estimates did not determine the revised rate. [SAP Investor Relations, “Consensus,” updated November 10, 2026, Current Year and Upcoming Years tables](https://www.sap.com/investors/en/financial-documents-and-events/consensus.html).

**Judgment:** O1 FY2027 growth becomes **11.0%**. O2–O4 may legitimately fall short of management’s direction because their mechanisms expressly assume deferral, AI-led upside, or disintermediation.

### Corrected O1 replacement schedule

€ millions except ratios.

| P | End date | Revenue | Operating margin | Net income common | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Closing IC | Closing debt |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 44,983.136 | 27.0000% | 8,277.719 | 1,439.460 | 944.646 | 279.807 | 1,349.494 | 266.580 | 7,409.812 | 44,904.486 | 10,551.580 |
| 2 | 2028-11-15 | 49,481.450 | 28.1250% | 9,534.731 | 1,496.814 | 1,026.740 | 224.916 | 1,422.592 | 276.671 | 8,633.969 | 46,081.920 | 10,828.251 |
| 3 | 2029-11-15 | 54,429.595 | 29.2500% | 10,984.078 | 1,551.243 | 1,115.807 | 247.407 | 1,496.814 | 307.536 | 9,982.829 | 47,390.704 | 11,135.787 |
| 4 | 2030-11-15 | 58,783.963 | 30.3750% | 12,374.249 | 1,572.471 | 1,190.375 | 217.718 | 1,543.079 | 323.965 | 11,319.512 | 48,769.406 | 11,459.752 |
| 5 | 2031-11-15 | 63,486.680 | 31.5000% | 13,941.765 | 1,587.167 | 1,269.734 | 235.136 | 1,587.167 | 353.612 | 12,790.507 | 50,274.275 | 11,813.364 |
| 6 | 2032-11-15 | 67,295.880 | 31.7000% | 14,884.795 | 1,615.101 | 1,318.999 | 190.460 | 1,736.234 | 383.154 | 13,637.357 | 51,904.867 | 12,196.517 |
| 7 | 2033-11-15 | 71,333.633 | 31.9000% | 15,889.982 | 1,640.674 | 1,369.606 | 201.888 | 1,897.475 | 429.610 | 14,491.297 | 53,733.162 | 12,626.127 |
| 8 | 2034-11-15 | 75,613.651 | 32.1000% | 16,960.967 | 1,663.500 | 1,421.537 | 214.001 | 2,071.814 | 480.261 | 15,397.377 | 55,777.013 | 13,106.387 |
| 9 | 2035-11-15 | 80,150.470 | 32.3000% | 18,102.028 | 1,683.160 | 1,474.769 | 226.841 | 2,260.243 | 535.443 | 16,358.779 | 58,055.706 | 13,641.831 |
| 10 | 2036-11-15 | 84,157.994 | 32.5000% | 19,131.770 | 1,683.160 | 1,514.844 | 200.376 | 2,440.582 | 581.017 | 17,240.145 | 60,528.348 | 14,222.848 |

Terminal revenue is **€86,682.734 million**; net income **€19,700.776 million**; D&A **€1,733.655 million**; capex **€1,560.289 million**; working-capital investment **€126.237 million**; other reinvestment **€2,513.799 million**; net borrowing **€579.614 million**; and owner cash **€17,813.719 million**. The terminal reinvestment rate remains **12.160817%**, implying a **24.669396%** return on new capital.

DCF components are:

- PV of periods 1–10: **€74,567.586 million**.
- Terminal value at period 10: **€271,550.602 million**.
- PV of terminal value: **€108,975.917 million**.
- Excess assets: **€12,838.494 million**.
- Equity value: **€196,381.998 million**.
- Per-share value: **€170.518294**.

These are derived amounts.

## Consensus construction

SAP’s November 10 consensus supplies revenue and non-IFRS basic EPS, but no IFRS net-income forecast. MarketScreener supplies quarterly and annual net-income estimates; its historical “net income” row matches SAP’s total profit after tax—€2,269 million for Q3 2026 and €7,492 million for FY2025—rather than net income attributable to common. That accounting classification is an inference from matching reported figures. [MarketScreener, SAP “Projected Income Statement,” annual and quarterly tables](https://www.marketscreener.com/quote/stock/SAP-SE-436555/finances/); [SAP Q3 2026 Statement, pp. 2–3 and 13](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

The outside series therefore uses:

- Revenue: SAP-hosted Visible Alpha medians.
- Net income: MarketScreener’s profit-after-tax estimates, less the model’s 0.2%-of-revenue NCI assumption.
- EPS: aligned common net income divided by the run’s constant **1,151.677 million** shares.
- Period 1: `46/92 × Q4 2026 + 319/365 × FY2027`.
- Period 2: `46/365 × FY2027 + 320/366 × FY2028`.

The NCI alignment removes **€89.804 million** from period 1 and **€99.728 million** from period 2 before comparison.

The remaining earnings discrepancy cannot be treated entirely as operating-margin evidence. SAP does not forecast IFRS tax because equity-security gains and losses can materially affect it, and MarketScreener does not disclose the forecast reconciliation. [SAP Q3 2026 Statement, p. 4, tax-rate footnote](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf).

## Outside fair values

Morningstar’s October 22 research gives SAP a **€265 fair value**, **wide moat** rating and **medium uncertainty**. These are outside judgments. Morningstar’s general methodology uses five-to-ten explicit forecast years, a moat-dependent Stage II fade—often 10–15 years or more for wide-moat companies—and FCFF discounted at WACC; perpetuity begins when RONIC reaches WACC. [Morningstar, “SAP: Unsere Einschätzung zur Aktie nach den Quartalszahlen,” key metrics](https://global.morningstar.com/de/aktien/sap-unsere-einschtzung-zur-aktie-nach-den-quartalszahlen); [Morningstar, “Equity Research Methodology,” pp. 3–6](https://www.morningstar.com/content/dam/marketing/shared/research/methodology/705988Morningstar_Equity_Research_Methodology.pdf).

The public SAP article does not disclose its SAP-specific WACC, Stage II duration, cash flows, share count or RONIC path. Its fair value therefore cannot be reconciled completely. The run’s primary evidence supports operational switching costs, but not enough disclosed Business Network economics to restore the moat removed in Refute.

FinanceCharts’ November 13 automated output reports a **$323.59 ADR value**, starting FCF of **$7.61**, **11.76%** growth for ten years and a **19.23** terminal multiple. Its general methodology uses a fixed **7%** discount rate and historically derived growth and terminal multiples. [FinanceCharts, “SAP Fair Value Price with FCF,” November 13 row](https://www.financecharts.com/stocks/SAP/dcf-calculator/fair-value-price-fcf); [FinanceCharts DCF FAQ, discount-rate and terminal-multiple sections](https://www.financecharts.com/compare/C%2CCE/dcf-calculator/fair-value-price-fcf).

The 7% rate has no primary support for this run and conflicts with the required `r = 5.15% Treasury + 4.41% ERP = 9.56%`. The rate-only effect is shown diagnostically but not adopted. [U.S. Treasury, November 13, 2026 10-year par yield](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, “Equity Risk Premiums,” November 1, 2026 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

## New primary-source topics

Three developments postdated or were absent from the Weigh table:

- AstraZeneca disclosed a full-estate migration from ECC to SAP Cloud ERP Private through RISE, including exploration of Joule, Industry AI and Business Data Cloud. No contract value, duration or SAP revenue was disclosed. It confirms O1’s mechanism and conditions O3, but one unquantified customer does not change probability or growth. [SAP, “SAP Expands Collaboration with AstraZeneca,” November 10, 2026](https://news.sap.com/2026/11/sap-expands-collaboration-astrazeneca-rise-with-sap-business-ai/).

- SAP expanded Max Success Plan availability to Cloud Choice and reseller partners. Managed-service-provider access remained a pilot. This potentially broadens distribution and adoption support, but no bookings, attach rate, margin or renewal evidence was published. [SAP, “AI and Transformation Guidance for Every Customer,” November 2, 2026](https://news.sap.com/2026/11/ai-transformation-guidance-for-every-customer/).

- SAP and NTT announced an intention to cooperate on Sovereign Cloud On-Site and Business AI for regulated industries. The announcement contains no binding economics or customer commitments. It remains a condition inside O1/O3. [NTT and SAP, “SAP and NTT to Cooperate…,” October 28, 2026](https://group.ntt/en/newsrelease/2026/10/28/261028a.html).

## Continuing limitations

- The Refute-stage excess-asset timing issue remains unresolved. The direct per-share bound remains **–€6.609 to +€2.015**, before invested-capital and lender-share feedback.
- Full current sell-side reports were not publicly accessible; summaries cannot support model assumptions.
- MarketScreener’s income statement mixes reported profit-after-tax figures with EBIT data that track SAP’s non-IFRS presentation.
- Morningstar’s public article does not disclose enough SAP-specific inputs to reproduce €265.
- FinanceCharts uses a different currency, cash-flow definition, discount convention and terminal method.
- Outside price targets were excluded entirely.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **C1** | Outside discrepancy | SAP-hosted consensus prompted a check of FY2027 growth. The model used 10.0% after a 10.6% FY2026 proxy, while SAP’s Q3 outlook explicitly says 2027 constant-currency total-revenue growth should accelerate. Recommendation: set O1 FY2027 to the model grid’s smallest rounded acceleration, 11.0%. [SAP Q3 Statement, p. 4](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf). | **Confirmed** | **Yes** | O1 **+€1.274467**; O2–O4 **€0**; weighted **+€0.599000**, exact calculation |
| **C2** | Outside discrepancy | The aligned outside consensus still projects materially more P1/P2 common income than O1. Revenue comes from SAP-hosted Visible Alpha; income from MarketScreener, an aggregator with an incompletely disclosed accounting basis. Primary evidence does not establish the forecast margin. | **Unresolved** | No | Replacing only P1/P2 net income and holding every other flow fixed: O1 **+€1.773912**, O2 **+€4.242509**, O3 **+€0.148860**, O4 **+€7.044042**, weighted **+€2.625565**, estimate |
| **C3** | Outside discrepancy | Morningstar’s independent research gives SAP a €265 fair value and wide moat. Switching costs are supported, but its SAP-specific WACC, forecasts, Stage II duration and share count are unavailable; primary evidence still does not prove a Business Network moat. | **Partly confirmed** | No | O1–O4 and weighted effect **not computable** because the outside single-path cash flows and fade assumptions are undisclosed |
| **C4** | Outside discrepancy | FinanceCharts’ automated model uses a 7% rate, 10-year historical growth and an exit multiple. The 7% rate conflicts with the run’s required 9.56% primary-source rate. | **Rejected** | No | Rate-only diagnostic: O1 **+€111.100358**, O2 **+€52.606582**, O3 **+€198.863331**, O4 **+€9.743284**, weighted **+€102.138541**, estimate |
| **C5** | Outside discrepancy | Oppenheimer described Q3 quality as mixed because acquisitions and customer catch-up supported cloud revenue while AI cost pressured cloud margin. SAP confirms €49m acquired revenue, customer catch-up, €59m IFRS acquired-company operating loss and a 0.7-point cloud gross-margin decline. These were already in Weigh and Model. [Oppenheimer summary](https://finance.yahoo.com/markets/stocks/articles/sap-apos-durable-backlog-growth-185551127.html); [SAP Q3 Statement, pp. 2–3](https://www.sap.com/docs/download/investors/2026/sap-2026-q3-statement.pdf). | **Confirmed** | No | O1–O4 and weighted **€0**; already reflected |
| **C6** | Outside discrepancy | Morningstar judges generative AI unlikely to displace SAP’s entrenched customer position. Primary competitor evidence supports a real headless-agent mechanism but does not show current SAP churn. No probability reallocation is specified or supported. [Morningstar, “SAP Earnings: Strong Start…”](https://global.morningstar.com/en-gb/stocks/sap-earnings-strong-start-growth-deceleration-flagged-shares-undervalued). | **Unresolved** | No | O1–O4 and weighted effect **not computable** without an evidence-supported O4 probability change and reallocation rule |

## Consensus

€ millions except EPS. “Outside composite” uses SAP-hosted consensus revenue and MarketScreener net income aligned to common and the run’s share count.

| Period | Series | Revenue | Net income | EPS |
|---|---|---:|---:|---:|
| 2027-11-15 | Outside composite | 44,901.785 | 9,292.448 | 8.068624 |
| 2027-11-15 | Probability-weighted model | 44,310.837 | 7,831.027 | 6.799673 |
| 2027-11-15 | O1 Suite migration compounding | 44,983.136 | 8,277.719 | 7.187535 |
| 2028-11-15 | Outside composite | 49,864.087 | 10,875.255 | 9.442973 |
| 2028-11-15 | Probability-weighted model | 48,183.792 | 8,846.798 | 7.681666 |
| 2028-11-15 | O1 Suite migration compounding | 49,481.450 | 9,534.731 | 8.278997 |

## Gaps

Gap is aligned outside common net income minus corrected O1. Scale equals the revenue difference multiplied by O1’s net margin. “Margin” is the remainder and includes any undisclosed accounting-basis difference.

| Period | Net income gap | Basis | Scale | Margin |
|---|---:|---|---:|---:|
| 2027-11-15 | **1,014.730** | **€0 computable after alignment**; €89.804 NCI removed before comparison, share count rebased; future equity-security and IFRS tax basis **not computable** | **(14.970)** | **1,029.700 residual** |
| 2028-11-15 | **1,340.524** | **€0 computable after alignment**; €99.728 NCI removed before comparison, share count rebased; future equity-security and IFRS tax basis **not computable** | **73.731** | **1,266.793 residual** |

## Topics

| Topic | Mapped outcome | Evidence already weighed, or flag | Effect if adopted |
|---|---|---|---|
| 2027 revenue acceleration | O1 | **Under-argued and internally inconsistent.** SAP’s Q3 outlook says total-revenue growth should accelerate in 2027. | **Adopted through C1:** O1 FY2027 growth 10.0% → 11.0%; no probability change |
| Q4 booking concentration and macro sensitivity | O1/O2 | Already weighed. About half of annual bookings occur in Q4; SAP’s backlog outlook assumes a stable macro environment. | A weaker Q4 shifts operating evidence toward O2; no current change |
| Q3 cloud-revenue quality and margin pressure | O1/O2/O3 | Already weighed. Acquisitions, customer catch-up and lower cloud gross margin are confirmed in Q3 primary evidence. | Reduces confidence in treating headline cloud growth as normalized; already in paths |
| AI disintermediation versus entrenched ERP | O4 | Already weighed. Morningstar emphasizes entrenchment; Microsoft, Oracle, Workday and ServiceNow have operational headless/cross-system agent offerings, but no current SAP churn is disclosed. | A supported reduction in O4 would raise weighted value, but no probability shift is evidentially specified |
| AstraZeneca full-estate RISE migration | O1/O3 | **Missing from prior table.** Full-estate migration is signed/announced, but contract economics are undisclosed. | Confirms O1 mechanism; material AI/BDC consumption would condition O3 |
| Max Success Plan reseller distribution | O1/O3 | **Absent.** Now available through Cloud Choice and reseller partners; MSP remains in pilot. | Could improve adoption and attach, but no bookings, margin or renewal data support a model change |
| SAP–NTT Sovereign Cloud cooperation | O1/O3 | **Missing.** Primary release states an intention to cooperate but gives no binding economics. | Could broaden regulated-industry distribution while increasing delivery cost; no quantitative adoption |
| Reltio, Dremio, Prior Labs and TechWolf | O3 | Already weighed. Product capability exists; disclosed acquired-company contribution remains initially loss-making or terms are unavailable. | Material paid adoption would support O3; acquisition announcements alone do not |

## Bridge

| Outside method | Convention changed, one at a time | Per-share effect | Not recomputable |
|---|---|---|---|
| Morningstar €265 fair value | Explicit Stage I horizon: run already uses 10 years, within Morningstar’s five-to-ten-year range | **€0** | — |
| Morningstar €265 fair value | Isolated Stage III convention: set terminal RONIC equal to `r` immediately at year 10 | O1 **–€15.842342**; O2 **–€4.114659**; O3 **–€30.823269**; O4 **–€0.000445**; weighted **–€14.022799**, diagnostic | Not Morningstar’s full method because it omits its intervening Stage II |
| Morningstar €265 fair value | FCFF discounted at SAP-specific WACC | — | SAP-specific WACC and FCFF forecast unavailable |
| Morningstar €265 fair value | Wide-moat Stage II fade | — | SAP-specific fade length, EBI growth, investment rate and RONIC path unavailable |
| Morningstar €265 fair value | Share count and hidden assets/liabilities | — | SAP-specific inputs unavailable |
| FinanceCharts $323.59 ADR value | Discount rate only: 9.56% → 7.00% | O1 **+€111.100358**; O2 **+€52.606582**; O3 **+€198.863331**; O4 **+€9.743284**; weighted **+€102.138541**, diagnostic | Its starting cash flow and terminal basis remain different |
| FinanceCharts $323.59 ADR value | Explicit horizon: ten years | **€0** | — |
| FinanceCharts $323.59 ADR value | 19.23 historical exit multiple | — | Not comparable to policy owner cash without simultaneously changing cash-flow, debt and currency conventions |
| FinanceCharts $323.59 ADR value | 11.76% historical FCF growth | — | Starting FCF definition, currency conversion and reinvestment path are not aligned |

## Outcome table

The corrected probability-weighted scenario value is **€154.49 per share**.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Suite migration compounding | 47% | **€170.52** |
| O2 | Migration deferral | 25% | **€100.92** |
| O3 | AI platform breakout | 18% | **€250.71** |
| O4 | Agent disintermediation | 10% | **€39.91** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| **C1** | **O1** | **47% → 47%** | O1 **€169.24 → €170.52**; probability-weighted value **€153.89 → €154.49** |