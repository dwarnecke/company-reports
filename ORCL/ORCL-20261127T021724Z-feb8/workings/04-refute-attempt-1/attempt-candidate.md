# Oracle Corporation — Refute

**Valuation date:** November 26, 2026  
**Security:** Oracle Corporation common stock, NYSE: ORCL  
**Units:** U.S. dollars; financial amounts in millions except per-share amounts.

Figures are marked **[S] sourced**, **[D] derived**, or **[J] judgment**. All sources were retrieved November 26, 2026.

## Findings

One reproducible calculation error changes the valuation materially. The model correctly calculated terminal reinvestment but set terminal net borrowing to zero in A, B, and D. The required terminal formula instead specifies `L × net investment` for every going concern. Oracle’s near-term flat-debt plan does not override that terminal formula or establish a different capital structure after 2036.

Correcting this raises the probability-weighted value from **$117.79 to $144.86 per share [D]**, a signed increase of **$27.07**. No outcome or probability change is supported.

### Baseline and arithmetic

The independent calculation in `04-refute-recompute.ps1` does not import the model-stage script and uses `[decimal]` arithmetic and repeated division. Its known-value check gives `100 / 1.10 = 90.90909090909090909090909091`.

The TTM baseline through August 31, 2026 was rebuilt as FY2026 less Q1 FY2026 plus Q1 FY2027:

- Revenue: **$71.776 billion [D]**
- Operating income: **$23.057 billion [D]**
- Reported net income: **$18.920 billion [D]**
- D&A: **$10.881 billion [D]**
- Capex: **$75.660 billion [D]**
- SBC: **$4.814 billion [D]**
- Ordinary working-capital investment excluding income-tax timing and financing-component prepayments: **$0.205 billion [D]**
- Working-capital investment including those reported balances: **negative $16.431 billion**, a cash release [D], including **$15.955 billion** from customer prepayments carrying a significant financing component [D].
- Other reinvestment under the research-stage convention: **$1.874 billion [D]**
- Illustratively normalized net income: **$16.461 billion [D/J]**
- Cash net borrowing: **$34.511 billion [D]**
- Diagnostic owner cash flow: **negative $15.886 billion excluding financing prepayments, or positive $0.750 billion including all reported working-capital movements [D/J]**.

The difference demonstrates that recent cash flow depends heavily on advance customer funding. It does not change the forecast because the outcome schedules model their own working-capital paths. Inputs come from Oracle’s FY2026 statements and Q1 FY2027 statements and cash-flow reconciliations. **O10-K pp. 64–67 and OQ1 pp. 1–5.**

The following checks held:

- `r = 4.85% + 4.41% = 9.26% [D]`. Treasury’s November 25 row reports the 10-year nominal par yield at 4.85%; Damodaran’s November 1 update reports a 4.41% trailing-12-month adjusted-payout ERP. **T; ERP**
- Probabilities sum to **1.00 [D]**.
- `L = 134,522 / (134,522 + 67,196) = 66.688149% [D]`, using filed borrowings plus finance leases and filed equity. **OQ1 balance sheet and Note 6**
- Diluted shares remain **3,175.181182 million [D/J]**: 3,023.736 million September shares, 86.206897 million November shares, 34 million employee-plan dilution, and 31.238285 million maximum preferred conversion. **OQ1 cover and Note 10; O8-K Item 8.01; O424B5 p. S-3**
- The repeated discount factors are **0.91524803, 0.83767896, 0.76668402, 0.70170604, 0.64223507, 0.58780439, 0.53798681, 0.49239137, 0.45066023, and 0.41246589 [D]**.
- Before correcting terminal borrowing, the independent calculation reproduced A, B, C, and D to six decimal places.
- All six segment totals add in every period; all 40 operating balance sheets balance to zero.
- SBC remains an expense and is never added back.
- Equity remains positive before flooring in every going concern; E remains a zero common recovery.

### Period 1 and forecast timing

