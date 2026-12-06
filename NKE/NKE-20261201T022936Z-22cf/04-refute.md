# 04 Refute — NIKE, Inc. (NYSE NKE)

**Corrected probability-weighted fair value is $24.87 per diluted Class B share as of November 30, 2026.** The independent rebuild reproduced all four outcome values and all four sensitivities. I corrected the gross cash bridge and a source link. The cash correction leaves net excess assets unchanged, and the evidence does not support changing an outcome or its probability.

## Findings and working

### Independent reconstruction

I rebuilt the model from Nike’s filed statements and the stated scenario inputs. The audit script reads only the model’s scenario drivers and independently calculates revenue, net income, operating capital, borrowing, owner cash flow and discounting. I then compared the annual results with the original model. The largest difference across the compared annual amounts was below $0.000001 million, and every annual operating balance reconciled within that tolerance. [Independent PowerShell reconstruction](<C:/Users/Dylan/projects/company-reports/NKE/NKE-20261201T022936Z-22cf/workings/04-refute-recompute.ps1>)

For each going concern, FY2026 plus August 2026 less August 2025 produces **$45,891m revenue, $19,766m gross profit, $4,818m demand creation, $11,190m overhead, $3,758m operating income and $3,093m net income**. It also produces **$750m D&A, $676m cash capex, $688m SBC, $1,627m broad working-capital investment and −$65m other investing cash flow**. Cash from operations was **$2,781m**, or **$2,105m after capex**. Those last two figures are historical cash measures. The valuation uses forecast net income after SBC, plus D&A, less operating investment, plus net borrowing. Nike’s **$986m** FY2026 tariff recovery largely offset the corresponding expense. The outstanding portion was substantially collected after May, and the August 10-Q explains its collection and related tax movement. The forecast correctly excludes a second refund. [NIKE FY2026 Form 10-K, pp. 55 and 58 and Note 1, Cost of Sales][k] · [NIKE August 2026 Form 10-Q, pp. 1, 4 and 33][q]

I verified the nominal November 30 Treasury 10-year par yield of **4.93%** and Damodaran’s November 1 adjusted-payout premium of **4.41%**. Their exact sum is **9.34%**. The December 1 observation was dated after the valuation date. The filed September basic count and August-quarter incremental dilution reproduce **1,485.908829m** diluted equivalents as a proxy. The weights **0.35 + 0.45 + 0.15 + 0.05** sum to **1.00**. [U.S. Treasury, November 30 row and 10 YR column][tsy] · [Damodaran, Equity Risk Premiums, current and previous monthly observations][erp] · [NIKE August 2026 Form 10-Q, cover and Note 6][q]

Period 1 independently rebuilds from December–May FY2027 and June–November FY2028. The common estimated cutoff quarter is **$11,099m revenue and $596m operating income**, compared with the latest filed quarter’s **$11,213m and $888m**. The FY2027 revenue changes are **−8.17%, −8.79% and −9.82%**, and operating margins before modeled Pace charges are **6.03%, 5.75% and 5.21%** in A, B and C. Nike guided to a high-single-digit sales decline and roughly 6% adjusted operating margin. A sits near guidance. B and C assume less favorable pricing and absorption. Management also expected weaker FY2028 margins. The A and B first-half FY2028 stubs have lower margins before Pace than their respective FY2027 full-year checks. Period 2 includes the first half of FY2029, where management described a potential turning point, so its improvement does not establish a contradiction. [NIKE November 2025 Form 10-Q, pp. 1 and 4 and Note 10][q2] · [NIKE August 2026 Form 10-Q, pp. 1 and 22–31][q] · [NIKE November 17 Form 8-K, Exhibit 99.1, FY2027 Outlook][id] · [NIKE Investor Day transcript, Denton’s FY2028–29 discussion][trans]

| Recomputed control, USD millions unless noted | A | B | C |
|---|---:|---:|---:|
| Period 1 revenue | 42,456 | 41,419 | 40,219 |
| Period 1 operating income | 2,052 | 1,544 | 886 |
| Period 1 owner cash flow | 1,472 | 1,152 | 522 |
| Period 10 sales growth / perpetual growth | 3.04% / 3.00% | 2.48% / 2.50% | 1.88% / 2.00% |
| Period 10 operating capital | 24,145 | 20,613 | 16,107 |
| Period 11 NOPAT | 5,714 | 3,263 | 1,322 |
| `g / R × NOPAT` and corresponding operating investment | 1,071 | 653 | 283 |
| Period 11 owner cash flow | 4,726 | 2,552 | 868 |
| PV of periods 1–10 | 21,254 | 12,598 | 5,116 |
| PV of terminal value | 30,525 | 15,277 | 4,840 |

