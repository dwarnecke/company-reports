# IonQ, Inc. — Stage 4: Refute

The corrected probability-weighted value is **$5.640 per share [D]**, versus **$5.304 [D]** in the model stage, a net increase of **$0.337 [D]**. Four findings are applied: omitted strategic investments, an unsupported excess-return assumption in O2, omitted noncontrolling interests, and inconsistent gross/net debt inputs. The five outcomes and their probabilities remain unchanged.

Unless stated otherwise, amounts are USD millions. `[S]` means sourced, `[D]` derived, and `[J]` judgment. All sources were retrieved November 26, 2026.

## Findings

### Independent reconstruction

I rebuilt the model in `04-refute-recompute.ps1`, using `[decimal]` arithmetic and repeated division for discount factors. The known `2 + 2 = 4` and two-period 10% discount tests passed.

The trailing baseline was independently reconstructed as fiscal 2025 plus nine months ended September 2026 less nine months ended September 2025:

| TTM line | Recomputed amount | Derivation |
|---|---:|---|
| Revenue | 380.439 `[D]` | 130.016 + 318.549 − 68.126 |
| Operating income | (1,270.456) `[D]` | (633.715) + (1,041.825) − (405.084) |
| Consolidated net income | 252.397 `[D]` | (512.121) + (500.876) − (1,265.394) |
| Net income attributable to IonQ | 255.242 `[D]` | (510.378) + (498.425) − (1,264.045) |
| D&A | 257.503 `[D]` | 82.004 + 216.858 − 41.359 |
| Capex | 43.713 `[D]` | 16.417 + 34.924 − 7.628 |
| Working-capital investment | 282.534 `[D]` | Cash-flow-statement operating-asset and liability changes |
| SBC | 523.934 `[D]` | 312.032 + 417.268 − 205.366 |
| Normalized consolidated net income | (1,180.940) `[D]` | 252.397 less 1,254.309 warrant gain and 179.028 tax benefit |
| Normalized net income attributable to IonQ | (1,178.095) `[D]` | 255.242 less the same one-off benefits |

The underlying figures come from IonQ’s [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1824920/000119312526071562/ionq-20251231.htm), consolidated operations and cash-flow statements, and its [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm), pp. 1–4 and the cash-flow statement.

The discount rate also reproduces exactly:

- Treasury component: **4.8500% [S]**, November 25, 2026 row and 10-year column of the [Treasury daily par-yield curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve).
- Equity-risk premium: **4.4100% [S]**, November 1, 2026 trailing-12-month adjusted-payout ERP on Damodaran’s [Equity Risk Premiums page](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).
- `r = 4.8500% + 4.4100% = 9.2600% [D]`.
- Outcome probabilities sum to **1.00 [D]** without rescaling.

Before applying corrections, the independent calculation reproduced the model values to their decimal tails: O1 **$12.413346611**, O2 **$4.087706411**, O3 **$7.186204430**, O4 **$2.897865082**, and O5 **$0.660729417 [D]**. Thus, the original schedules contain no discounting, summation, or timing arithmetic error.

### R1 — Strategic investments were omitted from excess assets

At September 30, IonQ held **$249.732 [S]** of strategic investments comprising public equity, private equity, convertible debt, and SAFEs. The public-equity portion was classified in current prepaid and other assets, while most private holdings were in other noncurrent assets; public lock-ups were expected to lapse within three to twelve months. Fair-value changes run through nonoperating income. These amounts are disclosed in the [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm), Note 9, “Strategic Investments,” including the September 30 fair-value and balance-sheet-classification tables.

The model’s **$3,222.394 [D]** excess-asset amount included cash and conventional short- and long-term investments, the October offering, interim cash use, and minimum operating cash, but not these strategic investments. Because their income was also excluded from forecast owner cash flow, failing to add their filed fair value omitted them from going-concern equity value.

I add **$249.732 [S]** to O1–O4. This raises each going-concern value by **$0.470534 per share [D]** and probability-weighted value by **$0.423481 per share [D]**. They are reclassified from operating assets; the balance-sheet residual remains zero.

O5 is unchanged by R1 because its liquidation schedule already applies recovery haircuts to prepayments and “other assets,” the balance-sheet categories containing these investments. Adding their full fair value again would double count them and would be inappropriate without a liquidation appraisal.

### R2 — O2 has a regulatory barrier, but not a demonstrated post-period-10 excess-return moat

