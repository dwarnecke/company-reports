# LULU refute stage

[Full stage memo saved as refute.md](</C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/LULU-20261029T231356Z-4ac6/refute.md>).

**Valuation date:** 2026-10-29. **Security:** lululemon athletica inc. common stock, $0.005 par value, Nasdaq Global Select Market, ticker LULU. **Units:** USD millions except per-share amounts. `[S]` sourced fact, `[D]` reproduced calculation, `[J]` judgment.

## Findings first

The corrected probability-weighted scenario value is **$122.1125 per share**, versus **$122.1727 modeled**. The small net change conceals two offsetting material errors:

1. **The hurdle used yesterday’s Treasury observation.** Treasury had published a 4.98% nominal ten-year par yield for 2026-10-29, not the 5.05% 2026-10-28 yield used in research. Damodaran’s newest monthly adjusted-payout ERP remained 4.20%. Therefore `r = 0.0498 + 0.0420 = 0.0918`, not 0.0925 [S/D]. Re-discounting and resetting O1–O3 terminal RONIC to the corrected hurdle adds **$1.0120 weighted**.

2. **The cash numerator and share denominator came from different dates.** The model used 2026-08-28 shares, which reflect one million shares repurchased after 2026-08-02, but added the full 2026-08-02 cash balance. The repurchases cost $118.8 million. Keeping the $1,000 operating-cash judgment produces corrected excess cash of `1,389.737 - 1,000.000 - 118.800 = 270.937` [S/D/J], subtracting **$1.0722 per share from every outcome**.

3. **The published “hold P6 ratios through terminal” sensitivity did not do that.** It held P6 ratios only in P11 while retaining faded P7–P10 cash flows. Correctly holding P6 ratios throughout P7–P11 raises that sensitivity by $3.3023 in O1, $1.5281 in O2, $2.4739 in O3 and $1.6215 in O4 under the original inputs. This does not affect the central DCFs.

4. **Period 1 was described as a component build but was not built from components.** The model grows the 2026-08-02 TTM baseline directly to 2027-10-29 even though the forecast starts 2026-10-29. The filing supplies Q3 and FY2026 guidance but no FY2027 quarterly target. A source-supported replacement therefore cannot yet be calculated; the issue remains unresolved and unapplied.

5. **The diluted-share proxy is not a reproducible point-in-time diluted count.** It combines point-in-time common and exchangeable shares, Q2 average incremental dilution and two subsequent gross RSU grants. Other outstanding awards depend on vesting, performance and the treasury-stock method. The retained 110.801432 million is a transparent proxy, not a sourced point count.

6. **The favorable-outcome prose overstated late-period owner-cash margins.** Weigh described O1 at 11%–14% and O2 at 9%–12% through P10, while the schedules end at 9.17% and 8.40%. The schedules are the correct side of the contradiction because no structural economic moat supported terminal returns above `r`. The higher ranges now apply only before the fade.

No evidence supported changing the five outcomes or their probabilities. The ordered partition remains exclusive, O3 is an exhaustive residual and the probabilities total exactly 1.00 [D].

## Corrections and independent re-derivation

### Reported baseline and owner-cash bridge

I re-derived the FY2025 figures from lululemon’s [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000020/lulu-20260201.htm), Item 8, Statements of Operations p. 45 and Cash Flows p. 47, and H1 figures from the [Q2 FY2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000127/lulu-20260802.htm), pp. 4 and 7. Retrieved 2026-10-29 at 18:44 CT.

| Line | FY2025 | H1 FY2026 | H1 FY2025 | TTM calculation | Recomputed TTM |
|---|---:|---:|---:|---|---:|
| Revenue | 11,102.600 | 4,887.234 | 4,895.879 | 11,102.600 + 4,887.234 − 4,895.879 | **11,093.955** |
| Net income common | 1,579.183 | 524.271 | 685.477 | 1,579.183 + 524.271 − 685.477 | **1,417.977** |
| D&A | 496.228 | 277.667 | 234.244 | 496.228 + 277.667 − 234.244 | **539.651** |
| Capex | 680.802 | 277.056 | 330.161 | 680.802 + 277.056 − 330.161 | **627.697** |
| Working-capital investment | 25.261 | 129.817 | 377.031 | 25.261 + 129.817 − 377.031 | **−221.953** |
| Other identified reinvestment | 70.351 | 40.626 | 33.330 | 70.351 + 40.626 − 33.330 | **77.647** |
| Owner cash | 1,298.997 | 354.439 | 179.199 | 1,298.997 + 354.439 − 179.199 | **1,474.237** |