The model’s first periods end November 26, 2027, six months after FY2027. They are therefore not directly comparable with Oracle’s **$90 billion-plus FY2027 revenue guidance [S/J]**.

Period-1 revenue is A $119.501 billion, B $111.935 billion, C $91.698 billion, and D $107.900 billion [D/J]. Oracle places large-contract RPO conversion and peak capacity additions in FY2027–FY2028 and guides to more than $225 billion in FY2030, but does not disclose annual FY2028 or FY2029 revenue guidance. Q1 revenue was $19.345 billion and $664 billion of RPO was scheduled 13% in the next twelve months and 37% in months 13–36. These facts permit but do not prove the modeled ramps. There is consequently no sourced basis for replacing them. **OQ1 pp. 2, 6 and 18; CFO slides 4, 8–9 and 28**

Period-10 growth remains within two percentage points of terminal growth:

- A: 4.8% versus `g=4%`
- B: 3.0% versus `g=3%`
- C: 3.4% versus `g=3%`
- D: 2.4% versus `g=2%`

### Outcomes and probabilities

The outcomes are not merely optimistic and pessimistic versions of the same cause:

- A requires contract performance and a durable strategic OCI/database position.
- B requires contract performance but no durable independent OCI moat.
- C is caused by counterparty or delivery impairment before committed investment is recovered.
- D requires the database/support moat itself to fail while the AI contracts perform.
- E additionally requires capital-market closure or formal restructuring.

Oracle’s filings support each mechanism: customer concentration and long lease commitments support C/E; competition and migration risk support D; the installed base and migration friction support A/B/C; and completed financing plus continuing core profitability argue against E. The numerical probabilities remain judgments, but their rationales are neither missing nor internally contradictory. **O10-K pp. 10–11 and 17–30; OQ1 Note 6 and Risk Factors; CFO slides 14–18 and 23–28; OST paragraphs 1–3**

### Moats and terminal returns

The moat test also survives:

- A’s `R=12.00%` is conditional on the outcome-dependent multicloud, database-engineering, and specialized-capacity position becoming durable alongside the existing database captivity moat. That condition is the cause distinguishing A from B and D, rather than an unconditional claim that scale alone is a moat.
- B’s `R=11.50%` and C’s `R=10.50%` rest only on the surviving database/support franchise. Applications, license and support represent approximately **41% of B’s** and **50% of C’s** period-10 revenue [D], large enough to carry the modest excess return assumed.
- D correctly uses `R=r=9.26%` because its cause is moat failure.
- A’s comparable core categories are only approximately **20% of period-10 revenue [D]**. Its excess return therefore depends on the outcome-dependent strategic position actually materializing; without it, A would no longer be the same outcome. This is a major conditional assumption, but the outcome structure already prices its failure through B and D.

Oracle’s historical FY2026 ROIC benchmark is approximately **11.12% [D]**. Management’s illustrative 28% project ROI is differently defined, non-GAAP, and not used as the terminal return. **O10-K financial statements; CFO slides 11–18 and 20**

### Economics and remaining limitations

The terminal reinvestment calculations themselves were correct:

- A: `$106,665.795 × 4% / 12% = $35,555.265`
- B: `$35,698.002 × 3% / 11.5% = $9,312.522`
- C: `$21,482.415 × 3% / 10.5% = $6,137.833`
- D: `$23,765.665 × 2% / 9.26% = $5,132.973`

Each figure is P11 NOPAT multiplied by `g/R` [D]. The model’s period-10 capex, D&A and working-capital ratios also converge reasonably toward these terminal investment requirements.

The following remain material limitations but are not proven errors:

