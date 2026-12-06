# SPCX — Refute stage

**Valuation date:** November 24, 2026  
**Units:** USD millions except per-share amounts, percentages, and shares  
**Corrected probability-weighted fair value:** **$20.02 per share**, versus $19.55 in the model stage.

I reproduced the original $19.5516 weighted value independently before applying corrections. Three findings change value; none changes the outcome definitions or probabilities.

## Findings

### R1 — Non-operating investments were omitted from excess assets

The model removed non-operating investment income from forecast earnings but did not add the corresponding assets to equity value. At September 30, SpaceX held:

- Bitcoin: $1,573
- Investments in unconsolidated affiliates: $653
- Long-term government securities: $283
- Long-term corporate debt securities: $14
- Total omitted assets: **$2,523**

These assets are not needed to produce the forecast operating income, and their investment income and fair-value changes are excluded from forecast net income. Leaving them inside invested capital therefore loses their value.

Corrected excess assets are:

`$51,294 cash + $38,561 short-term securities − $3,204.3 minimum operating cash + $2,523 omitted investments = $89,173.7`

This changes opening invested capital from $129,106.3 to **$126,583.3** and debt share `L` from 30.1991% to **30.8011%**. The effect includes both the added assets and the resulting change in forecast borrowing.

Source: Space Exploration Technologies Corp., [Form 10-Q for September 30, 2026](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), Note 7 “Financial Instruments,” p. 16, and Note 8 “Investments in Unconsolidated Affiliates,” p. 16; retrieved November 24, 2026.

**Applied weighted effect: +$0.23 per share.**

### R2 — Period-one SI revenue used stale contract terms

The model’s $38–$42 billion period-one SI starting revenue relied partly on SpaceX’s June prospectus disclosure of an approximately $1.25 billion monthly Anthropic arrangement. Anthropic’s later November 19 prospectus supersedes that evidence: several amended SpaceXAI arrangements total up to $120.5 billion through 2029 and reach approximately **$3.1 billion per month** once all capacity is delivered, expected in December 2026. The initial non-cancelable periods end in January and March 2027, after which either party may cancel on 90 days’ notice.

Google separately contracted to pay **$920 million per month** from October 2026 through June 2029, likewise terminable after December 31, 2026 on 90 days’ notice. The disclosed full-capacity run rate is therefore:

`($3.10B + $0.92B) × 12 = $48.24B annually`

That excludes other SI advertising, subscriptions, applications, and infrastructure revenue. I therefore use a conservative rounded **$50 billion period-one SI anchor** for O1–O4, whose causes assume continued terrestrial-capacity demand. O5 already incorporates demand erosion, while O6 captures termination combined with failed financing.

