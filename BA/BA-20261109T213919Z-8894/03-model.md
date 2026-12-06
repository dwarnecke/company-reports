**Constants —** `r = 0.0486 + 0.0441 = 0.0927` (9.27%): U.S. Treasury nominal 10-year par yield 4.86% on November 6, 2026 ([Daily Treasury Par Yield Curve Rates, row 11/06/2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)); Damodaran implied U.S. ERP 4.41% on November 1, 2026, trailing 12 months with adjusted payout ([Equity Risk Premiums](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), “Implied ERP on November 1, 2026”); valuation date November 9, 2026; diluted shares 829.349940m; excess assets $12,688m; `L = $45,920m debt / $39,794m invested capital = 1.1539428054480575`; schedules are USD millions except shares, rates and per-share values.

# Boeing (NYSE: BA) — Model stage

## Result

The probability-weighted scenario value is **$85.66 per diluted share**. This is a scenario value, not a statistical expectation or market-price target. No market quote, analyst estimate, consensus forecast or reverse DCF entered the assumptions.

No new evidence contradicted a weigh-stage outcome or probability, so all six outcomes and their probabilities are unchanged. O5 and O6 both round to $130.10: O6’s greater revenue is offset by materially greater capex, working capital and debt-funded reinvestment.

The calculation is reproducible in [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/BA/BA-20261109T213919Z-8894/workings/03-model-dcf.ps1). Its decimal test returned `7 / 4 = 1.75`; discount factors were built by repeated decimal multiplication.

## Evidence and conventions

Sources were retrieved November 9, 2026, through 16:25 CST.

