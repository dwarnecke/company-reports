# Salesforce, Inc. — Review stage

## Conclusion

One small correction is applied. The U.S. Treasury’s previously recorded source now includes a November 9, 2026 observation of **4.88%**, superseding the November 6 observation of 4.86% used by the model. With the unchanged 4.41% implied ERP, the final equity hurdle is **9.29%**.

Re-discounting every outcome reduces the displayed probability-weighted value from **$261.66 to $260.61 per share**. No operating drivers, outcome definitions, or probabilities change.

One larger problem remains unapplied: the compare stage removed exactly $303 million of excess cash even though the completed Listen Labs and Loops acquisition announcements disclosed no consideration. That evidence establishes an unknown cash use, but not a $303 million use. Review rules require this larger unsupported assumption to remain in the model and be reported separately.

All amounts below are USD millions except per-share values. Sources were re-opened November 9, 2026 at approximately 15:08 CST.

## Constants and baseline verification

- Valuation date: **November 9, 2026**
- Security: Salesforce, Inc. common stock, ticker **CRM**, NYSE
- Treasury 10-year par yield: **4.88%**, November 9 row and 10-year column, [U.S. Treasury, Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)
- Implied ERP: **4.41%**, November 1, 2026 trailing-12-month adjusted-payout series, [Aswath Damodaran, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)
- Equity hurdle: \(r=0.0488+0.0441=\mathbf{0.0929}\)
- Diluted shares: **789.6 million**
- Excess assets carried forward from compare: **$11,324 million** of strategic investments; the $303 million cash exclusion is challenged in V2 but left unchanged
- Debt: **$39,288 million**
- Opening invested capital: **$66,039 million**
- Debt share: \(L=39{,}288/66{,}039=\mathbf{59.492118\%}\)

### TTM baseline

| Line | Calculation | Recomputed amount |
|---|---:|---:|
| Revenue | $41,525 + $22,478 − $20,065 | **$43,938** |
| Net income | $7,457 + $5,633 − $3,428 | **$9,662** |
| D&A | $3,631 + $1,951 − $1,660 | **$3,922** |
| Capex | $594 + $316 − $314 | **$596** |
| Working-capital investment | Filed TTM derivation | **$(3,562)** |
| Gross capitalized contract costs | $2,811 + $1,057 − $771 | **$3,097** |
| Contract-cost amortization | $2,197 + $1,173 − $1,089 | **$2,281** |
| Owner cash | $9,662 + $3,922 − $596 − $(3,562) − ($3,097 − $2,281) | **$15,734** |

The Q2 filing reports $1,173 million of first-half contract-cost amortization, $1,057 million capitalized, a $4,944 million contract-cost asset, $39,288 million of debt, and $11,324 million of strategic investments. It also states that contract-cost amortization is included in sales and marketing expense. [Salesforce, Q2 FY2027 Form 10-Q, balance sheet, cash-flow statement, and Note 1 “Costs Capitalized to Obtain Revenue Contracts”](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000190/crm-20260731.htm).