SkyWater’s DMEA accreditation is real and legally relevant, but it is not exclusive. DMEA’s [Trusted Supplier Program](https://www.acq.osd.mil/asds/dmea/tapo/trusted-supplier-programs.html) describes the accreditation regime, while its [accredited-supplier list](https://www.acq.osd.mil/asds/dmea/tapo/docs/tp/AccreditedSuppliers-03NOV2025.pdf), dated November 3, 2025 and current as of October 6, lists numerous alternatives, including SkyWater, GlobalFoundries, and other trusted foundries `[S]`. DMEA’s [Foundry Access page](https://www.acq.osd.mil/asds/dmea/tapo/capabilities/foundry.html) separately identifies government access through GlobalFoundries US2, and DMEA describes yearly options through 2033.

The FTC Chairman’s IonQ/SkyWater statement described SkyWater’s special position as most significant in the short term and expected alternative government-supported foundries eventually to match its capabilities. That statement is not a Commission order, but it is adverse primary evidence on durability. See the [FTC Chairman’s statement](https://www.ftc.gov/system/files/ftc_gov/pdf/ferguson-statement-ionq-skywater.pdf), pp. 2–9.

DMEA accreditation can protect eligibility for particular work, and qualified processes can retain individual customers. Neither source establishes that new capital invested after the ten-year forecast will earn more than `r`. The Infineon support arrangement ends in 2029, and the model’s cited GlobalFoundries FY2025 ROIC is only **6.491% [D]**, below `r`; it was derived from the company’s [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1709048/000170904826000022/gfs-20251231.htm), consolidated operations, balance sheet, and debt, lease, cash, and securities notes.

I therefore retain O2’s revenue, margin, and probability but change terminal `R` from **10.50% [J]** to **9.26% [D]**. This is a moat-gating correction, not a margin correction. Period-11 reinvestment rises from **$45.009 [D]** to **$51.036 [D]**, and O2 loses **$0.087403 per share [D]** relative to the otherwise corrected case. The probability-weighted effect is **−$0.021851 [D]**.

### R3 — The valuation omitted noncontrolling interests

The September balance sheet reports **$34.066 [S]** of noncontrolling interests. The income statement separately allocates losses between IonQ and noncontrolling interests: nine-month 2026 consolidated loss was **$500.876 [S]**, including **$2.451 [S]** attributable to noncontrolling interests, leaving **$498.425 [S]** attributable to IonQ. See the [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm), balance sheet p. 1, statement of operations p. 2, and the VIE/noncontrolling-interest disclosures. Fiscal-2025 parent and NCI allocations are in the [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1824920/000119312526071562/ionq-20251231.htm), consolidated statement of operations.

The model forecasts consolidated operations while valuing only IonQ common shares. It therefore needs an NCI bridge. I deduct the latest **$34.066 [S]** carrying amount from O1–O4 equity value and from O5’s period-three recovery. This reduces probability-weighted value by **$0.062688 per share [D]**.

Carrying value is the best observable amount, not a market valuation of the NCI. The direction of the correction is established; its exact economic value remains a valuation judgment.

### R4 — Debt principal and the interest-rate denominator were inconsistent

The model used **$65.610 [S]** of debt net of issuance costs plus **$28.392 [S]** of finance leases, or **$94.002 [D]**, as opening financing debt. It nevertheless calculated the interest rate using gross loan principal of **$67.114 [S]** plus the leases. That applies a gross-principal coupon rate to a net carrying amount.

IonQ’s [September 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1824920/000119312526449829/ionq-20260930.htm), Note 13 and the lease disclosures, reports gross VIE and tool-loan principal of **$30.533 [S]** and **$36.581 [S]**, net debt of **$65.610 [S]**, and finance-lease liabilities of **$28.392 [S]**.

I use gross obligations consistently:

- Opening debt: **$95.506 [D]**.
- Invested capital under the model’s parent-equity convention: **$5,085.879 [D]**.
- `L = 95.506 / 5,085.879 = 1.877866% [D]`, versus 1.848841%.
- Principal-weighted borrowing rate remains **8.145744% [D]**.

The probability-weighted effect is **−$0.002195 per share [D]**.

### Challenges rejected

**Outcome structure and probabilities.** O1–O3 have distinct dominant engines; O4 requires that none establishes durable economics; O5 additionally requires financing failure. Better and worse performance under the same engine remains a tail rather than a separate outcome. RPO funding caveats, competitor evidence, acquisition dependence, and current liquidity appear on both sides of the probability rationales. No contradiction supports changing the probabilities.

**O1’s conditional moat and `R`.** O1 is specifically the outcome in which IonQ’s technical and integrated-system position becomes a structural barrier, while failure is allocated to O2 or O4. DARPA says Stage C advances plans toward proof and is not winner selection; Quantinuum has demonstrated a competing 98-qubit trapped-ion system. These facts argue for uncertainty, already reflected in O1’s 0.20 probability, but do not contradict the conditional outcome. See [DARPA’s October 2026 QBI announcement](https://www.darpa.mil/news/2026/four-more-teams-enter-quantum-benchmarking-initiative-final-stage) and the [Nature Helios paper](https://www.nature.com/articles/s41586-026-10676-4), abstract and hardware architecture.

The model’s **15.0% [J]** O1 `R` lies between its reproduced GlobalFoundries ROIC of **6.491% [D]** and TSMC ROIC of approximately **47.34% [D]**, based on TSMC’s [2025 Form 20-F](https://www.sec.gov/Archives/edgar/data/1046179/000162828026025362/tsm-20251231.htm), consolidated financial statements and cash, securities, debt, and lease notes. The bracket establishes plausibility, not proof; the return remains conditional on O1’s moat.

**Period 1 and operating economics.** Fiscal-2026 guidance of **$505–$515 [S]** implies Q4 revenue of **$191.451 [D]** at the midpoint and an annualized exit rate of **$765.804 [D]**. The source is IonQ’s [Q3 2026 investor presentation](https://investors.ionq.com/files/content_files/IONQ_Q3-2026-Investor-Presentation-vFinal-2026-11-05.pdf), pp. 13–16.

The period-one revenues of **$1,030 [J]**, **$935 [J]**, **$900 [J]**, and **$760 [J]** imply fiscal-2027 scenario revenues of approximately **$1,058.021**, **$952.945**, **$914.233**, and **$759.384 [D]** after blending 35 days at the Q4 exit rate with 330 days of fiscal 2027. O1–O3 intentionally exceed the exit rate because their distinct engines succeed; O4 tracks it. These are aggressive judgments but not copying or formula errors.

Period-10 margins also reproduce from stated cost lines:

- O1: `60% − 16% − 7% − 8% − 5.5% = 23.5% [D]`.
- O2: `39% − 12% − 5% − 7% − 6.5% = 8.5% [D]`.
- O3: `62% − 15% − 10% − 8% − 4.5% = 24.5% [D]`.
- O4: `39% − 13% − 5.5% − 7% − 6.5% = 7.0% [D]`.

SBC remains an expense within R&D, sales and marketing, and G&A and is never added back. D&A, capex, working capital, and other reinvestment follow the stated ratios. Holding period-seven ratios through period ten produces the materially lower values in the sensitivity table, demonstrating rather than concealing dependence on the fade. No primary source proves a different scenario-specific path, so no further correction is permitted under the refute rules.

**Terminal mathematics and balance sheets.** Period-11 growth is **4.0% [J]**. Reinvestment equals `g/R × NOPAT`: **26.667% [D]** of NOPAT in O1 and **43.197% [D]** in O2–O4. Every operating balance sheet has a zero residual. All cash flows occur at period end, and every terminal value is discounted from period ten.

**Share count, cash bridge, and later evidence.** The fixed **530.741725 million [D/J]** diluted-share count remains the model-policy count. The high-strike warrants remain out of the money under every modeled value, and no filing establishes a more accurate vesting or forfeiture count. The **$130 [J]** interim cash use and **$300 [J]** minimum operating balance remain judgments; no later balance sheet was available.

The [SEC company filing page](https://www.sec.gov/edgar/browse/?CIK=0001824920) and IonQ’s [investor-relations news page](https://investors.ionq.com/news/default.aspx/1000/) were checked through the valuation date. Because the valuation and retrieval dates are both November 26, 2026, there was no post-valuation reporting period to test.

## Corrections

The going-concern equity bridge is now:

`$3,222.394 original excess assets + $249.732 strategic investments − $34.066 NCI = $3,438.060 [D]`.

O5’s period-three common recovery becomes:

`$457.394 original recovery − $34.066 NCI = $423.328 [D]`.

The terminal and valuation reconstruction is:

| ID | PV, periods 1–10 | Period-11 NOPAT | `R` | NOPAT reinvested | Period-11 net investment | Period-11 owner cash flow | Terminal value at period 10 | Equity bridge or recovery | Corrected value/share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | (1,195.315) `[D]` | 795.372 `[D]` | 15.00% `[J]` | 26.667% `[D]` | 212.099 `[D]` | 581.542 `[D]` | 11,055.926 `[D]` | 3,438.060 `[D]` | $12.818 `[D]` |
| O2 | (1,601.361) `[D]` | 118.149 `[D]` | 9.26% `[D]` | 43.197% `[D]` | 51.036 `[D]` | 63.855 `[D]` | 1,213.974 `[D]` | 3,438.060 `[D]` | $4.404 `[D]` |
| O3 | (854.866) `[D]` | 327.545 `[D]` | 9.26% `[D]` | 43.197% `[D]` | 141.488 `[D]` | 184.316 `[D]` | 3,504.101 `[D]` | 3,438.060 `[D]` | $7.590 `[D]` |
| O4 | (1,868.288) `[D]` | 47.188 `[D]` | 9.26% `[D]` | 43.197% `[D]` | 20.383 `[D]` | 23.270 `[D]` | 442.396 `[D]` | 3,438.060 `[D]` | $3.302 `[D]` |
| O5 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | 423.328 at period 3 `[D]` | $0.612 `[D]` |

No equity floor binds. The net correction is `+$0.423481 − $0.021851 − $0.062688 − $0.002195 = +$0.336746 per share [D]`.

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|
| R1 | Calculation error | The model omitted $249.732 `[S]` of strategic investments from going-concern excess assets; IonQ Q3 2026 Form 10-Q, Note 9. | Confirmed, applied | +$0.423 `[D]` |
| R2 | Assumption | DMEA accreditation exists, but official supplier and foundry-access records plus the FTC statement do not support O2 excess returns beyond period ten. | Partly confirmed, applied | −$0.022 `[D]` |
| R3 | Calculation error | Consolidated operations were valued for IonQ common without deducting $34.066 `[S]` of NCI; Q3 2026 Form 10-Q, pp. 1–2 and VIE disclosures. | Confirmed, applied | −$0.063 `[D]` |
| R4 | Calculation error | Interest used gross-principal weights while opening debt used the net carrying amount; Q3 2026 Form 10-Q, Note 13 and lease disclosures. | Confirmed, applied | −$0.002 `[D]` |
| R5 | Assumption | The outcome set might contain overlapping tails or omit a distinct cause; the dominant-engine hierarchy and separate financing-failure condition resolve the apparent overlap. | Rejected | $0.000 |
| R6 | Assumption | O1’s 15% `R` might lack a qualifying moat; the moat is conditional within O1, material to its terminal business, and failure is represented by other outcomes. | Rejected | $0.000 |
| R7 | Assumption | Period 1, margins, reinvestment, SBC, fade, or terminal mathematics might contradict the stated drivers; the schedules reproduce and no primary evidence proves a different scenario path. | Rejected | $0.000 |
| R8 | Assumption | Share count, excess-cash bridge, or post-valuation evidence might require revision; no later filing or more definitive award count was available at the valuation date. | Rejected | $0.000 |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 | $12.413 `[D]` | $12.818 `[D]` |
| O2 | $4.088 `[D]` | $4.404 `[D]` |
| O3 | $7.186 `[D]` | $7.590 `[D]` |
| O4 | $2.898 `[D]` | $3.302 `[D]` |
| O5 | $0.661 `[D]` | $0.612 `[D]` |
| Probability-weighted | $5.304 `[D]` | **$5.640 `[D]`** |

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| O1 | $15.926 `[D]` | $10.758 `[D]` | $12.760 `[D]` | $7.501 `[D]` |
| O2 | $4.553 `[D]` | $4.301 `[D]` | $4.389 `[D]` | $2.142 `[D]` |
| O3 | $8.251 `[D]` | $7.081 `[D]` | $7.550 `[D]` | $5.565 `[D]` |
| O4 | $3.295 `[D]` | $3.320 `[D]` | $3.294 `[D]` | $1.553 `[D]` |
| O5 | $0.629 `[D]` | $0.595 `[D]` | $0.612 `[D]` | N/A |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Quantum leadership | 0.20 `[J]` | $12.818 `[D]` |
| O2 | Domestic infrastructure | 0.25 `[J]` | $4.404 `[D]` |
| O3 | Security pivot | 0.10 `[J]` | $7.590 `[D]` |
| O4 | Integration stall | 0.35 `[J]` | $3.302 `[D]` |
| O5 | Capital restructuring | 0.10 `[J]` | $0.612 `[D]` |
| **Total / weighted value** |  | **1.00 `[D]`** | **$5.640 `[D]`** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 0.20 → 0.20 | $12.41 → $12.88 |
| R1 | O2 | 0.25 → 0.25 | $4.09 → $4.56 |
| R1 | O3 | 0.10 → 0.10 | $7.19 → $7.66 |
| R1 | O4 | 0.35 → 0.35 | $2.90 → $3.37 |
| R2 | O2 | 0.25 → 0.25 | $4.56 → $4.47 |
| R3 | O1 | 0.20 → 0.20 | $12.88 → $12.82 |
| R3 | O2 | 0.25 → 0.25 | $4.47 → $4.41 |
| R3 | O3 | 0.10 → 0.10 | $7.66 → $7.59 |
| R3 | O4 | 0.35 → 0.35 | $3.37 → $3.30 |
| R3 | O5 | 0.10 → 0.10 | $0.66 → $0.61 |
| R4 | O1 | 0.20 → 0.20 | $12.82 → $12.82; decrease under $0.01 |
| R4 | O2 | 0.25 → 0.25 | $4.41 → $4.40 |
| R4 | O3 | 0.10 → 0.10 | $7.59 → $7.59; decrease under $0.01 |
| R4 | O4 | 0.35 → 0.35 | $3.30 → $3.30; decrease under $0.01 |