- Segment margin, customer concentration, utilization, renewal pricing and contract-level cancellation protection remain undisclosed. The exact cost stacks are judgments.
- The single 20% tax rate and consolidated NOL schedule cannot be mapped to jurisdiction-specific tax limitations from Oracle’s disclosures. No evidence establishes a superior allocation.
- Excess assets remain **$0 [J]**. Oracle had $37.077 billion of August cash and marketable securities and subsequently raised $20 billion gross, but management describes that funding as necessary for the investment cycle. Treating it as distributable would conflict with that evidence. **OQ1 balance sheet; CFO slides 24–28; OST**
- The evidence cannot establish that hypothetical owners would fund every forecast shortfall without share issuance. That is a required model convention, not a factual financing commitment. It is particularly consequential in C, where the weigh stage otherwise contemplated additional equity.
- The exact diluted share count will remain uncertain until a subsequent filing updates employee awards and the preferred conversion ratio. No later filing existed by the valuation date.
- The SEC’s Oracle directory showed its latest filing as the November 4 financing 8-K. Oracle’s November 20 funding statement was the latest material company release located. Thus no filing or release after the November 26 valuation date could alter the analysis as of retrieval. **SEC-DIR; OST**

## Corrections

The terminal formula requires:

`P11 owner cash flow = P11 net income − P11 net investment + L × P11 net investment`

The original model instead continued A’s flat-debt policy and B/D’s repay-only policies into perpetuity. Oracle’s slide 26 says gross debt should remain flat following the new financing while discussing near-term balance-sheet strength and FY2029 leverage. It does not establish a permanent post-2036 financing policy. More importantly, the stage’s specified terminal formula contains no such exception. **CFO slide 26**

The correction is:

| ID | P11 net income | P11 net investment | Correct P11 borrowing | Correct P11 owner cash flow | Correct terminal value |
|---|---:|---:|---:|---:|---:|
| A | $99,728.739 | $35,555.265 | $23,711.148 | $87,884.622 | $1,670,810.298 |
| B | $32,552.266 | $9,312.522 | $6,210.349 | $29,450.092 | $470,448.758 |
| C | $10,056.305 | $6,137.833 | $4,093.207 | $8,011.680 | $127,982.104 |
| D | $18,230.590 | $5,132.973 | $3,423.085 | $16,520.702 | $227,557.879 |

All figures are **[D]**. C was already correct and is shown for completeness.

Corrected valuation bridges:

- **A:** explicit PV $234,942.641 plus terminal PV $689,152.255 equals $924,094.896 million, or **$291.04 per share [D]**.
- **B:** explicit PV $94,420.262 plus terminal PV $194,044.065 equals $288,464.328 million, or **$90.85 per share [D]**.
- **C:** explicit PV negative $9,417.443 plus terminal PV $52,788.252 equals $43,370.810 million, or **$13.66 per share [D]**.
- **D:** explicit PV $11,482.322 plus terminal PV $93,859.863 equals $105,342.185 million, or **$33.18 per share [D]**.
- **E:** common recovery remains **$0.00 [J]**.

The no-new-borrowing sensitivities for A, B and D equal their former base values because those cases now remove the corrected terminal borrowing. No outcome definitions or probabilities change.

## Sources

All sources were retrieved **November 26, 2026**.

