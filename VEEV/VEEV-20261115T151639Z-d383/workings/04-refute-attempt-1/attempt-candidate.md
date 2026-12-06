# VEEV — Refute

**Conclusion:** I found one reproduced calculation error and three classification errors. Correcting them does **not** change any outcome value or probability. The four DCFs independently reproduce to the cent, and the probability-weighted value remains **$181.43 per share**. The most material unresolved weakness is the unsupported terminal fade package; holding period-4 ratios constant reduces the weighted value by an estimated **$8.85 per share**.

Valuation date: **November 15, 2026**. Security: **Veeva Systems Inc. Class A common stock, NYSE: VEEV**, confirmed on the latest Form 10-Q cover page. All monetary schedules are USD millions except per-share amounts.

## Findings

### R1 — The TTM owner-cash bridge omitted the Ostro acquisition

The research-stage bridge labeled $1,078.247 million as owner cash before normalization but did not subtract the $81.833 million cash acquisition outflow. Under the stated policy, an acquisition is “other identified reinvestment” before any nonrecurring normalization.

Veeva’s FY2027 Q2 cash-flow statement reports **$81.833 million of acquisitions, net of cash acquired**, while Note 2 identifies the March 2026 acquisition as Ostro. [Veeva FY2027 Q2 Form 10-Q, cash-flow statement p.7 and Note 2 p.9](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

Correct calculation:

| Owner-cash bridge | Amount | Classification |
|---|---:|---|
| TTM net income attributable to common | 1,014.772 | Derived: FY2026 + H1 FY2027 − H1 FY2026 |
| Plus D&A | 40.482 | Derived |
| Less capex | (26.691) | Derived |
| Less working-capital investment | 51.620 | Derived; negative investment is a release |
| Less deferred-commission investment | (1.936) | Derived |
| Owner cash before acquisition | 1,078.247 | Derived |
| Less Ostro acquisition | (81.833) | Sourced fact |
| Owner cash after all identified reinvestment | **996.414** | Corrected derived amount |
| Less after-tax other income | (224.366) | Derived: $292.524 × (1 − 23.3%) |
| Remove nonrecurring WC release | (51.620) | Normalization judgment |
| Normalized including Ostro | **720.428** | Derived |
| Add back nonrecurring Ostro acquisition | 81.833 | Normalization judgment |
| Normalized ongoing owner cash | **802.261** | Corrected derived amount |

The normalized ongoing anchor remains $802.261 million because the omitted acquisition is now first deducted and then explicitly normalized out. The DCFs were constructed directly from period-1 drivers rather than this anchor, so the valuation effect is exactly zero.

### R2 — O4 used a nonexistent capitalized-cost category

The Trust fracture schedule labeled 0.5%–1.0% of revenue as remediation-related “other reinvestment.” Veeva’s deferred-cost footnote says its deferred costs **consist of deferred sales commissions**, capitalized and amortized over three years; it identifies no capitalized implementation or remediation asset. [Veeva FY2027 Q2 Form 10-Q, Note 4 p.11 and MD&A p.22](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

I therefore reclassified O4’s remediation investment to capex. This is a classification correction, not removal of the scenario’s assumed cash expenditure:

| O4 terminal item | Before | Corrected |
|---|---:|---:|
| Capex | 154.280 | **174.580** |
| Other reinvestment | 20.300 | **0.000** |
| Total before D&A | 174.580 | **174.580** |

Owner cash, invested capital, terminal reinvestment, and value are unchanged.

### R3 — “Trust and references” did not meet the moat test

The research classified Veeva’s life-sciences references and reputation as a structural brand/trust moat. The evidence shows company-estimated product penetration and “reference selling,” but not a measured price premium or measured customer preference attributable to brand. [Veeva 2026 Investor Day, slide 44](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf).

That is evidence of market position and distribution effectiveness, but under the supplied moat policy it is not independently a brand moat. I reclassified it as:

- **Not moat:** result mistaken for cause / capability evidence.
- **Where it enters:** probabilities for retention, cross-selling, and trust-fracture outcomes.

The mechanical valuation effect is zero because no schedule line was explicitly assigned to the brand classification. The remaining regulated-workflow switching-cost thesis is separate and was not disproved.

### R4 — The patent and trade-secret durability classification was too coarse

The research grouped protected IP as one time-boxed moat. Veeva instead reports:

- 111 issued U.S. patents expiring from **March 2028 through April 2048**.
- 11 international patents expiring from **December 2029 through December 2038**.
- Trade secrets and contractual confidentiality protections without a scheduled expiry.

The filing also identifies design-around, invalidation, unauthorized disclosure, and difficult enforcement as erosion channels. [Veeva FY2026 Form 10-K, Intellectual Property pp.11 and Risk Factors pp.30–31](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm).

Correct classification:

| Protected item | Correct durability | End condition |
|---|---|---|
| Patents expiring by November 2036 | Time-boxed by individual patent | Expiry, invalidation, or design-around |
| Patents expiring after November 2036 | Structural for the ten-year forecast only | Later expiry, invalidation, or design-around |
| Trade secrets | Outcome-dependent | Disclosure, loss of confidentiality, independent replication, or design-around |

The model did not rely on protected IP alone for terminal returns, so the signed valuation effect is zero.

### R5 — The terminal fade package remains weakly supported

The terminal assumptions fade SBC to approximately 4%–10% of revenue and produce terminal GAAP operating margins ranging from approximately 28.6% to 42.7%. Yet:

- FY2022–FY2026 SBC was **12.7%–16.6% of revenue**.
- Q2 FY2027 SBC was approximately **14.7% of revenue**.
- Management’s 35%+ profitability floor is a **non-GAAP** target.
- Veeva explicitly declines to provide GAAP margin guidance because SBC and other adjustments cannot be reasonably predicted.

[Veeva 2026 Investor Day, slides 48–49 and 59](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf); [FY2027 Q2 earnings release, Financial Outlook and footnote 2](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000032/veev-20260731xex991.htm).

This confirms that the fade is a judgment rather than a management-supported forecast, but it does not establish a better central estimate. Under the change rule, I did not replace it. The required pre-fade-ratios-held sensitivity is:

| Outcome | Modeled value | Period-4 ratios held | Signed effect |
|---|---:|---:|---:|
| O1 Agentic platform | 242.60 | 229.22 | **−13.38 estimate** |
| O2 Core compounding | 184.16 | 175.11 | **−9.05 estimate** |
| O3 CRM displacement | 122.96 | 118.80 | **−4.16 estimate** |
| O4 Trust fracture | 82.20 | 79.23 | **−2.96 estimate** |
| Probability-weighted | 181.43 | 172.58 | **−8.85 estimate** |

### R6 — Complete removal of other income may be conservative

The model removed all after-tax other income because excess cash and investments were separately valued. Veeva says other income consists primarily of interest and investment accretion but also includes foreign-exchange gains and losses, net of hedge costs. The model also retains $750 million of operating cash inside invested capital. [Veeva FY2027 Q2 Form 10-Q, Other Income p.22 and derivative discussion p.13](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

The filing does not disaggregate:

- interest on the separately valued excess assets;
- interest on the retained operating cash; and
- operating foreign-exchange results.

Therefore, removing all other income could understate owner cash, but its effect cannot be established from the available primary evidence. It remains unapplied.

### R7 — Cash generated after July 31 is unknown

The valuation uses July 31, 2026 cash and investments even though the valuation date is November 15. Q3 ended October 31, but no Q3 filing had been published by the valuation date. The November 5 Investor Day only said Veeva expected to meet or exceed the existing Q3 guidance; it did not provide a closing balance sheet or post-quarter acquisition and repurchase totals. [Veeva 2026 Investor Day, slide 38](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf).

Consequently, the model may omit cash generated—or repurchases and acquisitions completed—between July 31 and November 15. No source-supported adjustment can be computed. This remains unresolved and unapplied.

### R8 — The diluted share count is a defensible proxy, not a valuation-date count

The model uses:

- 161.908850 million shares outstanding on August 25; plus
- 2.713 million potentially dilutive shares from Q2 weighted-average EPS;

for **164.621850 million diluted shares**.

The filing also reports 14.922449 million options, 3.771874 million unreleased RSUs, and 10.965 million anti-dilutive equivalents. [Veeva FY2027 Q2 Form 10-Q, cover p.1 and Note 10 pp.14–16](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

The precise valuation-date treasury-method count cannot be reconstructed without award-level exercise prices, vesting, forfeitures, and a valuation-date quote—which the policy prohibits from entering the assumption choice. The adopted count therefore remains the best disclosed proxy.

A deliberately conservative lower-value bound counts every outstanding option and RSU as a share and gives no credit for exercise proceeds:

| Outcome | Adopted-share value | Full-dilution bound | Signed effect |
|---|---:|---:|---:|
| O1 | 242.60 | 221.14 | **−21.47 bound** |
| O2 | 184.16 | 167.86 | **−16.30 bound** |
| O3 | 122.96 | 112.08 | **−10.88 bound** |
| O4 | 82.20 | 74.92 | **−7.27 bound** |
| Weighted | 181.43 | 165.38 | **−16.05 bound** |

This is not a central estimate and is not applied.

### R9 — Period-1 revenue beyond current guidance is scenario judgment

Current primary guidance is:

- FY2027 revenue: $3.682–$3.687 billion.
- Q3 FY2027 revenue: $932–$935 million.
- November 5 expectation: meet or exceed Q3 guidance.
- Calendar-2030 revenue run-rate goal: $6 billion.

[FY2027 Q2 earnings release, Financial Outlook](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000032/veev-20260731xex991.htm); [Veeva 2026 Investor Day, slides 38 and 48](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf).

The period-1 totals contain a sourced $786.814 million future portion of implied FY2027 Q4 revenue, but the remaining period-1 quarters were chosen as scenario residuals rather than constructed from signed contracts or management quarterly targets. That weakness is disclosed but cannot be corrected without inventing unsupported quarterly forecasts.

## Corrections and independent model checks

### Constants

**r = 9.56% = 5.15% Treasury + 4.41% implied ERP; valuation date November 15, 2026; diluted shares 164.621850 million; excess assets $6,492.947 million; debt $0; latest invested capital $697.701 million; L = 0.00%; schedules in USD millions.**

The 5.15% rate is the Treasury’s November 13, 2026 nominal ten-year par yield. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, 11/13/2026 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). The 4.41% ERP is Damodaran’s November 1, 2026 trailing-12-month implied U.S. ERP with adjusted payout. [Aswath Damodaran, Equity Risk Premiums, November 1, 2026 observation](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The rate arithmetic reproduced exactly:

\[
0.0515 + 0.0441 = 0.0956
\]

Excess assets are derived from $1,812.012 million cash plus $5,430.935 million investments less the $750 million minimum operating-cash judgment. [Veeva FY2027 Q2 Form 10-Q, balance sheet p.3 and liquidity discussion p.27](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

### TTM baseline recomputation

| Line | FY2026 | H1 FY2027 | H1 FY2026 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 3,195.311 | 1,810.911 | 1,548.124 | **3,458.098** |
| Net income | 908.906 | 534.365 | 428.499 | **1,014.772** |
| D&A | 37.972 | 22.458 | 19.948 | **40.482** |
| Capex | 29.131 | 9.773 | 12.213 | **26.691** |
| Working-capital investment | 66.259 | (526.328) | (408.449) | **(51.620)** |
| Deferred-commission investment | 3.578 | (2.126) | (0.484) | **1.936** |
| Acquisition investment | — | 81.833 | — | **81.833** |

Each line was independently recalculated as FY2026 + H1 FY2027 − H1 FY2026. The TTM values agree with the earlier baseline except for the previously omitted acquisition line.

### Period-1 challenge

The FY2027 guide midpoint is $3,684.500 million. After H1 FY2027 revenue of $1,810.911 million and the Q3 guide midpoint of $933.500 million, implied Q4 revenue is $940.089 million. The 77 of 92 Q4 days after the valuation date represent **$786.814 million**.

Latest-quarter annualized benchmarks are revenue $3,711.852 million, GAAP operating margin 29.64%, capex $32.088 million, D&A $43.484 million, and tax 21.77%.

| Outcome | P1 revenue | vs FY27 guide midpoint | vs Q2 run rate | GAAP op. margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4,200 | +13.99% | +13.15% | 30.21% | 42.0 | 46.2 | 23.3% |
| O2 | 4,100 | +11.28% | +10.46% | 30.23% | 36.9 | 45.1 | 23.3% |
| O3 | 3,950 | +7.21% | +6.42% | 29.30% | 39.5 | 43.45 | 23.3% |
| O4 | 3,600 | −2.29% | −3.01% | 30.71% | 90.0 | 43.2 | 23.3% |

O1 and O2 require the previously stated early contribution from AI, new-product adoption, and services; O3 requires continued R&D/Quality growth despite CRM losses. O4’s capex is 180.5% above the latest run rate because of its explicit remediation and redundant-infrastructure mechanism. These remain scenario judgments, not sourced targets.

### DCF recomputation

| Outcome | PV explicit cash | PV terminal value | Excess assets | Equity value | Per share | Terminal RONIC |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 12,960.578 | 20,484.222 | 6,492.947 | 39,937.747 | **242.602955** | 92.33% |
| O2 | 9,921.292 | 13,902.129 | 6,492.947 | 30,316.368 | **184.157616** | 91.65% |
| O3 | 6,190.889 | 7,558.437 | 6,492.947 | 20,242.273 | **122.962248** | 67.08% |
| O4 | 3,391.763 | 3,646.480 | 6,492.947 | 13,531.190 | **82.195584** | 9.52% |

Because debt and `L` are zero, values with net borrowing set to zero are identical.

I independently checked:

- all three product-area revenue additions;
- net income to owner-cash bridges;
- SBC remaining expensed;
- working-capital movements;
- capex, D&A, and other-reinvestment rolls;
- opening and closing invested capital;
- discount factors built by repeated decimal multiplication;
- terminal-year growth and reinvestment;
- terminal-value discounting;
- excess assets counted once;
- constant diluted shares;
- probability sum of exactly 1.0000000000.

All checks passed. The reproducible PowerShell audit is [04-refute-audit.ps1](C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261115T151639Z-d383/workings/04-refute-audit.ps1).

### Outcome challenge

The outcomes remain distinct:

- **O1 Agentic platform:** AI applications and Falcon become material new economic engines.
- **O2 Core compounding:** existing cloud suites compound while AI remains incremental.
- **O3 CRM displacement:** Salesforce wins substantial CRM share, but Veeva’s R&D and Quality franchises remain intact.
- **O4 Trust fracture:** security, reliability, or compliance failures damage adoption across product families.

O3 is expressly limited to CRM displacement; O4 requires cross-suite trust damage, avoiding overlapping downside tails. O1 requires material AI monetization, while O2 does not. A separate insolvency outcome is unsupported given $7.2 billion of cash and investments, no funded debt, and positive owner cash.

Veeva reports one operating and reportable segment, so assigning whole-company switching costs and IP to that segment is consistent with the filing. [Veeva FY2026 Form 10-K, Note 15](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm); [FY2027 Q2 Form 10-Q, Note 11 p.17](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).

No outcome or probability defect was found. No operating filing or announcement dated after the November 15 valuation date was available when sources were retrieved at **2026-11-15 10:06 CST**.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| R1 | Calculation error | TTM owner cash omitted the sourced $81.833m Ostro acquisition outflow. Correct bridge: $996.414m after all reinvestment; $802.261m after explicit nonrecurring normalization. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00, exact |
| R2 | Assumption | O4 used capitalized remediation “other reinvestment,” but Note 4 says deferred costs consist of sales commissions. Reclassify it to capex without removing the expenditure. | Confirmed | Yes | O4 $0.00; weighted $0.00, exact |
| R3 | Assumption | References and reputation were called a structural brand moat without measured price premium or preference. Reclassify as result/capability evidence entering outcome probabilities. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00, exact |
| R4 | Assumption | Issued patents with 2028–2048 expiries and event-ended trade secrets were grouped into one time-boxed moat. Split by expiry and erosion mechanism. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; weighted $0.00, exact |
| R5 | Assumption | Terminal SBC, margin, capex, and reinvestment fades are not directly supported by company GAAP targets. Retain as judgment but disclose the period-4-ratios-held sensitivity. | Partly confirmed | No | O1 −$13.38; O2 −$9.05; O3 −$4.16; O4 −$2.96; weighted −$8.85, estimates |
| R6 | Assumption | Removing all other income may also remove income on retained operating cash and operating FX results. The filing does not disaggregate them. Obtain an issuer breakdown before changing cash flow. | Unresolved | No | Cannot compute from disclosed interest and FX data |
| R7 | Assumption | July 31 excess assets omit unreported cash generation, acquisitions, and repurchases through November 15. No valuation-date balance sheet was available. | Unresolved | No | Cannot compute until Q3 balance-sheet and cash-flow data are reported |
| R8 | Assumption | 164.621850m shares use quarterly EPS dilution rather than a valuation-date treasury-method calculation. The available maximum-dilution test is only a conservative bound. | Unresolved | No | O1 −$21.47; O2 −$16.30; O3 −$10.88; O4 −$7.27; weighted −$16.05, bounds |
| R9 | Assumption | Period-1 revenue after the sourced FY2027 Q4 portion is a scenario residual rather than a quarter-by-quarter contract or management target. | Unresolved | No | Cannot compute without a source-supported alternative quarterly path |

## Workings

| Outcome | Modeled value | Your recomputed value |
|---|---:|---:|
| O1 Agentic platform | 242.602955 | **242.602955** |
| O2 Core compounding | 184.157616 | **184.157616** |
| O3 CRM displacement | 122.962248 | **122.962248** |
| O4 Trust fracture | 82.195584 | **82.195584** |
| Probability-weighted | 181.431775 | **181.431775** |

## Corrected outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic platform | 25% | **$242.60** |
| O2 | Core compounding | 50% | **$184.16** |
| O3 | CRM displacement | 20% | **$122.96** |
| O4 | Trust fracture | 5% | **$82.20** |
|  | **Probability-weighted scenario value** | **100%** | **$181.43** |

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| R1 | O1 | 25% → 25% | $242.60 → $242.60 |
| R1 | O2 | 50% → 50% | $184.16 → $184.16 |
| R1 | O3 | 20% → 20% | $122.96 → $122.96 |
| R1 | O4 | 5% → 5% | $82.20 → $82.20 |
| R2 | O4 | 5% → 5% | $82.20 → $82.20 |
| R3 | O1 | 25% → 25% | $242.60 → $242.60 |
| R3 | O2 | 50% → 50% | $184.16 → $184.16 |
| R3 | O3 | 20% → 20% | $122.96 → $122.96 |
| R4 | O1 | 25% → 25% | $242.60 → $242.60 |
| R4 | O2 | 50% → 50% | $184.16 → $184.16 |
| R4 | O3 | 20% → 20% | $122.96 → $122.96 |
| R4 | O4 | 5% → 5% | $82.20 → $82.20 |