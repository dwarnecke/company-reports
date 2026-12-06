# YUMC Refute

The corrected probability-weighted scenario value is **$46.37 per share**, down **$1.58** from the modeled **$47.96**. Four supported corrections were applied: post-balance-sheet repurchases, Sunner’s quoted value, and W1/W2 margins that exceeded their own outcome definitions.

The underlying DCF arithmetic reproduced exactly. The TTM baseline, hurdle rate, probability total, discounting, terminal formula, leverage roll-forward, owner-cash bridges, and balance-sheet identities contained no reproduced calculation error.

Unless stated otherwise, amounts are USD millions; “sourced” means reported in a primary source, “derived” means calculated from sourced inputs, and “judgment” identifies an analytical assumption. Sources were retrieved November 15, 2026, through 02:56 CST.

## Findings

### R1 — Repurchase cash and shares were dated inconsistently

The model used September 30 cash but an October 30 share count and made no adjustment for material repurchases through the November 15 valuation date.

The latest available HKEX return shows:

- November 12 legal issued shares: **337.262762m** sourced.
- Repurchased but not yet cancelled: **0.996186m**, derived by summing Section I.B.
- Economic shares: **336.266576m** derived.
- Plus the model’s unchanged **1.000m** dilution convention gives corrected diluted shares of **337.266576m**.

The method reconciles exactly to the SEC cover count: October 31 issued shares of 337.722304m less 0.862123m awaiting cancellation equals the October 30 SEC figure of 336.860181m.

Cumulative repurchases under the current mandate rose from 8.071243m at September 30 to 10.655474m at November 12, or **2.584231m post-balance-sheet shares**. Applying the filed 9M26 average price of `$778m ÷ 16.6m = $46.867470` and the statutory 1% excise tax gives estimated cash use of:

`2.584231m × $46.867470 × 1.01 = $122.327532m`.

