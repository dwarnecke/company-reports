# Walmart Inc. — Refute stage

**Valuation date:** November 24, 2026, confirmed from the shell.  
**Units:** USD millions except per-share amounts and rates. “Sourced” means reported; “derived” means recalculated from reported inputs; “judgment” means an unchanged forecast assumption.

## Findings

The analysis largely survives refutation. The independent rebuild reproduced the model’s owner cash flows, terminal formulas and values at its original discount rate. One source-timing error changes the valuation: Treasury subsequently published the November 24 valuation-date yield, which is one basis point below the November 23 rate used by the model.

### Discount rate

The newest nominal 10-year par yield on the valuation date is **4.91% on November 24, 2026**, not 4.92% on November 23. Adding Damodaran’s November 1 adjusted-payout ERP of 4.41% gives:

`r = 0.0491 + 0.0441 = 0.0932`

This correction increases probability-weighted value from $38.777598 to $38.841345, or **+$0.06 per share** after rounding. [U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, heading and column definitions lines 562–568, November 23 and November 24 rows lines 792–793, methodology lines 806–808; retrieved November 24, 2026](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value=2026). [Aswath Damodaran, *Equity Risk Premiums*, November 1 update at line 13; retrieved November 24, 2026](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

### Independent baseline and model rebuild

The independent TTM bridge reproduced:

- Revenue: `$713,163 − $522,507 + $554,523 = $745,179`.
- Operating income: `$29,825 − $21,117 + $24,646 = $33,354`.
- Consolidated net income: `$22,270 − $17,878 + $17,114 = $21,506`.
- D&A: `$14,203 − $10,462 + $11,763 = $15,504`.
- Capex: `$26,642 − $18,627 + $22,621 = $30,636`.
- Core working-capital investment: $809.
- Acquisitions: `$53 − $44 + $998 = $1,007`.

These are derived from Walmart’s FY2026 statements and current/prior nine-month figures. The Q3 release independently reports the balance sheet, income statement and cash-flow inputs used in the bridge. [Walmart, *Walmart Reports Third Quarter Results*, Exhibit 99.1, income statement lines 228–259, balance sheet lines 270–323 and cash-flow statement lines 330–383; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

The valuation rebuild used:

- Shares: 7,952.
- Excess assets: $7,929.315.
- Correct debt share: `L = 64,292 ÷ 151,946 = 0.4231240046`.
- Tax: 24%.
- NCI: 2.5% of after-tax consolidated income.
- Debt rate: 4.222251%.
- Opening operating NWC: $(5,259.315).
- Opening net PPE: $146,694.
- Opening other net operating assets: $10,511.315.
- Period-one fiscal-year weights: `68/365` and `297/365`.
- FY2027 segment anchors: Walmart U.S. $504,398; International $147,465; Sam’s $103,367; corporate revenue $83.

The independently derived P1–P10 owner-cash-flow sequences were:

| ID | Owner cash flow, periods 1–10 |
|---|---|
| O1 | 14,542; 15,744; 17,555; 20,324; 23,274; 25,980; 28,317; 30,706; 32,768; 34,468 |
| O2 | 14,720; 15,540; 16,778; 18,377; 20,149; 21,342; 22,368; 23,510; 24,592; 25,502 |
| O3 | 13,416; 12,130; 10,958; 10,528; 10,280; 10,318; 10,517; 10,775; 10,790; 11,107 |
| O4 | 8,849; 9,065; 10,712; 11,700; 13,344; 14,760; 16,098; 17,444; 18,551; 19,733 |

At the original 9.33% rate, the independent values were $47.803643, $36.295649, $17.789987 and $26.371680, reproducing every reported value to the cent. Therefore, the corrected values below differ solely because of the Treasury-yield correction.

All forty forecast balance-sheet rows produced a zero balance error. Owner capital also rolls coherently: the difference between net income and owner cash flow equals the equity-financed share of net investment.

The reusable independent calculation is in [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/WMT/WMT-20261124T201952Z-165d/workings/04-refute-recompute.ps1). It uses `[decimal]` arithmetic, repeated multiplication for discount factors and a successful `7 × 4 = 28` known check.

### Terminal-value audit

| ID | P1–P10 PV | P11 NOPAT | `g / R` | P11 net investment | P11 owner CF | Terminal value | PV of terminal | Equity value | Corrected value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 143,333.182 | 45,822.885 | 26.0000% | 11,913.950 | 33,964.809 | 559,552.047 | 229,532.538 | 380,795.035 | $47.886700 |
| O2 | 122,587.964 | 34,355.605 | 28.5714% | 9,815.887 | 24,429.117 | 386,536.661 | 158,560.301 | 289,077.580 | $36.352814 |
| O3 | 71,123.332 | 16,479.037 | 21.4592% | 3,536.274 | 11,166.008 | 152,541.092 | 62,573.525 | 141,626.172 | $17.810132 |
| O4 | 82,857.842 | 27,373.740 | 23.8095% | 6,517.557 | 19,825.504 | 290,696.538 | 119,245.948 | 210,033.105 | $26.412614 |

Each equity value includes $7,929.315 of excess assets. Each terminal net investment was independently calculated as `(g / R) × P11 NOPAT`; none used a historical balance-sheet return. O3 has no terminal moat, so its corrected `R` falls with `r` to 9.32%. O1 retains 12.50%, and O2/O4 retain 10.50%.

### Period one and fade

The period-one construction does not contradict management guidance. The $755,313 FY2027 total-revenue anchor incorporates current reported currency and membership/other income, while management’s 4.9%–5.2% guidance is constant-currency **net sales**. Moreover, 297 of period one’s 365 days fall in FY2028. Walmart’s guidance is 4.9%–5.2% net-sales growth, 8.0%–8.6% adjusted operating-income growth, tax of 23.5%–24.5% and capex near 4% of net sales. [Walmart Q3 FY2027 release, guidance lines 159–191; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

The period-one revenue/margin results—O1 $787,228/4.53%, O2 $778,442/4.40%, O3 $767,424/4.14%, and O4 $759,625/3.49%—are consistent with a common near-term anchor followed by outcome-specific FY2028 assumptions. No correction is supported.

Holding every outcome’s period-three margins, capex, D&A and NWC ratios through period ten reproduced the model’s pre-fade construction. The corrected sensitivity values appear below.

### ROIC benchmark correction

The model’s 17.38% “TTM ROIC” used January 31, 2026 as beginning capital even though its numerator covers November 1, 2025 through October 31, 2026. The correct beginning date is October 31, 2025.

Holding the model’s January investment-value assumption at both endpoints gives:

- October 2025 invested capital: `$53,127 debt + $102,206 equity + $306 redeemable NCI − $10,582 cash − $5,675 investments = $139,382`.
- October 2026 invested capital: $151,946.
- Average: $145,664.
- Normalized NOPAT: `$33,535 × (1−24%) = $25,486.6`.
- Correct timing-consistent ROIC: `$25,486.6 ÷ $145,664 = 17.4968%`.

Because October investment fair values are unavailable, omitting the unsupported investment offset at both endpoints gives a more conservative 16.8407%. Walmart separately reports ROI of 15.4%, using a different numerator and denominator. [Walmart Q3 release, comparative balance sheets lines 273–323 and ROI calculation lines 702–758; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm).

This benchmark correction does not change `R`. Even the conservative 16.84% cross-check exceeds O1’s 12.50% and O2/O4’s 10.50%; Target independently reported 16.5% TTM ROIC. [Target, *Third Quarter 2026 Earnings*, lines 85–92; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/27419/000002741926000051/a2026q3ex-99.htm).

### Moat test

The moat assignments survive:

- **O1:** procurement scale and the dense network remain, while the integrated membership/data/marketplace barrier becomes durable only inside this outcome. This is an outcome-dependent moat, not an assumed current certainty.
- **O2:** only procurement and physical-network scale survive. `R=10.50%` is just 118 basis points above corrected `r`.
- **O3:** traffic and density advantages fail; no moat is assumed and `R=r`.
- **O4:** only the core U.S. procurement/network barrier survives the reset; affected legal, data and international positions do not qualify.

Walmart itself identifies agentic discovery, traffic loss, failed omnichannel investment and impairment as threats, which supports keeping O3 separate rather than deleting it. [Walmart FY2026 Form 10-K, Item 1A lines 397–410; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm). Costco provides observable support for the scale and membership mechanisms: volume purchasing, rapid turnover and distribution efficiencies at lines 139–158, and 92.3% U.S./Canada renewal at lines 724–729. [Costco FY2026 Form 10-K; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/909832/000090983226000093/cost-20260830.htm).

The previously cited 40.69% derived Costco ROIC is not necessary to sustain any `R` and should not be treated as directly comparable because Costco’s cash and negative-working-capital structure differ materially.

### Outcomes and probabilities

The four outcomes remain causally distinct:

1. A compulsory legal reset is O4.
2. Absent O4, failure of Walmart’s core traffic, procurement and density barriers is O3.
3. If core scale survives, durable success or failure of the newer service flywheel separates O1 from O2.

Thus O1/O2 are not merely optimistic and pessimistic parameterizations of the same cause, and O3 is not merely a lower-margin O2. The probabilities retain their original rationales and sum exactly to 1.00.

Default or liquidation remains unsupported. The latest balance sheet shows $13.432 billion of cash and $64.292 billion of debt, while current operating cash flow remains positive. The legal proceedings can produce monetary or non-monetary relief, but Walmart states that it cannot estimate losses for the Asda, driver-platform and India matters. [Walmart July 2026 Form 10-Q, Note 5 lines 572–629; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000154/wmt-20260731.htm).

No Walmart filing after the valuation date existed at the cutoff. The latest located filing was the November 19 Q3 Form 8-K. [SEC EDGAR, Walmart accession 0000104169-26-000168, filing-detail lines 9–40; retrieved November 24, 2026](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/0000104169-26-000168-index.htm).

## Corrections

Three corrections are applied:

1. **Discount rate:** 9.33% → **9.32%**, changing the weighted value by **+$0.06 per share**.
2. **Debt-share statement:** the correct derived `L` is **0.4231240046**, not 0.4231302381. The original schedules already used the formula-derived number, so valuation effect is $0.00.
3. **Historical ROIC statement:** 17.38% → **17.50%** on the model’s timing-consistent investment convention, with 16.84% as the no-undisclosed-investment-offset cross-check. The terminal returns remain supported, so valuation effect is $0.00.

No outcome, probability, operating path, terminal margin, `g`, moat assignment, financing convention or share count changes.

The $5.675 billion investment balance remains the January 31 disclosed fair value. Walmart’s October release reports $1.296 billion of nine-month investment losses, $115 million of disposal proceeds and a decline in aggregate other long-term assets, but does not provide purchases, carrying values or an October fair-value roll-forward. Those data cannot establish a current balance. [Walmart Q3 release, lines 273–290, 341–362 and 639–655](https://www.sec.gov/Archives/edgar/data/104169/000010416926000168/earningsreleasefy27q3.htm); [Walmart FY2026 Form 10-K, Note 7 lines 2166–2183](https://www.sec.gov/Archives/edgar/data/104169/000010416926000055/wmt-20260131.htm). Retaining it is therefore a disclosed judgment, not a verified valuation-date measurement.

Other unresolved limitations remain:

- Minimum operating cash of 1.5% of revenue is a judgment.
- Q3 statements were furnished and lack full notes.
- The exact valuation-date investment value and point-in-time diluted share count are unavailable.
- International reporting has a one-month lag.
- O3/O4 could face higher refinancing costs than the common 4.222251% assumption.
- O4’s $9 billion reset spending and its classification as other reinvestment are conditional judgments; the legal filings provide no loss estimate or accounting classification.
- Service revenue, membership retention, eCommerce contribution profit and automation-project returns remain undisclosed.
- Stock price, analyst targets and reverse-DCF reasoning were not used.

## Required tables

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | Treasury’s November 24 row reports a 4.91% 10-year yield, so `r` is 9.32%, not the 9.33% obtained from November 23. U.S. Treasury, *Daily Treasury Par Yield Curve Rates*, lines 562–568 and 792–793, retrieved November 24, 2026. | Confirmed—applied | **+$0.06** |
| R2 | Calculation error | `64,292 ÷ 151,946 = 0.4231240046`; the report’s 0.4231302381 was a transcription error, while its schedules used the correct formula. Walmart Q3 balance sheet lines 273–323 and FY2026 Note 7 lines 2175–2183. | Confirmed—applied | +$0.00 |
| R3 | Calculation error | TTM ROIC used January 2026 rather than October 2025 beginning capital; the timing-consistent result is 17.50%, with a 16.84% no-investment-offset cross-check. Walmart Q3 balance sheet lines 273–323 and ROI lines 702–758. | Confirmed—applied | +$0.00 |
| R4 | Assumption | Objection that the January $5.675bn investment value can be mechanically updated is unsupported because October fair value, purchases and carrying value of disposals are undisclosed. Walmart FY2026 Note 7 lines 2166–2183; Q3 lines 273–290 and 341–362. | Rejected | $0.00 |
| R5 | Assumption | Objection that the outcomes overlap or omit default fails: the causal branching is exclusive and current liquidity does not support a measurable insolvency outcome. Walmart Q3 balance sheet/cash flow lines 273–383. | Rejected | $0.00 |
| R6 | Assumption | Objection that `R>r` lacks a qualifying moat fails for O1/O2/O4; the applicable scale/network barriers are material to those outcomes, while O3 correctly uses `R=r`. Walmart FY2026 Item 1A lines 397–410; Costco FY2026 lines 139–158 and 724–729; Target Q3 lines 85–92. | Rejected | $0.00 |
| R7 | Assumption | Objection that period one contradicts guidance fails because guidance is constant-currency net sales while the model uses reported total revenue and a period that is 297/365 FY2028. Walmart Q3 guidance lines 159–191. | Rejected | $0.00 |
| R8 | Calculation error | Independent recomputation found no owner-cash-flow, discounting, terminal-reinvestment, addition or balance-sheet error; all 40 balance rows had zero error and original-rate values matched to the cent. | Rejected | $0.00 |
| R9 | Assumption | Objection that O4’s $9bn reset amount is a sourced liability fails—the model labels it a scenario judgment, and Walmart says the relevant loss ranges cannot be estimated. Walmart July 2026 Form 10-Q, Note 5 lines 572–629. | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Integrated Flywheel | $47.80 | **$47.89** |
| O2 Scale Retailer | $36.30 | **$36.35** |
| O3 Channel Erosion | $17.79 | **$17.81** |
| O4 Forced Reset | $26.37 | **$26.41** |
| Probability-weighted | $38.78 | **$38.84** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $57.86 | $40.76 | $40.86 | $40.83 |
| O2 | $43.15 | $31.41 | $30.79 | $35.04 |
| O3 | $20.10 | $16.01 | $15.23 | $20.23 |
| O4 | $31.23 | $22.85 | $22.59 | $21.22 |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Integrated Flywheel | 0.50 | $47.89 |
| O2 | Scale Retailer | 0.30 | $36.35 |
| O3 | Channel Erosion | 0.15 | $17.81 |
| O4 | Forced Reset | 0.05 | $26.41 |
| **Probability-weighted finding** | **Fair value per share** | **1.00** | **$38.84** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.50 → 0.50 | $47.80 → $47.89 |
| R1 | O2 | 0.30 → 0.30 | $36.30 → $36.35 |
| R1 | O3 | 0.15 → 0.15 | $17.79 → $17.81 |
| R1 | O4 | 0.05 → 0.05 | $26.37 → $26.41 |