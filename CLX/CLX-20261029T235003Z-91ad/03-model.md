# CLX — Model stage

**Valuation date:** October 29, 2026. **Currency:** USD millions except per-share amounts. **Security:** The Clorox Company common stock, NYSE: CLX. **Evidence cutoff:** October 29, 2026, 20:00 CDT. The latest filed balance sheet remains June 30, 2026; no FY2027 10-Q was available by the cutoff.

Full schedules and calculations are saved in [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CLX-20261029T235003Z-91ad/model.md). The reproducible decimal ledger is [model_calc.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/CLX-20261029T235003Z-91ad/model_calc.ps1).

## Result

The six unchanged outcomes produce a probability-weighted **scenario value of $76.15 per share**. This is not a statistical expectation. No market quote, analyst estimate, price target, consensus, or reverse DCF entered the model.

| ID | Outcome | Probability | Per-share value | -100 bp | +100 bp | P5 ratios held through P10 |
|---|---|---:|---:|---:|---:|---:|
| H | Hygiene Platform | 0.24 | **$102.23** | $118.21 | $90.11 | $126.32 |
| S | Core Stability | 0.38 | **$81.15** | $93.34 | $71.88 | $99.60 |
| G | GOJO Drag | 0.12 | **$66.49** | $76.35 | $58.95 | $77.57 |
| E | Brand Erosion | 0.17 | **$48.50** | $54.77 | $43.58 | $52.00 |
| P | Portfolio Reset | 0.07 | **$64.46** | $73.13 | $57.84 | $65.68 |
| F | Financial Restructuring | 0.02 | **$1.99** | $1.98 | $2.00 | $1.99 |

PowerShell `[decimal]` arithmetic produced a probability sum of exactly `1.00` and an unrounded weighted value of `$76.1483799059`.

**Prominent model refinement:** detailed net-income, D&A and capex schedules produce some early owner-cash margins above the weigh-stage screening bands. Total D&A—including acquired-intangible amortization—runs above evidence-based capex; SBC is not added back. This refines the preliminary economic ranges but does not contradict the causal partition tests, so every outcome and probability remains unchanged.

| ID | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| H | 9.78% | 10.88% | 11.74% | 12.34% | 12.88% | 12.01% | 11.49% | 10.90% | 10.24% | 9.64% |
| S | 9.43% | 10.12% | 10.61% | 11.13% | 11.31% | 10.29% | 9.83% | 9.30% | 8.77% | 8.24% |
| G | 8.27% | 8.23% | 8.55% | 9.27% | 9.74% | 8.89% | 8.61% | 8.32% | 7.95% | 7.52% |
| E | 8.43% | 7.93% | 7.22% | 7.05% | 6.81% | 5.91% | 6.12% | 6.09% | 6.20% | 6.01% |
| P | 9.43% | 10.12% | 9.46% | 7.05% | 7.72% | 7.88% | 8.02% | 8.03% | 7.99% | 7.48% |
| F | 5.49% | 1.60% | -4.61% | — | — | — | — | — | — | — |

## Method and timing

Owner cash is equity cash flow:

`normalized net income attributable to common + D&A − capex − working-capital investment − other reinvestment`.

Net income is already after interest, minority claims, and SBC expense. Debt is therefore counted through interest and is not subtracted again. Existing principal is refinanced at unchanged principal, forecast net borrowing is zero, and the $18 excess-cash asset is added once. All receipts are discounted at **r = 9.18%**.

Period ends are October 29 of 2027 through 2036 for P1 through P10.

### P1 stub construction

Using FY2026 quarterly sales, P1 comprises 70.43650794% of FY2027 and 29.56349206% of FY2028:

| ID | FY2027 assumption | FY2027 component | FY2028 assumption | FY2028 component | P1 revenue | FY2028 growth |
|---|---:|---:|---:|---:|---:|---:|
| H | 7,627.2 | 5,372.3 | 7,942.1 | 2,348.0 | **7,720.3** | 4.13% |
| S | 7,593.6 | 5,348.7 | 7,648.9 | 2,261.2 | **7,609.9** | 0.73% |
| G | 7,550.0 | 5,318.0 | 7,417.1 | 2,192.7 | **7,510.7** | -1.76% |
| E | 7,500.0 | 5,282.7 | 7,427.0 | 2,195.7 | **7,478.4** | -0.97% |
| P | 7,593.6 | 5,348.7 | 7,648.9 | 2,261.2 | **7,609.9** | 0.73% |
| F | 7,400.0 | 5,212.3 | 7,305.4 | 2,159.7 | **7,372.0** | -1.28% |

