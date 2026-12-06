# ANT refute — Anthropic, PBC

**Valuation date:** November 24, 2026.

The corrected probability-weighted value is **$47.9753 per share**, versus the model’s $49.2855. The $1.3102 reduction comprises a $0.2323 increase from the exercised over-allotment, a $1.5736 reduction from omitted dilution, and a $0.0311 increase from correcting the tax-loss roll-forward.

The six outcomes and their probabilities remain unchanged. I found no evidence sufficient to alter their definitions, moat treatment, operating assumptions or probabilities.

Figures are classified as **[S] sourced**, **[D] derived**, or **[J] judgment**. Monetary figures are USD millions unless stated otherwise.

## Sources

All sources were retrieved November 24, 2026.

- **S1:** SEC, [Anthropic, PBC, Final Prospectus, Form 424B4](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), November 18, 2026: financial statements at HTML lines 26,556–26,645 and 26,763–26,818; capitalization at 11,060–11,077; diluted-share bridge at 1,590–1,753; no-economic-right classes at 11,214–11,220; offering assumptions at 1,765–1,787; option proceeds and underwriting terms at 24,571–24,603; commitments at 11,764–11,799; tax attributes at 30,107–30,147.
- **S2:** Anthropic, [“Anthropic announces closing of initial public offering…”](https://www.anthropic.com/news/ipo-close), November 20, 2026, lines 32–36.
- **S3:** U.S. Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 23 row, HTML line 792.
- **S4:** Aswath Damodaran, [Implied Equity Risk Premium](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 trailing-12-month adjusted-payout estimate, line 13.
- **S5:** U.S. House Office of the Law Revision Counsel, [26 U.S.C. §172(a)(2)](https://uscode.house.gov/us/usc/119-120/t26/s172/), including the 80% taxable-income limitation.
- **S6:** Anthropic, [IPO Fact Sheet](https://ipo.anthropic.com/documents/us/factsheet.pdf), page 6 and appendix definition of run-rate revenue.
- **S7:** Federal Reserve, [September 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Figure 1, lines 44–72.
- **S8:** Microsoft, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/789019/000119312526323660/msft-20260630.htm), segment results at lines 1,394–1,416 and balance sheet at 2,043–2,106.
- **C1:** [04-refute-recompute.ps1](/C:/Users/Dylan/projects/company-reports/ANT/ANT-20261124T202010Z-f580/workings/04-refute-recompute.ps1), which independently reconstructs the original and corrected valuations using `[decimal]` arithmetic and repeated-multiplication discount factors. Its control calculation is `100 / (1.10 × 1.10) = 82.64462810`.

## Findings

### R1 — exercised over-allotment

The research stage said that no exercise of the 147 million-share option had been disclosed by the valuation date. That is incorrect.

Anthropic announced on November 20 that the underwriters had exercised the option in full and that all 147 million additional shares were sold by Anthropic. The prospectus says the option shares bear no additional underwriting commission. Consequently:

- Shares increase by 147.000 million [S].
- Cash increases by `147 million × $83 = $12.201 billion` [D].
- Pro-forma cash and short-term investments become `232,351 + 12,201 = 244,552` [D].
- Pro-forma equity becomes `128,887 + 12,201 = 141,088` [D].
- With the retained $35 billion operating reserve [J], excess assets become **$209.552 billion** [D].
- `L = 1,674 / (1,674 + 141,088) = 1.172580939%` [D], down from 1.282159297%.

The combined cash, share and financing effects increase weighted value by **$0.2323 per share**.

### R2 — incomplete diluted-share bridge

The previous gross diluted count omitted three rows that the prospectus itself included in its fully diluted bridge: acquisition holdback shares, the post-September matching issuance and the vested matching obligation. It also counted the Class T and F governance shares even though they have no economic rights.

| Gross diluted-share bridge | Shares | Classification |
|---|---:|---|
| Previous model count | 17,616,773,420 | [D] |
| Exercised underwriter option | 147,000,000 | [S] |
| Acquisition holdback | 1,590,190 | [S] |
| Matching issuance | 27,991,850 | [S] |
| Vested matching obligation | 553,441,297 | [S], maximum potential issuance |
| Remove Class T and F shares | (2) | [S], no economic rights |
| **Corrected gross diluted count** | **18,346,796,755** | **[D]** |

The correction retains the model’s conservative gross method. It does not switch to the prospectus’s treasury-stock treatment for options or add option exercise proceeds. The vested matching obligation remains contingent, but excluding it while including unvested RSUs and all option shares was internally inconsistent.

This correction reduces weighted value by **$1.5736 per share**.

### R3 — incomplete NOL roll-forward

The model’s tax schedule had two reproducible formula defects:

1. Forecast pretax losses did not create additional NOL carryforwards.
2. Positive income could be offset by 100% of the opening NOL, although all Anthropic losses arose after 2017 and therefore face the 80%-of-taxable-income limitation in 26 U.S.C. §172(a)(2).

The corrected explicit forecast:

- adds normalized forecast pretax losses to the modeled NOL;
- limits each positive year’s NOL deduction to the lesser of the available NOL and 80% of pretax income;
- retains the model’s $999 million credit balance and 25% normalized combined tax rate;
- continues to use the full normalized tax rate in the terminal year, so temporary attributes are not capitalized forever.

The two changes work in opposite directions, but loss generation dominates in O3–O5. O5 retains $49.477 billion of modeled NOL at period 10 [D]. The correction adds **$0.0311 per share** to weighted value.

The schedule remains simplified: book pretax income is a proxy for taxable income, the 25% rate combines federal, state and foreign tax, and the prospectus warns that Section 382 could limit utilization. Those limitations cannot be resolved without tax-return information.

### Outcome challenge

No outcome or probability change is supported.

- O1–O3 remain mutually exclusive resolutions of the moat question: full-stack moat, enterprise-only moat, or no moat.
- O4 has a distinct safety, legal or deployment-restriction cause.
- O5 has a distinct capacity-utilization and capital-allocation cause.
- O6 is the required default or restructuring outcome rather than a more severe numerical tail of O5.

The extra $12.201 billion of cash modestly strengthens the evidence against O6 but does not contradict its 5% rationale given the approximately $900.9 billion commitment stack. Probabilities still sum exactly to 1.00 [D].

The official investor-relations and SEC records contained no later operating report as of the valuation date. November 23 insider filings record IPO sales, purchases and RSU tax withholding already contemplated by the prospectus; they do not establish a further company-wide share-count adjustment.

### Moat and persistence challenge

All research-stage moats were correctly classified as outcome-dependent rather than already structural. The evidence does show that the underlying barriers exist today—workflow integrations, proprietary model and orchestration knowledge, a multi-layer product stack and cross-cloud distribution—but not that their durability is proven.

O1 and O2 are specifically defined by those barriers becoming structural:

- O1’s assumed moat covers the integrated company, so its 20% `R` can carry consolidated NOPAT if that outcome occurs.
- O2’s enterprise/application layer represents 42.44% of period-10 modeled revenue before considering enterprise Platform consumption [D], so it is not too small to carry the assumed 15% `R`.

Microsoft’s 35.86% derived ROIC is an imperfect benchmark because it includes mature and diversified franchises. Nevertheless, O1 and O2 use materially lower returns, and no primary evidence establishes that 20% or 15% is wrong within the outcomes whose causal premise is moat survival. The objection is therefore rejected. O3–O5 correctly use `R=r`.

The period-10 margins of 35%, 30%, 15%, 10% and 5% remain judgments. O1 and O2 are below Microsoft Intelligent Cloud’s 41.35% FY2026 operating margin and Microsoft’s 46.78% consolidated margin. The lower-outcome margins were explicitly labeled judgments, as permitted by the model-stage policy. No sourced contradiction was found.

## Corrections and recomputation

### Baseline control

The independently reconstructed trailing baseline exactly matches the research stage.

| TTM line through September 30, 2026 | Recomputed amount | Classification |
|---|---:|---|
| Revenue | 35,282 | [D] |
| Operating income/(loss) | (4,096) | [D] |
| Net income/(loss) | (120,897) | [D] |
| Cash from operations | 5,956 | [D] |
| D&A | 266 | [D] |
| Capex | 945 | [D] |
| Working-capital investment | (1,333) | [D], cash source |
| SBC | 3,829 | [D] |
| Leased-asset/equipment prepayments | 1,958 | [D] |
| Acquisition consideration | 760 | [D] |
| Other investing outlays | 248 | [D] |
| Compute and infrastructure expense | 21,753 | [D] |
| R&D | 21,984 | [D] |
| Consumption revenue | 27,977 | [D] |
| Subscription revenue | 7,305 | [D] |

These use FY2025 plus nine months ended September 2026 less the corresponding 2025 period. The inputs are the prospectus statements of operations and cash flows at S1 lines 26,620–26,645 and 26,763–26,818.

### Discount rate, growth and period 1

`r = 4.92% + 4.41% = 9.33%` [D]. Treasury’s newest available nominal 10-year par yield before the valuation date was 4.92% on November 23 [S], and Damodaran’s newest monthly trailing-12-month adjusted-payout ERP was 4.41% on November 1 [S]. The original discount rate is correct.

`g=4.00%` remains a judgment formed from the Federal Reserve’s 2.0% longer-run real GDP and 2.0% PCE inflation medians. Every period-10 growth rate remains within two percentage points of `g`.

Anthropic reported Q3 revenue of $17 billion and October run-rate revenue of approximately $81 billion. The latter annualizes only 28 days of consumption and one month of subscriptions, so it is not guidance. Period-1 scenario revenues of $120, $105, $90, $75 and $60 billion bracket that run rate and reflect twelve months ending November 24, 2027. There is no primary evidence that requires changing them.

The IPO-triggered $14.7 billion SBC catch-up relates principally to prior service and was excluded from normalized income. Recurring SBC remains inside every forecast operating margin and was never added back to owner cash flow. That treatment holds.

### Corrected owner cash flow

The following derived schedule uses:

`owner cash flow = normalized net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

| ID | P1 | P2 | P3 | P4 | P5 |
|---|---:|---:|---:|---:|---:|
| O1 | (15,207.2) | (16,532.2) | (1,628.4) | 29,219.4 | 67,807.2 |
| O2 | (13,622.3) | (12,329.4) | (3,676.2) | 19,178.6 | 41,914.9 |
| O3 | (18,295.1) | (15,562.0) | (6,604.2) | 3,230.8 | 13,113.1 |
| O4 | (29,047.6) | (25,354.2) | (18,735.8) | (5,561.7) | 4,083.6 |
| O5 | (46,393.1) | (36,691.1) | (30,075.4) | (21,365.2) | (11,210.2) |

| ID | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|
| O1 | 93,279.1 | 121,622.1 | 138,254.4 | 153,970.6 | 157,043.1 |
| O2 | 53,262.6 | 63,366.7 | 71,717.9 | 79,271.7 | 80,215.9 |
| O3 | 15,833.8 | 17,597.7 | 19,361.1 | 21,086.0 | 20,292.9 |
| O4 | 4,044.4 | 4,803.0 | 5,430.0 | 6,074.6 | 5,204.8 |
| O5 | (929.4) | 483.9 | 522.4 | 953.9 | 437.7 |

As an endpoint control, O1 period 1 is:

`5,889.516 + 3,600 − 14,400 − (−3,853) − 14,400 + 250.311 = −15,207.173` [D].

All 50 annual operating balance sheets balance to less than $0.000001 million. Debt is charged interest on opening debt, existing debt is refinanced, and new borrowing uses the corrected 1.172580939% debt share.

### Terminal and valuation reconstruction

| ID | Explicit PV | P11 NOPAT | `R` | NOPAT reinvested | P11 net investment | P11 owner CF | Terminal value | PV terminal | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 355,709.7 | 198,988.4 | 20.00% [J] | 20.00% [D] | 39,797.7 | 159,324.2 | 2,989,196.7 | 1,225,070.3 | 209,552.0 | 1,790,332.1 | 97.5828 |
| O2 | 183,321.8 | 100,356.4 | 15.00% [J] | 26.67% [D] | 26,761.7 | 73,688.4 | 1,382,520.8 | 566,602.1 | 209,552.0 | 959,475.9 | 52.2966 |
| O3 | 21,794.9 | 28,867.9 | 9.33% [D] | 42.87% [D] | 12,376.4 | 16,482.9 | 309,247.9 | 126,739.9 | 209,552.0 | 358,086.8 | 19.5177 |
| O4 | (50,940.1) | 12,066.0 | 9.33% [D] | 42.87% [D] | 5,173.0 | 6,799.6 | 127,572.8 | 52,283.5 | 209,552.0 | 210,895.4 | 11.4949 |
| O5 | (117,696.8) | 3,260.9 | 9.33% [D] | 42.87% [D] | 1,398.0 | 1,733.3 | 32,520.2 | 13,327.8 | 209,552.0 | 105,183.1 | 5.7330 |

Each terminal investment is independently calculated as `(g/R) × period-11 NOPAT`. Terminal owner cash flow then deducts that investment and adds `L × investment`.

### O6 recovery test

| Recovery item | Corrected amount | Classification |
|---|---:|---|
| Cash and short-term investments | 244,552.0 | [D] |
| Recovery on reported noncash assets | 5,612.3 | [J], 25% |
| Pro-forma reported liabilities | (125,913.0) | [D] |
| Commitment claim | (178,673.3) | [J], 25% of $714.693 billion |
| Restructuring cost | (12,508.2) | [J], 5% of recoverable assets |
| **Unfloored equity** | **(66,930.2)** | **[D]** |
| Unfloored per share | (3.6481) | [D] |
| **Floored per share** | **0.0000** | **[D]** |

The zero recovery depends on at least approximately 15.64% of the $714.693 billion nonconditional commitment base becoming allowed claims. The prospectus does not establish bankruptcy rejection damages, secured status, setoffs or settlement recoveries. The 25% assumption is therefore weakly evidenced, but there is no sourced alternative with which to replace it. The objection is rejected rather than assigning an arbitrary recovery.

Similarly, no balance sheet after September 30 establishes operating cash movements through November 24. The corrected $244.552 billion remains a pro-forma September balance plus the completed over-allotment, not an observed November 24 cash balance. The retained $35 billion reserve partly addresses this uncertainty; no further numerical adjustment can be proved.

## Required tables

All effects and values below are [D]. Probabilities are [J].

### Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Assumption | The model assumed no underwriter-option exercise, but Anthropic’s November 20 closing release, lines 32–36, confirms full exercise of 147 million primary shares. | Confirmed, applied | +$0.23 |
| R2 | Calculation error | The diluted denominator omitted the acquisition holdback, matching issuance and vested matching obligation and included two no-economic-right shares; SEC prospectus lines 1,713–1,753 and 11,214–11,220. | Confirmed, applied | −$1.57 |
| R3 | Calculation error | The tax roll-forward failed to add forecast losses to NOLs and allowed a 100% NOL offset despite 26 U.S.C. §172(a)(2)’s 80% limit; prospectus lines 30,107–30,147. | Confirmed, applied | +$0.03 |
| R4 | Assumption | The proposed objection that O4–O6 are numerical tails of O1–O3 is contradicted by their distinct deployment, capacity and default causes documented in the prospectus. | Rejected | $0.00 |
| R5 | Assumption | O1/O2 returns above `r` were challenged because all current moats are outcome-dependent, but each outcome explicitly assumes a present barrier becomes structural and large enough to carry NOPAT. | Rejected | $0.00 |
| R6 | Assumption | A reduction to $209.552 billion of excess assets cannot be established because no post-September balance sheet quantifies intervening operating cash movements. | Rejected | $0.00 |
| R7 | Assumption | O6’s 25% commitment-claim recovery is not independently evidenced, but available primary evidence does not establish a different recovery sufficient to replace it. | Rejected | $0.00 |

### Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $100.9566 | $97.5828 |
| O2 | $53.7861 | $52.2966 |
| O3 | $19.5940 | $19.5177 |
| O4 | $11.1170 | $11.4949 |
| O5 | $5.2153 | $5.7330 |
| O6 | $0.0000 | $0.0000 |
| **Probability-weighted** | **$49.2855** | **$47.9753** |

### Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $122.3924 | $80.7802 | $97.3504 | $104.4448 |
| O2 | $63.8674 | $44.4365 | $52.1438 | $56.9373 |
| O3 | $21.2881 | $18.1305 | $19.4450 | $21.9397 |
| O4 | $12.1374 | $11.0042 | $11.4569 | $12.7527 |
| O5 | $5.7600 | $5.7367 | $5.7171 | $6.2852 |

O5 remains slightly non-monotonic because discount-rate changes affect its large early deficits as well as its positive terminal value.

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Frontier compounding | 0.30 | $97.5828 |
| O2 | Enterprise control | 0.25 | $52.2966 |
| O3 | Commodity supplier | 0.20 | $19.5177 |
| O4 | Safety brake | 0.10 | $11.4949 |
| O5 | Capacity retrenchment | 0.10 | $5.7330 |
| O6 | Insolvent restructuring | 0.05 | $0.0000 |
| **Probability-weighted value** |  | **1.00** | **$47.9753** |

### Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.30 → 0.30 | $100.96 → $100.79 |
| R1 | O2 | 0.25 → 0.25 | $53.79 → $54.01 |
| R1 | O3 | 0.20 → 0.20 | $19.59 → $20.11 |
| R1 | O4 | 0.10 → 0.10 | $11.12 → $11.71 |
| R1 | O5 | 0.10 → 0.10 | $5.22 → $5.86 |
| R2 | O1 | 0.30 → 0.30 | $100.79 → $97.58 |
| R2 | O2 | 0.25 → 0.25 | $54.01 → $52.30 |
| R2 | O3 | 0.20 → 0.20 | $20.11 → $19.47 |
| R2 | O4 | 0.10 → 0.10 | $11.71 → $11.34 |
| R2 | O5 | 0.10 → 0.10 | $5.86 → $5.67 |
| R3 | O3 | 0.20 → 0.20 | $19.47 → $19.52 |
| R3 | O4 | 0.10 → 0.10 | $11.34 → $11.49 |
| R3 | O5 | 0.10 → 0.10 | $5.67 → $5.73 |