D independently gives **$16,361.35m** proceeds and **$19,061m** claims and costs. Discounting the **−$2,699.65m** period-4 residual at 9.34% gives **−$1.27 per share before the floor** and **$0.00 after**. The valuation depends on the assumed distressed recoveries and creditor claims. Nike’s August filing establishes the starting asset and claim pools. The Quiksilver filing supports the creditor-led mechanism and supplies no applicable Nike recovery rates. [NIKE August 2026 Form 10-Q, p. 3 and Capital Resources][q] · [Quiksilver September 2015 Form 8-K, Item 1.03][quik]

### Outcomes and newer evidence

A and B differ in where Nike can retain an advantage. Nike’s performance growth, alongside declining Sportswear and Jordan demand, shows that specialty strength can persist without a broader lifestyle rebound. A requires the ability to earn repeat full-price placements in both. C requires sustained erosion in performance as well, and D requires a financing event that changes the common-equity claim. China recovery, a Converse transaction, tariffs and a recession can affect more than one continuing business. None provides evidence of a missing independent outcome at the cutoff. The latest filed liquidity, investment-grade ratings and access to ordinary financing support keeping D as a tail, with its 5% also covering distressed recapitalization. [NIKE FY2027 first-quarter transcript, CEO and CFO remarks][call] · [NIKE August 2026 Form 10-Q, pp. 22–34][q] · [adidas Q3 2026 results, Performance, Lifestyle and channels][ad] · [VF September 2026 Form 10-Q, Note 4 and Item 2, Active][vf]

I checked Nike’s filing and release indexes and searched for updates from November 30 through retrieval. The latest company financial statements available remained August 31, the next results were scheduled for December 17, and the disposition of the November **$1,000m** bond remained unverified. November 30 reporting from Hasselt described a possible agreement with the Belgian tax inspectorate and a continuing customs dispute. Nike’s filing confirms the customs claim, guarantees and inability to estimate a loss range. I found no primary record establishing the reported agreement’s payment, its timing, or its relationship to the guarantees. I retained this as a possible one-time cash use in A–C and a potential aggravating condition in D, with no priced adjustment from a reported claim headline. The November 25 USTR proposal also covers Vietnam and Indonesia, both major Nike production locations. Its text calls for comment and hearings, so it remains a landed-cost and pass-through condition in A–C. No final Nike cost or cash amount follows from the proposal. [NIKE SEC filing index][filings] · [NIKE press release index][releases] · [NIKE August 2026 Form 10-Q, Note 11][q] · [NIKE FY2026 Form 10-K, Manufacturing and Note 6][k] · [RTV, November 30 Hasselt court report, secondary lead][rtv] · [USTR November 25 Section 301 announcement, Indonesia, Vietnam and hearing timetable][ustr]

### Moats, incremental economics and fade