```text
1,417.977 + 539.651 - 627.697 - (-221.953) - 77.647 = 1,474.237
Owner-cash margin = 1,474.237 / 11,093.955 = 13.2887%
```

Working-capital investment excludes taxes and lease-accounting movements; capitalized cloud and other non-current implementation costs remain in other reinvestment. SBC remains expensed in net income and is not added back.

The five-year history also rechecked:

| Ratio | FY2021 | FY2022 | FY2023 | FY2024 | FY2025 |
|---|---:|---:|---:|---:|---:|
| Gross margin | 57.68% | 55.39% | 58.31% | 59.22% | 56.60% |
| Capex/revenue | 6.31% | 7.87% | 6.78% | 6.51% | 6.13% |
| D&A/revenue | 3.58% | 3.60% | 3.94% | 4.22% | 4.47% |
| WC investment/revenue | 0.12% | 7.60% | −4.02% | 1.49% | 0.23% |
| SBC/revenue | 1.06% | 0.95% | 0.96% | 0.84% | 0.56% |

Sources: the FY2025, [FY2024](https://www.sec.gov/Archives/edgar/data/1397187/000139718725000013/lulu-20250202.htm), [FY2023](https://www.sec.gov/Archives/edgar/data/1397187/000139718724000010/lulu-20240128.htm), [FY2022](https://www.sec.gov/Archives/edgar/data/1397187/000139718723000012/lulu-20230129.htm) and [FY2021](https://www.sec.gov/Archives/edgar/data/1397187/000139718722000014/lulu-20220130.htm) Forms 10-K, Item 8 statements and cash-flow tables; retrieved 2026-10-29 at 18:48 CT [S/D].

### Hurdle, excess assets and shares

The [Treasury Daily Par Yield Curve](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202610), October 2026 table, 10/29/2026 row and “10 Yr” column, reports **4.98%** [S]. The adjacent 10/28 row reports 5.05%, identifying the source of the error. Damodaran’s [Equity Risk Premiums update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm), “Implied ERP on October 1, 2026,” reports **4.20%**, trailing twelve months with adjusted payout [S]. Retrieved 2026-10-29 at 18:44 CT.

```text
Decimal control = 1 + 2 = 3
r = 0.0498 + 0.0420 = 0.0918 = 9.18%
Probability total = 0.30 + 0.25 + 0.27 + 0.17 + 0.01 = 1.00
```

The Q2 10-Q cover reports 105.594064 million common shares and 5.115961 million exchangeables at 2026-08-28; Note 9 reports 0.021 million Q2 average incremental diluted awards. The [Heidi O’Neill Form 4](https://www.sec.gov/Archives/edgar/data/1397187/000158532226000010/xslF345X06/form4.xml), Table II and footnotes 1–2, reports 28,079 RSUs granted 2026-09-09; the [Meghan Frank Form 4](https://www.sec.gov/Archives/edgar/data/1397187/000139718726000133/xslF345X06/form4.xml), Table I and footnote 1, reports 42,328 RSUs granted 2026-10-09 [S].

```text
105.594064 + 5.115961 + 0.021000 + 0.028079 + 0.042328
= 110.801432 million shares
```

The proxy is reproducible, but its economic completeness remains an assumption.

Note 9 of the Q2 10-Q states that **one million shares were repurchased for $118.8 million after August 2 and through August 28**. The cover count already reflects that transaction. Corrected known excess cash is therefore $270.937 million, subject to the $1,000 minimum-operating-cash judgment and unreported operating cash changes after August 2 [S/D/J].

### Period 1 and operating schedules

The [Q2 FY2026 earnings release](https://corporate.lululemon.com/newsroom/press-releases/2026/09-03-2026-210528733), “2026 Outlook,” gives Q3 revenue of $2.290–$2.320 billion, FY2026 revenue of $10.350–$10.500 billion and an approximately 30% tax rate. It also discloses the $134.5 million tariff refund; retrieved 2026-10-29 at 18:44 CT [S].

The comparison inputs reproduce to FY2026 revenue midpoint $10,425 million, Q2 annualized revenue $9,662.524 million, ex-refund gross margin 54.9495%, ex-refund operating margin 13.2120%, annualized capex $598.704 million and D&A $569.328 million [D].

| Outcome | P1 revenue | P1 operating margin | P1 capex | P1 D&A | Check |
|---|---:|---:|---:|---:|---|
| O1 | 10,867.237 | 14.5% | 652.034 | 565.096 | Above FY2026 midpoint/run rate because P1 includes most of FY2027; assumption unresolved. |
| O2 | 10,892.368 | 13.3% | 653.542 | 566.403 | Same timing issue; international mechanism is consistent with the outcome. |
| O3 | 10,860.043 | 13.0% | 597.302 | 564.722 | Same timing issue; margins and capex fit the mature path. |
| O4 | 10,412.079 | 9.5% | 468.544 | 551.840 | Revenue near FY2026 midpoint; lower margin/capex are part of erosion. |
| O5 | 9,717.653 | 3.0% | 291.530 | 505.318 | Near Q2 annualized revenue; severe margin/capex cuts are part of distress. |

Every segment revenue was recreated as prior segment revenue times `(1 + comp) × (1 + store/distribution)`. Every net-income line was recreated from revenue, gross margin, SG&A and a 30% cash tax on positive income. Every owner-cash line was recreated as net income + D&A − capex − working-capital investment − other reinvestment. Fixed-asset and NWC roll-forwards add exactly to reported invested capital in every period [D].

The displayed “operating balance sheets” are invested-capital schedules, not two-sided GAAP balance sheets. Asset-liability equality therefore cannot be independently tested; this is a presentation limitation without an isolated value effect.

### Terminal economics and corrected values

With zero funded debt and zero other forecast income, after-tax operating profit equals modeled net income. O1–O3 terminal RONIC and balance-sheet incremental RONIC reset to **9.18%**; O4 remains **8.00%**, below the hurdle. No non-moat supports terminal excess returns.

| ID | P11 revenue | P11 owner cash | Terminal reinvestment/rate | RONIC | Terminal value | PV P1–P10 | PV terminal | Corrected equity | Corrected value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 16,575.604 | 1,519.755 | 568.771 / 27.2331% | 9.18% | 22,750.829 | 8,164.985 | 9,452.928 | 17,888.850 | **161.4496** |
| O2 | 14,495.255 | 1,218.265 | 455.937 / 27.2331% | 9.18% | 18,237.494 | 6,469.004 | 7,577.645 | 14,317.586 | **129.2184** |
| O3 | 13,434.763 | 1,066.542 | 297.087 / 21.7865% | 9.18% | 14,854.341 | 6,800.160 | 6,171.951 | 13,243.048 | **119.5206** |
| O4 | 8,653.141 | 371.003 | 53.000 / 12.5000% | 8.00% | 4,535.494 | 3,774.063 | 1,884.490 | 5,929.490 | **53.5146** |
| O5 | n/a | n/a | n/a | n/a | 0 | −215.295 | 0 | 55.642 | **0.5022** |

Corrected equity equals PV of forecast cash plus PV of terminal value plus $270.937 million excess cash, divided by 110.801432 million shares. O5 uses zero common recovery and the zero floor; its unfloored equity remains positive at $55.642 million.

Corrected `r ± 100 bp` per-share sensitivities:

| Outcome | 8.18% | 9.18% | 10.18% |
|---|---:|---:|---:|
| O1 | 189.8379 | 161.4496 | 140.4289 |
| O2 | 151.9185 | 129.2184 | 112.4206 |
| O3 | 137.6766 | 119.5206 | 105.7375 |
| O4 | 59.1863 | 53.5146 | 48.9940 |
| O5 | 0.4059 | 0.5022 | 0.5939 |

O5 slopes upward because its largest future cash flow is the negative P4 owner contribution.

The correctly calculated “hold all P6 ratios through P11” sensitivities are O1 **$183.6352**, O2 **$139.8595**, O3 **$135.5150** and O4 **$62.8932** [D]. These are not preferred values: retaining O1/O2 excess economics conflicts with the no-structural-moat terminal finding.

### Outcomes, partition and moat challenge

The partition survives. O5 is tested first, then O1, O2 and O4, with O3 receiving every residual future. Ordering resolves futures satisfying more than one raw test; the residual covers futures satisfying none. Cross-cutting shocks are assigned according to their resulting operating path unless they trigger formal distress. Each representative schedule continues to pass its intended ordered assignment [D/J].

The moat classification also survives with clarification. The FY2025 10-K, Item 1 “Intellectual Property” and Item 1A “Risks related to intellectual property,” states that lululemon owns registered trademarks, but that its fabrics and manufacturing technology generally are not patented, suppliers usually control the underlying rights, competitors can imitate similar products and dupes may erode the premium [S].

Trademark protection is a structural legal barrier to copying the marks, ending on invalidation, non-renewal or loss of enforceability. It is not evidence that the economic brand premium will persist. Brand preference remains outcome-dependent, while product merit, leadership, store growth and international opportunity remain non-moats. Because corrected terminal RONIC is no greater than `r`, no moat misclassification changes value.

## Findings

| ID | Severity | Label | Affected outcomes | Evidence | Explanation | Recommended correction | Disposition | Signed per-share effect by outcome and weighted | Applied? |
|---|---|---|---|---|---|---|---|---|---|
| F1 | Material | Calculation error | O1–O5 | Treasury 2026-10-29 ten-year 4.98%; Damodaran ERP 4.20%. | Research transcribed Treasury’s adjacent 2026-10-28 observation. | Use `r=9.18%`; reset O1–O3 terminal RONIC; use 8.18%/10.18% sensitivities. | n/a | O1 +$1.3941; O2 +$1.1135; O3 +$0.9485; O4 +$0.3491; O5 −$0.0065; weighted **+$1.0120** (estimate). | **Applied** |
| F2 | Material | Calculation error | O1–O5 | Q2 10-Q cover and Note 9: August 28 shares and $118.8 million post-August 2 repurchase spend. | Post-repurchase denominator was paired with pre-repurchase cash. | Reduce excess cash from $389.737 million to $270.937 million. | n/a | **−$1.0722 each outcome and weighted** (estimate). | **Applied** |
| F3 | Minor | Calculation error | O1–O4 sensitivity | Model retained faded P7–P10 cash while labeling all ratios held at P6. | Sensitivity label and formula disagreed. | Hold all specified ratios at P6 in P7–P11. | n/a | Central values $0; sensitivity-only weighted effect +$2.3163. | **Applied to sensitivity** |
| F4 | Material | Assumption | O1–O5 | Valuation date, baseline end and lack of FY2027 quarterly target. | P1 was not assembled from the remaining quarters as policy required. | Replace P1 with a quarter build when sufficient FY2027 evidence exists. | **Unresolved** | Cannot compute; missing evidence is the required input and direction is outcome-dependent. | No |
| F5 | Material | Assumption | O1–O5 | 10-Q cover, award tables, EPS table and subsequent Forms 4. | Share proxy mixes point shares, average dilution and gross grants. | Retain as proxy and disclose bounds. | **Weakened/unresolved** | Weighted bound **−$1.1203 to +$0.1009**; full-award downside: O1 −$1.4812, O2 −$1.1855, O3 −$1.0966, O4 −$0.4910, O5 −$0.0046. | No |
| F6 | Material | Assumption | O1–O2 narrative | Weigh ranges versus P10 owner-cash margins of 9.17% and 8.40%. | Prose extended recovery margins through P10, conflicting with the required no-moat fade. | Limit higher ranges to pre-fade years. | **Rejected as a P4–P10 claim** | $0 applied. Holding P6 ratios would add O1 +$22.1856 and O2 +$10.6411, but is unsupported. | **Narrative only** |
| F7 | Minor | Assumption | O1–O5 presentation | Schedules contain invested-capital rolls but no liabilities/equity side. | Double-entry balance cannot be tested. | Relabel as invested-capital schedules; add a two-sided balance sheet later. | **Unresolved** | Cannot isolate; no roll-forward discrepancy found. | No |

## Workings

| Outcome | Modeled value | Recomputed value at modeled inputs | Corrected value | Correction |
|---|---:|---:|---:|---:|
| O1 Product Renewal | $161.13 | $161.13 | **$161.45** | +$0.32 |
| O2 Global Rebalance | $129.18 | $129.18 | **$129.22** | +$0.04 |
| O3 Managed Maturity | $119.64 | $119.64 | **$119.52** | −$0.12 |
| O4 Brand Erosion | $54.24 | $54.24 | **$53.51** | −$0.72 |
| O5 Solvency Event | $1.58 | $1.58 | **$0.50** | −$1.08 |
| Probability-weighted | $122.17 | $122.17 | **$122.11** | −$0.06 |

The modeled values were independently reproduced from their segment drivers, owner-cash bridges, discount factors and terminal formulas. No hidden arithmetic error was found in the central schedules.

## Sensitivity

One joint downside sensitivity applies only effects not incorporated in corrected values:

- No excess cash remains above the $1,000 million operating reserve at the valuation date.
- The denominator is 111.827432 million shares, using cover common and exchangeable shares, zero-price awards outstanding on August 2 and the two subsequent RSU grants.

The effects can overlap—cash-settled awards or additional repurchases could change both cash and shares—so this is a conservative bound, not an additive estimate.

| Outcome | Corrected value | Joint non-applied downside | Signed effect |
|---|---:|---:|---:|
| O1 | $161.4496 | $157.5455 | −$3.9041 |
| O2 | $129.2184 | $125.6100 | −$3.6084 |
| O3 | $119.5206 | $116.0012 | −$3.5194 |
| O4 | $53.5146 | $50.6008 | −$2.9138 |
| O5 | $0.5022 | $0.0000 | −$0.5022 |
| Probability-weighted | **$122.1125** | **$118.5886** | **−$3.5239** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Product Renewal | 0.30 | **$161.4496** |
| O2 | Global Rebalance | 0.25 | **$129.2184** |
| O3 | Managed Maturity | 0.27 | **$119.5206** |
| O4 | Brand Erosion | 0.17 | **$53.5146** |
| O5 | Solvency Event | 0.01 | **$0.5022** |
| Probability-weighted scenario value | — | **1.00** | **$122.1125** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| F1: 9.25% → 9.18% hurdle; terminal RONIC reset | O1 | 0.30 → 0.30 | $161.1277 → $162.5218 |
| F1: 9.25% → 9.18% hurdle; terminal RONIC reset | O2 | 0.25 → 0.25 | $129.1771 → $130.2906 |
| F1: 9.25% → 9.18% hurdle; terminal RONIC reset | O3 | 0.27 → 0.27 | $119.6442 → $120.5927 |
| F1: 9.25% → 9.18% hurdle | O4 | 0.17 → 0.17 | $54.2376 → $54.5867 |
| F1: 9.25% → 9.18% hurdle | O5 | 0.01 → 0.01 | $1.5809 → $1.5744 |
| F2: deduct known $118.8 million post-quarter repurchase cash | O1 | 0.30 → 0.30 | $162.5218 → $161.4496 |
| F2: deduct known $118.8 million post-quarter repurchase cash | O2 | 0.25 → 0.25 | $130.2906 → $129.2184 |
| F2: deduct known $118.8 million post-quarter repurchase cash | O3 | 0.27 → 0.27 | $120.5927 → $119.5206 |
| F2: deduct known $118.8 million post-quarter repurchase cash | O4 | 0.17 → 0.17 | $54.5867 → $53.5146 |
| F2: deduct known $118.8 million post-quarter repurchase cash | O5 | 0.01 → 0.01 | $1.5744 → $0.5022 |
| Combined F1–F2 | Weighted | 1.00 → 1.00 | **$122.1727 → $122.1125** |
