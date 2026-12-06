# VEEV — Review

Two small presentation inconsistencies were fixed. Neither affects an outcome value, probability, or the weighted fair value of **$181.43 per share**.

Valuation date: **November 15, 2026**. Security: **Veeva Systems Inc. Class A common stock, NYSE: VEEV**. Monetary schedules are USD millions except per-share values.

## Applied-change verification

- **R1 confirmed.** The cash-flow statement reports $81.833 million of acquisitions, net of cash acquired, and Note 2 identifies the disclosed March 2026 acquisition as Ostro. [Veeva FY2027 Q2 Form 10-Q, cash-flow statement p.7 and Note 2 p.9](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).
- **R2 confirmed.** Reported deferred costs consist of deferred sales commissions; the filing identifies no implementation or remediation asset. Reclassifying O4’s assumed remediation investment from “other reinvestment” to capex is therefore a modeling-classification judgment consistent with the filing, while retaining the expenditure. [Veeva FY2027 Q2 Form 10-Q, Note 4 p.11 and MD&A p.22](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000036/veev-20260731.htm).
- **R3 confirmed.** Investor Day slide 44 presents company-estimated penetration and “reference selling,” but no measured price premium or customer preference sufficient for the policy’s brand-moat test. [Veeva 2026 Investor Day, slide 44](https://s206.q4cdn.com/200001835/files/doc_events/2026/Nov/05/2026-Veeva-Investor-Day.pdf).
- **R4 confirmed.** Veeva reports 111 U.S. patents expiring from March 2028 through April 2048, 11 international patents expiring from December 2029 through December 2038, and trade-secret protections subject to disclosure, replication, design-around, invalidation, and enforcement risks. [Veeva FY2026 Form 10-K, Intellectual Property p.11 and Risk Factors pp.30–31](https://www.sec.gov/Archives/edgar/data/1393052/000139305226000014/veev-20260131.htm).
- **Compare adopted no discrepancies**, so it made no schedule, probability, or valuation change requiring recomputation.

Sources were retrieved November 15, 2026 at approximately 10:25 CST.

## R1 baseline recomputation

| Owner-cash bridge | Amount | Status |
|---|---:|---|
| TTM net income attributable to common | 1,014.772 | Derived: FY2026 + H1 FY2027 − H1 FY2026 |
| Plus D&A | 40.482 | Derived |
| Less capex | (26.691) | Derived |
| Less working-capital investment | 51.620 | Derived; negative investment is a release |
| Less deferred-commission investment | (1.936) | Derived |
| Owner cash before acquisition | **1,078.247** | Derived |
| Less acquisition cash outflow | (81.833) | Sourced fact |
| Owner cash after all identified reinvestment | **996.414** | Derived |
| Less after-tax other income | (224.366) | Derived; exact amount 224.365908 |
| Remove nonrecurring working-capital release | (51.620) | Normalization judgment |
| Normalized including acquisition | **720.428** | Derived; exact amount 720.428092 |
| Add back nonrecurring acquisition | 81.833 | Normalization judgment |
| Normalized ongoing owner cash | **802.261** | Derived; exact amount 802.261092 |

This correction does not alter the DCF because every outcome begins from directly modeled period-1 drivers.

## O4 corrected schedule

O4 was the only outcome with a schedule classification changed after Model. Net borrowing remains zero. Owner cash equals net income plus D&A less capex, working-capital investment, and other reinvestment.

| Period | End date | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Owner cash | Closing invested capital | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 3,600.000 | 847.907 | 43.200 | **118.800** | 124.307 | **0.000** | 648.000 | 1,436.318 | 1.095600000 | 591.457 |
| 2 | 2028-11-15 | 3,350.000 | 517.550 | 40.200 | 150.750 | 72.000 | 0.000 | 335.000 | 1,618.868 | 1.200339360 | 279.088 |
| 3 | 2029-11-15 | 3,200.000 | 571.200 | 36.800 | 160.000 | 64.000 | 0.000 | 384.000 | 1,806.068 | 1.315091803 | 291.995 |
| 4 | 2030-11-15 | 3,300.000 | 658.700 | 36.300 | 165.000 | 35.000 | 0.000 | 495.000 | 1,969.768 | 1.440814579 | 343.556 |
| 5 | 2031-11-15 | 3,420.000 | 696.150 | 35.910 | 164.160 | 37.800 | 0.000 | 530.100 | 2,135.818 | 1.578556453 | 335.813 |
| 6 | 2032-11-15 | 3,550.000 | 716.975 | 37.275 | 163.300 | 22.950 | 0.000 | 568.000 | 2,284.793 | 1.729466450 | 328.425 |
| 7 | 2033-11-15 | 3,680.000 | 758.410 | 36.800 | 163.760 | 24.250 | 0.000 | 607.200 | 2,436.003 | 1.894803442 | 320.455 |
| 8 | 2034-11-15 | 3,800.000 | 779.300 | 38.000 | 165.300 | 6.000 | 0.000 | 646.000 | 2,569.303 | 2.075946652 | 311.183 |
| 9 | 2035-11-15 | 3,910.000 | 818.780 | 39.100 | 168.130 | 5.500 | 0.000 | 684.250 | 2,703.833 | 2.274407151 | 300.848 |
| 10 | 2036-11-15 | 4,000.000 | 856.500 | 40.000 | 172.000 | 4.500 | 0.000 | 720.000 | 2,840.333 | 2.491840475 | 288.943 |

The corrected period-1 classification is **$118.800 million capex and zero other reinvestment**, versus the pre-R2 classification of $90.000 million capex and $28.800 million other reinvestment. Total investment remains $118.800 million. Corrected capex is 270.23% above the latest-quarter annualized $32.088 million run rate, reflecting O4’s inherited remediation and redundant-infrastructure assumption.

### O4 terminal and valuation

| Terminal item | Amount |
|---|---:|
| Revenue | 4,060.000 |
| Net income | 869.348 |
| D&A | 40.600 |
| Capex | **174.580** |
| Working-capital investment | 3.000 |
| Other reinvestment | **0.000** |
| Net investment | 136.980 |
| Owner cash | 732.368 |
| Terminal value | 9,086.445409 |
| PV of terminal value | 3,646.479580 |
| PV of explicit owner cash | 3,391.762509 |
| Excess assets | 6,492.947000 |
| Equity value | **13,531.189090** |
| Diluted shares | 164.621850 |
| Per-share value | **82.195583937** |
| Reported per-share value | **$82.20** |

The previous six-decimal value of $82.195584 reproduces after rounding. The review calculation is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/VEEV/VEEV-20261115T151639Z-d383/workings/06-review-final-check.ps1).

## Final integrity checks

- Probability sum: **1.0000000000**.
- All outcomes have an ID, name, probability, and value.
- No outcome probability or fair value changed in Refute or Compare; their change logs therefore contain no missing changed outcome.
- Weighted raw value:

\[
0.25(242.602955)+0.50(184.157616)+0.20(122.962248)+0.05(82.195583937)
=181.431775547
\]

- Weighting the displayed cent values gives $181.432000, also rounding to **$181.43**.
- The final JSON parses, contains exactly four objects with only `name`, `probability`, and `fair_value`, and matches the outcome table.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic platform | 25% | **$242.60** |
| O2 | Core compounding | 50% | **$184.16** |
| O3 | CRM displacement | 20% | **$122.96** |
| O4 | Trust fracture | 5% | **$82.20** |

**Weighted fair value: $181.43 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute’s period-1 challenge table did not propagate R2’s O4 reclassification: it retained $90.000m capex and omitted the $28.800m reclassified amount. Corrected period-1 capex is $118.800m and other reinvestment is zero; total investment remains $118.800m. The associated run-rate comparison changes from +180.48% to +270.23%. | Confirmed | Yes | O4 $0.00; weighted $0.00, exact |
| V2 | Calculation error | Refute printed O4 equity value as $13,531.190m by adding already-rounded PV components. Unrounded components produce $13,531.189090m, displayed as $13,531.189m. The per-share result still rounds to $82.195584 and $82.20. | Confirmed | Yes | O4 $0.00; weighted $0.00 at cent precision |

```json
[
  {"name": "Agentic platform", "probability": 0.25, "fair_value": 242.60},
  {"name": "Core compounding", "probability": 0.50, "fair_value": 184.16},
  {"name": "CRM displacement", "probability": 0.20, "fair_value": 122.96},
  {"name": "Trust fracture", "probability": 0.05, "fair_value": 82.20}
]
```