- **T:** U.S. Department of the Treasury, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), November 25, 2026 row, 10-year column.
- **ERP:** Aswath Damodaran, NYU Stern, [Damodaran On-line—Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), November 1, 2026 update, trailing-12-month adjusted-payout ERP.
- **O10-K:** Oracle Corporation, [Form 10-K for the year ended May 31, 2026](https://www.sec.gov/Archives/edgar/data/1341439/000119312526277521/orcl-20260531.htm), Risk Factors pp. 17–30; MD&A pp. 42–54; financial statements pp. 64–67; debt and lease notes pp. 83–91; tax note pp. 96–100; segment and revenue note pp. 101–102.
- **OQ1:** Oracle Corporation, [Form 10-Q for the quarter ended August 31, 2026](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm), cover; financial statements pp. 1–5; Notes 1, 3, 6, 7, 9 and 10; MD&A pp. 28–34.
- **O8-K:** Oracle Corporation, [Form 8-K dated November 2, 2026](https://www.sec.gov/Archives/edgar/data/1341439/000119312526447507/d131790d8k.htm), Item 8.01.
- **O424B5:** Oracle Corporation, [Common-stock prospectus supplement dated November 2, 2026](https://www.sec.gov/Archives/edgar/data/1341439/000119312526442729/d181425d424b5.htm), p. S-3.
- **CFO:** Oracle Corporation, [2026 Investor Day CFO Presentation](https://s23.q4cdn.com/440135859/files/doc_downloads/2026/10/Oracle-Investor-Day-Meeting/vFinal/2026-Investor-Day-CFO-presentation.pdf), slides 4, 8–18, 20 and 23–28.
- **OST:** Oracle Corporation, [Oracle Statement](https://www.oracle.com/news/announcement/oracle-statement-2026-11-20/), November 20, 2026, paragraphs 1–3.
- **FED:** Board of Governors of the Federal Reserve System, [September 16, 2026 Summary of Economic Projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), Table 1.
- **SEC-DIR:** U.S. Securities and Exchange Commission, [Oracle EDGAR filing directory](https://www.sec.gov/Archives/edgar/data/1341439/), top dated entries.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | A, B and D omitted the required `L × P11 net investment` terminal borrowing; Oracle’s near-term flat-debt presentation does not override the specified terminal formula. **CFO slide 26; model-stage terminal formula** | Confirmed; applied | **+$27.07** |
| R2 | Assumption | The outcomes might be bull/bear tails, but filings support separate causes—OCI moat success/failure, contract impairment, core-moat failure and capital-market closure. **O10-K Risk Factors; OQ1 Note 6; CFO slides 14–28** | Rejected | $0.00 |
| R3 | Assumption | Returns above `r` might lack qualifying moats, but A explicitly depends on an outcome-dependent strategic barrier, B/C retain a sufficiently large database/support franchise, and D already uses `R=r`. **O10-K pp. 10–11 and 17–30; CFO slides 11–20** | Rejected | $0.00 |
| R4 | Assumption | Period-1 revenue might contradict guidance, but it ends six months after FY2027 and Oracle discloses no FY2028 revenue figure that disproves the modeled ramps. **OQ1 pp. 6 and 18; CFO slides 4, 8–9 and 28** | Rejected | $0.00 |
| R5 | Calculation error | Independent decimal recomputation reproduced every original value before R1, all discount factors, segment totals, owner-cash-flow identities and 40 balance checks. **O10-K; OQ1; 04-refute-recompute.ps1** | Rejected | $0.00 |
| R6 | Assumption | Treating cash and investments as excess might add value, but management identifies the financing and cash resources as required for the buildout and future self-funding. **OQ1 balance sheet; CFO slides 24–28; OST paragraphs 1–3** | Rejected | $0.00 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Scaled Platform | $232.48 | **$291.04** |
| B — Managed Harvest | $77.96 | **$90.85** |
| C — Contract Impairment | $13.66 | **$13.66** |
| D — Core Migration | $27.05 | **$33.18** |
| E — Financial Restructuring | $0.00 | **$0.00** |
| **Probability-weighted** | **$117.79** | **$144.86** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $373.08 | $235.57 | $232.48 | $298.85 |
| B | $111.92 | $75.57 | $77.96 | $97.95 |
| D | $42.04 | $26.37 | $27.05 | $51.10 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Scaled Platform | 0.40 | $291.04 |
| B | Managed Harvest | 0.25 | $90.85 |
| C | Contract Impairment | 0.25 | $13.66 |
| D | Core Migration | 0.07 | $33.18 |
| E | Financial Restructuring | 0.03 | $0.00 |
| **Probability-weighted** |  | **1.00** | **$144.86** |

## Change log

| Finding | ID | Probability before -> after | Value before -> after |
|---|---|---:|---:|
| R1 | A | 0.40 -> 0.40 | $232.48 -> $291.04 |
| R1 | B | 0.25 -> 0.25 | $77.96 -> $90.85 |
| R1 | D | 0.07 -> 0.07 | $27.05 -> $33.18 |