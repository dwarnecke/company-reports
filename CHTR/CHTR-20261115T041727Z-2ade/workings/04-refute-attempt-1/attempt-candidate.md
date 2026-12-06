# CHTR refutation

The original model’s arithmetic reproduces exactly, but three material corrections reduce the probability-weighted value from **$377.90 to $373.20 per share**. Outcomes and probabilities remain unchanged.

`S` denotes a sourced fact, `D` a reproduced calculation, and `J` a judgment. Dollar amounts are USD millions unless stated otherwise. The valuation date remains **November 14, 2026**, for Charter Communications, Inc. Class A common stock, Nasdaq ticker CHTR.

## Findings

### R1 — Ending customer counts were used as full-year averages

The model’s customer-growth arrays produce ending Internet, mobile and video counts, but revenue was calculated by applying each complete ending growth rate to the entire year. That overstates revenue when units are growing and understates it when units are declining.

Charter reports customer counts “as of” quarter-end and calculates its disclosed revenue-per-customer statistic using average quarterly relationships. [Charter Q3 2026 earnings release, operating-statistics tables and footnote (j), pp. 4 and 8–11](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm). **S**

I corrected product revenue to:

`12 × average(beginning and ending units) × average(beginning and ending monthly ARPU)`

using linear intra-period realization. **D/J**

Sequential per-share effects:

| Outcome | Before | After | Effect |
|---|---:|---:|---:|
| O1 | $746.46 | $739.57 | **−$6.89** |
| O2 | $430.83 | $429.41 | **−$1.42** |
| O3 | $126.33 | $127.01 | **+$0.68** |
| O4 | $0.00 | $0.00 | $0.00 after floor |
| O5 | $0.00 | $0.00 | $0.00 after floor |
| Weighted | $377.90 | $375.86 | **−$2.04** |

### R2 — Cox preferred conversion was assumed in every outcome