Cash generated or spent from July 1 through October 29, 2026 is past and excluded from future receipts. Valuation-date operating working capital is estimated at $109.965, versus the filed $81. The resulting $28.965 increase is added to opening invested capital and excluded from P1 cash flow. PP&E and the $18 excess-cash estimate remain June 30 proxies because no interim filing exists.

### P1 comparison

Shared comparators are FY2027 revenue of $7,593.6–$7,660.8, approximately 42% gross margin and 23% tax; adjusted Q4 annualized revenue of $7,792, D&A of $312, capex of $344, and a 21.6% tax rate.

| ID | Revenue | Gross margin | Capex | D&A | Tax |
|---|---:|---:|---:|---:|---:|
| H | 7,720.3 | 42.5% | 262.5 | 308.8 | 23.0% |
| S | 7,609.9 | 42.0% | 243.5 | 304.4 | 23.0% |
| G | 7,510.7 | 41.5% | 240.3 | 300.4 | 23.0% |
| E | 7,478.4 | 41.0% | 209.4 | 299.1 | 23.0% |
| P | 7,609.9 | 42.0% | 243.5 | 304.4 | 23.0% |
| F | 7,372.0 | 38.0% | 184.3 | 294.9 | 23.0% |

No revenue assumption is more than 2% above guidance midpoint or more than 10% from the run rate. Capex is more than 10% below the annualized Q4 rate because Q4 capex was $86 versus $207 for FY2026; the forecasts instead use the FY2022–FY2026 annual range of $207–$251 and outcome-specific reinvestment. F gross margin is 11.2% below the adjusted Q4 run rate because the representative distress mechanism requires severe promotion, under-absorption and integration costs before default.

## Assumption register

| Assumption | Value | Evidence and uncertainty |
|---|---|---|
| Opening revenue | H&W 3,308; Household 1,787; Lifestyle 1,123; International 1,113; total 7,331 | Derived from filed segment and GOJO pro-forma sales |
| Interest | 210 annually in H/S/G/E/P; 210/250/350 in F | 210 is sourced guidance; F increases are judgments |
| Tax/NCI | 23% of positive taxable income; NCI 0.2% of revenue | Tax is guidance; NCI is a historical judgment |
| D&A | 4.0% of P1 revenue, fading to 3.3% | Anchored to FY2022–FY2026 D&A of 224/236/235/219/247 |
| Capex | P1 2.5%–3.4%; mature paths 2.7%–3.1% | Anchored to FY2022–FY2026 capex of 251/228/212/220/207 |
| Working capital | 1.5% of revenue | Filed balance was $81, or 1.2%; uplift allows for GOJO/B2B |
| SBC | 0.8% of revenue, expensed and not added back | Filed FY2022–FY2026 SBC was 52/73/74/81/48 |
| Other reinvestment | P6–P10 reserve reaches `NOPAT × g/r` | Prevents unsupported terminal excess returns |
| Opening IC reconciliation | OWC 109.965; PP&E 1,512; IC 5,222.965 | Filed IC 5,194 plus OWC roll-forward; the residual is a reconciliation plug, not a forecast operating account |
| Shares/excess cash | 121.288005 shares; $18 excess cash | Research-stage derived share count and minimum-cash judgment |
| P transaction | Household sale after P3; $961.45 net proceeds | `1,877.8 × 8% × 8x × 80%`; high-uncertainty judgment |
| G impairment | $443.25 in P3 | 25% of $1,773 GOJO goodwill and intangibles |
| F recovery | Zero common recovery after P3 | Judgment given common’s residual position behind debt |
| Terminal growth | H/S/P 2.0%; G 1.8%; E 1.0%; no F terminal value | No structural moat supports terminal RONIC above r |