- **The barriers support the existing `R` classifications.** Nike’s registered marks and protected trade dress apply to a large brand business and prevent direct appropriation of its identity. Competitors can still sell substitutes. Air-Sole manufacturing and related know-how support selected footwear, with competitor technology and patent expiry limiting their scope. Retail placement is durable only where full-price sell-through keeps earning it. The announced NBA/WNBA/G League and NFL terms run to **2037 and 2038**, respectively, past the November 2036 period-10 date. The return premium rests on the protected brand and the continued product and retail advantages assumed in A and B. It requires no automatic league renewal. C has no continuing enterprise-scale economic advantage and correctly uses `R = r`. [NIKE FY2026 Form 10-K, Manufacturing and Trademarks and Patents][k] · [NIKE basketball league extension, rights and term][nba] · [NIKE NFL extension, scope and term][nfl]
- **The `R` benchmarks are arithmetic checks and judgment anchors.** Nike’s reported FY2026 ROIC is **$3,068m / $16,426m = 18.7%** rounded, which supports **16%** as a lower marginal-return assumption in A. Deckers’ filed earnings, taxes and average book equity reproduce **38.90%** NOPAT to average equity. This measures the whole company, including UGG and its cash, and is no direct HOKA marginal return. Nike management’s **$16bn** FY2026 performance sales figure equals **34.48%** of filed group revenue. If that share were also its share of incremental investment, B’s **12.50%** aggregate `R` would imply roughly **18.50%** in performance, with the balance earning `r`. This is a scale check, since the filings do not disclose investment by performance category. Retaining the discounted benchmark is supportable in the branch where the performance moat persists. The $16bn source is the **October first-quarter call**. [NIKE FY2026 Form 10-K, ROIC reconciliation and consolidated income statement][k] · [NIKE FY2027 first-quarter transcript, CEO remarks][call] · [Deckers FY2026 Form 10-K, consolidated balance sheets, income statement and Note 13][deck]
- **The strongest recoveries depend on gross margin and absorption.** From period 1 to period 10, each additional sales dollar contributes about **28 cents of operating income in A** and **31 cents in B**. In A, the change in gross-margin rate contributes about **$2,060m** to the **$5,266m** operating-income uplift. In B it contributes about **$1,098m** of the **$2,667m** uplift. These bridges also include lower overhead intensity and the expiry of Pace charges. C improves operating income on a smaller revenue base through reduced overhead and lower demands on inventory. A’s 12.00% terminal margin is within Nike’s observed history. Its 2.57% capex share and B’s 2.14% exceed Nike’s FY2023–26 cash-capex range as a share of sales. Those judgments fund the modeled reinvestment and are material. I found no evidence of a spending ceiling or of a cost reduction that would support lowering them. Nike’s October and November Pace disclosures use cumulative and annualized wording. The model carries cash charges and benefits within costs, so it avoids adding the headline savings again. [NIKE FY2026 Form 10-K, pp. 55 and 58 and Notes 1–2][k] · [NIKE FY2023 Form 10-K, pp. 55 and 58][k23] · [NIKE October 1 Form 8-K, Exhibit 99.1, Pace][pace] · [NIKE November 17 Form 8-K, Exhibit 99.1, savings footnote][id]
- **Funding and the terminal restrictions reconcile under the specified method.** The August operating capital bridge gives **$17,363m** and `L = $7,893m / $17,363m`. The explicit forecasts charge interest on opening debt. Their owner cash flows stay positive after SBC, reinvestment and net borrowing. The filing supports refinancing as a basis for a solvent branch, and the precise future spreads and minimum operating cash remain judgments. In period 11, incremental borrowings are about **$487m / $297m / $129m**, whereas mechanically growing the inherited debt by `g` would add about **$295m / $206m / $124m**. This demonstrates the financing transition identified in the model. The specified terminal formula capitalizes period-11 owner cash flow at `r − g`, and I retain it. The period-5 freeze also reproduces the original results. Keeping the frozen margin, capex, D&A and WC ratios while enforcing `g/R` implies an other-investment residual of **$245m / $152m / $114m** in period 11. The sensitivity therefore tests the stated ratios and still funds terminal growth. The residual is an implied funding need from that test. [NIKE August 2026 Form 10-Q, balance sheet, Notes 2 and 13 and Capital Resources][q] · [Independent PowerShell reconstruction](<C:/Users/Dylan/projects/company-reports/NKE/NKE-20261201T022936Z-22cf/workings/04-refute-recompute.ps1>)

## Corrections

1. **Separate the latest dividend declaration from the full payable.** The August 10-Q shows **$613m declared and unpaid** and **$618m total dividends payable**. The cutoff bridge now models **$613m** of cash payment and carries the remaining **$5m** as a prior distribution claim. Estimated gross cash and investments become **$7,045m**, and net excess assets remain **$7,045m − $2,000m operating cash − $5m claim = $5,040m**. Whether the residual was paid by the cutoff or still owed gives the same net amount under this bridge. The rerunnable model now shows both entries. [NIKE August 2026 Form 10-Q, p. 4 and Note 2][q] · [Corrected PowerShell model](<C:/Users/Dylan/projects/company-reports/NKE/NKE-20261201T022936Z-22cf/workings/03-model-dcf.ps1>)
2. **Correct the performance-sales source.** The persistence row for B pointed to Investor Day for a figure stated on the first-quarter earnings call. The corrected source verifies the **$16bn** figure. [NIKE FY2027 first-quarter transcript, Elliott Hill, prepared remarks][call]

All sources were retrieved November 30, 2026, Central Time. Filed inputs and publication dates are sourced. Recomputations are derived. Outcome probabilities, future economics, credit terms and distress recovery assumptions remain judgments. Neither correction changed a probability or per-share value.

