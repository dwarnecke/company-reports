# AVGO — Refute-stage correction

The corrected probability-weighted scenario value is **$193.17 per share**, down **$6.38** from $199.54. The complete record and reproducible calculations are in [refute.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AVGO-20261029T231355Z-b284/refute.md) and [refute_check.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AVGO-20261029T231355Z-b284/refute_check.ps1).

Valuation date: **2026-10-29**. Monetary amounts are USD billions unless stated otherwise.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect | Applied |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1–O7 | Broadcom’s [Q3 FY2026 10-Q](https://www.sec.gov/Archives/edgar/data/1730168/000173016826000080/avgo-20260802.htm), balance sheet p.2 and Note 2 p.11, reports AR $13.707, inventory $4.523, other current assets $9.968, AP $4.000, employee liabilities $1.506, tax liabilities $1.971 and interest payable $0.622. Retrieved 2026-10-29 18:46 CDT. | Opening NWC deducted tax and interest payable as operating liabilities even though tax and interest were already captured below operating income. This understated NWC and overstated P1 investment by $2.593. | Use `13.707 + 4.523 + 9.968 − 4.000 − 1.506 − (13.080 − 1.971 − 0.622) = 12.205`. | Original classification rejected. | Non-distress IDs **+$0.49** each; O6 $0 at its floor; weighted **+$0.47**. | Yes |
| F2 | Material | Assumption | O1–O7 | The 10-Q’s statement of operations p.3 reports Q3 interest expense of $0.778 and nine-month expense of $2.355; cash-flow disclosures pp.5 and 12 report $0.204 noncash interest and $1.988 cash interest paid. | The model used `$61.079 × 4% = $2.443`, which was neither filed GAAP interest nor the latest cash run rate. | Use annualized Q3 GAAP interest: `$0.778 × 4 = $3.112`. | Original proxy rejected. | O1 −$1.38; O2/O3 −$1.33; O7 −$1.31; O4 −$1.36; O5 −$1.29; O6 $0; weighted **−$1.29**. | Yes |
| F3 | Material | Assumption | O3, O7 and distribution | Broadcom’s [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1730168/000173016825000121/avgo-20251102.htm), Competition pp.8–9 and risk factors pp.15–16, identifies customer internal resources, own products and competing products. [NVIDIA’s NVLink Fusion announcement](https://nvidianews.nvidia.com/news/nvidia-nvlink-fusion-semi-custom-ai-infrastructure-partner-ecosystem) identifies MediaTek, Marvell and Alchip as available custom-silicon alternatives. Retrieved 2026-10-29 18:46 CDT. | O3’s residual mixed finite contract harvest with a causally distinct Broadcom-specific design-loss or insourcing path while VMware remained viable. O5 could not receive that future because it also required software fracture. | Add O7 Silicon Displacement. Preserve the prior 32% combined branch but split it O3 25% / O7 7%. | Original partition rejected. | Reclassified path **−$79.30** versus O3; weighted **−$5.55**. | Yes |
| F4 | Minor | Assumption | O1–O5, O7 | Q3 10-Q Note 10 p.21 says the $126.821 purchase commitments are primarily inventory, while PP&E purchases are separately reported. | Inventory commitments cannot substantiate the modeled 3%–5% PP&E capex ratios. Some elevated capex remains plausible, but no primary source determines the replacement schedule. | Remove that rationale and retain the schedules subject to sensitivity. | Weakened; exact correction unresolved. | Tested P6–P10 depreciation/capex at 1%/2%: weighted **+$0.15**, with mixed outcome effects. | No |
| F5 | Minor | Assumption | All | The Q3 balance sheet reports $23.975 cash at August 2; no valuation-date balance sheet exists. | The $8 operating-cash minimum remains a disclosed judgment. A $10 minimum is a reasonable adverse test, not a better-supported estimate. | Retain $8 and test $10 jointly with F4. | Unresolved. | Non-distress IDs −$0.41; weighted **−$0.39**. | No |

The 9.18% hurdle independently holds: Treasury’s [October 29 daily curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&field_tdr_date_value_month=202610&type=daily_treasury_yield_curve) gives 4.98%, and Damodaran’s [October 1 adjusted-payout ERP](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) is 4.20%:

```text
r = 0.0498 + 0.0420 = 0.0918
```

## Baseline recomputation

All TTM flow figures hold.

| Line | FY2025 | Current 9M | Prior 9M | TTM |
|---|---:|---:|---:|---:|
| Revenue | 63.887 | 71.089 | 45.872 | **89.104** |
| Net income attributable to common | 23.126 | 29.747 | 14.608 | **38.265** |
| D&A | 8.775 | 6.531 | 6.542 | **8.764** |
| Capex | 0.623 | 1.013 | 0.386 | **1.250** |
| Working-capital investment | 4.882 | 9.996 | 3.860 | **11.018** |

```text
TTM owner cash diagnostic
= 38.265 + 8.764 − 1.250 − 11.018
= 34.761
```

This diagnostic remains unnormalized for the unusually low TTM tax rate, factoring effects and VMware comparability.

## Corrected partition

The priority order is:

1. Restructuring or creditor-loss recapitalization → O6.
2. Material financing, rack-residual, power, export or supply break without restructuring → O4.
3. Test AI durability: at least four production customers at P3 and three successor relationships beyond P5 at P5, rechecked through P10.
4. Test software fracture from P4: two consecutive periods below P1 software revenue because of migration, competition or regulatory remedy.
5. `AI=1, SW=0 → O1`; `AI=1, SW=1 → O2`; `AI=0, SW=1 → O5`.
6. For `AI=0, SW=0`, test displacement at P5. If AI revenue is below 50% of its P1–P3 maximum and primary evidence attributes the loss to rival design wins, insourcing or replacement technology → O7. Otherwise → O3.

After O6 and O4, the five Boolean leaves are mutually exclusive and exhaustive. Cross-cutting shocks are assigned by the observable condition they cause.

## New O7 schedule

O7 is a judgmental representative path within the sourced displacement mechanism. VMware survives, but AI revenue falls below half its early peak by P5.

| P | End | AI | Non-AI | Software | Revenue | Net income | D&A | Capex | ΔWC | Owner cash | PV | Disp |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 80.0 | 17.2 | 35.5 | 132.7 | 47.547 | 8.307 | 5.308 | 7.700 | 42.846 | 39.243 | 0 |
| 2 | 2028-10-29 | 80.0 | 17.0 | 37.0 | 134.0 | 44.129 | 7.441 | 5.360 | 1.535 | 44.675 | 37.479 | 0 |
| 3 | 2029-10-29 | 60.0 | 16.8 | 38.2 | 115.0 | 33.282 | 6.296 | 4.025 | −3.040 | 38.593 | 29.654 | 0 |
| 4 | 2030-10-29 | 45.0 | 16.5 | 39.3 | 100.8 | 25.240 | 5.092 | 3.024 | −3.280 | 30.587 | 21.526 | 0 |
| 5 | 2031-10-29 | 38.0 | 16.3 | 40.4 | 94.7 | 20.996 | 2.505 | 2.841 | −0.915 | 21.575 | 13.907 | **1** |
| 6 | 2032-10-29 | 35.0 | 16.2 | 41.5 | 92.7 | 19.634 | 2.554 | 2.781 | −0.300 | 19.707 | 11.644 | 1 |
| 7 | 2033-10-29 | 34.0 | 16.1 | 42.6 | 92.7 | 18.779 | 2.639 | 2.874 | 0.000 | 18.545 | 10.028 | 1 |
| 8 | 2034-10-29 | 34.0 | 16.0 | 43.7 | 93.7 | 18.268 | 2.655 | 2.998 | 0.150 | 17.775 | 8.804 | 1 |
| 9 | 2035-10-29 | 35.0 | 16.0 | 44.8 | 95.8 | 18.732 | 2.699 | 3.161 | 0.315 | 17.955 | 8.145 | 1 |
| 10 | 2036-10-29 | 36.0 | 16.1 | 45.9 | 98.0 | 19.219 | 2.789 | 3.430 | 0.330 | 18.248 | 7.582 | 1 |

At P5, AI revenue is $38 versus the $40 threshold. O7 has terminal growth of 1.8%, terminal owner cash of $18.347, TV of $248.605, PV(TV) of $103.295 and value of **$62.78 per share**.

## Terminal and balance checks

| ID | Terminal OCF | Reinvestment/NOPAT | RONIC | PV(TV)/equity | P5-ratio sensitivity |
|---|---:|---:|---:|---:|---:|
| O1 | 160.317 | 4.164% | 60.03% | 55.56% | 383.34 |
| O2 | 119.436 | 4.822% | 41.48% | 51.74% | 286.85 |
| O3 | 46.457 | 2.943% | 67.96% | 38.66% | 149.47 |
| O7 | 18.347 | 5.720% | 31.47% | 33.62% | 65.59 |
| O4 | 38.933 | 3.402% | 58.79% | 52.48% | 83.22 |
| O5 | 11.054 | 3.972% | 37.77% | 29.47% | 40.94 |
| O6 | 0 | 0% | 0% | 0% | 0.00 |

Accounting and balance-sheet RONIC agree in every outcome. The high returns remain uncertain but are not a reproduced error: proprietary process/source-code know-how and software switching costs were the structural barriers retained, while patents and contracts remained time-boxed. Expensed R&D also depresses reported invested capital.

Each operating balance sheet balances as:

```text
operating cash + NWC + net PP&E + net intangibles + goodwill
= debt + balancing common book claim
```

All balance differences are zero. O6’s unfloored equity is −$4.984, so its common-equity floor still binds.

## Workings

| Outcome | Modeled value | Recomputed value |
|---|---:|---:|
| O1 Platform Leader | $367.56 | **$366.67** |
| O2 Silicon Leader | $273.76 | **$272.92** |
| O3 Contract Harvest | $142.92 | **$142.08** |
| O7 Silicon Displacement | Not modeled | **$62.78** |
| O4 Funding Break | $88.58 | **$87.70** |
| O5 Dual Erosion | $42.26 | **$41.46** |
| O6 Restructuring Event | $0.00 | **$0.00** |
| Probability-weighted value | **$199.54** | **$193.17** |

## Sensitivity

The joint sensitivity applies only unapplied F4 and F5: $10 operating cash rather than $8, and P6–P10 depreciation/capex of 1%/2%. D&A and capex overlap through net reinvestment and therefore are calculated jointly.

| ID | Joint sensitivity value |
|---|---:|
| O1 | $367.70 |
| O2 | $273.85 |
| O3 | $140.68 |
| O7 | $62.34 |
| O4 | $86.55 |
| O5 | $40.37 |
| O6 | $0.00 |
| **Weighted** | **$192.92** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Leader | 0.30 | **$366.67** |
| O2 | Silicon Leader | 0.10 | **$272.92** |
| O3 | Contract Harvest | 0.25 | **$142.08** |
| O7 | Silicon Displacement | 0.07 | **$62.78** |
| O4 | Funding Break | 0.13 | **$87.70** |
| O5 | Dual Erosion | 0.11 | **$41.46** |
| O6 | Restructuring Event | 0.04 | **$0.00** |
|  | **Probability-weighted scenario value** | **1.00** | **$193.17** |

Outcome table: ID | Name | Probability | Per-share value

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Exclude tax and interest payable from operating NWC | O1/O2/O3/O4/O5/O6 | Unchanged | $367.56/$273.76/$142.92/$88.58/$42.26/$0.00 → $368.05/$274.25/$143.41/$89.07/$42.75/$0.00 |
| Use annualized filed Q3 GAAP interest | O1/O2/O3/O4/O5/O6 | Unchanged | $368.05/$274.25/$143.41/$89.07/$42.75/$0.00 → $366.67/$272.92/$142.08/$87.70/$41.46/$0.00 |
| Split silicon displacement from finite harvest | O3/O7 | O3 0.32 → 0.25; O7 not present → 0.07 | O3 $142.08 → $142.08; O7 not valued → $62.78 |
| All applied findings, weighted | All | Total remains 1.00 | **$199.54 → $193.17** |