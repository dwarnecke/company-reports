# ALB — Refute

The corrected probability-weighted scenario value is **$76.45 per diluted share**, down $0.62 from $77.07. Probabilities remain unchanged.

The full audit is saved in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ALB-20261029T231355Z-fd30/refute.md), with reproducible decimal calculations in [refute_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/ALB-20261029T231355Z-fd30/refute_calc.ps1).

All amounts are USD millions except per-share data and share counts. “Fact” is reported; “derived” is reproduced arithmetic; assumptions and estimates are labeled.

## Findings first

1. **R1’s 11% return on new capital was perpetuated beyond the demonstrated resource barriers.** Salar de Atacama ends by 2044, Wodgina’s current mine plan runs through 2046, and Greenbushes’ current reserve plan ends with stockpile processing in 2049. JBC lasts to 2058 but belongs to Specialties and cannot support R1’s whole-company, Energy Storage-dominated return. I retain 11% through 2049 and fade new-capital returns to `r` thereafter. Applied effect: **R1 −$4.28/share; weighted −$1.16**. [Albemarle 2025 Form 10-K, Item 2, pp. 44–51](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm), [Greenbushes Technical Report, §§1.6.1 and 13.5](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex961greenbushes2025trs.htm), [Wodgina Technical Report, §§1.6.1 and 13.5–13.6](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/ex962wodgina2025trs.htm). Retrieved 2026-10-29 18:39–18:45 CDT.