The modeled 177.382160 million shares include 12.567840 million shares from the assumed conversion of Cox’s preferred units. Charter’s share schedule expressly labels this count as fully diluted on an as-converted/as-exchanged basis. Excluding those conversion shares leaves **164.814320 million** diluted common equivalents. [Charter Q3 2026 debt schedule and share count, pp. 8–9, share table and footnotes 4–5](https://ir.charter.com/static-files/2c6d4c43-f0ac-417e-a014-008cb1eaa318). **S/D**

The preferred has a $6.0 billion face amount, pays a 6.875% annual cash dividend—**$412.5 million**—and converts at $477.41 per common unit. The filing’s EPS calculation excludes common and preferred partnership units when antidilutive. [Charter Q3 2026 Form 10-Q, Note 9, lines 716–720; EPS discussion, line 902](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). **S/D**

The correction is outcome-dependent:

- O1’s common value exceeds $477.41, so conversion remains appropriate: 177.382160 million shares and no preferred dividend.
- O2–O5 remain below the conversion price, so the $412.5 million dividend is deducted and 164.814320 million shares are used.
- In the terminal value, the fixed dividend is capitalized at `r`, rather than incorrectly growing at `g`:

`TVcommon = (owner cash after dividend + 412.5)/(r − g) − 412.5/r`.

Sequential effects after R1:

| Outcome | Before | After | Effect |
|---|---:|---:|---:|
| O1 | $739.57 | $739.57 | $0.00 |
| O2 | $429.41 | $435.81 | **+$6.40** |
| O3 | $127.01 | $110.34 | **−$16.67** |
| O4 | $0.00 | $0.00 | $0.00 after floor |
| O5 | $0.00 | $0.00 | $0.00 after floor |
| Weighted | $375.86 | $375.21 | **−$0.65** |

O2 rises because removing 12.568 million conversion shares more than offsets the preferred claim; O3’s smaller equity value does not.

### R3 — Political advertising was capitalized as permanent revenue

The model annualized Q3 2026 advertising revenue of $487 million to $1.948 billion and then grew that amount perpetually. Charter said the 21% year-over-year increase was primarily political advertising; excluding political advertising in both periods, revenue declined 5.2%. The comparable Q3 2025 total was $403 million. [Charter Q3 2026 earnings release, pp. 5–7 and 10, advertising tables and discussion](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm). **S**

I use the directly observed annualized figures:

- Even-year advertising base: `487 × 4 = $1,948m`.
- Odd-year base: `403 × 4 = $1,612m`.
- Steady-state cycle average: `$1,780m`.

Period 1 retains the even-year base for its remaining 47 days of 2026 and uses the odd-year base for the 318 days in 2027. The terminal value uses the even/odd average. This is an estimate because Charter does not disclose political advertising by year or contribution margin. **D/J**

Sequential effects after R1–R2:

| Outcome | Before | After | Effect |
|---|---:|---:|---:|
| O1 | $739.57 | $736.61 | **−$2.96** |
| O2 | $435.81 | $433.42 | **−$2.39** |
| O3 | $110.34 | $108.73 | **−$1.61** |
| O4 | $0.00 | $0.00 | $0.00 after floor |
| O5 | $0.00 | $0.00 | $0.00 after floor |
| Weighted | $375.21 | $373.20 | **−$2.01** |

### R4 — The weigh-stage O4 owner-cash range was inconsistent with its debt burden

The weigh stage described O4 owner-cash margins of approximately −2% to +3%. That range assumed interest expense equal to 10% of revenue even though revenue contracts while debt remains near $108 billion and the modeled refinancing rate rises.

The model’s debt-supported result is the correct side of this contradiction. In P4, for example, interest is approximately `$9,150m / $57,921m = 15.8%` of modeled revenue, not 10%. After the other corrections, O4’s owner-cash margin falls from +3.9% in P1 to +1.0% in P2, −2.4% in P3, −5.5% in P4 and −10.2% in P10. **D**

The causal outcome remains distinct from O5: O4 assumes lenders continue refinancing while common owners fund shortfalls; O5 assumes refinancing fails and restructuring follows. The O4 description is corrected, but the model already used the higher interest burden, so the value effect is zero.

### R5 — The network moat is outcome-dependent, not structural across the distribution

Research classified the installed local network and service-density barrier as structural, while also defining O4 as the outcome in which fiber, fixed wireless and satellite erode that barrier.

Cable remains the largest connection technology, but its national connection share fell materially while Charter lost 233,000 pro forma Internet customers in Q3. [FCC, *Internet Access Services: Status as of June 30, 2025*, p. 26](https://docs.fcc.gov/public/attachments/DOC-421557A1.pdf); [Charter Q3 2026 earnings release, pp. 3–4](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm). **S**

The moat is therefore reclassified as **outcome-dependent**:

- It survives beyond period 10 in O1 and O2.
- It earns no excess terminal return in O3.
- Its benefit is destroyed in O4 and O5.

O1’s 13.725% implied new-capital return and O2’s 11.41% return can still rely on that moat because those named outcomes expressly retain network density and utilization. No valuation change is required.

### R6 — Mobile-device revenue is modeled at the consolidated margin

Charter said Q3 “other” revenue growth was primarily mobile-device sales and that higher device sales, mobile service costs and political-advertising costs drove higher other costs of revenue. [Charter Q3 2026 earnings release, pp. 6–7](https://www.sec.gov/Archives/edgar/data/1271834/000109166726000072/chtrex991earningsrelease93.htm). **S**

The model grows “other” revenue—particularly in O1 and O2—while applying the consolidated EBITDA margin to the resulting mix. That is not supported by disclosed product economics. However, Charter does not disclose device gross profit, mobile wholesale cost or contribution margin, so a compliant replacement assumption cannot be established. The finding remains unapplied and its value effect cannot be computed from primary evidence.

### R7 — The O1/O2 D&A fade remains weakly supported

O1 fades D&A from approximately 18.2% of P1 revenue to 12.5% in P10; O2 fades to 15.8%. Charter’s FY2021–FY2025 D&A ratios ranged from 15.74% to 18.08%, and Q3 2026 annualized D&A was approximately 18.44% of pro forma revenue. Charter attributes recent D&A increases partly to recent capital expenditures, although fully depreciated assets provide an offset. [Charter 2025 Form 10-K, consolidated statements and MD&A, pp. 40–50](https://www.sec.gov/Archives/edgar/data/1091667/000114036126009229/ny20062718x3_ars.pdf); [Charter Q3 2026 Form 10-Q, MD&A lines 1289–1290](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). **S/D**

The acquired customer relationships have finite lives, but Charter does not disclose enough maintenance-capex or asset-life information to prove the modeled fade wrong. I therefore do not replace it.

The independently reproduced P5-ratios-held sensitivity is:

| Outcome | Modeled value | P5 ratios held | Effect |
|---|---:|---:|---:|
| O1 | $746.46 | $724.32 | −$22.14 |
| O2 | $430.83 | $423.22 | −$7.61 |
| O3 | $126.33 | $129.63 | +$3.30 |
| O4 | $0.00 | $0.00 | $0.00 after floor |
| Weighted | $377.90 | $370.27 | **−$7.63 estimate** |

This is a sensitivity, not an applied correction, because it changes the full P5 growth, margin and reinvestment package rather than isolating an evidentially superior D&A path.

### R8 — The November 10 tender offer was omitted, but was unresolved at the valuation date

On November 10, Charter announced cash tender offers capped at $1.5 billion for eight long-dated note series, principally due from 2041 through 2062. The offers were scheduled to expire November 17, after the valuation date. [Charter, *Tender Offers for Eight Series of Notes*, November 10, 2026, offer table, cap and expiration terms](https://ir.charter.com/news-releases/news-release-details/charter-announces-tender-offers-eight-series-notes/). **S**

This should have appeared as an outside topic conditioning O5. It does not alter the near-term 2027–2030 maturities, and accepted principal and consideration were not observable on November 14. No probability or value is changed.

No operating filing or issuer announcement published after the November 14 valuation date was available through the final retrieval time.

## Recomputed controls

### Trailing baseline

| Line | FY2025 | 9M2026 | 9M2025 | Recomputed TTM |
|---|---:|---:|---:|---:|
| Revenue | 54,774 S | 42,045 S | 41,173 S | `54,774 + 42,045 − 41,173 = 55,646 D` |
| Net income attributable to Charter shareholders | 4,987 S | 58 S | 3,655 S | `1,390 D` |
| D&A | 8,711 S | 7,029 S | 6,517 S | `9,223 D` |
| Capex | 11,659 S | 8,753 S | 8,324 S | `12,088 D` |
| Working-capital investment | 653 D | (206) D | 243 D | `204 D` |
| SBC | 673 S | 518 S | 530 S | `661 D` |

Net borrowing is independently reproduced as:

`(15,485 + 375 − 14,797) + (25,010 + 247 − 21,149) − (12,019 + 292 − 10,921) = $3,781m`.

Reported TTM owner cash is therefore:

`1,390 + 9,223 − 12,088 − 204 + 3,781 = $2,102m`.

The baseline is correct. [Charter 2025 Form 10-K, consolidated statements and cash-flow reconciliation](https://www.sec.gov/Archives/edgar/data/1091667/000114036126009229/ny20062718x3_ars.pdf); [Charter Q3 2026 Form 10-Q, financial statements](https://www.sec.gov/Archives/edgar/data/1091667/000109166726000073/chtr-20260930.htm). **S/D**

### Rate, probability and arithmetic

- Treasury 10-year: **5.15%** on November 13, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). **S**
- Damodaran trailing-12-month adjusted-payout ERP: **4.41%** on November 1, 2026. [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). **S**
- `r = 0.0515 + 0.0441 = 0.0956`. **D**
- Outcome probabilities: `0.23 + 0.42 + 0.20 + 0.12 + 0.03 = 1.00`. **D**
- The original discount factors, owner-cash bridges, terminal formulas and reported values reproduce to the cent before corrections.
- Every corrected annual operating balance sheet reconciles depreciable assets, working capital and other operating capital to invested capital within `$0.000001m`; debt plus equity capital also reconciles within that tolerance.

### Period-1 tests

| Outcome | Original revenue | Corrected revenue | Q3 annualized run rate | Margin | Capex | D&A |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 66,136 | **66,016** | 66,020 | 41.0% | 11,100 | 12,000 |
| O2 | 65,485 | **65,588** | 66,020 | 40.0% | 11,300 | 12,000 |
| O3 | 64,943 | **65,223** | 66,020 | 38.5% | 12,000 | 12,000 |
| O4 | 63,997 | **64,620** | 66,020 | 36.5% | 12,000 | 11,800 |
| O5 | 62,519 | **63,594** | 66,020 | 33.0% | 10,500 | 11,500 |

The corrected revenues remain within 10% of the run rate. O3/O4 capex remains 6.6% above the `$11.258bn` weighted management indication, already explained by their defensive network-spending mechanisms. O5’s margin remains more than 10% below the run rate because distress is its defining mechanism. No additional period-1 defect was found.

Cash generated between September 30 and the valuation date remains treated as a net-debt reduction rather than a second excess asset. The pending tender’s settlement was after the valuation date; holding that cash instead would leave substantially the same valuation-date net debt.

## Corrected valuation

| ID | P1 revenue | PV explicit cash | PV terminal | Unfloored equity | Shares used | Last-period owner-cash margin | Corrected value |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 66,016 | 59,578 | 71,011 | 130,661 | 177.382160 | 15.86% P10 | **$736.61** |
| O2 | 65,588 | 37,001 | 34,359 | 71,433 | 164.814320 | 9.67% P10 | **$433.42** |
| O3 | 65,223 | 12,694 | 5,153 | 17,920 | 164.814320 | 1.82% P10 | **$108.73** |
| O4 | 64,620 | (16,733) | (19,872) | (36,532) | 164.814320 | (10.21%) P10 | **$0.00** |
| O5 | 63,594 | (33,093) | — | (33,020) | 164.814320 | (50.69%) P4 | **$0.00** |

Each equity value includes the `$73m` excess asset once. O4 and O5 bind the common-equity floor.

### Corrected terminal economics

| ID | Terminal revenue | D&A | Capex | Net investment | NOPAT | Reinvestment rate | Implied new-capital return | Balance-sheet incremental return |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 81,605 | 10,201 | 13,057 | 3,142 | 19,165 | 16.39% | 13.725% | 11.88% |
| O2 | 70,614 | 11,157 | 12,710 | 1,730 | 13,158 | 13.15% | 11.41% | 9.23% |
| O3 | 63,097 | 11,989 | 12,304 | 473 | 7,774 | 6.09% | 8.21% | 3.76% |
| O4 | 50,689 | 10,645 | 9,124 | (1,571) | 3,533 | (44.48%) | Not meaningful in contraction | Not meaningful |

O1 is the only outcome for which both terminal return measures remain materially above `r`. O2’s formula-implied return is above `r`, but the balance-sheet measure falls slightly below it after advertising normalization. O3 is below `r`; O4 is a contraction.

The complete independent calculation is in [04-refute-recompute.ps1](C:/Users/Dylan/projects/company-reports/CHTR/CHTR-20261115T041727Z-2ade/workings/04-refute-recompute.ps1), SHA-256 `1731E59668AD6C9BF9DEC96A69A73CD93109F9E7DDFDA011DB973157D7209F5C`. All cited web sources were retrieved November 14, 2026, between 23:09 and 23:17 CST.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **R1** | Calculation error | Ending customer/line and ARPU growth was applied to full-year revenue even though the filing reports ending counts and uses average customers in per-customer revenue. Revenue should use average beginning/end units and ARPU. | Confirmed | Yes | O1 −$6.89; O2 −$1.42; O3 +$0.68; O4/O5 $0 after floor; weighted **−$2.04**, recomputed central estimate |
| **R2** | Calculation error | The model used Cox’s 12.567840m preferred conversion shares and removed its $412.5m dividend in every outcome. The filing permits conversion at $477.41 and excludes antidilutive units. Apply conversion only when economically dilutive. | Confirmed | Yes | Sequential: O1 $0.00; O2 +$6.40; O3 −$16.67; O4/O5 $0 after floor; weighted **−$0.65**, recomputed |
| **R3** | Assumption | Q3’s political-advertising uplift was annualized and capitalized perpetually. The release identifies political advertising as the primary cause while ex-political revenue declined. Use observed $1,948m even-year and $1,612m odd-year bases and a $1,780m terminal average. | Confirmed | Yes | Sequential: O1 −$2.96; O2 −$2.39; O3 −$1.61; O4/O5 $0 after floor; weighted **−$2.01 estimate** |
| **R4** | Assumption | Weigh-stage O4 owner-cash margins ignored the increasing interest/revenue burden as revenue contracts. The model’s debt schedule is the correct side of the contradiction; O4 reaches a −10.2% P10 common owner-cash margin. | Confirmed | Yes—description | O4 $0.00; weighted $0.00 because the model already used the corrected economics |
| **R5** | Assumption | Installed-network efficient scale was labeled structural despite O4 explicitly destroying it. Reclassify it as outcome-dependent; it survives only in O1/O2. | Partly confirmed—the moat exists, durability label was wrong | Yes—classification | O1/O2 $0.00; weighted $0.00 because the model already limited excess terminal returns to those outcomes |
| **R6** | Assumption | Growing device-driven “other” revenue at consolidated EBITDA margins is unsupported; the release says device sales also drove costs. Product gross margins are undisclosed. | Confirmed | No—replacement input unavailable | Cannot compute from disclosed data; device revenue, device cost and mobile wholesale cost are not separately reported |
| **R7** | Assumption | O1’s D&A fade to 12.5% is below the five-year reported range and lacks a maintenance-capex bridge, but expiring acquisition amortization and fully depreciated assets prevent proving it wrong. | Unresolved | No | P5-ratios-held estimate: O1 −$22.14; O2 −$7.61; O3 +$3.30; O4 $0 after floor; weighted **−$7.63** |
| **R8** | Outside discrepancy | The November 10 tender offer was omitted. It targets up to $1.5bn of long-dated notes and was unresolved at the valuation date; it conditions O5 but does not change 2027–2030 maturities. | Confirmed omission | No | Cannot compute at the valuation date because accepted principal and tender consideration were not yet observable |

## Workings

| Outcome | Modeled value | Independently recomputed corrected value |
|---|---:|---:|
| O1 — Convergence recovery | $746.46 | **$736.61** |
| O2 — Managed runoff | $430.83 | **$433.42** |
| O3 — Costly defense | $126.33 | **$108.73** |
| O4 — Network displacement | $0.00 | **$0.00**; unfloored $(221.66) |
| O5 — Debt restructuring | $0.00 | **$0.00**; unfloored $(200.34) |
| **Probability-weighted** | **$377.90** | **$373.20** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| **O1** | **Convergence recovery** | **23%** | **$736.61** |
| **O2** | **Managed runoff** | **42%** | **$433.42** |
| **O3** | **Costly defense** | **20%** | **$108.73** |
| **O4** | **Network displacement** | **12%** | **$0.00** |
| **O5** | **Debt restructuring** | **3%** | **$0.00** |
|  | **Probability-weighted scenario value** | **100%** | **$373.20** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 23% → 23% | $746.46 → $739.57 |
| R1 | O2 | 42% → 42% | $430.83 → $429.41 |
| R1 | O3 | 20% → 20% | $126.33 → $127.01 |
| R1 | O4 | 12% → 12% | $0.00 → $0.00 |
| R1 | O5 | 3% → 3% | $0.00 → $0.00 |
| R2 | O1 | 23% → 23% | $739.57 → $739.57 |
| R2 | O2 | 42% → 42% | $429.41 → $435.81 |
| R2 | O3 | 20% → 20% | $127.01 → $110.34 |
| R2 | O4 | 12% → 12% | $0.00 → $0.00 |
| R2 | O5 | 3% → 3% | $0.00 → $0.00 |
| R3 | O1 | 23% → 23% | $739.57 → $736.61 |
| R3 | O2 | 42% → 42% | $435.81 → $433.42 |
| R3 | O3 | 20% → 20% | $110.34 → $108.73 |
| R3 | O4 | 12% → 12% | $0.00 → $0.00 |
| R3 | O5 | 3% → 3% | $0.00 → $0.00 |
| R4 | O4 | 12% → 12% | $0.00 → $0.00 |
| R5 | O1 | 23% → 23% | $736.61 → $736.61 |
| R5 | O2 | 42% → 42% | $433.42 → $433.42 |