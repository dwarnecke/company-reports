Constants — `r = 0.0498 + 0.0441 = 0.0939` exactly: 4.98% U.S. Treasury nominal ten-year par yield observed November 10, 2026 ([Daily Treasury Par Yield Curve Rates, row 11/10/2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) plus 4.41% Damodaran implied U.S. ERP observed November 1, 2026, trailing twelve months with adjusted payout ([Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)); valuation date November 11, 2026; diluted shares 150.289365 million pre-split, 1,202.314920 million post-split; excess assets $5,995 million = $3,706 million excess cash and deposits + $2,289 million Nanya investment; `L = $0 debt / $13,934 million invested capital = 0`; schedules are USD millions except per-share amounts and percentages.

# Sandisk Stage 03 — Model

The probability-weighted scenario value is **$2,009.11 per pre-split share**, or **$251.14 post-split**. This is a scenario value, not a statistical expectation or market-price comparison. No market quote, analyst target, consensus estimate, or reverse DCF entered any assumption.

`F` denotes a sourced fact, `D` a derived amount, and `J` a judgment. Sources were retrieved November 11, 2026, approximately 00:40–00:50 CST.

## Principal findings

- The current earnings level is extraordinary but real: Q1 FY2027 revenue was $11.031 billion and GAAP gross margin 85.0%; Q2 guidance is $12.2–$12.6 billion and 84.4%–85.4%. **F** [Sandisk, Q1 FY2027 release, financial highlights and guidance tables](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm).
- Those margins are not carried perpetually. FY2023–FY2025 gross margins were 7.1%, 16.1%, and 30.1%, versus 71.5% in FY2026. **F/D** [Sandisk FY2026 10-K, Item 7 table and audited statements](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm), lines 1211–1220 and 1633–1644.
- Management’s approximately 80% non-GAAP gross margin, 75% operating margin, and 50% adjusted-FCF model applies only to FY2028–FY2030 and is assumption-dependent. **F** [Sandisk, “Details Growth Strategy and Long-Term Financial Model,” “Sandisk Unveils New, Sustainable Financial Model”](https://investor.sandisk.com/news-releases/news-release-details/sandisk-details-growth-strategy-and-long-term-financial-model).
- No structural moat was established beyond P10. Positive terminal outcomes therefore reinvest enough to hold return on new capital to `r`: terminal reinvestment rate 31.95%, `3.00% / 31.95% = 9.39%`. The balance-sheet calculation is 9.12% because invested capital is committed before the subsequent period’s earnings arrive. **D/J**
- The Weigh-stage HBF path’s double-digit growth is retained through P8 but fades to 3.7% by P10. Carrying 10%–18% growth into P10 would conflict with both the Model rule and Research’s finding that HBF is an open, unproved standard rather than a structural moat. The O3 definition and 14% probability are unchanged.
- **Financing finding:** Weigh allowed the possibility of borrowing in O2, but the only evidenced facility is a $1.5 billion revolver expiring September 9, 2031—before the modeled P9 supply break. It does not evidence a sustainable P9 lender share. Accordingly, `L=0` in every outcome and owners fund shortfalls at `r`. [Sandisk Q1 FY2027 10-Q, Note 8, lines 795–831](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).
- The formal-restructuring recovery is zero. The $198.31 O1 value consists of pre-event owner cash plus the policy-required current $5.995 billion excess-asset addition; it does not assume a recovery at the P4 restructuring.
- All accounting identities, owner-cash bridges, invested-capital roll-forwards, and the exact probability sum passed the final automated checks.

## Evidence base and baseline construction

The latest balance sheet reports $5.136 billion cash, $6.585 billion receivables, $3.016 billion inventory, $705 million PP&E, $827 million Flash Ventures investments, $4.995 billion goodwill, no funded debt, and the operating liabilities used below. **F** [Sandisk Q1 FY2027 10-Q, balance sheet, lines 169–223](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

Opening normalized working capital is:

\[
6{,}585+3{,}016+(574-70)
-(736+549+329+447+1{,}597+777+752+381)
=4{,}537
\]

**D**, USD millions.

Opening invested capital is:

\[
1{,}500\ operating\ cash+4{,}537\ NWC+
(705+827+1{,}370)\ productive/FV\ assets+
4{,}995\ goodwill
=13{,}934
\]

**D/J**. Debt is zero, so `L=0/13,934=0`.

The $88.9 billion NBM remaining-performance obligation includes $87.4 billion unbilled and $1.5 billion contract liabilities; approximately 20%, or $17.78 billion, is expected over the next twelve months. Contract and refund liabilities remain operating liabilities, not debt. **F/D** [10-Q, Note 4, lines 592–599](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

Flash Ventures supplies substantially all wafers. All three ventures co-terminate December 31, 2034, and Sandisk committed $1.2 billion of direct payments through 2029 for continued availability through that date. **F** [10-Q, Note 10, lines 868–944](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm).

## Period 1 construction

P1 covers November 11, 2026 through November 10, 2027. It includes 52/91 of Q2 FY2027, all of Q3 and Q4 FY2027, all of Q1 FY2028, and 40/91 of Q2 FY2028. Only receipts after the valuation date enter the DCF.

| Outcome | Q2 FY27 | Q3 FY27 | Q4 FY27 | Q1 FY28 | Q2 FY28 | P1 revenue |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 12,400 | 11,800 | 11,600 | 11,800 | 12,000 | 47,560.4 |
| O2 | 12,400 | 12,600 | 13,000 | 13,500 | 14,000 | 52,339.6 |
| O3 | 12,400 | 12,600 | 13,000 | 13,500 | 14,000 | 52,339.6 |
| O4 | 12,400 | 12,200 | 12,300 | 12,700 | 13,000 | 50,000.0 |
| O5 | 12,400 | 12,400 | 12,600 | 13,200 | 13,500 | 51,219.8 |
| O6 | 12,400 | 12,600 | 13,000 | 13,500 | 14,000 | 52,339.6 |

The Q2 figure is the guidance midpoint. Later quarters are judgments informed by the $17.78 billion twelve-month NBM RPO, management’s FY2028–FY2030 mid-to-high-teens growth target, its statement that the NBM pipeline exceeds supply through 2030, and calendar-2027 datacenter bit-demand guidance of approximately 40%. **F/J** [Q1 presentation, slides “New Business Models,” “Market Outlook,” and “Gross and Cash Capital Expenditure Trends”](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f).

### Required P1 comparison

“Run rate” annualizes Q1 FY2027. Direct capex is PP&E purchases; FV funding is shown as other reinvestment.

| Outcome / line | P1 forecast | Company guidance | Latest-quarter annualized run rate, excluding non-operating one-offs | Management target or signed-contract evidence |
|---|---:|---|---:|---|
| O1 revenue | 47,560.4 | Q2: 12,200–12,600; 49,600 annualized midpoint | 44,124 | NBM RPO expected next 12 months: 17,780 |
| O1 gross margin | 75.0% | Q2: 84.4%–85.4% | 85.0% | Approx. 80% non-GAAP, FY2028–FY2030 |
| O1 direct capex | 380.5; 0.8% | None | 216; 0.49% | Q1 total cash capex 1.8%, gross capex 3.4% |
| O1 D&A | 237.8; 0.5% | None | 172; 0.39% | None |
| O1 tax | 14.3% | Non-GAAP 14.3% | 13.0% | Tax holidays expire 2028–2031 |
| O2 revenue | 52,339.6 | Same | 44,124 | Same |
| O2 gross margin | 84.0% | Same | 85.0% | Same |
| O2 direct capex | 418.7; 0.8% | None | 216; 0.49% | Same |
| O2 D&A | 261.7; 0.5% | None | 172; 0.39% | None |
| O2 tax | 14.3% | 14.3% | 13.0% | Same |
| O3 revenue | 52,339.6 | Same | 44,124 | Same; HBF sampling planned in 2027 |
| O3 gross margin | 84.0% | Same | 85.0% | Approx. 80% FY2028–FY2030 |
| O3 direct capex | 523.4; 1.0% | None | 216; 0.49% | Total P1 capex plus other reinvestment is 3.0% |
| O3 D&A | 261.7; 0.5% | None | 172; 0.39% | None |
| O3 tax | 14.3% | 14.3% | 13.0% | Same |
| O4 revenue | 50,000.0 | Same | 44,124 | Same |
| O4 gross margin | 80.0% | Same | 85.0% | Approx. 80% FY2028–FY2030 |
| O4 direct capex | 500.0; 1.0% | None | 216; 0.49% | Total with other reinvestment: 3.0% |
| O4 D&A | 250.0; 0.5% | None | 172; 0.39% | None |
| O4 tax | 14.3% | 14.3% | 13.0% | Same |
| O5 revenue | 51,219.8 | Same | 44,124 | Same |
| O5 gross margin | 82.0% | Same | 85.0% | Approx. 80% FY2028–FY2030 |
| O5 direct capex | 512.2; 1.0% | None | 216; 0.49% | Total with other reinvestment: 3.0% |
| O5 D&A | 256.1; 0.5% | None | 172; 0.39% | None |
| O5 tax | 14.3% | 14.3% | 13.0% | Same |
| O6 revenue | 52,339.6 | Same | 44,124 | Same |
| O6 gross margin | 84.0% | Same | 85.0% | Approx. 80% FY2028–FY2030 |
| O6 direct capex | 418.7; 0.8% | None | 216; 0.49% | Total with other reinvestment: 2.3% |
| O6 D&A | 261.7; 0.5% | None | 172; 0.39% | None |
| O6 tax | 14.3% | 14.3% | 13.0% | Same |

P1 revenue is 18.6% above the Q1 run rate in O2/O3/O6, 16.1% above in O5, and 13.3% above in O4. The justification is the Q2 midpoint already implies a $49.6 billion annual pace, while the modeled later quarters incorporate signed RPO and management’s growth target. O2/O3/O6 exceed the annualized Q2 midpoint by 5.5%, and O5 by 3.3%; those differences come from the assumed sequential growth after Q2, not an above-guidance Q2.

O1 gross margin is more than 10% below the Q1 run rate because its representative path assumes customer-credit and pricing deterioration already begins in P1. Direct capex and D&A exceed their Q1 annualized run rates because management expects higher FY2027 node-transition investment; Q1’s fuller economic measure was $202 million total cash capex and $378 million gross capex, versus only $54 million PP&E purchases. **F** [Q1 presentation, “Gross and Cash Capital Expenditure Trends and Plan”](https://investor.sandisk.com/static-files/4ca97b6e-7da4-4d52-b4ac-0e80f462716f).

Cash generated or spent from October 3 through November 10 is not included as a future DCF receipt. The policy-required excess assets remain measured at October 2 because no later balance sheet exists. Shares are dated October 26. Any unreported cash used for intervening repurchases is therefore an unresolved timing limitation and is not estimated from a market quote.

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| Revenue categories | Datacenter, Edge and Consumer; P1 mixes 43%–46%, 50%–53%, and 4% | All | Q1 revenue: 4,802 / 5,832 / 397. [Q1 release](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068243/sndkq1-27ex991xpressrelease.htm) | Sandisk reports one segment and no category margins |
| O6 growth | DC fades 18% to 4%; Edge 10% to 3%; Consumer 2% | O6, pre-fracture O2 | NBM RPO, 40% CY2027 datacenter-bit outlook, management mid/high-teens model | Price versus bit contribution is undisclosed |
| HBF growth | HBF revenue share 2% P3, 6% P4, 10% P5, 24% P10; two customers at P5 | O3 | First die taped out, 2027 samples planned; no orders or qualifications disclosed | Entire commercialization schedule is judgment |
| Conventional margin fade | Gross margin fades from 84% to 47% in O6, 49% in O3, 31% in O4, 36% in O5 | Operating outcomes | Historical gross margin 7%–71%; management’s 80% model only through FY2030 | Contract economics and wafer costs are redacted |
| Tax | 14.3% P1, fading to 20% | All profitable periods | Q2 guide 14.3%; Q1 13%; Malaysian holidays expire 2028–2031; CAMT/Pillar Two apply. [10-Q Note 14](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) | Jurisdictional mix is unknown |
| NWC | 10%–12% of revenue normally; 15% after O2 fracture | All | Opening normalized NWC $4.537 billion; Q1 operating assets/liabilities consumed $1.3 billion. [10-Q cash flows and MD&A](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) | Deposits and tax-payable timing can dominate quarterly cash flow |
| Direct capex | 0.8%–3.2% normally; 8% in O2 event year | All | Q1 direct PP&E 0.49%, total cash capex 1.8%, gross 3.4% | FV structure obscures attributable gross capital |
| Other reinvestment | FV notes, equity, prepayments and replacement capacity; explicitly separate from capex | All | $827 million FV assets; $7.141 billion FV commitments and $13.066 billion total commitments. [10-Q liquidity table, lines 1548–1558](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm) | Exact cash timing and subsidies are unknown |
| SBC | 1.2% P1, generally rising toward 2%; expensed in opex and never added back | All | FY2026 SBC $232 million; Q1 FY2027 $91 million. [10-K Note 12](https://www.sec.gov/Archives/edgar/data/2023554/000162828026057406/sndk-20260703.htm) | Award value changes with share price |
| Financing | `L=0`; net borrowing and interest zero | All | No funded debt; revolver undrawn and expires 2031 | Future lender willingness after a severe shock is not established |
| Terminal growth | 3.0% | O2–O6 | Below the September 2026 FOMC’s 2.0% longer-run real-GDP growth plus 2.0% inflation medians. [Federal Reserve SEP, Table 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) | Nominal semiconductor growth can differ materially |
| Terminal RONIC | Positive paths capped at `r`; O2 remains negative | O2–O6 | No structural moat survives P10 | Reinvestment is a balancing judgment because full FV capital is undisclosed |
| O1 recovery | Zero common recovery at P4 | O1 | Formal distress follows operating losses and fixed commitments; no funded debt today provides no direct recovery precedent | Event timing and claims hierarchy are hypothetical |
| Shares | 150.289365 million pre-split, held constant | All | October 26 cover shares plus Q1 treasury-stock dilution; Q2 guide approximately 151 million | Maximum PSU dilution could be higher |
| Excess assets | $5.995 billion added once; related income excluded | All | $3.706 billion excess cash/deposits and $2.289 billion Nanya fair value | Post-October 2 cash movement is unknown |

## Partition tests

Thresholds are unchanged:

1. O1: formal restructuring/default flag.
2. O2: FV coverage below 75% and at least 25% supply/revenue loss.
3. O3: by P5, at least two customers, HBF at least 10% of revenue, and positive gross profit.
4. O4: from P3, three-year conventional-revenue growth trails industry bit-demand growth by at least 10 percentage points and firm-specific loss evidence is present.
5. O5: from P3, more than 50% of bits outside equivalent NBMs for at least twelve months and earnings are pricing-cyclical.
6. O6: residual.

The modeled industry-bit growth path used solely for the O4 test is 20%, 20%, 18%, 17%, 16%, 15%, 14%, 13%, 12%, and 11% in P1–P10. **J** It is anchored by Sandisk’s approximately 40% CY2027 datacenter-bit outlook but reduced for total-industry mix and later normalization. The O4 predicate also requires firm-specific evidence, preventing ordinary industry growth from misclassifying O3/O5/O6.

# Outcome schedules

## O1 Formal Restructuring — 1%

Representative mechanism: pricing and customer-credit deterioration begins in P1, margins collapse in P2–P3, and a formal event occurs in P4. Common recovery at the event is zero. Value is **$198.31 pre-split**, **$24.79 post-split**; net-borrowing-zero value is also **$198.31**.

PV of pre-event owner cash is $23,808.3 million; excess assets add $5,995.0 million; unfloored equity is $29,803.3 million. The equity floor does not bind. Rate sensitivity is $199.48 at 8.39%, $198.31 at 9.39%, and $197.15 at 10.39%.

| P / end | DC | Edge | Consumer | Revenue | Gross profit | Opex | EBIT | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-11-10 | 20,451.0 | 25,207.0 | 1,902.4 | 47,560.4 | 35,670.3 | 4,280.4 | 31,389.9 | 0.0 | 31,389.9 | 4,488.8 | 26,901.1 |
| P2 / 2028-11-10 | 21,473.5 | 25,963.2 | 1,902.4 | 49,339.2 | 19,735.7 | 7,400.9 | 12,334.8 | 0.0 | 12,334.8 | 1,850.2 | 10,484.6 |
| P3 / 2029-11-10 | 16,105.2 | 19,472.4 | 1,426.8 | 37,004.4 | 1,850.2 | 9,251.1 | (7,400.9) | 0.0 | (7,400.9) | 0.0 | (7,400.9) |
| P4–P10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 26,901.1 | 237.8 | 380.5 | 1,170.3 | 951.2 | 0.0 | 24,637.0 | 51.8% |
| P2 | 10,484.6 | 345.4 | 493.4 | 213.5 | 1,480.2 | 0.0 | 8,642.9 | 17.5% |
| P3 | (7,400.9) | 370.0 | 370.0 | (1,480.2) | 1,850.2 | 0.0 | (7,770.9) | (21.0%) |
| P4–P10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0% |

| P | Operating cash | NWC | Productive/FV assets | Goodwill | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 1,500.0 | 5,707.3 | 3,995.9 | 4,995.0 | 16,198.1 | 0.0 |
| P2 | 1,500.0 | 5,920.7 | 5,624.1 | 4,995.0 | 18,039.8 | 0.0 |
| P3 | 1,500.0 | 4,440.5 | 7,474.3 | 4,995.0 | 18,409.8 | 0.0 |
| P4–P10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |

| P / end | Formal/pass | FV cover; loss/pass | HBF customers; revenue; GP/pass | 3y gap; firm loss/pass | Outside NBM; pricing/pass | Assigned |
|---|---:|---:|---:|---:|---:|---|
| P1 / 2027-11-10 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 30%; 0/0 | O6 |
| P2 / 2028-11-10 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 35%; 0/0 | O6 |
| P3 / 2029-11-10 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 86.1pp; 0/0 | 45%; 0/0 | O6 |
| P4 / 2030-11-10 | 1/1 | 100%; 0%/0 | 0; 0%; 0/0 | 165.7pp; 0/0 | 55%; 1/1 | O1 |
| P5 / 2031-11-10 | 1/1 | 100%; 0%/0 | 0; 0%; 0/0 | 160.1pp; 0/0 | 65%; 1/1 | O1 |
| P6 / 2032-11-10 | 1/1 | 100%; 0%/0 | 0; 0%; 0/0 | 156.1pp; 0/0 | 70%; 1/1 | O1 |
| P7 / 2033-11-10 | 1/1 | 100%; 0%/0 | 0; 0%; 0/0 | 152.1pp; 0/0 | 75%; 1/1 | O1 |
| P8 / 2034-11-10 | 1/1 | 100%; 0%/0 | 0; 0%; 0/0 | 148.1pp; 0/0 | 80%; 1/1 | O1 |
| P9 / 2035-11-10 | 1/1 | 100%; 0%/0 | 0; 0%; 0/0 | 144.3pp; 0/0 | 85%; 1/1 | O1 |
| P10 / 2036-11-10 | 1/1 | 100%; 0%/0 | 0; 0%; 0/0 | 140.5pp; 0/0 | 90%; 1/1 | O1 |

## O2 Supply Fracture — 4%

Operations track O6 through P8. FV coverage falls to 50% and revenue falls 40% in P9 after the December 2034 boundary. Replacement capacity remains uneconomic but must be funded while the company remains solvent.

Value is **$1,012.12 pre-split**, **$126.51 post-split**; net-borrowing-zero value is identical. Explicit-period PV is $193,154.6 million, terminal PV is negative $47,039.3 million, and excess assets add $5,995.0 million. The floor does not bind.

The negative terminal causes unusual rate sensitivity: $964.39 at 8.39%, $1,012.12 at 9.39%, and $1,034.34 at 10.39%, because a higher rate reduces the present burden of the negative perpetuity. Holding P8 ratios instead of recognizing the fracture gives $2,206.15 per share and is not an admissible central value.

| P / end | DC | Edge | Consumer | Revenue | Gross profit | Opex | EBIT | Interest | Pretax | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 24,076.2 | 26,169.8 | 2,093.6 | 52,339.6 | 43,965.2 | 3,140.4 | 40,824.9 | 0.0 | 40,824.9 | 5,838.0 | 34,986.9 |
| P2 | 28,409.9 | 28,786.8 | 2,135.5 | 59,332.1 | 48,652.3 | 3,559.9 | 45,092.4 | 0.0 | 45,092.4 | 6,763.9 | 38,328.6 |
| P3 | 32,955.5 | 31,377.6 | 2,178.2 | 66,511.2 | 53,209.0 | 4,323.2 | 48,885.8 | 0.0 | 48,885.8 | 7,821.7 | 41,064.0 |
| P4 | 37,569.3 | 33,887.8 | 2,221.7 | 73,678.8 | 57,469.4 | 5,157.5 | 52,311.9 | 0.0 | 52,311.9 | 8,893.0 | 43,418.9 |
| P5 | 41,326.2 | 36,259.9 | 2,266.2 | 79,852.3 | 59,889.2 | 5,988.9 | 53,900.3 | 0.0 | 53,900.3 | 9,702.1 | 44,198.2 |
| P6 | 44,632.3 | 38,435.5 | 2,311.5 | 85,379.3 | 59,765.5 | 6,830.3 | 52,935.2 | 0.0 | 52,935.2 | 10,057.7 | 42,877.5 |
| P7 | 47,756.6 | 40,357.3 | 2,357.7 | 90,471.6 | 57,901.8 | 7,690.1 | 50,211.7 | 0.0 | 50,211.7 | 10,042.3 | 40,169.4 |
| P8 | 50,621.9 | 41,971.6 | 2,404.9 | 94,998.4 | 55,099.1 | 8,549.9 | 46,549.2 | 0.0 | 46,549.2 | 9,309.8 | 37,239.4 |
| P9 | 30,373.2 | 25,182.9 | 1,442.9 | 56,999.0 | 2,850.0 | 8,549.9 | (5,699.9) | 0.0 | (5,699.9) | 0.0 | (5,699.9) |
| P10 | 30,676.9 | 25,434.8 | 1,457.4 | 57,569.0 | 5,756.9 | 8,059.7 | (2,302.8) | 0.0 | (2,302.8) | 0.0 | (2,302.8) |

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 34,986.9 | 261.7 | 418.7 | 697.0 | 785.1 | 0.0 | 33,347.8 | 63.7% |
| P2 | 38,328.6 | 356.0 | 593.3 | 699.3 | 1,186.6 | 0.0 | 36,205.3 | 61.0% |
| P3 | 41,064.0 | 465.6 | 798.1 | 717.9 | 1,662.8 | 0.0 | 38,350.8 | 57.7% |
| P4 | 43,418.9 | 589.4 | 1,031.5 | 716.8 | 2,210.4 | 0.0 | 40,049.7 | 54.4% |
| P5 | 44,198.2 | 718.7 | 1,197.8 | 617.4 | 2,395.6 | 0.0 | 40,706.2 | 51.0% |
| P6 | 42,877.5 | 853.8 | 1,451.4 | 552.7 | 2,561.4 | 0.0 | 39,165.7 | 45.9% |
| P7 | 40,169.4 | 904.7 | 1,628.5 | 509.2 | 2,714.1 | 0.0 | 36,222.2 | 40.0% |
| P8 | 37,239.4 | 950.0 | 1,805.0 | 452.7 | 2,850.0 | 0.0 | 33,081.7 | 34.8% |
| P9 | (5,699.9) | 855.0 | 4,559.9 | (950.0) | 5,699.9 | 0.0 | (14,154.8) | (24.8%) |
| P10 | (2,302.8) | 1,151.4 | 2,878.5 | 85.5 | 2,878.5 | 0.0 | (6,993.8) | (12.1%) |

| P | Operating cash | NWC | Productive/FV assets | Goodwill | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 1,500.0 | 5,234.0 | 3,844.1 | 4,995.0 | 15,573.1 | 0.0 |
| P2 | 1,500.0 | 5,933.2 | 5,268.1 | 4,995.0 | 17,696.3 | 0.0 |
| P3 | 1,500.0 | 6,651.1 | 7,263.4 | 4,995.0 | 20,409.5 | 0.0 |
| P4 | 1,500.0 | 7,367.9 | 9,915.9 | 4,995.0 | 23,778.7 | 0.0 |
| P5 | 1,500.0 | 7,985.2 | 12,790.5 | 4,995.0 | 27,270.8 | 0.0 |
| P6 | 1,500.0 | 8,537.9 | 15,949.6 | 4,995.0 | 30,982.5 | 0.0 |
| P7 | 1,500.0 | 9,047.2 | 19,387.5 | 4,995.0 | 34,929.6 | 0.0 |
| P8 | 1,500.0 | 9,499.8 | 23,092.4 | 4,995.0 | 39,087.3 | 0.0 |
| P9 | 1,500.0 | 8,549.9 | 32,497.3 | 4,995.0 | 47,542.1 | 0.0 |
| P10 | 1,500.0 | 8,635.4 | 37,102.8 | 4,995.0 | 52,233.1 | 0.0 |

| P | Formal/pass | FV cover; loss/pass | HBF/pass | 3y gap; firm loss/pass | Outside NBM; pricing/pass | Assigned |
|---|---:|---:|---:|---:|---:|---|
| P1 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 30%; 0/0 | O6 |
| P2 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 32%; 0/0 | O6 |
| P3 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 19.2pp; 0/0 | 35%; 0/0 | O6 |
| P4 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 24.9pp; 0/0 | 40%; 0/0 | O6 |
| P5 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 25.6pp; 0/0 | 45%; 0/0 | O6 |
| P6 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 27.7pp; 0/0 | 45%; 0/0 | O6 |
| P7 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 29.3pp; 0/0 | 45%; 0/0 | O6 |
| P8 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 29.2pp; 0/0 | 45%; 0/0 | O6 |
| P9 | 0/0 | 50%; 40%/1 | 0; 0%; 0/0 | 77.5pp; 0/0 | 70%; 1/1 | O2 |
| P10 | 0/0 | 65%; 39.4%/1 | 0; 0%; 0/0 | 76.8pp; 0/0 | 75%; 1/1 | O2 |

Terminal: revenue 59,296.1; gross margin 10%; opex 14%; net income `(2,371.8)`; D&A 1,185.9; capex 2,964.8; WC investment 259.1; other reinvestment 2,964.8; owner cash `(7,374.6)`; terminal invested capital 57,235.9; balance-sheet RONIC `(1.38%)`; terminal value `(115,408.3)`. Reinvestment rate and `g/reinvestment` are not economically meaningful with negative net income.

## O3 HBF Platform — 14%

HBF reaches two qualified commercial customers, 10% of revenue, and positive gross profit in P5. HBF grows to 24% of P10 revenue, but open-standard competition and the lack of a structural moat require a late fade.

Value is **$3,294.89 pre-split**, **$411.86 post-split**; net-borrowing-zero value is identical. Explicit PV is $261,478.2 million, terminal PV $227,714.0 million, and excess assets $5,995.0 million. Rate sensitivity is $3,831.78 / $3,294.89 / $2,898.40 at `r−100bp / r / r+100bp`. Holding P5 ratios gives $5,242.51 and is an intentionally aggressive sensitivity.

| P | DC | Edge | Consumer | Revenue | Gross profit | Opex | EBIT | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 24,076.2 | 26,169.8 | 2,093.6 | 52,339.6 | 43,965.2 | 3,140.4 | 40,824.9 | 5,838.0 | 34,986.9 |
| P2 | 28,891.4 | 28,786.8 | 2,135.5 | 59,813.6 | 49,047.2 | 3,887.9 | 45,159.3 | 6,773.9 | 38,385.4 |
| P3 | 36,981.0 | 31,665.4 | 2,178.2 | 70,824.6 | 57,368.0 | 4,957.7 | 52,410.2 | 8,385.6 | 44,024.6 |
| P4 | 47,335.7 | 34,515.3 | 2,221.7 | 84,072.8 | 67,258.2 | 6,305.5 | 60,952.8 | 10,362.0 | 50,590.8 |
| P5 | 60,589.7 | 37,276.5 | 2,266.2 | 100,132.4 | 78,103.3 | 8,010.6 | 70,092.7 | 12,616.7 | 57,476.0 |
| P6 | 76,343.1 | 39,885.9 | 2,311.5 | 118,540.5 | 87,719.9 | 10,075.9 | 77,644.0 | 14,752.4 | 62,891.6 |
| P7 | 90,084.8 | 42,279.1 | 2,357.7 | 134,721.6 | 91,610.7 | 12,124.9 | 79,485.7 | 15,897.1 | 63,588.6 |
| P8 | 102,696.7 | 44,393.0 | 2,404.9 | 149,494.6 | 89,696.7 | 14,202.0 | 75,494.8 | 15,099.0 | 60,395.8 |
| P9 | 112,966.4 | 46,168.7 | 2,453.0 | 161,588.1 | 87,257.6 | 16,158.8 | 71,098.7 | 14,219.7 | 56,879.0 |
| P10 | 117,485.0 | 47,553.8 | 2,502.0 | 167,540.8 | 82,095.0 | 18,429.5 | 63,665.5 | 12,733.1 | 50,932.4 |

Interest is zero in every period, so EBIT equals pretax income.

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 34,986.9 | 261.7 | 523.4 | 697.0 | 1,046.8 | 0.0 | 32,981.5 | 63.0% |
| P2 | 38,385.4 | 358.9 | 777.6 | 747.4 | 1,794.4 | 0.0 | 35,424.9 | 59.2% |
| P3 | 44,024.6 | 566.6 | 1,416.5 | 1,809.3 | 3,541.2 | 0.0 | 37,824.1 | 53.4% |
| P4 | 50,590.8 | 840.7 | 2,101.8 | 1,457.3 | 5,885.1 | 0.0 | 41,987.3 | 49.9% |
| P5 | 57,476.0 | 1,201.6 | 3,004.0 | 1,766.6 | 8,010.6 | 0.0 | 45,896.5 | 45.8% |
| P6 | 62,891.6 | 1,659.6 | 3,793.3 | 2,024.9 | 9,483.2 | 0.0 | 49,249.8 | 41.5% |
| P7 | 63,588.6 | 2,020.8 | 4,041.6 | 1,779.9 | 9,430.5 | 0.0 | 50,357.3 | 37.4% |
| P8 | 60,395.8 | 2,242.4 | 4,185.8 | 877.6 | 8,969.7 | 0.0 | 48,605.1 | 32.5% |
| P9 | 56,879.0 | 2,262.2 | 4,039.7 | 461.9 | 8,079.4 | 0.0 | 46,560.3 | 28.8% |
| P10 | 50,932.4 | 2,010.5 | 3,685.9 | 595.3 | 14,001.7 | 0.0 | 34,660.1 | 20.7% |

| P | Operating cash | NWC | Productive/FV assets | Goodwill | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 1,500.0 | 5,234.0 | 4,210.5 | 4,995.0 | 15,939.4 | 0.0 |
| P2 | 1,500.0 | 5,981.4 | 6,423.6 | 4,995.0 | 18,900.0 | 0.0 |
| P3 | 1,500.0 | 7,790.7 | 10,814.7 | 4,995.0 | 25,100.4 | 0.0 |
| P4 | 1,500.0 | 9,248.0 | 17,960.9 | 4,995.0 | 33,703.9 | 0.0 |
| P5 | 1,500.0 | 11,014.6 | 27,773.9 | 4,995.0 | 45,283.5 | 0.0 |
| P6 | 1,500.0 | 13,039.5 | 39,390.9 | 4,995.0 | 58,925.3 | 0.0 |
| P7 | 1,500.0 | 14,819.4 | 50,842.2 | 4,995.0 | 72,156.6 | 0.0 |
| P8 | 1,500.0 | 15,696.9 | 61,755.3 | 4,995.0 | 83,947.2 | 0.0 |
| P9 | 1,500.0 | 16,158.8 | 71,612.2 | 4,995.0 | 94,266.0 | 0.0 |
| P10 | 1,500.0 | 16,754.1 | 87,289.2 | 4,995.0 | 110,538.3 | 0.0 |

| P | Formal/pass | FV/pass | HBF customers; revenue; GP/pass | 3y gap; firm loss/pass | Outside NBM/pass | Assigned |
|---|---:|---:|---:|---:|---:|---|
| P1 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 30%; 0/0 | O6 |
| P2 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 32%; 0/0 | O6 |
| P3 | 0/0 | 100%; 0%/0 | 0; 2%; 0/0 | 9.4pp; 0/0 | 35%; 0/0 | O6 |
| P4 | 0/0 | 100%; 0%/0 | 1; 6%; 1/0 | 5.0pp; 0/0 | 38%; 0/0 | O6 |
| P5 | 0/0 | 100%; 0%/0 | 2; 10%; 1/1 | (7.3)pp; 0/0 | 40%; 0/0 | O3 |
| P6 | 0/0 | 100%; 0%/0 | 3; 16%; 1/1 | (11.3)pp; 0/0 | 40%; 0/0 | O3 |
| P7 | 0/0 | 100%; 0%/0 | 4; 20%; 1/1 | (8.2)pp; 0/0 | 40%; 0/0 | O3 |
| P8 | 0/0 | 100%; 0%/0 | 4; 22%; 1/1 | (1.2)pp; 0/0 | 40%; 0/0 | O3 |
| P9 | 0/0 | 100%; 0%/0 | 5; 23%; 1/1 | 8.0pp; 0/0 | 40%; 0/0 | O3 |
| P10 | 0/0 | 100%; 0%/0 | 5; 24%; 1/1 | 16.1pp; 0/0 | 40%; 0/0 | O3 |

Terminal: revenue 172,567.1; gross margin 49%; opex ratio 11%; net income 52,460.4; D&A 2,070.8; capex 3,796.5; WC investment 502.6; other reinvestment 14,532.2; net investment 16,760.5; owner cash 35,699.9; reinvestment rate 31.95%; `g/reinvestment = 9.39%`; invested capital 127,298.8; balance-sheet RONIC 9.12%; terminal value 558,683.6.

## O4 Competitive Displacement — 9%

The company monetizes the current cycle, but firm-specific qualification/customer losses become observable in P4. Revenue falls through P8 before stabilizing.

Value is **$695.98 pre-split**, **$87.00 post-split**; no-borrow value is identical. Explicit PV is $76,202.8 million, terminal PV $22,400.5 million, and excess assets $5,995.0 million. Rate sensitivity is $753.16 / $695.98 / $652.65. Holding P5 ratios gives $690.98.

| P | DC | Edge | Consumer | Revenue | Gross profit | Opex | EBIT | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 22,000.0 | 26,000.0 | 2,000.0 | 50,000.0 | 40,000.0 | 4,000.0 | 36,000.0 | 5,148.0 | 30,852.0 |
| P2 | 23,760.0 | 26,780.0 | 2,000.0 | 52,540.0 | 36,778.0 | 4,728.6 | 32,049.4 | 4,807.4 | 27,242.0 |
| P3 | 23,047.2 | 25,441.0 | 1,940.0 | 50,428.2 | 27,735.5 | 5,042.8 | 22,692.7 | 3,630.8 | 19,061.9 |
| P4 | 20,281.5 | 22,896.9 | 1,843.0 | 45,021.4 | 18,008.6 | 5,402.6 | 12,606.0 | 2,143.0 | 10,463.0 |
| P5 | 17,847.8 | 20,607.2 | 1,750.9 | 40,205.8 | 12,061.7 | 5,628.8 | 6,432.9 | 1,157.9 | 5,275.0 |
| P6 | 16,063.0 | 19,164.7 | 1,698.3 | 36,926.0 | 9,231.5 | 5,538.9 | 3,692.6 | 701.6 | 2,991.0 |
| P7 | 14,938.6 | 18,206.5 | 1,698.3 | 34,843.4 | 8,362.4 | 5,226.5 | 3,135.9 | 627.2 | 2,508.7 |
| P8 | 14,341.0 | 17,842.3 | 1,715.3 | 33,898.7 | 8,474.7 | 4,745.8 | 3,728.9 | 745.8 | 2,983.1 |
| P9 | 14,341.0 | 18,020.8 | 1,749.6 | 34,111.4 | 9,551.2 | 4,434.5 | 5,116.7 | 1,023.3 | 4,093.4 |
| P10 | 14,627.8 | 18,381.2 | 1,784.6 | 34,793.6 | 10,786.0 | 4,523.2 | 6,262.9 | 1,252.6 | 5,010.3 |

Interest is zero; EBIT equals pretax income.

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 30,852.0 | 250.0 | 500.0 | 963.0 | 1,000.0 | 0.0 | 28,639.0 | 57.3% |
| P2 | 27,242.0 | 367.8 | 630.5 | 279.4 | 1,576.2 | 0.0 | 25,123.7 | 47.8% |
| P3 | 19,061.9 | 453.9 | 756.4 | 272.0 | 1,512.8 | 0.0 | 16,974.5 | 33.7% |
| P4 | 10,463.0 | 495.2 | 900.4 | (648.8) | 1,350.6 | 0.0 | 9,356.0 | 20.8% |
| P5 | 5,275.0 | 482.5 | 804.1 | (577.9) | 1,005.1 | 0.0 | 4,526.1 | 11.3% |
| P6 | 2,991.0 | 443.1 | 664.7 | (393.6) | 738.5 | 0.0 | 2,424.5 | 6.6% |
| P7 | 2,508.7 | 383.3 | 522.7 | (249.9) | 627.2 | 0.0 | 1,992.1 | 5.7% |
| P8 | 2,983.1 | 339.0 | 440.7 | (113.4) | 508.5 | 0.0 | 2,486.3 | 7.3% |
| P9 | 4,093.4 | 341.1 | 409.3 | 25.5 | 511.7 | 0.0 | 3,487.9 | 10.2% |
| P10 | 5,010.3 | 347.9 | 417.5 | 81.9 | 1,449.3 | 0.0 | 3,409.6 | 9.8% |

| P | Operating cash | NWC | Productive/FV assets | Goodwill | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 1,500.0 | 5,500.0 | 4,152.0 | 4,995.0 | 16,147.0 | 0.0 |
| P2 | 1,500.0 | 5,779.4 | 5,990.9 | 4,995.0 | 18,265.3 | 0.0 |
| P3 | 1,500.0 | 6,051.4 | 7,806.3 | 4,995.0 | 20,352.7 | 0.0 |
| P4 | 1,500.0 | 5,402.6 | 9,562.2 | 4,995.0 | 21,459.7 | 0.0 |
| P5 | 1,500.0 | 4,824.7 | 10,888.9 | 4,995.0 | 22,208.6 | 0.0 |
| P6 | 1,500.0 | 4,431.1 | 11,849.0 | 4,995.0 | 22,775.1 | 0.0 |
| P7 | 1,500.0 | 4,181.2 | 12,615.6 | 4,995.0 | 23,291.8 | 0.0 |
| P8 | 1,500.0 | 4,067.8 | 13,225.7 | 4,995.0 | 23,788.6 | 0.0 |
| P9 | 1,500.0 | 4,093.4 | 13,805.6 | 4,995.0 | 24,394.0 | 0.0 |
| P10 | 1,500.0 | 4,175.2 | 15,324.5 | 4,995.0 | 25,994.7 | 0.0 |

| P | Formal/pass | FV/pass | HBF/pass | 3y gap; firm loss/pass | Outside NBM/pass | Assigned |
|---|---:|---:|---:|---:|---:|---|
| P1 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 30%; 0/0 | O6 |
| P2 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 35%; 0/0 | O6 |
| P3 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 55.6pp; 0/0 | 40%; 0/0 | O6 |
| P4 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 75.6pp; 1/1 | 45%; 0/0 | O4 |
| P5 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 83.6pp; 1/1 | 48%; 0/0 | O4 |
| P6 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 82.9pp; 1/1 | 48%; 0/0 | O4 |
| P7 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 74.7pp; 1/1 | 48%; 0/0 | O4 |
| P8 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 63.8pp; 1/1 | 48%; 0/0 | O4 |
| P9 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 51.9pp; 1/1 | 48%; 0/0 | O4 |
| P10 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 40.6pp; 1/1 | 48%; 0/0 | O4 |

Terminal: revenue 35,837.4; gross margin 31%; opex 13%; net income 5,160.6; D&A 358.4; capex 430.0; WC investment 125.3; other reinvestment 1,451.8; net investment 1,648.8; owner cash 3,511.8; reinvestment rate 31.95%; RONIC 9.39%/9.12%; terminal value 54,958.4.

## O5 Contract Reset — 22%

Most bits move outside equivalent NBMs by P4 and earnings again follow industry pricing. The representative path contains alternating peak and trough years rather than a uniform margin haircut.

Value is **$1,035.82 pre-split**, **$129.48 post-split**; no-borrow value is identical. Explicit PV is $95,909.5 million, terminal PV $53,767.9 million, and excess assets $5,995.0 million. Rate sensitivity is $1,163.44 / $1,035.82 / $941.23. Holding P5 ratios gives $1,304.54.

| P | DC | Edge | Consumer | Revenue | Gross profit | Opex | EBIT | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 23,048.9 | 26,122.1 | 2,048.8 | 51,219.8 | 42,000.2 | 3,585.4 | 38,414.8 | 5,493.3 | 32,921.5 |
| P2 | 26,275.7 | 28,734.3 | 2,089.8 | 57,099.8 | 41,111.9 | 4,568.0 | 36,543.9 | 5,481.6 | 31,062.3 |
| P3 | 27,852.3 | 29,596.3 | 2,089.8 | 59,538.4 | 29,769.2 | 5,358.5 | 24,410.7 | 3,905.7 | 20,505.0 |
| P4 | 22,281.8 | 25,156.9 | 1,880.8 | 49,319.5 | 8,877.5 | 5,425.1 | 3,452.4 | 586.9 | 2,865.5 |
| P5 | 27,183.8 | 29,685.1 | 2,068.9 | 58,937.8 | 26,522.0 | 5,893.8 | 20,628.2 | 3,713.1 | 16,915.2 |
| P6 | 23,378.1 | 26,716.6 | 1,965.4 | 52,060.1 | 13,015.0 | 6,247.2 | 6,767.8 | 1,285.9 | 5,481.9 |
| P7 | 27,586.2 | 29,922.6 | 2,063.7 | 59,572.5 | 23,829.0 | 6,553.0 | 17,276.0 | 3,455.2 | 13,820.8 |
| P8 | 24,827.5 | 28,127.2 | 2,022.4 | 54,977.2 | 15,393.6 | 6,597.3 | 8,796.4 | 1,759.3 | 7,037.1 |
| P9 | 27,806.8 | 30,377.4 | 2,083.1 | 60,267.4 | 22,901.6 | 6,629.4 | 16,272.2 | 3,254.4 | 13,017.8 |
| P10 | 28,919.1 | 31,592.5 | 2,124.8 | 62,636.4 | 22,549.1 | 7,516.4 | 15,032.7 | 3,006.5 | 12,026.2 |

Interest is zero; EBIT equals pretax income.

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 32,921.5 | 256.1 | 512.2 | 1,097.2 | 1,024.4 | 0.0 | 30,543.8 | 59.6% |
| P2 | 31,062.3 | 399.7 | 685.2 | 646.8 | 1,427.5 | 0.0 | 28,702.5 | 50.3% |
| P3 | 20,505.0 | 535.8 | 893.1 | 268.2 | 1,786.2 | 0.0 | 18,093.4 | 30.4% |
| P4 | 2,865.5 | 493.2 | 591.8 | (630.9) | 739.8 | 0.0 | 2,657.9 | 5.4% |
| P5 | 16,915.2 | 589.4 | 1,473.4 | 564.8 | 2,357.5 | 0.0 | 13,108.8 | 22.2% |
| P6 | 5,481.9 | 520.6 | 624.7 | (235.9) | 780.9 | 0.0 | 4,832.9 | 9.3% |
| P7 | 13,820.8 | 595.7 | 1,191.4 | 305.8 | 1,787.2 | 0.0 | 11,132.2 | 18.7% |
| P8 | 7,037.1 | 549.8 | 659.7 | 44.3 | 824.7 | 0.0 | 6,058.2 | 11.0% |
| P9 | 13,017.8 | 602.7 | 1,084.8 | 32.1 | 1,506.7 | 0.0 | 10,996.8 | 18.2% |
| P10 | 12,026.2 | 626.4 | 939.5 | 260.6 | 3,268.5 | 0.0 | 8,184.0 | 13.1% |

| P | Operating cash | NWC | Productive/FV assets | Goodwill | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 1,500.0 | 5,634.2 | 4,182.5 | 4,995.0 | 16,311.7 | 0.0 |
| P2 | 1,500.0 | 6,281.0 | 5,895.5 | 4,995.0 | 18,671.5 | 0.0 |
| P3 | 1,500.0 | 6,549.2 | 8,038.9 | 4,995.0 | 21,083.1 | 0.0 |
| P4 | 1,500.0 | 5,918.3 | 8,877.3 | 4,995.0 | 21,290.6 | 0.0 |
| P5 | 1,500.0 | 6,483.2 | 12,118.9 | 4,995.0 | 25,097.0 | 0.0 |
| P6 | 1,500.0 | 6,247.2 | 13,003.9 | 4,995.0 | 25,746.1 | 0.0 |
| P7 | 1,500.0 | 6,553.0 | 15,386.8 | 4,995.0 | 28,434.8 | 0.0 |
| P8 | 1,500.0 | 6,597.3 | 16,321.4 | 4,995.0 | 29,413.7 | 0.0 |
| P9 | 1,500.0 | 6,629.4 | 18,310.2 | 4,995.0 | 31,434.6 | 0.0 |
| P10 | 1,500.0 | 6,890.0 | 21,891.9 | 4,995.0 | 35,276.9 | 0.0 |

| P | Formal/pass | FV/pass | HBF/pass | 3y gap; firm loss/pass | Outside NBM; pricing/pass | Assigned |
|---|---:|---:|---:|---:|---:|---|
| P1 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 30%; 0/0 | O6 |
| P2 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 35%; 0/0 | O6 |
| P3 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 35.0pp; 0/0 | 45%; 0/0 | O6 |
| P4 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 69.4pp; 0/0 | 55%; 1/1 | O5 |
| P5 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 56.9pp; 0/0 | 65%; 1/1 | O5 |
| P6 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 68.6pp; 0/0 | 70%; 1/1 | O5 |
| P7 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 31.3pp; 0/0 | 75%; 1/1 | O5 |
| P8 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 54.9pp; 0/0 | 80%; 1/1 | O5 |
| P9 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 28.5pp; 0/0 | 80%; 1/1 | O5 |
| P10 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 35.3pp; 0/0 | 80%; 1/1 | O5 |

Terminal: revenue 64,515.5; gross margin 36%; opex 12%; net income 12,387.0; D&A 645.2; capex 967.7; WC investment 206.7; other reinvestment 3,428.2; net investment 3,957.5; owner cash 8,429.5; reinvestment rate 31.95%; RONIC 9.39%/9.12%; terminal value 131,916.6.

## O6 Contracted Incumbent — 50%

NBMs are renewed, supply is extended or replaced, and conventional datacenter SSDs remain the principal earnings engine. Gross margin fades from 84% to 47% and P10 owner-cash margin to 20.1%.

Value is **$2,429.68 pre-split**, **$303.71 post-split**; no-borrow value is identical. Explicit PV is $223,765.1 million, terminal PV $135,394.3 million, and excess assets $5,995.0 million. Rate sensitivity is $2,763.88 / $2,429.68 / $2,179.70. Holding P5 ratios gives $3,830.25.

| P | DC | Edge | Consumer | Revenue | Gross profit | Opex | EBIT | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 24,076.2 | 26,169.8 | 2,093.6 | 52,339.6 | 43,965.2 | 3,140.4 | 40,824.9 | 5,838.0 | 34,986.9 |
| P2 | 28,409.9 | 28,786.8 | 2,135.5 | 59,332.1 | 48,652.3 | 3,559.9 | 45,092.4 | 6,763.9 | 38,328.6 |
| P3 | 32,955.5 | 31,377.6 | 2,178.2 | 66,511.2 | 53,209.0 | 4,323.2 | 48,885.8 | 7,821.7 | 41,064.0 |
| P4 | 37,569.3 | 33,887.8 | 2,221.7 | 73,678.8 | 57,469.4 | 5,157.5 | 52,311.9 | 8,893.0 | 43,418.9 |
| P5 | 41,326.2 | 36,259.9 | 2,266.2 | 79,852.3 | 59,889.2 | 5,988.9 | 53,900.3 | 9,702.1 | 44,198.2 |
| P6 | 44,632.3 | 38,435.5 | 2,311.5 | 85,379.3 | 59,765.5 | 6,830.3 | 52,935.2 | 10,057.7 | 42,877.5 |
| P7 | 47,756.6 | 40,357.3 | 2,357.7 | 90,471.6 | 57,901.8 | 7,690.1 | 50,211.7 | 10,042.3 | 40,169.4 |
| P8 | 50,621.9 | 41,971.6 | 2,404.9 | 94,998.4 | 55,099.1 | 8,549.9 | 46,549.2 | 9,309.8 | 37,239.4 |
| P9 | 53,153.0 | 43,230.7 | 2,453.0 | 98,836.7 | 51,395.1 | 9,389.5 | 42,005.6 | 8,401.1 | 33,604.5 |
| P10 | 55,279.2 | 44,527.6 | 2,502.0 | 102,308.8 | 48,085.2 | 10,230.9 | 37,854.3 | 7,570.9 | 30,283.4 |

Interest is zero; EBIT equals pretax income.

| P | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 34,986.9 | 261.7 | 418.7 | 697.0 | 785.1 | 0.0 | 33,347.8 | 63.7% |
| P2 | 38,328.6 | 356.0 | 593.3 | 699.3 | 1,186.6 | 0.0 | 36,205.3 | 61.0% |
| P3 | 41,064.0 | 465.6 | 798.1 | 717.9 | 1,662.8 | 0.0 | 38,350.8 | 57.7% |
| P4 | 43,418.9 | 589.4 | 1,031.5 | 716.8 | 2,210.4 | 0.0 | 40,049.7 | 54.4% |
| P5 | 44,198.2 | 718.7 | 1,197.8 | 617.4 | 2,395.6 | 0.0 | 40,706.2 | 51.0% |
| P6 | 42,877.5 | 853.8 | 1,451.4 | 552.7 | 2,561.4 | 0.0 | 39,165.7 | 45.9% |
| P7 | 40,169.4 | 904.7 | 1,628.5 | 509.2 | 2,714.1 | 0.0 | 36,222.2 | 40.0% |
| P8 | 37,239.4 | 950.0 | 1,805.0 | 452.7 | 2,850.0 | 0.0 | 33,081.7 | 34.8% |
| P9 | 33,604.5 | 988.4 | 1,976.7 | 383.8 | 2,965.1 | 0.0 | 29,267.2 | 29.6% |
| P10 | 30,283.4 | 1,023.1 | 2,046.2 | 347.2 | 8,304.9 | 0.0 | 20,608.2 | 20.1% |

| P | Operating cash | NWC | Productive/FV assets | Goodwill | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 1,500.0 | 5,234.0 | 3,844.1 | 4,995.0 | 15,573.1 | 0.0 |
| P2 | 1,500.0 | 5,933.2 | 5,268.1 | 4,995.0 | 17,696.3 | 0.0 |
| P3 | 1,500.0 | 6,651.1 | 7,263.4 | 4,995.0 | 20,409.5 | 0.0 |
| P4 | 1,500.0 | 7,367.9 | 9,915.9 | 4,995.0 | 23,778.7 | 0.0 |
| P5 | 1,500.0 | 7,985.2 | 12,790.5 | 4,995.0 | 27,270.8 | 0.0 |
| P6 | 1,500.0 | 8,537.9 | 15,949.6 | 4,995.0 | 30,982.5 | 0.0 |
| P7 | 1,500.0 | 9,047.2 | 19,387.5 | 4,995.0 | 34,929.6 | 0.0 |
| P8 | 1,500.0 | 9,499.8 | 23,092.4 | 4,995.0 | 39,087.3 | 0.0 |
| P9 | 1,500.0 | 9,883.7 | 27,045.9 | 4,995.0 | 43,424.6 | 0.0 |
| P10 | 1,500.0 | 10,230.9 | 36,373.9 | 4,995.0 | 53,099.8 | 0.0 |

| P | Formal/pass | FV/pass | HBF/pass | 3y gap; firm loss/pass | Outside NBM/pass | Assigned |
|---|---:|---:|---:|---:|---:|---|
| P1 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 30%; 0/0 | O6 |
| P2 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 0.0pp; 0/0 | 32%; 0/0 | O6 |
| P3 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 19.2pp; 0/0 | 35%; 0/0 | O6 |
| P4 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 24.9pp; 0/0 | 40%; 0/0 | O6 |
| P5 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 25.6pp; 0/0 | 45%; 0/0 | O6 |
| P6 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 27.7pp; 0/0 | 45%; 0/0 | O6 |
| P7 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 29.3pp; 0/0 | 40%; 0/0 | O6 |
| P8 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 29.2pp; 0/0 | 40%; 0/0 | O6 |
| P9 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 28.5pp; 0/0 | 40%; 0/0 | O6 |
| P10 | 0/0 | 100%; 0%/0 | 0; 0%; 0/0 | 27.4pp; 0/0 | 40%; 0/0 | O6 |

Terminal: revenue 105,378.1; gross margin 47%; opex 10%; net income 31,191.9; D&A 1,053.8; capex 2,107.6; WC investment 306.9; other reinvestment 8,604.8; net investment 9,965.5; owner cash 21,226.4; reinvestment rate 31.95%; RONIC 9.39%/9.12%; terminal value 332,182.3.

## Valuation synthesis

| ID | Name | Probability | Per-share value | Weighted contribution |
|---|---|---:|---:|---:|
| O1 | Formal Restructuring | 1% | $198.31 | $1.98 |
| O2 | Supply Fracture | 4% | $1,012.12 | $40.48 |
| O3 | HBF Platform | 14% | $3,294.89 | $461.28 |
| O4 | Competitive Displacement | 9% | $695.98 | $62.64 |
| O5 | Contract Reset | 22% | $1,035.82 | $227.88 |
| O6 | Contracted Incumbent | 50% | $2,429.68 | $1,214.84 |
| **Total** | **Scenario value** | **100%** | **$2,009.11** | **$2,009.11** |

Post-split equivalent scenario value: **$251.14 per share**.

No equity floor binds. Because `L=0`, every reported net-borrowing-zero value equals its principal outcome value. No outcome ID or probability changed from Weigh, so there is no probability change log.