2. **The excess-cash calculation used a June 30 balance at an October 29 valuation date despite disclosed intervening transactions.** Windfield paid US$483 million to shareholders; ALB’s 49% derived share is $236.670 million. Deducting the June dividends-payable liability, October common dividend and September preferred dividend produces a supported net addition of $85.090 million. Corrected excess cash is **$966.778 million**, retaining the $750 million operating minimum. Applied effect: **+$0.62/share in R1–R4; weighted +$0.56**. The R5/R6 equity floors still bind. Unreported July–October operating cash and capex remain unresolved. [IGO September 2026 Quarterly Report, pp. 1, 3–4](https://www.igo.com.au/site/pdf/dd3bde88-4ef3-466d-89c2-ab99d1d66e59/Platform/ListPage/September-2026-Quarterly-Activities-Report.pdf), [Albemarle Q2 2026 Form 10-Q, balance sheet p. 6 and Note 9 p. 16](https://www.sec.gov/Archives/edgar/data/915913/000091591326000102/alb-20260630.htm). Retrieved 2026-10-29 18:34–18:46 CDT.

3. **R3’s P10 reinvestment did not fund P11 growth at its selected 7% RONIC.** P10 and P11 NOPAT are $510.935 million and $521.154 million. The increase requires $145.981 million of reinvestment, versus $106.255 million modeled—an implied 9.62% return above `r` without a structural moat. Adding $39.726 million to P10 other reinvestment gives **R3 −$0.12/share; weighted −$0.02**.

4. **R5’s partition-test shortfalls contradicted its volumes.** Against R2’s no-fracture path, the corrected P1–P10 shortfalls are 12.00%, 20.75%, 28.57%, 35.59%, 40.32%, 44.62%, 48.53%, 51.70%, 53.72% and 54.55%. R5 still passes from P3 through P10, including P9 and P10. Effect: **$0**.

5. **The claimed balance-sheet RONIC check was algebraically forced.** Setting reinvestment to `NOPAT × g / selected RONIC`, then defining invested capital and future NOPAT from those inputs, guarantees that the calculated RONIC equals the selected rate. The displayed table is an invested-capital asset roll rather than a complete balancing balance sheet. This has no separate cash effect; findings 1 and 3 contain the resulting economic corrections.

The six-outcome partition remains mutually exclusive and jointly exhaustive. R6 preempts operating paths, R5 is tested next, D/A/S labels are ordered, and R2 captures the residual. The probabilities still sum exactly to 1.00.

## Recomputed baseline and hurdle

| Line | FY 2025 | H1 2026 | H1 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 5,142.733 | 3,172.044 | 2,406.873 | **5,907.904** |
| Common net income | (677.378) | 715.675 | (19.130) | **57.427** |
| D&A | 658.678 | 313.606 | 330.485 | **641.799** |
| Capex | 589.801 | 170.407 | 302.252 | **457.956** |
| Working-capital investment | (355.085) | 53.125 | 96.762 | **(398.722)** |

Sources: [2025 Form 10-K, income statement p. 88 and cash-flow statement p. 92](https://www.sec.gov/Archives/edgar/data/915913/000091591326000018/alb-20251231.htm); [Q2 2026 Form 10-Q, income statement p. 4 and cash-flow statement p. 9](https://www.sec.gov/Archives/edgar/data/915913/000091591326000102/alb-20260630.htm). Retrieved 2026-10-29 18:25–18:31 CDT.

The decimal-tool test returned `1.10 × 1.10 = 1.21`. The rate remains:

```text
r = 0.0498 + 0.0420 = 0.0918 = 9.18%
```

The inputs are Treasury’s 4.98% nominal 10-year par yield on 2026-10-29 and Damodaran’s 4.20% adjusted-payout TTM ERP dated 2026-10-01. [U.S. Treasury, 2026-10-29 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [NYU Stern, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Retrieved 2026-10-29 18:22–18:24 CDT.

## Owner-cash and valuation rebuild

| ID | Common NI | +D&A | −Capex | −ΔWC | −Other reinvestment | P1 owner cash |
|---|---:|---:|---:|---:|---:|---:|
| R1 | 1,208.114 | 670.000 | (650.000) | (212.121) | (150.000) | **865.993** |
| R2 | 588.935 | 670.000 | (550.000) | (64.396) | (150.000) | **494.539** |
| R3 | (61.585) | 670.000 | (400.000) | (53.196) | (200.000) | **(44.781)** |
| R4 | 17.125 | 670.000 | (350.000) | 40.104 | (600.000) | **(222.771)** |
| R5 | (119.875) | 650.000 | (500.000) | (165.196) | (420.000) | **(555.071)** |
| R6 | (658.375) | 650.000 | (500.000) | (132.396) | (600.000) | **(1,240.771)** |

SBC remains expensed and is not added back.

| ID | PV P1–P10 | P11 owner cash | TV at P10 | PV TV | Equity with original excess cash | Unfloored/share |
|---|---:|---:|---:|---:|---:|---:|
| R1 | 9,775.640 | 2,166.365 | 35,054.442 | 14,565.056 | 25,222.384 | **185.1864** |
| R2 | 3,804.376 | 688.652 | 10,309.168 | 4,283.440 | 8,969.504 | **65.8554** |
| R3 | 606.419 | 197.778 | 2,754.572 | 1,144.519 | 2,632.627 | **19.3291** |
| R4 | (692.818) | 15.291 | 186.927 | 77.668 | 266.538 | **1.9570** |
| R5 | (2,468.069) | (84.074) | (1,027.801) | (427.049) | (2,013.430) | **(14.7829)** |
| R6 | (3,139.828) | — | — | — | (2,258.140) | **(16.5796)** |

P1’s calendar construction is correct, but the company supplies no quarterly 2027 profile. Applying each outcome’s annualized rate across the stub remains an unresolved judgment, not a reproduced error. P1 D&A brackets management’s $660–680 million range; capex differences are tied to each outcome’s growth, repair or safe-operation mechanism. [Albemarle Q2 2026 results, pp. 1–3](https://www.sec.gov/Archives/edgar/data/915913/000091591326000101/a2q26earningsreleaseex991.htm). Retrieved 2026-10-29 18:49 CDT.

The ±100 bp and pre-fade sensitivities also reproduce:

| ID | `r − 100bp` | `r + 100bp` | P7 ratios held |
|---|---:|---:|---:|
| R1 | $221.92 | $158.74 | $204.72 |
| R2 | $76.29 | $58.13 | $63.38 |
| R3 | $21.98 | $17.33 | $9.67 |
| R4 | $1.96 | $1.99 | $(6.15) |
| R5 | $(16.17) | $(13.62) | $(20.83) |
| R6 | $(16.99) | $(16.18) | — |

## Terminal correction

R1 P11 NOPAT is $3,228.913 million. At 3% growth, P23/2049 NOPAT is $4,603.658 million. Funding subsequent growth at `r` instead of 11% reduces P23 owner cash by:

```text
4,603.658 × 0.03 × (1/0.0918 − 1/0.11) = 248.920
```

The valuation effect is:

```text
P10 reduction = 248.920 / (0.0918 − 0.03) / 1.0918^12 = 1,403.960
PV reduction   = 1,403.960 / 1.0918^10                    =   583.343
Per share      = 583.343 / 136.2                          =      4.283
```

This assumes revenue and margin continue after existing mines end; only excess new-capital returns disappear. It therefore does not assume liquidation or a revenue cliff.

Moat durability is corrected as follows:

| Item | Corrected durability and end condition |
|---|---|
| Salar de Atacama | Structural beyond P10, but ends at quota exhaustion or 2044 |
| Greenbushes | Structural through the demonstrated 2049 reserve plan |
| Wodgina | Outcome-dependent because renewals and later approvals remain necessary; LOM ends 2046 |
| Silver Peak | Mixed durability: patented/senior rights, annual unpatented-claim renewal and resource depletion |
| JBC | Structural through 2058, but supports Specialties rather than whole-company Energy Storage returns |

Greenbushes’ cost benefit is demonstrated by A$418/t cash cost, a US$2,130/t realized price and an 83% September-quarter EBITDA margin. That supports a finite cost advantage. [IGO September 2026 Quarterly Report, pp. 1 and 4](https://www.igo.com.au/site/pdf/dd3bde88-4ef3-466d-89c2-ab99d1d66e59/Platform/ListPage/September-2026-Quarterly-Activities-Report.pdf).

## Financing and ownership

June 30 debt remains $1,876.784 million on a GAAP basis and $1,922.765 million before unamortized discounts. H1 interest expense of $64.045 million annualizes to $128.090 million, supporting the $130 million R1–R4 assumption. No revolver or commercial paper was outstanding and covenants were satisfied. Debt is correctly not subtracted again because owner cash is after interest. [Q2 2026 Form 10-Q, Note 6 and Liquidity](https://www.sec.gov/Archives/edgar/data/915913/000091591326000102/alb-20260630.htm).

The 136.2 million diluted count remains supported by 118.005057 million cover-page shares, H1 diluted shares of 136.170 million and management’s approximately 136 million guidance. The contractual maximum conversion remains a sensitivity. [Q2 2026 Form 10-Q, cover and Notes 9 and 13](https://www.sec.gov/Archives/edgar/data/915913/000091591326000102/alb-20260630.htm).

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition of material assumption | Signed per-share effect by outcome and weighted | Applied or not |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Assumption | R1 | Atacama 2044; Wodgina 2046; Greenbushes 2049 | 11% perpetuity outlives demonstrated Energy Storage barriers | Keep 11% through 2049; use `r` thereafter | **Rejected** as a perpetuity | R1 **−$4.28 estimate**; weighted **−$1.16** | **Applied** |
| F2 | Material | Calculation error | R1–R6 | Windfield distribution and disclosed dividends | June cash was used at an October valuation date | Add net $85.090m; excess cash becomes $966.778m | n/a | R1–R4 **+$0.62**; R5/R6 reported $0; weighted **+$0.56** | **Applied** |
| F3 | Minor | Calculation error | R3 | Rebuilt NOPAT and reinvestment | Modeled reinvestment implies 9.62%, not 7% | Add $39.726m to P10 other reinvestment | n/a | R3 **−$0.12**; weighted **−$0.02** | **Applied** |
| F4 | Minor | Calculation error | R5 | R5 versus R2 volume arrays | Stated shortfalls did not equal schedule shortfalls | Replace shortfall series | n/a | **$0** | **Applied** |
| F5 | Material | Assumption | R1–R5 terminal checks | Reproduced formulas | Balance-sheet RONIC is a constructed identity | Remove independent-validation claim | **Rejected** as an independent check | Separate **$0** to avoid overlap with F1/F3 | **Applied** |
| F6 | Minor | Assumption | R1–R6 P1 | No quarterly 2027 guidance | Calendar timing is correct, quarterly profile is judgmental | Retain and label | **Unresolved** | Cannot compute without inventing a profile | Not applied |
| F7 | Minor | Assumption | R1–R6 | Conversion range and operating-cash judgment | Maximum dilution and higher cash reserve remain plausible | Joint sensitivity | **Supported but uncertain** | Below | Not applied |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| R1 Scarcity Expansion | $185.19 | **$185.19** |
| R2 Adaptive Cycle | $65.86 | **$65.86** |
| R3 Supply Abundance | $19.33 | **$19.33** |
| R4 Demand Displacement | $1.96 | **$1.96** |
| R5 Operating Fracture | $0.00; unfloored $(14.78) | **$0.00; unfloored $(14.78)** |
| R6 Financial Restructuring | $0.00; unfloored $(16.58) | **$0.00; unfloored $(16.58)** |

## Sensitivity

The one joint sensitivity uses the contractual maximum diluted count of 139.755467 million and a $1 billion operating-cash minimum. It is recomputed jointly because dilution changes the per-share effect of the cash reserve.

| Joint unapplied sensitivity | R1 | R2 | R3 | R4 | R5 | R6 | Weighted |
|---|---:|---:|---:|---:|---:|---:|---:|
| Maximum conversion + $1bn operating cash | $175.12 | $63.00 | $17.54 | $0.73 | $0.00 | $0.00 | **$72.90** |

This does not estimate the unreported July–October operating cash and capex, so it is not a complete lower bound.

## Corrected outcome table

Probabilities sum exactly to 1.00. Corrected weighted scenario value: **$76.45 per diluted share**.

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| R1 | Scarcity Expansion | 27% | **$181.53** |
| R2 | Adaptive Cycle | 35% | **$66.48** |
| R3 | Supply Abundance | 20% | **$19.83** |
| R4 | Demand Displacement | 8% | **$2.58** |
| R5 | Operating Fracture | 8% | **$0.00** |
| R6 | Financial Restructuring | 2% | **$0.00** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| F1 finite demonstrated moat life | R1 | 27% → 27% | $185.19 → $180.90 |
| F2 valuation-date cash cut-off | R1 | 27% → 27% | $180.90 → $181.53 |
| F2 valuation-date cash cut-off | R2 | 35% → 35% | $65.86 → $66.48 |
| F2 valuation-date cash cut-off | R3 | 20% → 20% | $19.33 → $19.95 |
| F2 valuation-date cash cut-off | R4 | 8% → 8% | $1.96 → $2.58 |
| F2 cash cut-off; floor still binds | R5 | 8% → 8% | $0.00 → $0.00 |
| F2 cash cut-off; floor still binds | R6 | 2% → 2% | $0.00 → $0.00 |
| F3 P10 reinvestment correction | R3 | 20% → 20% | $19.95 → $19.83 |
| F4 corrected test series | R5 | 8% → 8% | $0.00 → $0.00 |
| F5 independent-check claim removed | R1–R5 | unchanged | unchanged |