Sources: [Yum China Q3 2026 10-Q, cover and Note 6, pp.15 and 47](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm); [HKEX November 13 Next Day Disclosure Return, Section I pp.1–6 and Section II pp.8–9](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1113/2026111300659.pdf); [HKEX October 2 return, Sections I–II pp.2–6](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1002/2026100202963.pdf); [October monthly return, Parts II–III pp.2 and 7](https://www1.hkexnews.hk/listedco/listconews/sehk/2026/1105/2026110501645.pdf).

**Disposition:** confirmed and applied. Weighted effect: **−$0.278323 per share, estimate**.

### R2 — Sunner was separately valued at carrying value despite a quoted market value

The $390m equity-investment add-back included Sunner at its **$244m carrying amount**, although Yum China disclosed an approximately **$141m quoted market value**. The $103m difference was explicitly noted but not reflected in value.

Corrected separately valued equity investments are therefore:

`$390m − ($244m − $141m) = $287m`.

This does not change operating invested capital or `L`: Sunner remains removed from operating capital at its book amount, while only the equity-value add-back changes.

Source: [Q3 2026 10-Q, Note 3 pp.10–11 and Note 7 Equity Investments table p.16](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

**Disposition:** confirmed and applied. Effect on every outcome and the weighted value: **−$0.305396 per share, estimate**.

### R3 — W1 exceeded its stated years 1–5 margin range

W1 was defined with a **12%–13%** operating margin during years 1–5. The model instead used **13.20% in year 4 and 13.42% in year 5** to force the earlier owner-cash bridge to reconcile.

The operating-margin definition is the correct side of the contradiction: after capping years 4–5 at 13%, W1’s year-5 owner-cash margin becomes **7.92%**, closely matching the Weigh stage’s stated 7.90%.

The corrected path is 12.00%, 12.50%, 12.90%, 13.00%, 13.00%, followed by a gradual rise to the unchanged 13.83% terminal margin.

**Disposition:** confirmed and applied. W1 effect **−$0.350531**; weighted effect **−$0.042064**, estimates.

### R4 — W2 exceeded its complete outcome definition

W2 was defined as an **11.5%–12.0% operating-margin** mechanism. The model rose from 12.15% in year 3 to 12.70% in year 10. Management’s company-wide target is “11.5% or higher,” but that does not authorize changing the already defined W2 representative path.

W2 is corrected to 11.80% in year 1 and 12.00% thereafter. W1 remains the outcome that captures broader platform upside.

Primary context: management targets at least 11.5% operating margin and approximately 20% ROIC in 2028. [Yum China Investor Day transcript, pp.43–44](https://ir.yumchina.com/static-files/49043920-a006-40d5-9828-aac117585ecc).

**Disposition:** confirmed and applied. W2 effect **−$2.518354**; weighted effect **−$0.956974**, estimates.

### R5 — The 3.8% refinancing rate remains unsupported

Current debt costs are sourced: the $1.252bn bridge loan bears approximately 1.9%, total short-term borrowings average 1.8%, and the bridge matures within twelve months. No signed long-term refinancing rate is disclosed. The model’s 3.8% path is therefore a judgment, not a filing-supported rate.

Holding debt cost at 1.8% produces a standalone weighted increase of **$0.810930 per share**, but that is not applied because a twelve-month floating or short-term rate is not evidence of a sustainable ten-year refinancing rate.

Source: [Q3 2026 10-Q, Note 9 and Liquidity discussion, pp.18 and 40–42](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

**Disposition:** unresolved; not applied.

### R6 — Segment margin drivers do not drive consolidated earnings

The schedule calculates KFC, Pizza Hut and Other revenue and nominal segment margins, but then discards the resulting operating profit and applies a separate consolidated target margin. For example, W3’s period-1 segment calculation yields an 11.50% margin while the valuation uses 10.80%.

This violates the intended segment-to-consolidated income build and prevents attribution of corporate and unallocated costs. It does not establish that the consolidated margins are wrong, and no primary evidence supplies a ten-year corporate/unallocated path with which to replace them.

**Disposition:** confirmed but not applied. A signed value effect cannot be calculated without inventing the missing corporate/unallocated schedule.

### R7 — The KFC licence end condition was misstated, but its durability was not

The research described non-renewal after October 2066 as an ordinary end condition. The current agreement instead renews automatically for consecutive 50-year periods while Yum China remains in good standing, unless Yum China elects not to renew.

The correct end conditions are termination or limitation for breach/loss of good standing, legal invalidation, voluntary non-renewal, or economic erosion through substitution. The **structural** durability classification remains appropriate beyond period 10.

Source: [Q3 2026 10-Q, Note 1, p.9](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

**Disposition:** partly confirmed and applied descriptively. Per-share effect: **$0.00**.

### R8 — W1’s terminal capital return is not sufficiently evidenced

W1 implies a terminal return on new capital of **29.61%**, versus 19.18% on the model’s TTM operating-capital measure and management’s approximately 20% 2028 ROIC target. KFC/Pizza Hut protected IP and retained demand satisfy the policy’s requirement for returns above `r`, and those segments carry more than 90% of modeled revenue, but the evidence does not establish the magnitude of a perpetual 29.61% incremental return.

Constraining only terminal new-capital return to 20% would require $285.225m rather than $192.638m of terminal net investment. The standalone effect would be **−$1.114081 for W1 and −$0.133690 weighted**.

This is not applied: the 2028 target is not a terminal ceiling, and W1 is expressly the successful platform outcome.

**Disposition:** unresolved; not applied.

## Outcome, moat and post-valuation review

No outcome or probability change is supported:

- W1 and W2 are mutually exclusive because modules and retail become material only in W1.
- W2 and W3 differ between successful white-space economics and persistent ticket/AUV pressure.
- W4 requires cannibalization and retrenchment; W5 requires structural demand displacement.
- A separate default outcome remains unsupported. The company reported covenant compliance, sufficient twelve-month liquidity and substantial liquid assets, although refinancing terms remain an unresolved condition inside every outcome.
- The probabilities total exactly **1.000000** and the rationales identify supporting, contrary and resolving evidence.
- The principal terminal moats remain segment-aligned: KFC’s exclusive licence and Pizza Hut’s owned mainland IP protect the two segments carrying the excess returns. Time-boxed franchise switching costs were not used to support terminal returns.
- The latest available company/exchange record at the valuation date was the November 13 HKEX repurchase filing. No later filing or release existed as of November 15.

## Recomputed baseline

The five-year history and one-off classifications were re-tied to the annual filings without a reproduced discrepancy. The TTM baseline independently reproduces:

| Line | FY2025 | 9M26 | 9M25 | TTM result |
|---|---:|---:|---:|---:|
| Revenue | 11,797 | 9,886 | 8,974 | **12,709** |
| Net income attributable to common | 929 | 864 | 789 | **1,004** |
| D&A | 448 | 358 | 333 | **473** |
| Capex | 626 | 417 | 385 | **658** |
| Working-capital investment | 109 | −93 | 8 | **8** |
| SBC expense | 42 | 33 | 32 | **43** |
| Operating profit | 1,290 | 1,246 | 1,103 | **1,433** |

Owner-cash baseline:

`$1,004 NI + $473 D&A − $658 capex − $8 WC investment = $811m`

before other identified reinvestment and net borrowing. SBC remains expensed and is not added back.

Sources: [2025 Form 10-K, consolidated statements pp.90–92](https://www.sec.gov/Archives/edgar/data/1673358/000119312526082824/yumc-20251231.htm); [Q3 2026 10-Q, statements pp.3–5](https://www.sec.gov/Archives/edgar/data/1673358/000119312526448295/yumc-20260930.htm).

## Constants and corrections

- Valuation date: **November 15, 2026**.
- `r = 5.15% + 4.41% = 9.56%`, exact decimal addition. The terms remain correct: [Treasury Daily Par Yield Curve, November 13 row and 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve); [Damodaran implied ERP, November 1, trailing-12-month adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- Corrected diluted shares: **337.266576m**.
- Corrected excess-asset add-back: **$1,980.672468m**, comprising `$2,206m − $122.327532m estimated repurchase cash − $103m Sunner markdown`.
- Opening operating invested capital remains **$5,439m**.
- `L = $1,549m ÷ $5,439m = 28.4795%`. Buybacks reduce both non-operating cash and equity equally, while Sunner’s valuation adjustment affects only the equity-value add-back, so neither correction changes operating invested capital.

## Period-1 check

The latest-quarter annualized comparisons are revenue $13,908m, normalized operating margin 13.086%, D&A $484m, capex $584m and tax 28.2%. FY2026 capex guidance is $600m–$700m; the company provides no consolidated revenue or margin guidance for the twelve months ending November 15, 2027.

| Outcome | Period-1 revenue | OP margin | D&A | Capex | Tax |
|---|---:|---:|---:|---:|---:|
| W1 | 13,504.0 | 12.00% | 492.9 | 679.9 | 27.2% |
| W2 | 13,389.9 | 11.80% | 495.4 | 657.8 | 27.2% |
| W3 | 13,232.8 | 10.80% | 492.3 | 630.8 | 27.2% |
| W4 | 12,915.3 | 9.20% | 499.8 | 550.1 | 27.2% |
| W5 | 12,333.8 | 7.20% | 493.4 | 475.0 | 27.2% |

The large W4/W5 deviations are the observable impairment mechanisms defining those outcomes. W1/W2 capex remains near management’s medium-term range. The 27.2% tax assumption is the filed 9M26 effective rate; 28.2% is the single-quarter rate. No further correction is supported.

After September 30, only the known repurchase cash is deducted. Other unreported operating cash generation or spending through November 15 remains unestablished and is not invented.

## Corrected margin paths

| Outcome | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 12.00% | 12.50% | 12.90% | 13.00% | 13.00% | 13.17% | 13.33% | 13.50% | 13.66% | 13.83% |
| W2 | 11.80% | 12.00% | 12.00% | 12.00% | 12.00% | 12.00% | 12.00% | 12.00% | 12.00% | 12.00% |

W3–W5 remain unchanged.

## Corrected owner-cash bridge checkpoints

| Outcome | Period | NI common | D&A | Capex | WC | Other reinvestment | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 1 | 1,099.1 | 492.9 | 679.9 | 27.0 | 13.5 | 64.8 | **936.4** |
| W1 | 10 | 2,055.7 | 707.5 | 840.2 | 33.2 | 22.1 | 53.5 | **1,921.3** |
| W2 | 1 | 1,071.2 | 495.4 | 657.8 | 20.1 | 6.7 | 53.9 | **935.9** |
| W2 | 10 | 1,668.6 | 686.6 | 863.4 | 31.2 | 10.4 | 62.2 | **1,512.4** |
| W3 | 1 | 967.1 | 492.3 | 630.8 | 19.8 | 13.2 | 48.9 | **844.3** |
| W3 | 10 | 1,403.4 | 655.0 | 842.1 | 28.1 | 18.7 | 66.6 | **1,236.1** |
| W4 | 1 | 800.8 | 499.8 | 550.1 | −6.5 | 19.4 | 18.0 | **755.6** |
| W4 | 10 | 800.0 | 524.0 | 551.5 | — | 27.6 | 15.7 | **760.6** |
| W5 | 1 | 593.6 | 493.4 | 475.0 | −12.3 | 37.0 | 1.8 | **589.1** |
| W5 | 10 | 165.0 | 254.4 | 214.2 | −6.7 | 26.8 | −5.7 | **179.4** |

Every period’s owner cash satisfies:

`NI common + D&A − capex − WC − other reinvestment + net borrowing`.

Every ending operating balance sheet balances, and debt divided by invested capital remains equal to `L`; maximum reproduced balance and leverage errors were both zero at six decimal places.

## Corrected valuation components

| Outcome | Explicit cash PV | Terminal PV | Excess assets | Equity value | Per share |
|---|---:|---:|---:|---:|---:|
| W1 | 8,663.939 | 11,194.209 | 1,980.672 | 21,838.821 | **$64.752402** |
| W2 | 7,515.370 | 8,810.072 | 1,980.672 | 18,306.114 | **$54.277879** |
| W3 | 6,248.273 | 6,689.307 | 1,980.672 | 14,918.252 | **$44.232821** |
| W4 | 4,316.384 | 3,385.098 | 1,980.672 | 9,682.154 | **$28.707719** |
| W5 | 2,149.741 | 673.887 | 1,980.672 | 4,804.300 | **$14.244815** |

## Terminal checks

| Outcome | Terminal revenue | OP margin | Terminal owner cash | Reinvestment rate | `g / reinvestment` | Period-10 ROIC |
|---|---:|---:|---:|---:|---:|---:|
| W1 | 22,663.3 | 13.83% | 1,969.3 | 8.44% | 29.61% | 30.05% |
| W2 | 21,326.0 | 12.00% | 1,549.9 | 12.02% | 20.80% | 24.55% |
| W3 | 19,088.4 | 11.29% | 1,260.2 | 15.21% | 13.15% | 20.65% |
| W4 | 13,857.3 | 8.90% | 764.2 | 6.17% | 8.10% | 14.17% |
| W5 | 6,628.0 | 4.44% | 177.3 | −9.28% | 10.77%* | 4.03% |

\*W5’s negative growth and negative investment make the positive ratio sign economically misleading; it is not treated as a positive new-capital return.

Holding year-5 ratios through years 6–10 reproduced the model’s original pre-fade sensitivities: W1 $67.92, W2 $58.86, W3 $44.85, W4 $27.34 and W5 $14.81. These are sensitivities, not alternate outcomes, and are not included in the corrected weighted value.

The reproducible calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/YUMC/YUMC-20261115T074405Z-781c/workings/04-refute-recompute.ps1), SHA-256 `76D59BFD3DD5277675F5D00A204FB4439959C375A70008C38C84466E67707966`.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Outside discrepancy | The model combined 9/30 cash with later shares but omitted disclosed repurchase cash. HKEX returns support 337.266576m diluted shares and an estimated $122.327532m post-balance-sheet cash use. Use date-consistent cash and shares. | Confirmed | Yes | W1 −$0.247181; W2 −$0.261771; W3 −$0.283838; W4 −$0.311107; W5 −$0.336509; weighted **−$0.278323**, estimates |
| R2 | Assumption | Sunner was added at $244m carrying value despite a disclosed approximately $141m quoted value. Mark the separately valued asset to the quoted amount. | Confirmed | Yes | Every outcome and weighted value **−$0.305396**, estimate |
| R3 | Assumption | W1 years 4–5 used 13.20%/13.42% OP margins despite the retained outcome’s 12%–13% years 1–5 definition. Cap at 13% and interpolate thereafter. | Confirmed | Yes | W1 **−$0.350531**; W2–W5 $0; weighted **−$0.042064**, estimates |
| R4 | Assumption | W2 rose to a 12.70% margin despite an 11.5%–12.0% complete outcome definition. Cap W2 at 12%. | Confirmed | Yes | W2 **−$2.518354**; W1/W3–W5 $0; weighted **−$0.956974**, estimates |
| R5 | Assumption | The 3.8% refinancing rate is not a signed quote; filed current borrowing costs 1.8%–1.9%. Retain until sustainable terms are disclosed. | Unresolved | No | Standalone 1.8% sensitivity: W1 +$0.872372; W2 +$0.868526; W3 +$0.838167; W4 +$0.669611; W5 +$0.553695; weighted **+$0.810930**, estimates |
| R6 | Assumption | Segment margin calculations are overridden by consolidated target margins, so segment economics do not reconcile to consolidated earnings. Build an explicit corporate/unallocated path when evidence permits. | Confirmed | No | Cannot be computed without inventing the missing corporate/unallocated schedule |
| R7 | Assumption | The KFC licence does not simply end in 2066; it renews automatically in 50-year terms subject to good standing and Yum China’s election. Retain structural classification but correct the end condition. | Partly confirmed | Yes | W1–W5 and weighted value **$0.00**, exact |
| R8 | Assumption | W1’s 29.61% terminal new-capital return exceeds TTM 19.18% and management’s approximately 20% 2028 target. Moats support returns above `r` but not necessarily this magnitude. | Unresolved | No | Standalone 20% terminal-return sensitivity: W1 **−$1.114081**; W2–W5 $0; weighted **−$0.133690**, estimate |

## Workings

This table recomputes the original model under its originally stated inputs, before the applied assumption and updated-input corrections.

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| W1 | $65.655510 | **$65.655510** |
| W2 | $57.363401 | **$57.363401** |
| W3 | $44.822056 | **$44.822056** |
| W4 | $29.324222 | **$29.324222** |
| W5 | $14.886721 | **$14.886721** |
| Probability-weighted | $47.956383 | **$47.956383** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Brand platform | 12% | **$64.75** |
| W2 | White-space compounding | 38% | **$54.28** |
| W3 | Value-volume balance | 28% | **$44.23** |
| W4 | Network saturation | 17% | **$28.71** |
| W5 | Brand displacement | 5% | **$14.24** |
|  | **Probability-weighted scenario value** | **100%** | **$46.37** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | W1 | 12% → 12% | $65.66 → **$65.41** |
| R1 | W2 | 38% → 38% | $57.36 → **$57.10** |
| R1 | W3 | 28% → 28% | $44.82 → **$44.54** |
| R1 | W4 | 17% → 17% | $29.32 → **$29.01** |
| R1 | W5 | 5% → 5% | $14.89 → **$14.55** |
| R2 | W1 | 12% → 12% | $65.41 → **$65.10** |
| R2 | W2 | 38% → 38% | $57.10 → **$56.80** |
| R2 | W3 | 28% → 28% | $44.54 → **$44.23** |
| R2 | W4 | 17% → 17% | $29.01 → **$28.71** |
| R2 | W5 | 5% → 5% | $14.55 → **$14.24** |
| R3 | W1 | 12% → 12% | $65.10 → **$64.75** |
| R4 | W2 | 38% → 38% | $56.80 → **$54.28** |
| R7 | W1–W5 | Unchanged | Unchanged; descriptive moat end-condition correction only |