The terminal D&A correction remains supported by Salesforce’s 5.4-year remaining acquired-intangible life and its expected amortization decline from $1,842 million in FY2027 to $448 million in FY2031. [Salesforce, FY2026 Form 10-K, Note 8, intangible-assets and expected-amortization tables](https://www.sec.gov/Archives/edgar/data/1108524/000110852426000060/crm-20260131.htm).

## Recomputed changed schedules

“Other” is net contract-cost investment plus acquisition reinvestment. Positive WC is an investment; negative WC is a source of cash. Cash flows occur at each listed period end.

### O1 — Agentic Control

| Period end | Revenue | Net income | D&A | Capex | WC | Other | Net borrowing | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 51,801.60 | 6,924.23 | 4,247.73 | 777.02 | (518.02) | 6,359.61 | 1,410.49 | 5,963.84 | 40,698.49 | 68,409.89 |
| 2028-11-09 | 58,730.32 | 8,608.14 | 4,580.97 | 880.95 | (587.30) | 754.86 | (2,101.53) | 10,039.06 | 38,596.96 | 64,877.44 |
| 2029-11-09 | 66,199.96 | 10,673.47 | 4,832.60 | 993.00 | (595.80) | 813.79 | (2,154.57) | 12,140.51 | 36,442.39 | 61,255.83 |
| 2030-11-09 | 73,817.66 | 13,020.91 | 5,019.60 | 1,107.26 | (664.36) | 829.92 | (2,229.03) | 14,538.65 | 34,213.36 | 57,509.06 |
| 2031-11-09 | 81,384.59 | 15,536.78 | 5,127.23 | 1,220.77 | (651.08) | 824.39 | (2,220.93) | 17,049.00 | 31,992.43 | 53,775.91 |
| 2032-11-09 | 88,908.25 | 18,217.62 | 4,747.70 | 1,333.62 | (711.27) | 819.68 | (1,966.61) | 19,556.68 | 30,025.82 | 50,470.25 |
| 2033-11-09 | 96,384.52 | 20,679.95 | 4,221.64 | 1,445.77 | (674.69) | 814.52 | (1,568.24) | 21,747.76 | 28,457.58 | 47,834.20 |
| 2034-11-09 | 103,855.18 | 23,239.99 | 3,551.85 | 1,557.83 | (726.99) | 813.90 | (1,134.58) | 24,012.52 | 27,323.00 | 45,927.10 |
| 2035-11-09 | 111,571.51 | 25,957.14 | 2,744.66 | 1,673.57 | (669.43) | 840.67 | (535.34) | 26,321.65 | 26,787.66 | 45,027.25 |
| 2036-11-09 | 119,680.70 | 28,867.20 | 1,795.21 | 1,795.21 | (718.08) | 883.47 | 98.39 | 28,800.21 | 26,886.05 | 45,192.63 |

Terminal revenue is $125,664.73; net income $30,360.73; D&A and capex each $1,884.97; WC $(628.32); other reinvestment $1,280.26; net investment $651.94; borrowing $387.85; and owner cash $30,096.64. The reinvestment rate is 2.07%, \(g/\)reinvestment is 241.18%, and incremental balance-sheet return is 229.70%.

| Valuation component | Amount |
|---|---:|
| PV, periods 1–10 | $102,918.29 |
| PV, terminal value | 288,573.54 |
| Excess assets | 11,324.00 |
| Equity value | **$402,815.82** |
| Per share | **$510.15** |

### O2 — Workflow Incumbent

| Period end | Revenue | Net income | D&A | Capex | WC | Other | Net borrowing | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 49,780.68 | 6,405.80 | 4,231.36 | 746.71 | (398.25) | 6,139.44 | 1,342.47 | 5,491.72 | 40,630.47 | 68,295.55 |
| 2028-11-09 | 53,806.57 | 7,343.40 | 4,358.33 | 807.10 | (430.45) | 438.61 | (2,107.85) | 8,778.63 | 38,522.61 | 64,752.47 |
| 2029-11-09 | 57,487.69 | 8,402.46 | 4,426.55 | 862.32 | (459.90) | 401.05 | (2,155.45) | 9,870.10 | 36,367.16 | 61,129.38 |
| 2030-11-09 | 61,217.47 | 9,607.16 | 4,468.88 | 918.26 | (428.52) | 406.35 | (2,125.53) | 11,054.42 | 34,241.63 | 57,556.59 |
| 2031-11-09 | 64,617.32 | 10,805.84 | 4,458.60 | 969.26 | (452.32) | 370.40 | (2,124.61) | 12,252.48 | 32,117.02 | 53,985.33 |
| 2032-11-09 | 67,987.97 | 11,789.35 | 3,956.90 | 1,019.82 | (407.93) | 367.22 | (1,771.55) | 12,995.59 | 30,345.47 | 51,007.55 |
| 2033-11-09 | 71,094.54 | 12,732.70 | 3,369.88 | 1,066.42 | (426.57) | 338.45 | (1,422.80) | 13,701.47 | 28,922.67 | 48,615.97 |
| 2034-11-09 | 74,090.34 | 13,663.69 | 2,711.71 | 1,111.36 | (370.45) | 326.38 | (978.30) | 14,329.81 | 27,944.37 | 46,971.55 |
| 2035-11-09 | 76,982.52 | 14,578.63 | 1,986.15 | 1,154.74 | (384.91) | 315.09 | (536.16) | 14,943.70 | 27,408.21 | 46,070.31 |
| 2036-11-09 | 79,987.58 | 15,521.44 | 1,199.81 | 1,199.81 | (399.94) | 327.39 | (43.16) | 15,550.83 | 27,365.05 | 45,997.77 |

Terminal revenue is $82,787.14; net income $16,105.21; D&A and capex each $1,241.81; WC $(331.15); other reinvestment $718.94; net investment $387.79; borrowing $230.70; and owner cash $15,948.13. The reinvestment rate is 2.25%, \(g/\)reinvestment is 155.34%, and incremental return is 150.09%.

| Valuation component | Amount |
|---|---:|
| PV, periods 1–10 | $70,680.44 |
| PV, terminal value | 113,299.22 |
| Excess assets | 11,324.00 |
| Equity value | **$195,303.66** |
| Per share | **$247.35** |

### O3 — Acquisition Treadmill

| Period end | Revenue | Net income | D&A | Capex | WC | Other | Net borrowing | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 48,577.84 | 5,654.85 | 4,372.01 | 728.67 | (242.89) | 6,008.39 | 1,262.52 | 4,795.21 | 40,550.52 | 68,161.17 |
| 2028-11-09 | 51,867.99 | 5,565.26 | 4,927.46 | 829.89 | (259.34) | 6,358.45 | 1,190.76 | 4,754.48 | 41,741.28 | 70,162.71 |
| 2029-11-09 | 55,596.19 | 5,937.89 | 5,448.43 | 889.54 | (222.38) | 7,406.17 | 1,561.61 | 4,874.60 | 43,302.89 | 72,787.61 |
| 2030-11-09 | 59,618.10 | 6,592.03 | 5,842.57 | 1,013.51 | (238.47) | 8,438.17 | 2,005.26 | 5,226.66 | 45,308.15 | 76,158.24 |
| 2031-11-09 | 64,078.91 | 7,351.28 | 6,087.50 | 1,089.34 | (192.24) | 9,485.99 | 2,555.54 | 5,611.23 | 47,863.70 | 80,453.84 |
| 2032-11-09 | 69,059.55 | 8,157.99 | 6,283.33 | 1,174.01 | (207.18) | 10,542.62 | 3,109.14 | 6,040.99 | 50,972.83 | 85,679.97 |
| 2033-11-09 | 74,560.41 | 9,127.36 | 6,546.78 | 1,342.09 | (149.12) | 11,599.30 | 3,715.57 | 6,597.44 | 54,688.40 | 91,925.46 |
| 2034-11-09 | 80,581.89 | 10,193.25 | 6,812.40 | 1,450.47 | (161.16) | 12,656.02 | 4,243.53 | 7,303.85 | 58,931.94 | 99,058.40 |
| 2035-11-09 | 84,624.40 | 10,961.11 | 6,986.45 | 1,523.24 | (169.25) | 13,440.42 | 4,645.12 | 7,798.27 | 63,577.05 | 106,866.35 |
| 2036-11-09 | 88,688.35 | 11,745.10 | 7,196.39 | 1,596.39 | (177.38) | 14,442.75 | 5,155.22 | 8,234.93 | 68,732.27 | 115,531.73 |

Terminal revenue is $91,349.00; net income $11,947.40; D&A $3,188.08; capex $1,644.28; WC $(182.70); other reinvestment $4,149.36; net investment $2,422.87; borrowing $1,441.42; and owner cash $10,965.94. The reinvestment rate is 16.02%, \(g/\)reinvestment is 18.73%, and incremental return is 18.18%.

| Valuation component | Amount |
|---|---:|
| PV, periods 1–10 | $36,933.76 |
| PV, terminal value | 71,711.87 |
| Excess assets | 11,324.00 |
| Equity value | **$119,969.63** |
| Per share | **$151.94** |

### O4 — Platform Bypass

| Period end | Revenue | Net income | D&A | Capex | WC | Other | Net borrowing | Owner cash | Debt | Invested capital |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 47,003.88 | 5,062.65 | 3,995.33 | 705.06 | 0.00 | 5,836.92 | 1,515.05 | 4,031.06 | 40,803.05 | 68,585.64 |
| 2028-11-09 | 47,513.54 | 3,916.90 | 3,896.11 | 712.70 | 237.57 | 55.53 | (1,719.51) | 5,087.70 | 39,083.54 | 65,695.33 |
| 2029-11-09 | 46,925.83 | 2,394.67 | 3,660.21 | 656.96 | 469.26 | (64.03) | (1,545.62) | 3,447.07 | 37,537.92 | 63,097.31 |
| 2030-11-09 | 45,891.88 | 956.10 | 3,350.11 | 642.49 | 917.84 | (112.65) | (1,131.80) | 1,726.74 | 36,406.13 | 61,194.88 |
| 2031-11-09 | 44,434.82 | 581.17 | 3,021.57 | 577.65 | 888.70 | (158.74) | (1,019.67) | 1,275.46 | 35,386.46 | 59,480.92 |
| 2032-11-09 | 42,608.11 | 1,194.16 | 2,445.71 | 553.91 | 639.12 | (199.01) | (863.64) | 1,782.21 | 34,522.82 | 58,029.23 |
| 2033-11-09 | 40,858.43 | 1,750.51 | 1,912.17 | 531.16 | 408.58 | (190.62) | (691.92) | 2,221.64 | 33,830.89 | 56,866.17 |
| 2034-11-09 | 39,586.70 | 2,290.20 | 1,433.04 | 514.63 | 316.69 | (138.55) | (440.40) | 2,590.06 | 33,390.49 | 56,125.90 |
| 2035-11-09 | 38,750.24 | 2,529.09 | 992.01 | 503.75 | 232.50 | (91.13) | (206.37) | 2,669.60 | 33,184.12 | 55,779.02 |
| 2036-11-09 | 38,321.38 | 2,789.58 | 574.82 | 498.18 | 191.61 | (46.72) | 40.60 | 2,761.93 | 33,224.72 | 55,847.27 |

Terminal revenue is $38,704.60; net income $2,829.25; D&A and capex each $580.57; WC $116.11; other reinvestment $333.01; net investment $449.12; borrowing $267.19; and owner cash $2,647.32. The reinvestment rate is 10.76%, \(g/\)reinvestment is exactly **9.29%**, and incremental return is 9.20%.

| Valuation component | Amount |
|---|---:|
| PV, periods 1–10 | $18,464.43 |
| PV, terminal value | 13,135.51 |
| Excess assets | 11,324.00 |
| Equity value | **$42,923.94** |
| Per share | **$54.36** |

### O5 — Debt Restructuring

| Period end | Revenue | Net income | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 46,300.00 | 2,463.01 | 4,167.00 | 463.00 | 926.00 | 5,760.23 | 1,774.19 | 1,254.98 |
| 2028-11-09 | 43,000.00 | (313.73) | 3,870.00 | 430.00 | 1,290.00 | (359.52) | (1,492.97) | 702.82 |
| 2029-11-09 | 38,000.00 | (4,274.15) | 3,040.00 | 190.00 | 1,520.00 | (544.73) | 0.00 | (2,399.42) |

PV is $(101.37) million, or $(0.13) per share unfloored. The equity floor produces **$0.00**.

### O6 — Liquidation

| Period end | Revenue | Net income | D&A | Capex | WC | Other | Net borrowing | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 2027-11-09 | 20,000.00 | (4,357.28) | 800.00 | 0.00 | 1,000.00 | (2,765.07) | 0.00 | (6,792.21) |

PV is $(6,214.85) million, or $(7.87) per share unfloored. The equity floor produces **$0.00**.

## Checks and corrections

Every owner-cash bridge and operating invested-capital roll-forward reproduced with no difference at the script’s decimal precision. O1–O4 values also reproduced the compare-stage values exactly when the former 9.27% rate was restored.

| Outcome | Compare-stage value | Review recomputation |
|---|---:|---:|
| O1 Agentic Control | $512.68 | **$510.15** |
| O2 Workflow Incumbent | $248.20 | **$247.35** |
| O3 Acquisition Treadmill | $152.44 | **$151.94** |
| O4 Platform Bypass | $54.45 | **$54.36** |
| O5 Debt Restructuring | $0.00 | **$0.00** |
| O6 Liquidation | $0.00 | **$0.00** |

The exact unrounded schedule-weighted result is $260.604116. Weighting the required cent-rounded table/JSON values gives $260.6062, reported as **$260.61** so the table and JSON reproduce the published weighted value.

### Source and change-rule audit

- R1 remains confirmed: the filing separately reports D&A, contract-cost amortization, and capitalized contract costs.
- R2 remains a valid calculation correction with no value effect.
- R3 remains supported by the filed finite-life amortization schedule.
- R4 remains internally required because O4 assumes erosion of the moats that otherwise support excess terminal returns.
- C2 remains a permissible probability judgment. Salesforce signed Rune, expected to close in FY2027 Q4, and Cresta, expected to close in FY2028 Q1. No consideration was modeled. [Salesforce, “Salesforce Signs Definitive Agreement to Acquire Rune Technologies,” opening and closing paragraphs](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-rune-technologies/?bc=HL); [Salesforce, “Salesforce Signs Definitive Agreement to Acquire Cresta,” opening and closing paragraphs](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-cresta/?bc=OTH).
- C1 is not adequately supported. The Listen Labs and Loops notices confirm November 2 completion but state no consideration or payment form. They therefore do not establish that exactly $303 million of cash was consumed. [Salesforce, “Salesforce Signs Definitive Agreement to Acquire Listen Labs,” editor’s note and transaction paragraph](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-listen-labs/?bc=OTH&ver=1793218564); [Salesforce, “Salesforce Signs Definitive Agreement to Acquire Loops,” editor’s note and transaction paragraph](https://www.salesforce.com/news/stories/salesforce-signs-definitive-agreement-to-acquire-loops/?bc=OTH).

### Partition audit

The probability edit did not alter the partition:

1. O6 has precedence for liquidation or wind-down.
2. O5 captures non-liquidating default, distressed exchange, or creditor restructuring.
3. O4 then captures solvent, persistent platform substitution.
4. O1 requires the Agentic Control tests and less than 35% acquired contribution.
5. O3 requires at least 50% acquired contribution and acquisition consideration of at least 40% of P1 revenue.
6. O2 receives every residual future, including the 35%–50% acquired-growth interval.

Thus O6/O5 are separated by precedence, O4 is separated from all remaining solvent outcomes, O1 and O3 cannot overlap, and O2 makes the set exhaustive.

## Review change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| V1 | O1 | 23.0% → 23.0% | $512.68 → **$510.15** |
| V1 | O2 | 43.0% → 43.0% | $248.20 → **$247.35** |
| V1 | O3 | 20.0% → 20.0% | $152.44 → **$151.94** |
| V1 | O4 | 12.0% → 12.0% | $54.45 → **$54.36** |
| V1 | O5 | 1.5% → 1.5% | $0.00 → **$0.00** |
| V1 | O6 | 0.5% → 0.5% | $0.00 → **$0.00** |

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Agentic Control | 23.0% | **$510.15** |
| O2 | Workflow Incumbent | 43.0% | **$247.35** |
| O3 | Acquisition Treadmill | 20.0% | **$151.94** |
| O4 | Platform Bypass | 12.0% | **$54.36** |
| O5 | Debt Restructuring | 1.5% | **$0.00** |
| O6 | Liquidation | 0.5% | **$0.00** |
| **Total** |  | **100.0%** | **$260.61** |

**Weighted fair value: $260.61 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| **V1** | Outside discrepancy | The recorded Treasury table now contains a November 9, 2026 10-year par yield of 4.88%, superseding the model’s November 6 value of 4.86%. With the unchanged 4.41% ERP, \(r\) is 9.29%, not 9.27%. | Confirmed | Yes | O1 **−$2.53**; O2 **−$0.85**; O3 **−$0.50**; O4 **−$0.09**; O5/O6 **$0.00**. Exact-schedule weighted effect **−$1.06**; displayed table/JSON changes **−$1.05** because of component rounding. |
| **V2** | Assumption | C1 inferred an exact $303 million excess-cash reduction from Listen Labs and Loops completions even though Salesforce disclosed neither consideration nor payment form. The precise reduction is unsupported. Review rules leave this larger problem unchanged. | Confirmed | No | Restoring the removed amount would add at most **+$0.38** to each of O1–O4 and **+$0.38 weighted**, upper bounds. Not included in the reported value. |

```json
[
  {
    "id": "O1",
    "name": "Agentic Control",
    "description": "Agentforce becomes the control layer for enterprise workflows, Data Cloud supplies at least half of organic growth, and switching costs sustain expanding margins without material acquisitions after Informatica.",
    "probability": 0.23,
    "fair_value": 510.15
  },
  {
    "id": "O2",
    "name": "Workflow Incumbent",
    "description": "Salesforce remains the workflow incumbent with moderate organic growth, disciplined costs, and no acquisition trigger or persistent platform bypass.",
    "probability": 0.43,
    "fair_value": 247.35
  },
  {
    "id": "O3",
    "name": "Acquisition Treadmill",
    "description": "Subscale organic growth and repeated material acquisitions make purchased revenue and reinvestment the dominant mechanism.",
    "probability": 0.2,
    "fair_value": 151.94
  },
  {
    "id": "O4",
    "name": "Platform Bypass",
    "description": "AI agents and alternative data layers persistently bypass Salesforce workflows, weakening growth and margins without causing a formal restructuring.",
    "probability": 0.12,
    "fair_value": 54.36
  },
  {
    "id": "O5",
    "name": "Debt Restructuring",
    "description": "An acquisition obligation, operating deterioration, legal loss, or refinancing shock causes default, distressed exchange, or reorganization during periods 1 through 10, with no modeled recovery for common equity.",
    "probability": 0.015,
    "fair_value": 0
  },
  {
    "id": "O6",
    "name": "Liquidation",
    "description": "Refinancing and operating recovery fail by period 10, the enterprise is sold or wound down, and common equity receives no modeled recovery.",
    "probability": 0.005,
    "fair_value": 0
  }
]
```