Primary evidence: [Clorox 2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630.htm), [annual-report exhibit](https://www.sec.gov/Archives/edgar/data/21076/000002107626000034/clx-20260630_d2.htm), [Q4/FY2026 results and FY2027 outlook](https://www.sec.gov/Archives/edgar/data/21076/000002107626000028/ex991-pressreleasedatedaug.htm), [GOJO acquisition announcement](https://www.sec.gov/Archives/edgar/data/21076/000120677426000048/clx4585201-ex991.htm), [GOJO investor deck](https://s204.q4cdn.com/178752512/files/doc_presentations/2026/01/Clorox-Investor-Deck-1-22-2026.pdf), [ProCare launch](https://investors.thecloroxcompany.com/news/news-details/2026/The-Clorox-Company-Announces-the-Official-Launch-of-Clorox-Purell-ProCare/default.aspx), and [CEO appointment](https://investors.thecloroxcompany.com/news/news-details/2026/Clorox-Appoints-Fabian-Garcia-as-CEO/default.aspx). Retrieved October 29, 2026, 19:20–20:00 CDT.

## Outcome schedules

The bridge on every row is:

`normalized NI + D&A − capex − ΔWC − other reinvestment = owner cash`.

Minimum operating cash remains $125 and debt remains $5,068 under refinancing in non-restructuring outcomes. Excess cash earns no modeled income.

### H — Hygiene Platform

| P | Revenue | GM | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 7,720.3 | 42.5% | 1,158.0 | 210.0 | 218.1 | 714.6 | 308.8 | 262.5 | 5.8 | 0.0 | **755.0** |
| P2 | 8,066.5 | 43.5% | 1,314.8 | 210.0 | 254.1 | 834.6 | 314.6 | 266.2 | 5.2 | 0.0 | **877.8** |
| P3 | 8,447.6 | 44.2% | 1,461.4 | 210.0 | 287.8 | 946.7 | 321.0 | 270.3 | 5.7 | 0.0 | **991.7** |
| P4 | 8,809.4 | 44.8% | 1,594.5 | 210.0 | 318.4 | 1,048.4 | 325.9 | 281.9 | 5.4 | 0.0 | **1,087.1** |
| P5 | 9,136.4 | 45.2% | 1,708.5 | 210.0 | 344.7 | 1,135.6 | 328.9 | 283.2 | 4.9 | 0.0 | **1,176.4** |
| P6 | 9,447.0 | 45.4% | 1,785.5 | 210.0 | 362.4 | 1,194.2 | 330.6 | 292.9 | 4.7 | 93.0 | **1,134.3** |
| P7 | 9,739.2 | 45.5% | 1,850.5 | 210.0 | 377.3 | 1,243.7 | 331.1 | 301.9 | 4.4 | 149.0 | **1,119.5** |
| P8 | 10,011.6 | 45.5% | 1,902.2 | 210.0 | 389.2 | 1,283.0 | 340.4 | 310.4 | 4.1 | 217.4 | **1,091.5** |
| P9 | 10,264.9 | 45.4% | 1,940.1 | 210.0 | 397.9 | 1,311.6 | 338.7 | 318.2 | 3.8 | 277.1 | **1,051.3** |
| P10 | 10,470.2 | 45.4% | 1,978.9 | 210.0 | 406.8 | 1,341.1 | 345.5 | 324.6 | 3.1 | 349.8 | **1,009.1** |

| P | H&W | Household | Lifestyle | International | OWC | PP&E | IC reconciliation plug | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 3,605.7 | 1,822.7 | 1,145.5 | 1,146.4 | 115.8 | 1,527.4 | 3,539.2 | 5,182.5 |
| P2 | 3,858.1 | 1,859.2 | 1,168.4 | 1,180.8 | 121.0 | 1,535.5 | 3,482.8 | 5,139.3 |
| P3 | 4,128.2 | 1,905.7 | 1,197.6 | 1,216.2 | 126.7 | 1,535.5 | 3,432.1 | 5,094.3 |
| P4 | 4,375.9 | 1,953.3 | 1,227.5 | 1,252.7 | 132.1 | 1,535.5 | 3,388.0 | 5,055.7 |
| P5 | 4,594.7 | 1,998.2 | 1,255.8 | 1,287.8 | 137.0 | 1,526.4 | 3,351.5 | 5,014.9 |
| P6 | 4,801.4 | 2,042.2 | 1,283.4 | 1,320.0 | 141.7 | 1,516.9 | 3,416.2 | 5,074.8 |
| P7 | 4,993.5 | 2,085.1 | 1,310.3 | 1,350.3 | 146.1 | 1,507.2 | 3,545.7 | 5,199.0 |
| P8 | 5,168.3 | 2,126.8 | 1,336.5 | 1,380.0 | 150.2 | 1,497.2 | 3,743.1 | 5,390.4 |
| P9 | 5,323.3 | 2,169.3 | 1,363.3 | 1,409.0 | 154.0 | 1,486.9 | 4,009.9 | 5,650.8 |
| P10 | 5,429.8 | 2,212.7 | 1,390.5 | 1,437.2 | 157.1 | 1,476.4 | 4,349.3 | 5,982.8 |

P4 passes all H tests: unified organization, dispenser-base retention, $55 million synergy, cross-selling and 6.5% GOJO CAGR. No earlier partition test passes.

P10 net reinvestment is $332.0, 21.7865% of NOPAT. Implied RONIC is 9.18%; the correctly timed forward P10–P11 invested-capital RONIC is 9.18%. TV is $14,335.7; PV explicit receipts $6,425.09, PV TV $5,956.46, plus $18 gives **$102.23/share**.

### S — Core Stability

| P | Revenue | GM | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 7,609.9 | 42.0% | 1,088.2 | 210.0 | 202.0 | 661.0 | 304.4 | 243.5 | 4.2 | 0.0 | **717.7** |
| P2 | 7,817.4 | 42.5% | 1,180.4 | 210.0 | 223.2 | 731.6 | 304.9 | 242.3 | 3.1 | 0.0 | **791.0** |
| P3 | 8,031.6 | 43.0% | 1,269.0 | 210.0 | 243.6 | 799.4 | 305.2 | 249.0 | 3.2 | 0.0 | **852.4** |
| P4 | 8,233.9 | 43.4% | 1,350.4 | 210.0 | 262.3 | 861.6 | 304.7 | 247.0 | 3.0 | 0.0 | **916.2** |
| P5 | 8,422.3 | 43.6% | 1,406.5 | 210.0 | 275.2 | 904.5 | 303.2 | 252.7 | 2.8 | 0.0 | **952.2** |
| P6 | 8,595.2 | 43.7% | 1,444.0 | 210.0 | 283.8 | 933.0 | 300.8 | 257.9 | 2.6 | 88.8 | **884.5** |
| P7 | 8,763.6 | 43.8% | 1,481.0 | 210.0 | 292.3 | 961.2 | 298.0 | 262.9 | 2.5 | 131.9 | **861.8** |
| P8 | 8,931.1 | 43.8% | 1,509.4 | 210.0 | 298.9 | 982.6 | 303.7 | 267.9 | 2.5 | 185.1 | **830.7** |
| P9 | 9,097.6 | 43.8% | 1,537.5 | 210.0 | 305.3 | 1,004.0 | 300.2 | 272.9 | 2.5 | 231.1 | **797.6** |
| P10 | 9,279.5 | 43.8% | 1,568.2 | 210.0 | 312.4 | 1,027.3 | 306.2 | 278.4 | 2.7 | 288.2 | **764.2** |

| P | H&W | Household | Lifestyle | International | OWC | PP&E | IC reconciliation plug | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 3,506.5 | 1,822.7 | 1,145.5 | 1,135.3 | 114.1 | 1,512.0 | 3,540.1 | 5,166.3 |
| P2 | 3,646.7 | 1,850.1 | 1,162.6 | 1,158.0 | 117.3 | 1,504.2 | 3,485.4 | 5,106.8 |
| P3 | 3,792.6 | 1,877.8 | 1,180.1 | 1,181.1 | 120.5 | 1,496.2 | 3,437.2 | 5,053.8 |
| P4 | 3,925.4 | 1,906.0 | 1,197.8 | 1,204.7 | 123.5 | 1,479.7 | 3,396.0 | 4,999.2 |
| P5 | 4,043.1 | 1,934.6 | 1,215.7 | 1,228.8 | 126.3 | 1,462.8 | 3,362.4 | 4,951.5 |
| P6 | 4,144.2 | 1,963.6 | 1,234.0 | 1,253.4 | 128.9 | 1,445.6 | 3,425.4 | 5,000.0 |
| P7 | 4,239.5 | 1,993.1 | 1,252.5 | 1,278.5 | 131.5 | 1,428.1 | 3,539.8 | 5,099.4 |
| P8 | 4,332.8 | 2,023.0 | 1,271.3 | 1,304.1 | 134.0 | 1,410.3 | 3,707.0 | 5,251.3 |
| P9 | 4,423.8 | 2,053.3 | 1,290.4 | 1,330.1 | 136.5 | 1,392.1 | 3,929.1 | 5,457.6 |
| P10 | 4,512.2 | 2,094.4 | 1,316.2 | 1,356.7 | 139.2 | 1,373.5 | 4,208.0 | 5,720.7 |

By P5, no F/P/E/G/H test passes: GOJO CAGR is 3.5%, synergy $40 million and no evidenced cross-sell; persistent legacy erosion is absent. S therefore receives the residual.

P10 reinvestment is $263.1, 21.7865% of NOPAT. Implied RONIC is 9.18%; the correctly timed forward P10–P11 invested-capital RONIC is 9.18%. TV is $10,856.3; PV explicit $5,313.51, PV TV $4,510.79, plus $18 gives **$81.15/share**.

### G — GOJO Drag

| P | Revenue | GM | GAAP EBIT | Interest | Tax | GAAP NI | Normalized NI | D&A | Capex | ΔWC | Other | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 7,510.7 | 41.5% | 961.4 | 210.0 | 172.8 | 563.5 | 563.5 | 300.4 | 240.3 | 2.7 | 0.0 | **620.9** |
| P2 | 7,606.3 | 41.3% | 966.0 | 210.0 | 173.9 | 566.9 | 566.9 | 296.6 | 235.8 | 1.4 | 0.0 | **626.3** |
| P3 | 7,703.2 | 41.5% | 573.6 | 210.0 | 185.6 | 162.6 | 605.8 | 292.7 | 238.8 | 1.5 | 0.0 | **658.3** |
| P4 | 7,818.8 | 42.0% | 1,102.4 | 210.0 | 205.3 | 671.5 | 671.5 | 289.3 | 234.6 | 1.7 | 0.0 | **724.5** |
| P5 | 7,936.0 | 42.3% | 1,174.5 | 210.0 | 221.8 | 726.8 | 726.8 | 285.7 | 238.1 | 1.8 | 0.0 | **772.7** |
| P6 | 8,065.8 | 42.5% | 1,209.9 | 210.0 | 230.0 | 753.8 | 753.8 | 282.3 | 242.0 | 1.9 | 74.9 | **717.2** |
| P7 | 8,197.7 | 42.7% | 1,246.1 | 210.0 | 238.3 | 781.4 | 781.4 | 278.7 | 245.9 | 2.0 | 106.1 | **706.1** |
| P8 | 8,331.8 | 42.9% | 1,283.1 | 210.0 | 246.8 | 809.6 | 809.6 | 283.3 | 250.0 | 2.0 | 147.6 | **693.4** |
| P9 | 8,468.2 | 43.0% | 1,312.6 | 210.0 | 253.6 | 832.0 | 832.0 | 279.4 | 254.0 | 2.0 | 181.9 | **673.5** |
| P10 | 8,620.6 | 43.0% | 1,336.2 | 210.0 | 259.0 | 849.9 | 849.9 | 284.5 | 258.6 | 2.3 | 225.3 | **648.2** |

| P | H&W | Household | Lifestyle | International | OWC | PP&E | IC reconciliation plug | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 3,407.2 | 1,822.7 | 1,145.5 | 1,135.3 | 112.7 | 1,512.0 | 3,540.9 | 5,165.6 |
| P2 | 3,441.3 | 1,850.1 | 1,162.6 | 1,152.3 | 114.1 | 1,504.4 | 3,487.7 | 5,106.2 |
| P3 | 3,475.7 | 1,877.8 | 1,180.1 | 1,169.6 | 115.5 | 1,496.7 | 2,998.2 | 4,610.4 |
| P4 | 3,527.9 | 1,906.0 | 1,197.8 | 1,187.1 | 117.3 | 1,481.1 | 2,959.1 | 4,557.4 |
| P5 | 3,580.8 | 1,934.6 | 1,215.7 | 1,204.9 | 119.0 | 1,465.2 | 2,927.4 | 4,511.6 |
| P6 | 3,645.2 | 1,963.6 | 1,234.0 | 1,223.0 | 121.0 | 1,449.0 | 2,978.1 | 4,548.1 |
| P7 | 3,710.8 | 1,993.1 | 1,252.5 | 1,241.3 | 123.0 | 1,432.7 | 3,067.7 | 4,623.4 |
| P8 | 3,777.6 | 2,023.0 | 1,271.3 | 1,260.0 | 125.0 | 1,416.0 | 3,198.6 | 4,739.6 |
| P9 | 3,845.6 | 2,053.3 | 1,290.4 | 1,278.9 | 127.0 | 1,399.1 | 3,372.1 | 4,898.1 |
| P10 | 3,914.9 | 2,090.3 | 1,313.6 | 1,301.9 | 129.3 | 1,381.8 | 3,588.8 | 5,099.9 |

By P4, GOJO CAGR is 1.2%, synergy is only $20 million, customer/installed-base loss has occurred, impairment equals 25%, and cross-selling is absent while recurring costs persist. G passes five tests.

P10 reinvestment is $201.7, 19.6078% of NOPAT. Implied RONIC is 9.18%; the correctly timed forward P10–P11 invested-capital RONIC is 9.18%. TV is $8,941.1; PV explicit $4,331.51, PV TV $3,715.02, plus $18 gives **$66.49/share**.

### E — Brand Erosion

| P | Revenue | GM | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 7,478.4 | 41.0% | 934.8 | 210.0 | 166.7 | 543.1 | 299.1 | 209.4 | 2.2 | 0.0 | **630.7** |
| P2 | 7,525.0 | 40.5% | 888.0 | 210.0 | 155.9 | 507.0 | 293.5 | 203.2 | 0.7 | 0.0 | **596.6** |
| P3 | 7,540.1 | 40.0% | 829.4 | 210.0 | 142.5 | 461.9 | 286.5 | 203.6 | 0.2 | 0.0 | **544.6** |
| P4 | 7,577.2 | 39.8% | 825.9 | 210.0 | 141.7 | 459.1 | 280.4 | 204.6 | 0.6 | 0.0 | **534.3** |
| P5 | 7,630.0 | 39.5% | 816.4 | 210.0 | 139.5 | 451.7 | 274.7 | 206.0 | 0.8 | 0.0 | **519.6** |
| P6 | 7,703.8 | 39.7% | 839.7 | 210.0 | 144.8 | 469.5 | 269.6 | 208.0 | 1.1 | 74.6 | **455.4** |
| P7 | 7,785.0 | 40.0% | 887.5 | 210.0 | 155.8 | 506.1 | 264.7 | 210.2 | 1.2 | 83.1 | **476.3** |
| P8 | 7,855.7 | 40.2% | 911.3 | 210.0 | 161.3 | 524.3 | 267.1 | 212.1 | 1.1 | 99.8 | **478.4** |
| P9 | 7,928.9 | 40.5% | 951.5 | 210.0 | 170.5 | 555.1 | 261.7 | 214.1 | 1.1 | 110.3 | **491.2** |
| P10 | 8,008.1 | 40.5% | 961.0 | 210.0 | 172.7 | 562.2 | 264.3 | 216.2 | 1.2 | 127.5 | **481.6** |

| P | H&W | Household | Lifestyle | International | OWC | PP&E | IC reconciliation plug | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 3,473.4 | 1,769.1 | 1,111.8 | 1,124.1 | 112.2 | 1,482.1 | 3,541.2 | 5,135.4 |
| P2 | 3,577.6 | 1,733.7 | 1,089.5 | 1,124.1 | 112.9 | 1,444.5 | 3,488.5 | 5,045.8 |
| P3 | 3,649.2 | 1,699.1 | 1,067.7 | 1,124.1 | 113.1 | 1,406.8 | 3,443.3 | 4,963.1 |
| P4 | 3,722.1 | 1,673.6 | 1,051.7 | 1,129.8 | 113.7 | 1,368.9 | 3,405.4 | 4,887.9 |
| P5 | 3,796.6 | 1,656.9 | 1,041.2 | 1,135.4 | 114.5 | 1,330.7 | 3,374.9 | 4,820.0 |
| P6 | 3,872.5 | 1,648.6 | 1,036.0 | 1,146.8 | 115.6 | 1,292.2 | 3,426.3 | 4,834.1 |
| P7 | 3,942.2 | 1,648.6 | 1,036.0 | 1,158.2 | 116.8 | 1,253.3 | 3,493.8 | 4,863.9 |
| P8 | 4,001.3 | 1,648.6 | 1,036.0 | 1,169.8 | 117.8 | 1,214.0 | 3,577.9 | 4,909.7 |
| P9 | 4,049.4 | 1,656.8 | 1,041.2 | 1,181.5 | 118.9 | 1,174.4 | 3,680.3 | 4,973.6 |
| P10 | 4,089.9 | 1,673.4 | 1,051.6 | 1,193.3 | 120.1 | 1,134.3 | 3,799.8 | 5,054.2 |

The E test passes in P5: two legacy groups have persistent competitive loss and cumulative declining-volume years reach three. GOJO remains viable, so G/H do not supersede E.

P10 reinvestment is $80.6, 10.8932% of NOPAT. Implied RONIC is 9.18%; the correctly timed forward P10–P11 invested-capital RONIC is 9.18%. TV is $5,946.8; PV explicit $3,393.82, PV TV $2,470.88, plus $18 gives **$48.50/share**.

### P — Portfolio Reset

The representative reset is a non-distressed Household sale after P3. This is a judgment, not an announced transaction.

| P | Revenue | GM | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Other | Owner cash | Total receipt |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 7,609.9 | 42.0% | 1,088.2 | 210.0 | 202.0 | 661.0 | 304.4 | 243.5 | 4.2 | 0.0 | **717.7** | 717.7 |
| P2 | 7,817.4 | 42.5% | 1,180.4 | 210.0 | 223.2 | 731.6 | 304.9 | 242.3 | 3.1 | 0.0 | **791.0** | 791.0 |
| P3 | 8,031.6 | 42.5% | 1,148.5 | 210.0 | 215.9 | 706.6 | 305.2 | 249.0 | 3.2 | 0.0 | **759.6** | **1,721.1** |
| P4 | 6,303.0 | 40.0% | 712.2 | 210.0 | 115.5 | 374.1 | 233.2 | 189.1 | -25.9 | 0.0 | **444.2** | 444.2 |
| P5 | 6,462.2 | 41.0% | 827.2 | 210.0 | 141.9 | 462.3 | 232.6 | 193.9 | 2.4 | 0.0 | **498.7** | 498.7 |
| P6 | 6,609.1 | 42.0% | 945.1 | 210.0 | 169.1 | 552.8 | 231.3 | 198.3 | 2.2 | 62.6 | **521.1** | 521.1 |
| P7 | 6,751.2 | 42.5% | 1,019.4 | 210.0 | 186.2 | 609.8 | 229.5 | 202.5 | 2.1 | 93.3 | **541.4** | 541.4 |
| P8 | 6,893.4 | 43.0% | 1,089.2 | 210.0 | 202.2 | 663.2 | 234.4 | 206.8 | 2.1 | 135.1 | **553.5** | 553.5 |
| P9 | 7,035.6 | 43.5% | 1,160.9 | 210.0 | 218.7 | 718.1 | 232.2 | 211.1 | 2.1 | 174.8 | **562.3** | 562.3 |
| P10 | 7,176.3 | 43.5% | 1,184.1 | 210.0 | 224.0 | 735.7 | 236.8 | 215.3 | 2.1 | 218.1 | **537.1** | 537.1 |

| P | H&W | Household | Lifestyle | International | OWC | PP&E | IC reconciliation plug | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 3,506.5 | 1,822.7 | 1,145.5 | 1,135.3 | 114.1 | 1,512.0 | 3,540.1 | 5,166.3 |
| P2 | 3,646.7 | 1,850.1 | 1,162.6 | 1,158.0 | 117.3 | 1,504.2 | 3,485.4 | 5,106.8 |
| P3 | 3,792.6 | 1,877.8 | 1,180.1 | 1,181.1 | 120.5 | 1,496.2 | 3,437.2 | 5,053.8 |
| P4 | 3,906.4 | 0.0 | 1,191.9 | 1,204.7 | 94.5 | 1,133.5 | 2,955.7 | 4,183.8 |
| P5 | 4,023.6 | 0.0 | 1,209.8 | 1,228.8 | 96.9 | 1,120.6 | 2,929.8 | 4,147.4 |
| P6 | 4,124.2 | 0.0 | 1,231.5 | 1,253.4 | 99.1 | 1,107.4 | 2,972.6 | 4,179.1 |
| P7 | 4,219.0 | 0.0 | 1,253.7 | 1,278.5 | 101.3 | 1,093.9 | 3,052.3 | 4,247.5 |
| P8 | 4,311.8 | 0.0 | 1,277.5 | 1,304.1 | 103.4 | 1,080.1 | 3,173.6 | 4,357.1 |
| P9 | 4,402.4 | 0.0 | 1,303.1 | 1,330.1 | 105.5 | 1,066.0 | 3,341.4 | 4,512.9 |
| P10 | 4,490.4 | 0.0 | 1,329.1 | 1,356.7 | 107.6 | 1,051.7 | 3,552.2 | 4,711.6 |

Disposed annual revenue is $1,877.8 in P3, above the $1,099.65 threshold; P therefore passes before any later test. Net proceeds are $961.45.

P10 reinvestment is $198.6, 21.7865% of NOPAT. Implied RONIC is 9.18%; the correctly timed forward P10–P11 invested-capital RONIC is 9.18%. TV is $7,629.5; PV explicit receipts including proceeds $4,630.19, PV TV $3,170.06, plus $18 gives **$64.46/share**.

### F — Financial Restructuring

| P | Revenue | GM | EBIT | Interest | Tax | NI | D&A | Capex | ΔWC | Owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 7,372.0 | 38.0% | 611.9 | 210.0 | 92.4 | 294.7 | 294.9 | 184.3 | 0.6 | **404.7** |
| P2 | 6,968.7 | 34.0% | 243.9 | 250.0 | 0.0 | -20.0 | 264.8 | 139.4 | -6.1 | **111.5** |
| P3 | 6,271.8 | 30.0% | -62.7 | 350.0 | 0.0 | -425.3 | 219.5 | 94.1 | -10.5 | **-289.4** |
| P4–P10 | restructured | — | — | — | — | — | — | — | — | **0 recovery** |

| P | H&W | Household | Lifestyle | International | OWC | PP&E | IC reconciliation plug | IC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 3,407.2 | 1,751.3 | 1,100.5 | 1,113.0 | 110.6 | 1,460.4 | 3,542.0 | 5,113.0 |
| P2 | 3,236.9 | 1,628.7 | 1,023.5 | 1,079.6 | 104.5 | 1,376.8 | 3,500.2 | 4,981.5 |
| P3 | 2,913.2 | 1,465.8 | 921.2 | 971.6 | 94.1 | 1,270.2 | 3,481.4 | 4,845.6 |

Default occurs in P3. The path also satisfies E and G operating-symptom tests, but the ordered partition assigns F first. P3’s $289.4 shortfall is owner-funded at the hurdle rate without new shares. Discounted pre-event net receipts are $241.80, producing an unfloored **$1.99/share**; the zero floor does not bind. The +100 bp sensitivity is slightly higher because the negative P3 flow is discounted more heavily.

## Terminal and financing checks

- H/S/G/E/P generate positive owner cash in every period. No net borrowing or new owner funding is required. F requires owner funding in P3 and then restructures.
- No structural moat was found. Outcome-dependent advantages affect P1–P10 but do not support terminal returns above the hurdle.
- H/S/P reinvest 21.7865% of NOPAT at 2% growth; G reinvests 19.6078% at 1.8%; E reinvests 10.8932% at 1%. Each gives `g / reinvestment = 9.18%`.
- Correctly timed forward P10–P11 invested-capital RONIC is 9.18% in H/S/G/E/P. The former P9–P10 check compared contemporaneous NOPAT changes with the wrong investment interval.
- Holding P5 growth and owner-cash ratios through P10 produces $126.32 H, $99.60 S, $77.57 G, $52.00 E and $65.68 P. These are sensitivities, not outcomes.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| GOJO platform DCF completed | H | 0.24 → 0.24 | unset → $102.23 |
| Stabilization DCF completed | S | 0.38 → 0.38 | unset → $81.15 |
| Acquisition-drag DCF completed | G | 0.12 → 0.12 | unset → $66.49 |
| Legacy-erosion DCF completed | E | 0.17 → 0.17 | unset → $48.50 |
| Representative Household sale valued | P | 0.07 → 0.07 | unset → $64.46 |
| Pre-event receipts and zero recovery valued | F | 0.02 → 0.02 | unset → $1.99 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| H | Hygiene Platform | 0.24 | **$102.23** |
| S | Core Stability | 0.38 | **$81.15** |
| G | GOJO Drag | 0.12 | **$66.49** |
| E | Brand Erosion | 0.17 | **$48.50** |
| P | Portfolio Reset | 0.07 | **$64.46** |
| F | Financial Restructuring | 0.02 | **$1.99** |