[k]: https://www.sec.gov/Archives/edgar/data/320187/000032018726000088/nke-20260531.htm
[k23]: https://www.sec.gov/Archives/edgar/data/320187/000032018723000039/nke-20230531.htm
[q]: https://www.sec.gov/Archives/edgar/data/320187/000032018726000193/nke-20260831.htm
[q2]: https://www.sec.gov/Archives/edgar/data/320187/000032018725000151/nke-20251130.htm
[tsy]: https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve
[erp]: https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm
[id]: https://www.sec.gov/Archives/edgar/data/320187/000032018726000207/q2fy27exhibit991investorday.htm
[pace]: https://www.sec.gov/Archives/edgar/data/320187/000032018726000184/q1fy27exhibit991er.htm
[trans]: https://investors.nike.com/news-events/ir-calendar/detail/20261117-nike-inc-investor-day-2026/transcript
[call]: https://investors.nike.com/financial-information/financial-results/transcript/9591/q1-2027-transcript
[quik]: https://www.sec.gov/Archives/edgar/data/805305/000119312515318615/d36699d8k.htm
[ad]: https://www.adidas-group.com/en/media/press-releases/adidas-achieves-record-results-in-the-third-quarter-of-2026-and-increases-full-year-profit-outlook
[vf]: https://www.sec.gov/Archives/edgar/data/103379/000010337926000135/vfc-20260926.htm
[filings]: https://investors.nike.com/sec-filings/all-sec-filings
[releases]: https://investors.nike.com/news-events/press-releases
[rtv]: https://www.rtv.be/actualiteit-en-nieuws/claim-van-400-miljoen-euro-tegen-sportkledingfabrikant-nike-voor-hasseltse
[ustr]: https://www.ustr.gov/about/policy-offices/press-office/press-releases/2026/november/ustr-makes-determinations-and-proposes-actions-14-section-301-investigations-relating-structural
[nba]: https://about.nike.com/en/newsroom/releases/nike-nba-wnba-g-league-partnership-extension
[nfl]: https://about.nike.com/en/newsroom/releases/nike-nfl-partnership-extension
[deck]: https://www.sec.gov/Archives/edgar/data/910521/000162828026037664/deck-20260331.htm

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The cutoff bridge used the $618m total dividend payable for the latest declaration of $613m and now carries the $5m residual as a prior distribution claim. [NIKE August 2026 Form 10-Q, p. 4 and Note 2][q] | Confirmed, applied | +$0.00 |
| R2 | Calculation error | The B persistence row linked the $16bn performance sales figure to the wrong transcript. [NIKE FY2027 first-quarter transcript, CEO remarks][call] | Confirmed, applied | +$0.00 |
| R3 | Assumption | The reported Belgian agreement and the USTR proposal do not establish a Nike cash charge that can be applied to the valuation. [NIKE August 2026 Form 10-Q, Note 11][q] · [USTR November 25 proposal][ustr] · [RTV court-report lead][rtv] | Rejected | — |
| R4 | Assumption | The observed split between performance and lifestyle supports the separate operating branches, while the financing event provides a distinct trigger for D. [NIKE FY2027 first-quarter transcript][call] · [NIKE August 2026 Form 10-Q, Capital Resources][q] | Rejected | — |
| R5 | Assumption | The stated `R` premiums remain supportable as conditional judgments after checking trademark scope, rights expiry, performance scale and the return benchmarks. [NIKE FY2026 Form 10-K, Item 1 and ROIC reconciliation][k] · [NIKE FY2027 first-quarter transcript][call] · [Deckers FY2026 Form 10-K, consolidated statements][deck] | Rejected | — |
| R6 | Calculation error | The reproduced terminal financing transition and frozen-ratio residual follow from applying the specified borrowing and terminal rules, and the values reproduce under those rules. [Independent reconstruction](<C:/Users/Dylan/projects/company-reports/NKE/NKE-20261201T022936Z-22cf/workings/04-refute-recompute.ps1>) | Rejected | — |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| A — Broad Brand Recovery | $38.24 | $38.24 |
| B — Performance-Led Portfolio | $22.15 | $22.15 |
| C — Shelf Space Erosion | $10.09 | $10.09 |
| D — Financial Restructuring | $0.00 | $0.00 |
| **Probability-weighted** | **$24.87** | **$24.87** |

## Sensitivities

All four checks are shown for each branch. Values are USD per share after the equity floor.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $45.21 | $33.17 | $35.69 | $38.86 |
| B | $25.51 | $19.65 | $20.79 | $21.64 |
| C | $11.05 | $9.34 | $9.77 | $9.06 |
| D | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Broad Brand Recovery | 0.35 | $38.24 |
| B | Performance-Led Portfolio | 0.45 | $22.15 |
| C | Shelf Space Erosion | 0.15 | $10.09 |
| D | Financial Restructuring | 0.05 | $0.00 |
|  | **Probability-weighted fair value** | **1.00** | **$24.87** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| — | — | No changes | No changes |