- Boeing’s [September 30, 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm): financial statements pp. 2–4; income taxes Note 5; inventory Note 7; debt Note 13; preferred stock Note 16; segment MD&A pp. 35–48.
- Boeing’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/12927/000162828026004357/ba-20251231.htm): consolidated statements; debt Note 17; segment and program-accounting tables; interest and debt expense.
- Boeing’s [2024 annual report](https://www.sec.gov/Archives/edgar/data/12927/000119312525049918/d844315dars.pdf), [2023 10-K](https://www.sec.gov/Archives/edgar/data/12927/000001292724000010/ba-20231231.htm), [2022 10-K](https://www.sec.gov/Archives/edgar/data/12927/000001292723000007/ba-20221231.htm) and [2021 10-K](https://www.sec.gov/Archives/edgar/data/12927/000001292722000010/ba-20211231.htm): consolidated statements, cash flows and segment history.
- Boeing’s [Q3 2026 earnings presentation](https://s2.q4cdn.com/661678649/files/doc_financials/2026/q3/Presentation.pdf): segment performance pp. 5–7, liquidity p. 8 and cash-flow targets p. 11.
- Boeing’s [June 30, 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/12927/000162828026050038/ba-20260630.htm): six-month D&A and capex tables, used to derive Q3-only D&A.
- Boeing’s [Q3 earnings release](https://investors.boeing.com/investors/news/press-release-details/2026/Boeing-Reports-Third-Quarter-Results/default.aspx): Q3 consolidated and segment tables, cash flow, deliveries and backlog.
- FAA’s [restoration of certificate authority](https://www.faa.gov/newsroom/after-months-safety-review-faa-allows-boeing-resume-issuing-certificates-new-airplanes) and [737-10 certification](https://www.faa.gov/newsroom/federal-aviation-administration-issues-certification-boeing-737-max-10): continuing oversight and certification status.
- U.S. Air Force [F-47 EMD award](https://www.acc.af.mil/News/Article-Display/Article/4131605/air-force-awards-contract-for-next-generation-air-dominance-ngad-platform-f-47/) and Boeing’s [F/A-XX selection announcement](https://investors.boeing.com/investors/news/press-release-details/2026/U-S--Navy-Selects-Boeing-for-FA-XX-Program/default.aspx): new-defense-franchise evidence.

“Fact” means directly reported; “derived” means reproduced arithmetic from reported inputs; “judgment” means a forecast or recovery assumption.

## Starting balance sheet and financing

The operating balance sheet is derived from the September 30, 2026 filing:

- Assets: $170,739m.
- Less excess financial assets: $12,688m.
- Less non-debt operating liabilities: accounts payable $15,288m + accrued liabilities $26,441m + advances $67,502m + held-for-sale liabilities $161m + deferred tax $310m + retiree health $1,995m + pension $4,018m + other long-term liabilities $2,542m = $118,257m.
- Invested capital: `170,739 − 12,688 − 118,257 = $39,794m`.
- Initial operating NWC: receivables, unbilled receivables, inventory, other current assets and held-for-sale assets less payables, accruals, advances and held-for-sale liabilities = **negative $834m**.
- Net PP&E: $16,685m.
- Other operating capital: `39,794 − (−834) − 16,685 = $23,943m`.
- Debt: $45,920m, producing `L = 115.394%`.

`L` above 100% is not a target capital structure. It results from Boeing’s customer advances and thin book equity reducing net operating capital below debt. Customer advances remain an operating liability, not debt. For O2–O6, every period’s net borrowing equals `L × (capex − D&A + working-capital investment + other reinvestment)`, as required. Negative owner cash represents owner funding discounted at `r`, with no extra shares.

Boeing reported $10bn of undrawn revolvers, covenant compliance and investment-grade ratings; the facilities expire from August 2027 through May 2030. Existing maturities are assumed refinanced at 5.15%–5.50%, based on 2025 interest expense and Boeing’s disclosed fixed-rate debt portfolio. A financing failure instead belongs to O1. ([2026 10-Q](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm), Note 13 and Liquidity and Capital Resources.)

## Historical anchors

| Year | Operating margin | D&A / revenue | Capex / revenue | WC investment / revenue | SBC / revenue |
|---|---:|---:|---:|---:|---:|
| 2021 | (4.608%) | 3.442% | 1.573% | 11.202% | 1.337% |
| 2022 | (5.283%) | 2.971% | 1.835% | (6.214%) | 1.088% |
| 2023 | (0.994%) | 2.392% | 1.963% | (5.256%) | 0.887% |
| 2024 | (16.097%) | 2.760% | 3.353% | 13.182% | 0.612% |
| 2025 reported | 4.785% | 2.183% | 3.289% | 1.120% | 0.476% |
| 2025 excluding Digital Aviation gain | (5.907%) | 2.183% | 3.289% | 1.120% | 0.476% |

Working capital is unusually volatile because inventory and customer advances move ahead of deliveries. SBC remains expensed in net income and is never added back.

The segment anchors are BCA negative 5.0%, BDS 3.1% reported and approximately 2.0% excluding its $252m disposition gain, and BGS 18.2% for 9M 2026. Q3 BGS margin was 18.3%. ([2026 10-Q](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm), segment MD&A pp. 35–47.)

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Commercial revenue | `737 deliveries × unit revenue + 787 deliveries × unit revenue + other widebody deliveries × unit revenue` | P1 unit-revenue judgments: $50m, $125m and $145m; each grows 1.5% annually | O2–O6 | 2025 BCA revenue/delivery was $69.157m and 9M26 was $66.682m, but these are not prices. The lower model amounts separate aircraft families and exclude BDS/BGS. |
| Delivery volumes | Delivered units | Outcome schedules | O2–O6 | Filing reported 9M26 deliveries of 367 737s, 62 787s and 46 other aircraft; production was targeting stable 47/month on 737 and eight/month on 787. |
| BDS revenue | Contract volume and funded program workload | $25.0bn–$52.0bn annual schedule range | O2–O6 | 9M26 revenue $23.017bn; backlog $100.505bn. Contract timing remains uncertain. |
| BGS revenue | Installed-fleet services volume | $18.5bn–$32.5bn annual schedule range | O2–O6 | 9M26 revenue $16.288bn; backlog $32.725bn. |
| Segment margins | GAAP operating margin before central burden | Outcome schedules | O2–O6 | Anchored to five-year history and 9M26 results. BCA recovery varies by industrial path; BGS fades from about 18%; BDS varies with legacy/new-program execution. |
| Corporate burden | Unallocated items and centrally borne R&D as percent of revenue | 1.5%–4.0% | O2–O6 | Q3 unallocated expense less FAS/CAS adjustment was approximately 1.9% of revenue. O6 is higher during platform investment. |
| D&A | D&A / revenue | P1 $2.4bn; thereafter mainly 2.35%–2.40% | O2–O6 | Five-year range 2.18%–3.44%; Q3 annualized $2.336bn. |
| Capex | Cash PP&E additions | Outcome schedules; terminal 3.4%–4.0% revenue | O2–O6 | Management guided approximately $5bn in 2027 and $4bn in 2028–29; longer-run management target was 3%–4% of revenue. |
| Working capital | Cash investment; positive is a use | Outcome schedules | O2–O6 | Derived from historical cash-flow statements and production/deferred-inventory mechanism. Highest uses occur during disruption or platform ramps. |
| Other reinvestment | Reinvestment outside capex and WC | Zero | O2–O6 | R&D is already expensed in net income; facilities/tooling are in capex; customer advances are in WC. A separate subtraction would double count. |
| Other income | Non-operating income | Zero | O2–O6 | Conservative judgment because the filing does not cleanly separate earnings on the excess-asset pool. Zero prevents double counting separately valued assets. |
| Interest | Rate on opening debt | 5.15% P1, rising to 5.50% | O2–O6 | 2025 interest and debt expense was $2.771bn on roughly $54bn debt; most debt is fixed-rate. |
| Tax | Modeled tax rate on positive pretax income | 5.7%, 0%, 5%, 10%, 15%, then 21% | O2–O6 | Q3 effective rate 5.7%; $9.754bn deferred-tax valuation allowance at year-end 2025; management expected cash taxes only in the early 2030s. |
| Preferred dividend | Reduction from shareholder income to common income | $345m in P1; zero thereafter | O2–O6 | 6% on $5.750bn liquidation preference until mandatory conversion October 15, 2027. The diluted share count already includes if-converted dilution. |
| Terminal growth | Nominal perpetual growth | 3.0% | O2–O6 | Judgment below the commercial traffic-growth outlook and within two points of each P10 revenue-growth rate. |
| Shares | Diluted common shares | 829.349940m constant | All | Latest cover shares plus 36.9m potential shares; no buyback accretion. |
| Excess assets | Financial assets above operating cash | $12,688m | O2–O6 | Cash above an $8bn minimum plus time deposits and AFS debt securities; restricted cash excluded. |
| O1 recovery | Current-common liquidation recovery | Zero; unfloored negative $90.47/share | O1 | Judgment using explicit asset haircuts and priority claims below. |

## Period 1 construction and comparison

P1 is November 10, 2026–November 9, 2027. It approximates 52 days of calendar 2026 and 313 days of 2027. The only directly comparable dollar guidance among the required rows is capex:

`($4,000m × 52 + $5,000m × 313) / 365 = $4,857.534m`.

Q3 annualized run rates are:

- Revenue: `$24,188m × 4 = $96,752m`.
- Operating margin excluding the $252m BDS sale gain: `($354m − $252m) / $24,188m = 0.422%`.
- Capex: `$1,032m × 4 = $4,128m`.
- D&A: `(9M26 $1,753m − 6M26 $1,169m) × 4 = $2,336m`.
- Tax rate: 5.7%.

Management’s operating targets were stable 737 production at 47/month during 2027, 787 production at eight before later increases, and first 777-9 delivery during 2027. It gave no P1 revenue, GAAP margin, D&A or tax-dollar guidance. The Avolon order had no P1 delivery schedule. ([2026 10-Q](https://www.sec.gov/Archives/edgar/data/12927/000162828026067508/ba-20260930.htm), BCA Program Highlights pp. 42–44.)

| Line | O1 reference | O2 | O3 | O4 | O5 | O6 | Guidance | Q3 annualized |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Revenue | 72,175 | 72,175 | 90,100 | 99,500 | 102,425 | 103,125 | None | 96,752 |
| Operating margin | (2.945%) | (2.945%) | (0.467%) | 0.782% | 1.590% | 1.945% | None | 0.422% adjusted |
| Capex | 5,000 | 5,000 | 5,000 | 4,900 | 4,858 | 5,000 | 4,858 blended | 4,128 |
| D&A | 2,400 | 2,400 | 2,400 | 2,400 | 2,400 | 2,400 | None | 2,336 |
| Tax-rate assumption | 5.7% | 5.7% | 5.7% | 5.7% | 5.7% | 5.7% | None | 5.7% |

Justifications for material differences:

- O1/O2 revenue is 25.4% below the run rate because the representative path contains a twelve-month delivery and ODA interruption.
- O3 revenue is 6.9% below the run rate; O4–O6 are within 7%.
- O2, O3 and O6 capex is 2.9% above blended guidance and 21.1% above the Q3 run rate. O2 assumes regulatory remediation; O3 assumes supplier/factory stabilization spending; O6 begins defense-platform capacity investment. O4 and O5 are effectively at guidance.
- Margin changes reflect the outcome mechanisms and segment mix: BGS stays profitable while BCA and BDS differ by industrial and program execution.
- D&A is 2.7% above the Q3 run rate, within the 10% threshold.
- Modeled tax expense is zero where pretax income is negative despite the 5.7% rate assumption.

The September 30 balance sheet is used as the valuation-date proxy. Unreported October 1–November 9 cash generation or spending is not estimated and is excluded from P1, which begins November 10. This avoids counting pre-valuation cash as a future receipt but leaves a 40-day balance-sheet timing limitation.

Common discount factors are:

| P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.915164 | 0.837526 | 0.766474 | 0.701449 | 0.641941 | 0.587482 | 0.537642 | 0.492031 | 0.450289 | 0.412089 |

# Outcome schedules

## O1 — Capital reset

### Mechanism and value

The representative path assumes the current common claim is reset at the end of P2. There are no pre-event common dividends or buybacks, and current common receives zero recovery.

The P1 operating reference equals O2’s disruption path, but it is not used as a going-concern DCF. The liquidation calculation is:

| Asset pool | Reported amount | Recovery judgment | Proceeds |
|---|---:|---:|---:|
| Cash and investments | 20,714 | 100% | 20,714.0 |
| Receivables and unbilled receivables | 14,248 | 80% | 11,398.4 |
| Inventory | 90,948 | 60% | 54,568.8 |
| PP&E | 16,685 | 60% | 10,011.0 |
| Other identified assets | 6,413 | 50% | 3,206.5 |
| **Total proceeds** |  |  | **99,898.7** |

| Priority claim | Amount |
|---|---:|
| Debt | 45,920 |
| Accounts payable and accrued liabilities | 41,729 |
| Customer advances | 67,502 |
| Other non-debt operating liabilities | 9,026 |
| Preferred liquidation preference | 5,750 |
| Process and wind-down costs, judgment | 5,000 |
| **Total claims** | **174,927** |

Unfloored common equity is `99,898.7 − 174,927 = −$75,028.3m`, or **negative $90.47/share**. Limited liability floors reported value at **$0.00/share**.

### Partition tests

| Period end | Capital-reset test | Assigned O1 | Current-common receipt |
|---|---:|---:|---:|
| P1 2027-11-09 | 0 | 0 | 0 |
| P2 2028-11-09 | 1 | 1 | 0 |
| P3 2029-11-09 | 1 | 1 | 0 |
| P4 2030-11-09 | 1 | 1 | 0 |
| P5 2031-11-09 | 1 | 1 | 0 |
| P6 2032-11-09 | 1 | 1 | 0 |
| P7 2033-11-09 | 1 | 1 | 0 |
| P8 2034-11-09 | 1 | 1 | 0 |
| P9 2035-11-09 | 1 | 1 | 0 |
| P10 2036-11-09 | 1 | 1 | 0 |

## O2 — Regulatory rupture

The representative path has a Boeing-caused event producing twelve months of global delivery interruption and ODA suspension. Commercial deliveries remain structurally lower thereafter. Regulatory standing—the research-stage moat—is lost; installed-fleet and scale benefits remain but cannot offset the early cash burn.

### Revenue and income schedule

Other income is zero. P1 common income includes the $345m preferred dividend; later periods do not.

| P | End | 737 | 787 | Other | BCA rev. | BDS rev. | BGS rev. | Total rev. | Op. income | Op. margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 300 | 50 | 25 | 24,875.0 | 27,000 | 20,500 | 72,175.0 | (2,125.6) | (2.945%) | 2,364.9 | 0.0 | (4,835.5) |
| 2 | 2028-11-09 | 280 | 40 | 25 | 22,964.4 | 26,000 | 19,000 | 67,764.4 | (3,097.7) | (4.571%) | 2,723.9 | 0.0 | (5,821.6) |
| 3 | 2029-11-09 | 300 | 45 | 25 | 24,983.0 | 25,000 | 18,500 | 68,283.0 | (1,731.7) | (2.536%) | 3,047.4 | 0.0 | (4,779.1) |
| 4 | 2030-11-09 | 320 | 50 | 27 | 27,360.2 | 25,000 | 18,500 | 70,660.2 | (474.0) | (0.671%) | 3,027.2 | 0.0 | (3,501.2) |
| 5 | 2031-11-09 | 330 | 55 | 28 | 29,118.5 | 25,500 | 18,800 | 73,218.5 | 679.3 | 0.928% | 3,007.5 | 0.0 | (2,328.2) |
| 6 | 2032-11-09 | 340 | 60 | 29 | 30,923.4 | 26,000 | 19,000 | 75,723.4 | 1,811.3 | 2.392% | 3,063.2 | 0.0 | (1,251.8) |
| 7 | 2033-11-09 | 345 | 62 | 30 | 32,092.6 | 26,500 | 19,300 | 77,692.6 | 2,666.1 | 3.432% | 3,165.9 | 0.0 | (499.8) |
| 8 | 2034-11-09 | 350 | 65 | 30 | 33,267.6 | 27,000 | 19,600 | 79,667.6 | 3,109.0 | 3.902% | 3,267.0 | 0.0 | (158.0) |
| 9 | 2035-11-09 | 350 | 65 | 30 | 33,766.6 | 27,500 | 20,000 | 81,066.6 | 3,591.1 | 4.430% | 3,332.9 | 54.2 | 204.0 |
| 10 | 2036-11-09 | 350 | 65 | 30 | 34,273.1 | 28,000 | 20,400 | 82,473.1 | 3,832.3 | 4.647% | 3,393.5 | 92.2 | 346.7 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Other reinv. | Net inv. | Net borrowing | Owner cash | OC margin | End NWC | End PP&E | End IC | End debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,400.0 | 5,000 | 3,000 | 0 | 5,600.0 | 6,462.1 | (3,973.4) | (5.505%) | 2,166 | 19,285.0 | 45,394.0 | 52,382.1 | (3,636.3) |
| 2 | 1,592.5 | 4,500 | 2,000 | 0 | 4,907.5 | 5,663.0 | (5,066.1) | (7.476%) | 4,166 | 22,192.5 | 50,301.5 | 58,045.1 | (4,243.0) |
| 3 | 1,604.6 | 3,800 | (3,000) | 0 | (804.6) | (928.5) | (4,903.0) | (7.180%) | 1,166 | 24,387.9 | 49,496.9 | 57,116.6 | (3,758.0) |
| 4 | 1,681.7 | 3,400 | (2,500) | 0 | (781.7) | (902.1) | (3,621.5) | (5.125%) | (1,334) | 26,106.2 | 48,715.2 | 56,214.5 | (2,540.3) |
| 5 | 1,757.2 | 3,200 | (1,000) | 0 | 442.8 | 510.9 | (2,260.1) | (3.087%) | (2,334) | 27,548.9 | 49,157.9 | 56,725.4 | (1,450.8) |
| 6 | 1,817.4 | 3,000 | 0 | 0 | 1,182.6 | 1,364.7 | (1,069.8) | (1.413%) | (2,334) | 28,731.6 | 50,340.6 | 58,090.1 | (628.5) |
| 7 | 1,864.6 | 2,900 | 100 | 0 | 1,135.4 | 1,310.2 | (325.0) | (0.418%) | (2,234) | 29,766.9 | 51,475.9 | 59,400.3 | (174.7) |
| 8 | 1,912.0 | 2,850 | 100 | 0 | 1,038.0 | 1,197.8 | 1.8 | 0.002% | (2,134) | 30,704.9 | 52,513.9 | 60,598.1 | 0.9 |
| 9 | 1,945.6 | 2,800 | 100 | 0 | 954.4 | 1,101.3 | 350.9 | 0.433% | (2,034) | 31,559.3 | 53,468.3 | 61,699.4 | 158.0 |
| 10 | 1,979.4 | 2,800 | 100 | 0 | 920.6 | 1,062.4 | 488.4 | 0.592% | (1,934) | 32,380.0 | 54,389.0 | 62,761.8 | 201.3 |

P10 bridge: `346.7 + 1,979.4 − 2,800 − 100 − 0 + 1,062.4 = $488.4m`.

### Partition tests

The O1 flag is zero throughout. The regulatory pass remains one after the first qualifying event because the partition uses full history. Lower-priority factory-stall conditions also occur, but O2 overrides them. All 777X milestones, deferred-production-source flags and renewal tests are zero.

| P | Reg interruption / ODA months | O2 pass | 737 / 787 tested rate or cap | O3 pass | Cum. charges | O4 pass | O6 pass | Assigned O2 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12 / 12 | 1 | 25 / 4 | 0 | 500 | 0 | 0 | 1 |
| 2 | 12 / 12 | 1 | 24 / 4 | 1 | 800 | 0 | 0 | 1 |
| 3 | 6 / 6 | 1 | 28 / 5 | 1 | 1,000 | 0 | 0 | 1 |
| 4 | 0 / 0 | 1 | 32 / 6 | 1 | 1,000 | 0 | 0 | 1 |
| 5 | 0 / 0 | 1 | 35 / 6 | 1 | 1,000 | 0 | 0 | 1 |
| 6 | 0 / 0 | 1 | 38 / 7 | 1 | 1,000 | 0 | 0 | 1 |
| 7 | 0 / 0 | 1 | 40 / 7 | 1 | 1,000 | 0 | 0 | 1 |
| 8 | 0 / 0 | 1 | 42 / 7 | 1 | 1,000 | 0 | 0 | 1 |
| 9 | 0 / 0 | 1 | 42 / 7 | 1 | 1,000 | 0 | 0 | 1 |
| 10 | 0 / 0 | 1 | 42 / 7 | 1 | 1,000 | 0 | 0 | 1 |

**Overlap finding:** O2’s forecast also satisfies O3’s factory thresholds. Under the partition order it remains O2 because the regulatory event is tested first.

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 84,947.3 |
| Operating margin | 4.647% |
| Common NI | 391.4 |
| D&A | 2,038.7 |
| Capex | 2,973.2 |
| WC investment | 247.4 |
| Net reinvestment | 1,181.8 |
| Net borrowing | 1,363.8 |
| Owner cash | 573.3 |
| Terminal value | 9,143.4 |
| Reinvestment rate | 37.899% |
| Implied return on new capital | 7.916% |
| Balance-sheet operating return | 5.614% |

Explicit-period PV is negative $16,071.5m; terminal PV is $3,767.9m; excess assets are $12,688m. Equity value is $384.4m, or **$0.46/share**. With net borrowing set to zero, the equity floor binds at **$0.00/share**.

Rate sensitivity is **$1.37 / $0.46 / $0.00** at `r − 100bp / r / r + 100bp`. Holding P8 ratios and 2.542% growth indefinitely produces a floored **$0.00/share**.

## O3 — Factory stall

Regulatory permission remains, but suppliers and internal flow cause two consecutive period-end rate failures. A later recurrence also appears in P5–P6. Both deferred-production balances become cash sources by P4, but the already-triggered two-period test remains controlling.

### Revenue and income schedule

| P | End | 737 | 787 | Other | BCA rev. | BDS rev. | BGS rev. | Total rev. | Op. income | Op. margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 440 | 80 | 40 | 37,800.0 | 31,000 | 21,500 | 90,100.0 | (421.2) | (0.467%) | 2,364.9 | 0.0 | (3,131.1) |
| 2 | 2028-11-09 | 420 | 75 | 38 | 36,423.3 | 31,000 | 21,000 | 88,223.3 | (928.2) | (1.052%) | 2,693.9 | 0.0 | (3,622.1) |
| 3 | 2029-11-09 | 460 | 90 | 40 | 41,260.5 | 31,000 | 21,500 | 93,560.5 | 867.2 | 0.927% | 3,036.4 | 0.0 | (2,169.2) |
| 4 | 2030-11-09 | 500 | 100 | 42 | 45,581.1 | 31,500 | 22,000 | 98,881.1 | 2,625.2 | 2.655% | 3,267.2 | 0.0 | (642.1) |
| 5 | 2031-11-09 | 430 | 75 | 38 | 38,617.7 | 32,000 | 22,500 | 92,917.7 | 1,929.0 | 2.076% | 3,257.7 | 0.0 | (1,328.7) |
| 6 | 2032-11-09 | 450 | 80 | 40 | 41,260.0 | 32,500 | 23,000 | 96,560.0 | 2,366.0 | 2.450% | 3,535.6 | 0.0 | (1,169.6) |
| 7 | 2033-11-09 | 520 | 105 | 42 | 49,440.0 | 33,000 | 23,500 | 105,740.0 | 4,024.6 | 3.806% | 3,768.4 | 53.8 | 202.4 |
| 8 | 2034-11-09 | 540 | 110 | 43 | 52,146.1 | 33,500 | 24,000 | 109,446.1 | 4,979.2 | 4.549% | 3,730.8 | 262.2 | 986.2 |
| 9 | 2035-11-09 | 550 | 115 | 44 | 54,358.9 | 33,800 | 24,500 | 112,458.9 | 5,733.3 | 5.098% | 3,745.0 | 417.5 | 1,570.8 |
| 10 | 2036-11-09 | 560 | 115 | 45 | 55,911.8 | 33,500 | 24,500 | 113,711.8 | 6,029.7 | 5.303% | 3,827.5 | 462.4 | 1,739.7 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Net inv. | Net borrowing | Owner cash | OC margin | End NWC | End PP&E | End IC | End debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,400.0 | 5,000 | 2,500 | 5,100.0 | 5,885.1 | (2,346.0) | (2.604%) | 1,666 | 19,285.0 | 44,894.0 | 51,805.1 | (2,146.9) |
| 2 | 2,073.2 | 4,800 | 2,500 | 5,226.8 | 6,031.4 | (2,817.5) | (3.194%) | 4,166 | 22,011.8 | 50,120.8 | 57,836.5 | (2,359.7) |
| 3 | 2,198.7 | 4,500 | 1,000 | 3,301.3 | 3,809.5 | (1,661.0) | (1.775%) | 5,166 | 24,313.1 | 53,422.1 | 61,646.0 | (1,273.1) |
| 4 | 2,353.4 | 4,200 | (2,500) | (653.4) | (754.0) | (742.6) | (0.751%) | 2,666 | 26,159.7 | 52,768.7 | 60,892.1 | (520.9) |
| 5 | 2,230.0 | 4,200 | 2,000 | 3,970.0 | 4,581.1 | (717.6) | (0.772%) | 4,666 | 28,129.7 | 56,738.7 | 65,473.2 | (460.6) |
| 6 | 2,317.4 | 4,000 | 1,500 | 3,182.6 | 3,672.5 | (679.6) | (0.704%) | 6,166 | 29,812.2 | 59,921.2 | 69,145.7 | (399.3) |
| 7 | 2,537.8 | 3,900 | (2,500) | (1,137.8) | (1,312.9) | 27.2 | 0.026% | 3,666 | 31,174.5 | 58,783.5 | 67,832.8 | 14.6 |
| 8 | 2,626.7 | 3,850 | (1,000) | 223.3 | 257.7 | 1,020.6 | 0.933% | 2,666 | 32,397.8 | 59,006.8 | 68,090.4 | 502.2 |
| 9 | 2,699.0 | 3,800 | 200 | 1,301.0 | 1,501.3 | 1,771.1 | 1.575% | 2,866 | 33,498.8 | 60,307.8 | 69,591.7 | 797.5 |
| 10 | 2,729.1 | 3,800 | 200 | 1,270.9 | 1,466.6 | 1,935.3 | 1.702% | 3,066 | 34,569.7 | 61,578.7 | 71,058.3 | 797.5 |

Other reinvestment is zero in every period. P10 bridge: `1,739.7 + 2,729.1 − 3,800 − 200 + 1,466.6 = $1,935.3m`.

### Partition tests

Reset, regulatory, O4 and O6 pass flags remain zero. The 777X certificate and first delivery are forecast by P2 and positive program cash by P3.

| P | 737 / 787 rate | Both deferred sources | O3 pass | Cum. charges | 777 cert / delivery / positive cash | Assigned O3 |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 40 / 7 | 0 | 0 | 300 | 0 / 0 / 0 | 0 |
| 2 | 42 / 7 | 0 | 1 | 500 | 1 / 1 / 0 | 1 |
| 3 | 46 / 8 | 0 | 1 | 700 | 1 / 1 / 1 | 1 |
| 4 | 47 / 8 | 1 | 1 | 900 | 1 / 1 / 1 | 1 |
| 5 | 43 / 7 | 0 | 1 | 1,100 | 1 / 1 / 1 | 1 |
| 6 | 45 / 7 | 0 | 1 | 1,300 | 1 / 1 / 1 | 1 |
| 7 | 47 / 8 | 1 | 1 | 1,500 | 1 / 1 / 1 | 1 |
| 8 | 48 / 8 | 1 | 1 | 1,700 | 1 / 1 / 1 | 1 |
| 9 | 48 / 8 | 1 | 1 | 1,900 | 1 / 1 / 1 | 1 |
| 10 | 48 / 8 | 1 | 1 | 2,100 | 1 / 1 / 1 | 1 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 117,123.1 |
| Operating margin | 5.303% |
| Common NI | 1,818.9 |
| D&A | 2,811.0 |
| Capex | 4,216.4 |
| WC investment | 341.1 |
| Net reinvestment | 1,746.6 |
| Net borrowing | 2,015.5 |
| Owner cash | 2,087.7 |
| Terminal value | 33,297.1 |
| Reinvestment rate | 35.599% |
| Implied return on new capital | 8.427% |
| Balance-sheet operating return | 7.816% |

Explicit PV is negative $5,048.8m; terminal PV $13,721.4m; excess assets $12,688m. Equity value is $21,360.6m, or **$25.76/share**. With net borrowing zero, value is **$1.17/share**.

Rate sensitivity: **$30.82 / $25.76 / $22.22**. P8-ratio sensitivity using 3.505% growth: **$19.48/share**.

## O4 — Legacy cost trap

Commercial factories recover, but post-valuation legacy charges exceed $3bn by P3, 777X misses all three P3 milestones, and BDS remains below 5% after P6 because of legacy losses.

### Revenue and income schedule

| P | End | 737 | 787 | Other | BCA rev. | BDS rev. | BGS rev. | Total rev. | Op. income | Op. margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 530 | 95 | 45 | 44,900.0 | 32,500 | 22,300 | 99,500.0 | 778.5 | 0.782% | 2,364.9 | 0.0 | (1,931.4) |
| 2 | 2028-11-09 | 580 | 110 | 45 | 50,014.1 | 33,000 | 23,000 | 105,814.1 | 3,013.7 | 2.848% | 2,687.9 | 0.0 | 325.9 |
| 3 | 2029-11-09 | 610 | 120 | 45 | 53,597.5 | 33,500 | 23,600 | 110,497.5 | 5,096.5 | 4.612% | 2,859.9 | 111.8 | 2,124.7 |
| 4 | 2030-11-09 | 620 | 125 | 45 | 55,577.8 | 34,000 | 24,200 | 113,577.8 | 5,894.7 | 5.190% | 2,924.1 | 297.1 | 2,673.6 |
| 5 | 2031-11-09 | 630 | 130 | 45 | 57,605.5 | 34,500 | 24,800 | 116,705.5 | 6,623.6 | 5.675% | 2,945.3 | 551.7 | 3,126.6 |
| 6 | 2032-11-09 | 640 | 130 | 45 | 59,008.2 | 35,000 | 25,500 | 119,308.2 | 7,207.2 | 6.041% | 3,022.6 | 878.8 | 3,305.9 |
| 7 | 2033-11-09 | 645 | 130 | 45 | 60,166.7 | 35,500 | 26,200 | 121,666.7 | 7,677.7 | 6.310% | 3,128.3 | 955.4 | 3,594.0 |
| 8 | 2034-11-09 | 650 | 130 | 45 | 61,346.7 | 36,000 | 26,800 | 123,946.7 | 7,894.7 | 6.369% | 3,244.6 | 976.5 | 3,673.5 |
| 9 | 2035-11-09 | 650 | 130 | 45 | 62,266.9 | 36,500 | 27,400 | 125,966.9 | 7,975.5 | 6.331% | 3,328.7 | 975.8 | 3,671.0 |
| 10 | 2036-11-09 | 650 | 130 | 45 | 63,200.9 | 37,000 | 28,000 | 128,000.9 | 8,124.0 | 6.347% | 3,409.8 | 990.0 | 3,724.3 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Net inv. | Net borrowing | Owner cash | OC margin | End NWC | End PP&E | End IC | End debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,400.0 | 4,900 | 2,500 | 5,000.0 | 5,769.7 | (1,161.7) | (1.168%) | 1,666 | 19,185.0 | 44,794.0 | 51,689.7 | (1,063.1) |
| 2 | 2,486.6 | 4,400 | 500 | 2,413.4 | 2,784.9 | 697.4 | 0.659% | 2,166 | 21,098.4 | 47,207.4 | 54,474.6 | 584.1 |
| 3 | 2,596.7 | 4,200 | (1,000) | 603.3 | 696.2 | 2,217.6 | 2.007% | 1,166 | 22,701.7 | 47,810.7 | 55,170.8 | 1,699.7 |
| 4 | 2,703.2 | 4,100 | (1,500) | (103.2) | (119.0) | 2,657.7 | 2.340% | (334) | 24,098.5 | 47,707.5 | 55,051.8 | 1,864.3 |
| 5 | 2,800.9 | 4,100 | (500) | 799.1 | 922.1 | 3,249.6 | 2.784% | (834) | 25,397.6 | 48,506.6 | 55,973.8 | 2,086.0 |
| 6 | 2,863.4 | 4,100 | 0 | 1,236.6 | 1,427.0 | 3,496.2 | 2.930% | (834) | 26,634.2 | 49,743.2 | 57,400.8 | 2,054.0 |
| 7 | 2,920.0 | 4,100 | 200 | 1,380.0 | 1,592.4 | 3,806.4 | 3.129% | (634) | 27,814.2 | 51,123.2 | 58,993.2 | 2,046.5 |
| 8 | 2,974.7 | 4,100 | 200 | 1,325.3 | 1,529.3 | 3,877.5 | 3.128% | (434) | 28,939.5 | 52,448.5 | 60,522.5 | 1,907.9 |
| 9 | 3,023.2 | 4,100 | 200 | 1,276.8 | 1,473.3 | 3,867.5 | 3.070% | (234) | 30,016.3 | 53,725.3 | 61,995.9 | 1,741.5 |
| 10 | 3,072.0 | 4,100 | 200 | 1,228.0 | 1,417.0 | 3,913.3 | 3.057% | (34) | 31,044.2 | 54,953.2 | 63,412.9 | 1,612.6 |

Other reinvestment is zero. P10 bridge: `3,724.3 + 3,072 − 4,100 − 200 + 1,417 = $3,913.3m`.

### Partition tests

Reset, regulatory, factory-stall and renewal pass flags remain zero. Both deferred-production balances become cash sources by P4.

| P | 737 / 787 rate | Deferred sources | Cum. charges | 777 cert / delivery / cash | BDS annual margin | O4 pass | Assigned O4 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 45 / 8 | 0 | 1,200 | 0 / 0 / 0 | 2.0% | 0 | 0 |
| 2 | 49 / 9 | 0 | 2,400 | 0 / 0 / 0 | 3.0% | 0 | 0 |
| 3 | 52 / 10 | 0 | 3,400 | 0 / 0 / 0 | 4.0% | 1 | 1 |
| 4 | 52 / 10 | 1 | 3,800 | 1 / 1 / 0 | 4.0% | 1 | 1 |
| 5 | 53 / 11 | 1 | 4,200 | 1 / 1 / 1 | 4.0% | 1 | 1 |
| 6 | 53 / 11 | 1 | 4,500 | 1 / 1 / 1 | 4.0% | 1 | 1 |
| 7 | 54 / 11 | 1 | 4,800 | 1 / 1 / 1 | 4.0% | 1 | 1 |
| 8 | 54 / 11 | 1 | 5,100 | 1 / 1 / 1 | 4.0% | 1 | 1 |
| 9 | 54 / 11 | 1 | 5,400 | 1 / 1 / 1 | 4.0% | 1 | 1 |
| 10 | 54 / 11 | 1 | 5,700 | 1 / 1 / 1 | 4.0% | 1 | 1 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 131,840.9 |
| Operating margin | 6.347% |
| Common NI | 3,855.2 |
| D&A | 3,164.2 |
| Capex | 4,482.6 |
| WC investment | 384.0 |
| Net reinvestment | 1,702.4 |
| Net borrowing | 1,964.5 |
| Owner cash | 4,117.3 |
| Terminal value | 65,666.9 |
| Reinvestment rate | 25.753% |
| Implied return on new capital | 11.649% |
| Balance-sheet operating return | 11.811% |

Explicit PV is $14,533.4m; terminal PV $27,060.6m; excess assets $12,688m. Equity is $54,282.0m, or **$65.45/share**. Zero-net-borrow value is **$44.06/share**.

Rate sensitivity: **$76.49 / $65.45 / $57.48**. P8-ratio sensitivity using 1.874% growth: **$59.84/share**.

## O5 — Disciplined recovery

Existing franchises recover without qualifying renewal. Stable commercial rates, deferred-production release, improving BDS and durable BGS margins drive the path.

### Revenue and income schedule

| P | End | 737 | 787 | Other | BCA rev. | BDS rev. | BGS rev. | Total rev. | Op. income | Op. margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 550 | 100 | 45 | 46,525.0 | 33,500 | 22,600 | 102,425.0 | 1,628.8 | 1.590% | 2,364.9 | 0.0 | (1,081.1) |
| 2 | 2028-11-09 | 610 | 125 | 50 | 54,175.6 | 34,500 | 23,400 | 111,875.6 | 4,894.9 | 4.375% | 2,655.3 | 0.0 | 2,239.5 |
| 3 | 2029-11-09 | 650 | 140 | 52 | 59,279.1 | 35,500 | 24,200 | 118,779.1 | 8,259.7 | 6.954% | 2,812.4 | 272.4 | 5,175.0 |
| 4 | 2030-11-09 | 675 | 145 | 53 | 62,280.6 | 36,500 | 25,000 | 123,580.6 | 10,301.6 | 8.336% | 2,827.5 | 747.4 | 6,726.7 |
| 5 | 2031-11-09 | 690 | 150 | 54 | 64,828.1 | 37,500 | 25,800 | 127,928.1 | 11,555.2 | 9.033% | 2,808.4 | 1,312.0 | 7,434.8 |
| 6 | 2032-11-09 | 700 | 150 | 55 | 66,495.4 | 38,500 | 26,600 | 131,395.4 | 12,275.2 | 9.342% | 2,849.0 | 1,979.5 | 7,446.8 |
| 7 | 2033-11-09 | 705 | 150 | 55 | 67,766.1 | 39,500 | 27,400 | 134,466.1 | 12,913.4 | 9.603% | 2,953.7 | 2,091.5 | 7,868.1 |
| 8 | 2034-11-09 | 710 | 150 | 55 | 69,060.1 | 40,500 | 28,200 | 137,560.1 | 13,358.2 | 9.711% | 3,074.3 | 2,159.6 | 8,124.3 |
| 9 | 2035-11-09 | 715 | 150 | 55 | 70,377.6 | 41,500 | 29,000 | 140,677.6 | 13,739.1 | 9.766% | 3,169.4 | 2,219.6 | 8,350.1 |
| 10 | 2036-11-09 | 720 | 150 | 55 | 71,719.1 | 42,500 | 29,800 | 143,819.1 | 14,051.7 | 9.770% | 3,266.1 | 2,265.0 | 8,520.6 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Net inv. | Net borrowing | Owner cash | OC margin | End NWC | End PP&E | End IC | End debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,400.0 | 4,858 | 2,000 | 4,458.0 | 5,144.3 | (394.9) | (0.386%) | 1,166 | 19,143.0 | 44,252.0 | 51,064.3 | (361.4) |
| 2 | 2,629.1 | 4,300 | 500 | 2,170.9 | 2,505.1 | 2,573.7 | 2.301% | 1,666 | 20,813.9 | 46,422.9 | 53,569.4 | 2,155.6 |
| 3 | 2,791.3 | 4,100 | (1,500) | (191.3) | (220.8) | 5,145.5 | 4.332% | 166 | 22,122.6 | 46,231.6 | 53,348.6 | 3,943.9 |
| 4 | 2,941.2 | 4,200 | (2,000) | (741.2) | (855.3) | 6,612.6 | 5.351% | (1,834) | 23,381.4 | 45,490.4 | 52,493.3 | 4,638.4 |
| 5 | 3,070.3 | 4,300 | (1,000) | 229.7 | 265.1 | 7,470.2 | 5.839% | (2,834) | 24,611.1 | 45,720.1 | 52,758.4 | 4,795.4 |
| 6 | 3,153.5 | 4,400 | 0 | 1,246.5 | 1,438.4 | 7,638.7 | 5.813% | (2,834) | 25,857.6 | 46,966.6 | 54,196.8 | 4,487.6 |
| 7 | 3,227.2 | 4,500 | 200 | 1,472.8 | 1,699.5 | 8,094.9 | 6.020% | (2,634) | 27,130.4 | 48,439.4 | 55,896.3 | 4,352.1 |
| 8 | 3,301.4 | 4,600 | 200 | 1,498.6 | 1,729.2 | 8,355.0 | 6.074% | (2,434) | 28,429.0 | 49,938.0 | 57,625.6 | 4,110.9 |
| 9 | 3,376.3 | 4,700 | 200 | 1,523.7 | 1,758.3 | 8,584.6 | 6.102% | (2,234) | 29,752.7 | 51,461.7 | 59,383.9 | 3,865.6 |
| 10 | 3,451.7 | 4,800 | 200 | 1,548.3 | 1,786.7 | 8,759.0 | 6.090% | (2,034) | 31,101.1 | 53,010.1 | 61,170.6 | 3,609.5 |

Other reinvestment is zero. P10 bridge: `8,520.6 + 3,451.7 − 4,800 − 200 + 1,786.7 = $8,759.0m`.

### Partition tests

Reset, regulatory, factory and legacy-cost tests remain false. Both deferred balances become cash sources by P4; all 777X milestones are met by P3. The F-47/F/A-XX production test and commercial launch branch remain false, leaving O5 as the P10 residual.

| P | 737 / 787 rate | Deferred sources | Cum. charges | 777 cert / delivery / cash | BDS annual margin | O6 pass | Assigned O5 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 47 / 8 | 0 | 200 | 1 / 1 / 0 | 3.0% | 0 | 0 |
| 2 | 52 / 10 | 0 | 400 | 1 / 1 / 0 | 5.0% | 0 | 0 |
| 3 | 54 / 11 | 0 | 700 | 1 / 1 / 1 | 7.0% | 0 | 0 |
| 4 | 56 / 12 | 1 | 900 | 1 / 1 / 1 | 8.0% | 0 | 0 |
| 5 | 57 / 12 | 1 | 1,100 | 1 / 1 / 1 | 8.5% | 0 | 0 |
| 6 | 58 / 12 | 1 | 1,300 | 1 / 1 / 1 | 8.5% | 0 | 0 |
| 7 | 58 / 12 | 1 | 1,500 | 1 / 1 / 1 | 8.5% | 0 | 0 |
| 8 | 59 / 12 | 1 | 1,700 | 1 / 1 / 1 | 8.5% | 0 | 0 |
| 9 | 59 / 12 | 1 | 1,900 | 1 / 1 / 1 | 8.5% | 0 | 0 |
| 10 | 59 / 12 | 1 | 2,100 | 1 / 1 / 1 | 8.5% | 0 | 1 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 148,133.7 |
| Operating margin | 9.770% |
| Common NI | 8,776.0 |
| D&A | 3,555.2 |
| Capex | 5,036.5 |
| WC investment | 431.5 |
| Net reinvestment | 1,912.8 |
| Net borrowing | 2,207.3 |
| Owner cash | 9,070.5 |
| Terminal value | 144,664.8 |
| Reinvestment rate | 16.729% |
| Implied return on new capital | 17.933% |
| Balance-sheet operating return | 21.251% |

Explicit PV is $35,597.6m; terminal PV $59,614.7m; excess assets $12,688m. Equity is $107,900.3m, or **$130.10/share**. Zero-net-borrow value is **$107.80/share**.

Rate sensitivity: **$154.49 / $130.10 / $112.48**. P8-ratio sensitivity using 2.301% growth: **$121.50/share**.

## O6 — Franchise renewal

The representative path uses the defense branch: F-47 reaches funded production by P7 and the related defense portfolio sustains a 10% three-year margin by P10. The commercial-successor branch remains false. Higher central R&D and facilities burden and elevated capex prevent the value from automatically exceeding O5.

### Revenue and income schedule

| P | End | 737 | 787 | Other | BCA rev. | BDS rev. | BGS rev. | Total rev. | Op. income | Op. margin | Interest | Tax | Common NI |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 550 | 100 | 45 | 46,525.0 | 34,000 | 22,800 | 103,125.0 | 2,005.8 | 1.945% | 2,364.9 | 0.0 | (704.1) |
| 2 | 2028-11-09 | 620 | 125 | 50 | 54,683.1 | 36,000 | 23,800 | 114,283.1 | 5,023.4 | 4.396% | 2,663.9 | 0.0 | 2,359.6 |
| 3 | 2029-11-09 | 670 | 145 | 55 | 61,401.4 | 38,000 | 24,800 | 124,001.4 | 8,088.0 | 6.523% | 2,866.0 | 261.1 | 4,960.9 |
| 4 | 2030-11-09 | 700 | 150 | 60 | 65,302.6 | 40,000 | 26,000 | 131,102.6 | 9,571.1 | 7.300% | 2,947.5 | 662.4 | 5,961.3 |
| 5 | 2031-11-09 | 720 | 155 | 62 | 68,314.7 | 42,000 | 27,200 | 137,314.7 | 10,438.3 | 7.602% | 3,042.0 | 1,109.4 | 6,286.9 |
| 6 | 2032-11-09 | 735 | 160 | 64 | 71,133.1 | 44,000 | 28,400 | 143,333.1 | 10,536.3 | 7.351% | 3,270.1 | 1,525.9 | 5,740.3 |
| 7 | 2033-11-09 | 745 | 160 | 66 | 73,063.9 | 46,000 | 29,600 | 148,463.9 | 11,295.8 | 7.608% | 3,587.1 | 1,618.8 | 6,089.9 |
| 8 | 2034-11-09 | 750 | 160 | 68 | 74,759.2 | 48,000 | 30,600 | 153,159.2 | 12,797.1 | 8.355% | 3,946.1 | 1,858.7 | 6,992.3 |
| 9 | 2035-11-09 | 755 | 160 | 69 | 76,325.5 | 50,000 | 31,600 | 157,725.5 | 14,273.0 | 9.049% | 4,233.2 | 2,108.4 | 7,931.5 |
| 10 | 2036-11-09 | 760 | 160 | 70 | 77,922.0 | 52,000 | 32,500 | 162,222.0 | 15,403.4 | 9.495% | 4,469.0 | 2,296.2 | 8,638.2 |

### Owner cash and operating balance sheet

| P | D&A | Capex | WC inv. | Net inv. | Net borrowing | Owner cash | OC margin | End NWC | End PP&E | End IC | End debt | PV owner cash |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,400.0 | 5,000 | 2,000 | 4,600.0 | 5,308.1 | 4.0 | 0.004% | 1,166 | 19,285.0 | 44,394.0 | 51,228.1 | 3.7 |
| 2 | 2,685.7 | 4,600 | 1,000 | 2,914.3 | 3,363.0 | 2,808.2 | 2.457% | 2,166 | 21,199.3 | 47,308.3 | 54,591.1 | 2,352.0 |
| 3 | 2,914.0 | 4,800 | (1,000) | 886.0 | 1,022.4 | 5,097.3 | 4.111% | 1,166 | 23,085.3 | 48,194.3 | 55,613.5 | 3,906.9 |
| 4 | 3,120.2 | 5,200 | (1,000) | 1,079.8 | 1,246.0 | 6,127.5 | 4.674% | 166 | 25,165.1 | 49,274.1 | 56,859.5 | 4,298.1 |
| 5 | 3,295.6 | 6,000 | 500 | 3,204.4 | 3,697.7 | 6,780.2 | 4.938% | 666 | 27,869.5 | 52,478.5 | 60,557.2 | 4,352.5 |
| 6 | 3,440.0 | 7,000 | 1,000 | 4,560.0 | 5,262.0 | 6,442.3 | 4.495% | 1,666 | 31,429.5 | 57,038.5 | 65,819.2 | 3,784.7 |
| 7 | 3,563.1 | 7,500 | 1,200 | 5,136.9 | 5,927.7 | 6,880.6 | 4.635% | 2,866 | 35,366.4 | 62,175.4 | 71,746.8 | 3,699.3 |
| 8 | 3,675.8 | 7,200 | 1,000 | 4,524.2 | 5,220.6 | 7,688.8 | 5.020% | 3,866 | 38,890.6 | 66,699.6 | 76,967.5 | 3,783.1 |
| 9 | 3,785.4 | 6,800 | 700 | 3,714.6 | 4,286.4 | 8,503.3 | 5.391% | 4,566 | 41,905.2 | 70,414.2 | 81,253.9 | 3,828.9 |
| 10 | 3,893.3 | 6,500 | 500 | 3,106.7 | 3,584.9 | 9,116.4 | 5.620% | 5,066 | 44,511.8 | 73,520.8 | 84,838.8 | 3,756.8 |

Other reinvestment is zero. P10 bridge: `8,638.2 + 3,893.3 − 6,500 − 500 + 3,584.9 = $9,116.4m`.

### Partition tests

All higher-priority pass flags remain zero. Both deferred balances become cash sources by P4, all 777X milestones are met by P3, and cumulative legacy charges stay below $3bn. The commercial launch/certification/order branch is zero throughout.

| P | 737 / 787 rate | Deferred sources | Cum. charges | 777 cert / delivery / cash | BDS annual / 3-year margin | Fighter production | O6 pass | Assigned O6 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 47 / 8 | 0 | 200 | 1 / 1 / 0 | 4.0% / 4.0% | 0 | 0 | 0 |
| 2 | 52 / 10 | 0 | 400 | 1 / 1 / 0 | 6.0% / 5.0% | 0 | 0 | 0 |
| 3 | 55 / 12 | 0 | 600 | 1 / 1 / 1 | 8.0% / 6.0% | 0 | 0 | 0 |
| 4 | 57 / 12 | 1 | 800 | 1 / 1 / 1 | 9.0% / 7.7% | 0 | 0 | 0 |
| 5 | 58 / 13 | 1 | 1,000 | 1 / 1 / 1 | 10.0% / 9.0% | 0 | 0 | 0 |
| 6 | 59 / 13 | 1 | 1,200 | 1 / 1 / 1 | 10.0% / 9.7% | 0 | 0 | 0 |
| 7 | 60 / 13 | 1 | 1,400 | 1 / 1 / 1 | 10.0% / 10.0% | 1 | 0 | 0 |
| 8 | 60 / 13 | 1 | 1,600 | 1 / 1 / 1 | 10.0% / 10.0% | 1 | 0 | 0 |
| 9 | 60 / 13 | 1 | 1,800 | 1 / 1 / 1 | 10.0% / 10.0% | 1 | 0 | 0 |
| 10 | 60 / 13 | 1 | 2,000 | 1 / 1 / 1 | 10.0% / 10.0% | 1 | 1 | 1 |

### Terminal and valuation

| Terminal-year item | Amount |
|---|---:|
| Revenue | 167,088.7 |
| Operating margin | 9.495% |
| Common NI | 8,847.5 |
| D&A | 4,010.1 |
| Capex | 6,683.5 |
| WC investment | 584.0 |
| Net reinvestment | 3,257.4 |
| Net borrowing | 3,758.9 |
| Owner cash | 9,348.9 |
| Terminal value | 149,105.8 |
| Reinvestment rate | 25.989% |
| Implied return on new capital | 11.543% |
| Balance-sheet operating return | 16.909% |

Explicit PV is $33,766.1m; terminal PV $61,444.8m; excess assets $12,688m. Equity is $107,898.9m, or **$130.10/share**. Zero-net-borrow value is **$89.44/share**.

Rate sensitivity: **$155.01 / $130.10 / $112.15**. P8-ratio sensitivity using 3.163% growth: **$122.09/share**.

## Terminal-return interpretation and limitations

O2 and O3 have implied returns on new capital below `r`, consistent with impaired regulatory or factory economics. O4, O5 and O6 exceed `r`.

- O4’s 11.65% implied return rests on certified commercial families, installed-fleet switching costs and efficient scale, but legacy charges prevent full margin recovery.
- O5’s 17.93% implied return is the most demanding assumption. It rests on the structural large-aircraft scale barrier, existing regulatory approvals, commercial fleet switching costs and defense installed-platform support. Customer advances also reduce measured invested capital. The P8-ratio sensitivity reduces value to $121.50.
- O6’s 11.54% implied return rests on those existing moats plus a demonstrated new defense installed platform. Its elevated capex and working capital limit owner cash despite higher revenue.

No unprotected product merit, backlog, market growth or management capability claim supports terminal excess returns. Individual certification and defense-platform benefits end at revocation, model or platform retirement, contract loss or technological displacement. A regulatory rupture removes certification standing immediately.

Important limitations:

- Boeing does not disclose aircraft-level prices or cash margins; the unit revenue assumptions are judgments calibrated to segment revenue.
- The latest detailed debt-maturity schedule is stale after $8.415bn of 9M26 repayments; the model therefore rolls aggregate debt and assumes sustainable refinancing outside O1.
- Working-capital forecasts are necessarily coarse because advances and inventory are not disclosed by delivery cohort.
- The diluted share count may ultimately be about 6.7m shares higher depending on the preferred conversion formula and excluded awards.
- The September 30 balance sheet is a 40-day proxy for the valuation-date balance sheet.
- The O1 recovery is a judgment, not a sourced liquidation appraisal.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Capital reset | 3% | **$0.00** |
| O2 | Regulatory rupture | 7% | **$0.46** |
| O3 | Factory stall | 19% | **$25.76** |
| O4 | Legacy cost trap | 18% | **$65.45** |
| O5 | Disciplined recovery | 43% | **$130.10** |
| O6 | Franchise renewal | 10% | **$130.10** |
|  | **Probability-weighted scenario value** | **100%** | **$85.66** |