Sources: Anthropic, PBC, [Final Prospectus, Rule 424(b)(4)](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), “Infrastructure Service Arrangements,” p. 179; and SpaceX, [Google Cloud Service Agreement free-writing prospectus](https://www.sec.gov/Archives/edgar/data/1181412/000162828026041150/spacexagreementfwp.htm), lines 4–6; both retrieved November 24, 2026.

This does not change probabilities. The weigh stage already used the amended Anthropic disclosure and treated the cancellation provisions as downside evidence. The error was the model’s failure to carry that evidence into period-one revenue.

**Applied weighted effect: +$1.31 per share.**

### R3 — O1’s terminal return rested on a future capability, not a current moat

O1 used `R = 21.29%`, justified by an aerospace-and-defense return benchmark and a “Starship–V3–Connectivity–SI” loop. Research had correctly concluded that rapid Starship reuse, orbital compute, and the SI infrastructure build are not moats in place today.

After correcting SI revenue, the presently demonstrated Space and Connectivity barriers produce only **45.85% of O1’s period-10 operating income**. The balance depends on SI and future integration capabilities that the outcome hopes will develop. That is insufficient under the model policy requiring a current, period-10-capable moat in a segment large enough to carry consolidated NOPAT.

O1’s terminal `R` is therefore reduced to `r = 9.32%`. Period-11 reinvestment rises from an above-cost-return assumption to:

`(4.00% / 9.32%) × $53,274.3 NOPAT = $22,864.5`

The O1 terminal value consequently falls from the value produced after R2.

O2 and O3 survive the same test:

- O2’s current launch–Connectivity loop supplies **68.73%** of period-10 operating income. Its 10.38% return benchmark is the January 2026 U.S. wireless-telecom return on capital.
- O3’s presently existing X real-time graph and distribution barrier sits in SI, which supplies **76.71%** of period-10 operating income. Its 17.69% benchmark is the total nonfinancial-market return, below the 50.17% software-system/application result.

Source: Aswath Damodaran, [Margin/ROIC by Sector—United States](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/mgnroc.html), January 2026 data, Aerospace/Defense, Software (System & Application), Telecom (Wireless), and Total Market without financials rows; retrieved November 24, 2026. Current operating evidence is in the SpaceX [Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), Note 18, pp. 31–33; retrieved November 24, 2026.

**Applied weighted effect: −$1.07 per share.**

### Tests that did not produce corrections

- **Arithmetic and timing held.** The independent reconstruction reproduced every original outcome to less than one cent, used period-end cash flows, and rebuilt discount factors by repeated multiplication. Every annual operating balance sheet balanced to zero, and every owner-cash-flow identity equaled `net income − net investment + borrowing`.
- **The discount rate held.** The November 24 Treasury ten-year par yield was 4.91%, and Damodaran’s November 1 trailing-twelve-month adjusted-payout ERP was 4.41%, giving exactly **9.32%**. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 24 row and 10-Year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums, November 1, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved November 24, 2026.
- **Probabilities sum to 1.00.** O4 has precedence upon a definitive Tesla combination, O6 upon restructuring, and O1/O2/O3/O5 then separate distinct moat and operating causes. Contract termination, recession, launch failure, and financing conditions remain conditions within those paths rather than duplicative outcomes.
- **Period-10 margins were not disproved.** Corrected margins of 21.87%, 15.28%, 27.48%, and 10.27% remain within or near the mixed-sector benchmarks cited by the model. The moat test gates `R`, not the margin. [Damodaran, Operating and Net Margins by Sector](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/datafile/margin.html), January 2026 data; retrieved November 24, 2026.
- **O4’s fair-exchange identity held.** Under the model’s explicit no-synergy, fair-exchange convention, `combined equity × SPCX share of combined equity` equals the standalone SPCX leg. No definitive exchange ratio has been filed; that remains a limitation rather than a reproduced calculation error. Tesla’s filing confirmed only that a special committee was evaluating a possible transaction. Tesla, Inc., [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1318605/000162828026066775/tsla-20260930.htm), Part II, Item 5; retrieved November 24, 2026.
- **No post-valuation company filing can change the analysis as of the same-day valuation date.** The latest company-filed current report reviewed was the November 6 director-resignation 8-K. Same-day transaction reporting did not supply a signed agreement, exchange ratio, or other primary evidence.

## Corrections and recomputation

### Baseline check

TTM figures use `FY2025 + nine months 2026 − nine months 2025`.

| Line | Calculation | Recomputed TTM |
|---|---:|---:|
| Revenue | 18,674 + 27,083 − 13,714 | 32,043 |
| Operating income | (2,589) + 705 − (1,216) | (668) |
| Net income | (4,937) + (413) − (2,590) | (2,760) |
| D&A | 6,701 + 8,934 − 4,784 | 10,851 |
| Capex | 20,737 + 48,069 − 13,846 | 54,960 |
| SBC | 1,947 + 3,833 − 1,044 | 4,736 |
| Cash from operations | 6,785 + 13,097 − 4,120 | 15,762 |
| Working-capital investment | Research-stage cash-flow bridge | (2,009) |
| Bought intangibles | Reported cash purchase | 866 |

Sources: SpaceX [final prospectus](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm), consolidated statements of operations and cash flows, F-6 and F-9; and SpaceX [Q3 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm), statements of operations and cash flows, pp. 5 and 9. Retrieved November 24, 2026.

The Q3 annualized segment-revenue run rates were $7.068 billion Space, $20.992 billion Connectivity, and $30.240 billion SI. Corrected period-one Space and Connectivity revenue remains close to those run rates; the SI departure is supported by the later capacity contracts discussed in R2. O5’s lower revenue reflects its contract-loss and moat-erosion cause.

No verified balance sheet later than September 30 was available. The subsequent approximately $40 billion GPU lease commitment is therefore treated as asset-tied period-one financing with a matching investment, not as cash already received. SpaceX, [Form 8-K](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm), October 26, 2026, Item 8.01; retrieved November 24, 2026.

### Corrected operating schedules

| ID | Period-1 segment revenue: Space / Connectivity / SI | Period-1 revenue | Period-1 operating income | Period-10 revenue | Period-10 operating income | Period-10 margin | Period-10 owner cash flow |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 8,000 / 25,000 / 50,000 | 83,000.0 | 14,350.0 | 312,296.5 | 68,300.4 | 21.87% | 40,405.3 |
| O2 | 7,500 / 24,000 / 50,000 | 81,500.0 | 14,945.0 | 187,238.7 | 28,603.2 | 15.28% | 14,584.0 |
| O3 | 7,500 / 23,000 / 50,000 | 80,500.0 | 15,285.0 | 272,900.8 | 75,003.3 | 27.48% | 46,426.3 |
| O4 | 7,500 / 24,000 / 50,000 | 81,500.0 | 14,945.0 | 187,238.7 | 28,603.2 | 15.28% | 14,584.0 |
| O5 | 6,500 / 20,000 / 25,000 | 51,500.0 | 4,100.0 | 59,503.6 | 6,108.4 | 10.27% | 340.9 |

SBC remains an expense in operating income and is never added back. The share count remains fixed at 12,811.991424 million under the model-stage convention.

### Terminal and valuation schedules

| ID | `R` | Period-11 NOPAT | Reinvestment / NOPAT | Period-11 net investment | Period-11 owner cash flow | Terminal value | PV periods 1–10 | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 9.32% | 53,274.3 | 42.92% | 22,864.5 | 31,057.2 | 583,782.5 | 84,284.9 | 239,472.0 | 89,173.7 | 412,930.7 | **$32.23** |
| O2 | 10.38% | 22,310.5 | 38.54% | 8,597.5 | 10,869.3 | 204,309.9 | 8,477.2 | 83,809.5 | 89,173.7 | 181,460.4 | **$14.16** |
| O3 | 17.69% | 58,502.6 | 22.61% | 13,228.4 | 43,399.9 | 815,786.7 | 102,546.1 | 334,641.9 | 89,173.7 | 526,361.8 | **$41.08** |
| O4 | 9.32% | 22,310.5 | 42.92% | 9,575.3 | 10,192.6 | 191,590.9 | 8,477.2 | 78,592.1 | 89,173.7 | 176,243.0 | **$13.76** |
| O5 | 9.32% | 4,764.6 | 42.92% | 2,044.9 | (918.3) | (17,261.9) | (26,940.0) | (7,081.0) | 89,173.7 | 55,152.8 | **$4.30** |

All going-concern equity values remain above zero before flooring.

O6’s stated recovery waterfall also reproduces: gross recovery is $100,008.4, unfloored common equity is **−$41,189.0**, or **−$3.2149 per share**, and floored common recovery is zero.

### Reproducibility and limitations

The independent audit is in [04-refute-audit.ps1](/C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261124T210024Z-2d28/workings/04-refute-audit.ps1). It uses `[decimal]`, begins with a known `0.20 + 0.30 = 0.50` check, and constructs discount factors by repeated multiplication.

Remaining limitations do not support another correction:

- The $50 billion period-one SI anchor is a judgment tied to $48.24 billion of disclosed annual capacity fees. Both major contracts can subsequently be cancelled on 90 days’ notice.
- The 12.812 billion diluted-share count uses the Q3 treasury-stock increment as an approximation; award-level valuation-date inputs are unavailable.
- Bitcoin, affiliate investments, and debt securities are added at reported carrying or fair value without liquidity, tax, or control discounts.
- Minimum operating cash of 10% of TTM revenue remains a judgment.
- The final GPU lease rate was not disclosed. The model retains 6.25% interest and the policy treatment of asset-backed financing.
- O4 has no filed transaction agreement or exchange ratio; fair exchange and no synergy remain judgments.
- O6 recovery percentages and termination claims are scenario judgments rather than observable market bids.
- O5 has negative terminal owner cash flow, so its value rises when the discount rate increases because the future funding burden is discounted more heavily.

## Required closing tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model excluded investment income but omitted $2,523 of Bitcoin, affiliate investments, and long-term debt securities from excess assets; SpaceX Q3 10-Q, Notes 7–8, p. 16. | Confirmed; applied | **+$0.23** |
| R2 | Assumption | Period-one SI revenue used stale June Anthropic terms despite the November prospectus disclosing $3.1B monthly SpaceXAI capacity fees, in addition to Google’s $920M monthly agreement; Anthropic 424B4 p. 179 and SpaceX Google FWP lines 4–6. | Confirmed; applied | **+$1.31** |
| R3 | Assumption | O1’s 21.29% terminal `R` depended on unproven Starship and SI barriers, while current protected segments supply only 45.85% of period-10 operating income; SpaceX Q3 10-Q Note 18 and Damodaran Margin/ROIC table. | Confirmed; applied | **−$1.07** |
| R4 | Calculation error | The proposed baseline, timing, owner-cash-flow, discounting, terminal, or balance-sheet arithmetic error was not reproduced; the independent decimal reconstruction matches every original value to less than $0.01. | Rejected | $0.00 |
| R5 | Assumption | The proposed outcome-overlap or probability-rationale defect was not supported: transaction and restructuring precedence make the six causes mutually exclusive, and probabilities sum to 1.00. | Rejected | $0.00 |
| R6 | Assumption | The proposed objection to O2 and O3 terminal `R` was not supported because their current protected segments supply 68.73% and 76.71% of period-10 operating income and their benchmarks are no higher than cited sector returns. | Rejected | $0.00 |
| R7 | Assumption | Missing Tesla terms do not reproduce a valuation error under the stated fair-exchange identity; Tesla Q3 10-Q, Part II Item 5, confirms evaluation but no determination. | Rejected | $0.00 |
| R8 | Assumption | No primary company filing after the November 24 valuation date was available to contradict the outcome set. | Rejected | $0.00 |

### Workings

The recomputed column uses the model’s original inputs, before applying R1–R3.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $34.62 | $34.6156 |
| O2 | $13.74 | $13.7424 |
| O3 | $36.28 | $36.2838 |
| O4 | $13.36 | $13.3624 |
| O5 | $4.10 | $4.0971 |
| O6 | $0.00 | $0.0000 |
| **Probability-weighted** | **$19.55** | **$19.5516** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $37.81 | $28.08 | $26.12 | $22.04 |
| O2 | $16.10 | $12.74 | $10.94 | $11.88 |
| O3 | $50.44 | $34.65 | $36.88 | $25.49 |
| O4 | $15.42 | $12.49 | $10.36 | $11.41 |
| O5 | $3.92 | $4.55 | $2.98 | $2.91 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated flywheel | 0.20 | $32.23 |
| O2 | Connectivity core | 0.25 | $14.16 |
| O3 | Terrestrial SI | 0.15 | $41.08 |
| O4 | Tesla combination | 0.25 | $13.76 |
| O5 | Moat erosion | 0.10 | $4.30 |
| O6 | Financial restructuring | 0.05 | $0.00 |
| **Weighted conclusion** |  | **1.00** | **$20.02** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.20 → 0.20 | $34.62 → $34.86 |
| R1 | O2 | 0.25 → 0.25 | $13.74 → $13.98 |
| R1 | O3 | 0.15 → 0.15 | $36.28 → $36.54 |
| R1 | O4 | 0.25 → 0.25 | $13.36 → $13.60 |
| R1 | O5 | 0.10 → 0.10 | $4.10 → $4.30 |
| R2 | O1 | 0.20 → 0.20 | $34.86 → $37.58 |
| R2 | O2 | 0.25 → 0.25 | $13.98 → $14.16 |
| R2 | O3 | 0.15 → 0.15 | $36.54 → $41.08 |
| R2 | O4 | 0.25 → 0.25 | $13.60 → $13.76 |
| R3 | O1 | 0.20 → 0.20 | $37.58 → $32.23 |