# AAPL — Model stage

Completed and saved the full model to [model.md](<C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AAPL-20261028T021547Z-8492/model.md>). The reproducible PowerShell calculations are in [model_calc.ps1](<C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/AAPL-20261028T021547Z-8492/model_calc.ps1>).

Valuation date: **2026-10-27**. Currency: USD millions except per-share values. Cash is received at each period end.

The probability-weighted scenario value is **$144.68 per diluted share**. No primary evidence contradicted the outcome definitions or probabilities, so all five IDs and weights are retained.

## Method

```text
Owner cash_t = net income attributable to common_t + D&A_t
             - capex_t - working-capital investment_t
             - other identified reinvestment_t

Equity value = Σ(t=1..10) Owner cash_t / (1 + 0.0919)^t
             + [Owner cash_11 / (0.0919 - g)] / (1 + 0.0919)^10
             + 116,517 excess assets

Per-share value = Equity value / 14,652.746 million diluted shares
```

SBC remains expensed and is not added back. Owner cash is after interest, so debt is not subtracted again. Existing debt remains $84.344 billion with zero net borrowing and sustainable refinancing. Excess-asset income is removed from forecast income, and the $116.517 billion asset value is added once. Shares remain constant.

Primary evidence is Apple’s [June 2026 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000020/aapl-20260627.htm), [March 2026 10-Q](https://www.sec.gov/Archives/edgar/data/320193/000032019326000013/aapl-20260328.htm), [2025 10-K](https://www.sec.gov/Archives/edgar/data/320193/000032019325000079/aapl-20250927.htm), [Q3 results and company call](https://investor.apple.com/investor-relations/default.aspx), [Siri AI announcement](https://www.apple.com/newsroom/2026/09/siri-ai-a-profoundly-more-capable-and-personal-assistant-is-here/), [iPhone Duo announcement](https://www.apple.com/newsroom/2026/10/open-up-to-new-possibilities-with-iphone-duo/), and [Broadcom commitment](https://www.apple.com/newsroom/2026/07/apple-to-increase-spend-with-broadcom-to-produce-billions-more-us-chips/). Terminal assumptions also use the Federal Reserve’s [longer-run strategy](https://www.federalreserve.gov/newsevents/pressreleases/monetary20260128b.htm) and CBO’s [2026–2036 economic outlook](https://www.cbo.gov/publication/62105). Sources were retrieved October 27, 2026, 21:20–21:50 CDT.

## Baseline and period 1

The model starts from TTM revenue of $466.823 billion:

| Category | TTM revenue |
|---|---:|
| iPhone | 245,540 |
| Mac | 35,863 |
| iPad | 28,652 |
| Wearables, Home and Accessories | 36,290 |
| Services | 120,478 |

TTM product and Services gross margins were 39.13% and 76.04%. Net income was $128.930 billion, D&A $13.100 billion, capex $10.041 billion, broad working-capital investment $8.634 billion and SBC $13.706 billion.

P1 covers October 28, 2026 through October 27, 2027. The September 2026 quarter was already almost entirely past and is used only as an anchor.

| Outcome | Revenue | Gross margin | Capex | D&A | Tax rate |
|---|---:|---:|---:|---:|---:|
| O1 | 506,398.8 | 48.6% | 15,192.0 | 14,179.2 | 17.5% |
| O2 | 487,286.6 | 48.1% | 13,156.7 | 13,400.4 | 17.5% |
| O3 | 479,305.8 | 46.7% | 12,462.0 | 12,941.3 | 17.5% |
| O4 | 466,372.7 | 45.1% | 11,192.9 | 12,592.1 | 18.0% |
| O5 | Estate recovery; no operating forecast | N/M | N/M | N/M | N/M |

The latest-quarter adjusted annualized anchors were $437.668 billion revenue, 48.1% gross margin, $9.820 billion capex, $13.280 billion D&A and a 17.862% tax rate. The mechanically annualized September revenue-guidance midpoint was $450.850 billion.

Revenue exceeds that anchor because P1 includes a holiday quarter, a full year of Services and the new product cycle. O1 additionally assumes scaled renewal. Capex exceeds the latest-quarter run rate because the historical range was 2.42%–3.06% of revenue, AI infrastructure costs are rising, and supply/intangible investment is elevated.

The operating balance sheet starts with $30.000 billion operating cash, $(48.903) billion operating NWC, $51.431 billion PP&E and $47.894 billion other net operating assets. Owner cash is distributed at each period end, leaving operating cash constant.

## O1 — Platform renewal

Probability: **0.300**

Siri, Duo, health or another post-valuation engine becomes a principal driver by P3. Product demand, active devices and Services grow together, with owner-cash margin exceeding 27% from P3.

P1 owner-cash bridge:

```text
134,913.0 + 14,179.2 − 15,192.0 − 1,978.8 − 4,051.2
= 127,870.2
```

### Revenue schedule

| P/end date | iPhone | Mac | iPad | Wearables | Services | Total | Product growth | Total growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 / 2027-10-27 | 265,183.2 | 38,014.8 | 29,798.1 | 38,467.4 | 134,935.4 | 506,398.8 | 7.3% | 8.5% |
| P2 / 2028-10-27 | 287,723.8 | 40,675.8 | 31,288.0 | 41,160.1 | 151,127.6 | 551,975.3 | 7.9% | 9.0% |
| P3 / 2029-10-27 | 310,741.7 | 43,319.7 | 32,852.4 | 43,835.5 | 168,507.3 | 599,256.6 | 7.5% | 8.6% |
| P4 / 2030-10-27 | 332,493.6 | 45,702.3 | 34,330.7 | 46,465.7 | 185,358.0 | 644,350.3 | 6.6% | 7.5% |
| P5 / 2031-10-27 | 352,443.2 | 47,758.9 | 35,704.0 | 49,021.3 | 202,040.2 | 686,967.6 | 5.7% | 6.6% |
| P6 / 2032-10-27 | 371,827.6 | 49,669.3 | 36,953.6 | 51,472.3 | 218,203.4 | 728,126.3 | 5.2% | 6.0% |
| P7 / 2033-10-27 | 390,419.0 | 51,407.7 | 38,062.2 | 53,788.6 | 233,477.7 | 767,155.2 | 4.7% | 5.4% |
| P8 / 2034-10-27 | 407,987.8 | 52,949.9 | 39,204.1 | 55,940.1 | 247,486.3 | 803,568.3 | 4.2% | 4.7% |
| P9 / 2035-10-27 | 424,307.3 | 54,538.4 | 40,380.2 | 57,898.0 | 261,098.1 | 838,222.1 | 3.8% | 4.3% |
| P10 / 2036-10-27 | 439,158.1 | 56,174.6 | 41,389.7 | 59,635.0 | 274,153.0 | 870,510.4 | 3.3% | 3.9% |

| P | Americas | Europe | Greater China | Japan | Rest APAC |
|---|---:|---:|---:|---:|---:|
| P1 | 208,756.2 | 135,025.8 | 86,060.6 | 33,560.8 | 42,995.5 |
| P2 | 226,180.7 | 147,384.4 | 93,809.4 | 36,503.2 | 48,097.6 |
| P3 | 244,074.4 | 160,232.9 | 101,848.5 | 39,545.2 | 53,555.6 |
| P4 | 260,848.8 | 172,530.9 | 109,516.4 | 42,429.8 | 59,024.4 |
| P5 | 276,404.0 | 184,198.6 | 116,764.0 | 45,138.9 | 64,462.2 |
| P6 | 291,165.3 | 195,506.5 | 123,764.1 | 47,740.3 | 69,950.1 |
| P7 | 304,876.9 | 206,272.5 | 130,402.6 | 50,190.7 | 75,412.5 |
| P8 | 317,362.5 | 216,363.3 | 136,597.0 | 52,459.3 | 80,786.2 |
| P9 | 328,977.7 | 226,007.0 | 142,492.7 | 54,603.0 | 86,141.7 |
| P10 | 339,499.0 | 235,037.8 | 147,986.8 | 56,583.2 | 91,403.6 |

### Income and owner cash

| P | Gross margin | Operating income | Pretax | Net income | D&A | Capex | WC | Other reinvest. | Owner cash | OCF margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 48.6% | 166,061.3 | 163,530.9 | 134,913.0 | 14,179.2 | 15,192.0 | 1,978.8 | 4,051.2 | 127,870.2 | 25.3% |
| P2 | 49.4% | 186,676.3 | 184,061.7 | 151,850.9 | 16,007.3 | 17,111.2 | 2,278.8 | 4,415.8 | 144,052.3 | 26.1% |
| P3 | 50.3% | 209,559.5 | 206,860.5 | 170,659.9 | 17,378.4 | 18,577.0 | 2,364.1 | 4,794.1 | 162,303.2 | 27.1% |
| P4 | 50.9% | 231,117.7 | 228,334.3 | 187,919.2 | 19,330.5 | 19,974.9 | 2,254.7 | 5,154.8 | 179,865.3 | 27.9% |
| P5 | 51.2% | 250,982.5 | 248,114.8 | 203,950.4 | 20,609.0 | 21,296.0 | 2,130.9 | 4,808.8 | 196,323.7 | 28.6% |
| P6 | 51.3% | 267,505.5 | 264,553.5 | 216,933.9 | 21,843.8 | 21,843.8 | 2,057.9 | 5,096.9 | 209,779.0 | 28.8% |
| P7 | 51.2% | 282,378.3 | 279,341.9 | 229,060.4 | 23,014.7 | 23,014.7 | 1,951.4 | 4,602.9 | 222,506.0 | 29.0% |
| P8 | 51.0% | 294,680.3 | 291,559.5 | 239,078.8 | 24,107.0 | 23,303.5 | 1,820.7 | 4,821.4 | 233,240.3 | 29.0% |
| P9 | 50.7% | 305,350.7 | 302,145.6 | 247,759.4 | 25,146.7 | 24,308.4 | 1,732.7 | 4,191.1 | 242,673.8 | 29.0% |
| P10 | 50.6% | 315,562.4 | 312,188.7 | 255,994.7 | 26,115.3 | 25,244.8 | 1,614.4 | 4,352.6 | 250,898.2 | 28.8% |

### Operating balance sheet

| P | Operating NWC | Net PP&E | Other operating assets | Invested capital | Debt |
|---|---:|---:|---:|---:|---:|
| P1 | (46,924.2) | 56,926.2 | 47,462.8 | 87,464.8 | 84,344.0 |
| P2 | (44,645.4) | 63,090.4 | 46,818.4 | 95,263.4 | 84,344.0 |
| P3 | (42,281.3) | 69,782.6 | 46,118.7 | 103,620.0 | 84,344.0 |
| P4 | (40,026.6) | 76,537.7 | 45,162.7 | 111,673.8 | 84,344.0 |
| P5 | (37,895.8) | 83,739.7 | 43,456.5 | 119,300.4 | 84,344.0 |
| P6 | (35,837.8) | 90,645.0 | 41,648.1 | 126,455.2 | 84,344.0 |
| P7 | (33,886.4) | 97,920.5 | 38,975.6 | 133,009.6 | 84,344.0 |
| P8 | (32,065.7) | 104,737.7 | 36,176.2 | 138,848.1 | 84,344.0 |
| P9 | (30,333.0) | 111,848.9 | 32,417.9 | 143,933.7 | 84,344.0 |
| P10 | (28,718.6) | 119,234.0 | 28,514.8 | 149,030.2 | 84,344.0 |

### Partition tests

| P | Active devices / growth | Principal engine | Product and Services grow | OCF ≥27% | Period pass | Assignment confirmed |
|---|---:|---:|---:|---:|---:|---:|
| P1 | 2,625.0m / 5.0% | 0 | 1 | 0 | 0 | 0 |
| P2 | 2,769.4m / 5.5% | 0 | 1 | 0 | 0 | 0 |
| P3 | 2,935.5m / 6.0% | 1 | 1 | 1 | 1 | 0 |
| P4 | 3,111.7m / 6.0% | 1 | 1 | 1 | 1 | 1 |
| P5 | 3,282.8m / 5.5% | 1 | 1 | 1 | 1 | 1 |
| P6 | 3,447.0m / 5.0% | 1 | 1 | 1 | 1 | 1 |
| P7 | 3,602.1m / 4.5% | 1 | 1 | 1 | 1 | 1 |
| P8 | 3,746.1m / 4.0% | 1 | 1 | 1 | 1 | 1 |
| P9 | 3,877.3m / 3.5% | 1 | 1 | 1 | 1 | 1 |
| P10 | 3,993.6m / 3.0% | 1 | 1 | 1 | 1 | 1 |

P11 revenue is $896,625.7 million. Net reinvestment is $4,892.3 million, or 1.9% of P10 net income. The 3.0% terminal growth implies a 157.0% return on new capital; the balance-sheet check is 158.7%. Both are below the comparable 169.0% TTM accounting return and rest on the structural brand, switching-cost and developer-network moats.

| PV explicit | PV terminal | Excess assets | Equity value | Per share | r−100 bp | r+100 bp | Hold P5 ratios |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,189,246.2 | 1,736,019.0 | 116,517.0 | 3,041,782.2 | **$207.59** | $248.19 | $178.36 | $221.98 |

## O2 — Ecosystem harvest

Probability: **0.440**

No new engine becomes a principal driver. Brand, switching costs and the developer network sustain replacement demand and Services growth, but product growth fades toward 1%.

P1 bridge:

```text
129,019.6 + 13,400.4 − 13,156.7 − 818.5 − 2,436.4
= 126,008.3
```

### Revenue schedule

| P | iPhone | Mac | iPad | Wearables | Services | Total | Product growth | Total growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 254,133.9 | 36,938.9 | 29,081.8 | 37,015.8 | 130,116.2 | 487,286.6 | 3.1% | 4.4% |
| P2 | 261,757.9 | 38,047.1 | 29,663.4 | 37,941.2 | 139,875.0 | 507,284.5 | 2.9% | 4.1% |
| P3 | 268,301.9 | 38,998.2 | 30,108.4 | 38,700.0 | 148,966.8 | 525,075.3 | 2.4% | 3.5% |
| P4 | 273,667.9 | 39,778.2 | 30,560.0 | 39,474.0 | 157,160.0 | 540,640.1 | 2.0% | 3.0% |
| P5 | 277,772.9 | 40,573.8 | 31,018.4 | 40,263.5 | 164,232.2 | 553,860.8 | 1.6% | 2.4% |
| P6 | 281,939.5 | 41,182.4 | 31,328.6 | 40,867.5 | 170,801.5 | 566,119.4 | 1.5% | 2.2% |
| P7 | 285,463.8 | 41,800.1 | 31,641.9 | 41,480.5 | 176,779.5 | 577,165.7 | 1.3% | 2.0% |
| P8 | 288,318.4 | 42,218.1 | 31,958.3 | 41,999.0 | 182,082.9 | 586,576.7 | 1.0% | 1.6% |
| P9 | 291,201.6 | 42,640.3 | 32,277.9 | 42,419.0 | 187,090.2 | 595,628.9 | 1.0% | 1.5% |
| P10 | 294,113.6 | 43,066.7 | 32,600.6 | 42,843.1 | 191,767.5 | 604,391.5 | 1.0% | 1.5% |

| P | Americas | Europe | Greater China | Japan | Rest APAC |
|---|---:|---:|---:|---:|---:|
| P1 | 201,364.7 | 129,929.7 | 82,325.2 | 32,294.1 | 41,372.8 |
| P2 | 208,882.5 | 135,451.4 | 85,199.5 | 33,547.7 | 44,203.4 |
| P3 | 215,435.9 | 140,397.8 | 87,665.6 | 34,649.9 | 46,926.0 |
| P4 | 221,026.9 | 144,761.5 | 89,726.9 | 35,600.6 | 49,524.2 |
| P5 | 225,617.3 | 148,508.3 | 91,370.5 | 36,392.8 | 51,972.0 |
| P6 | 229,778.2 | 152,006.6 | 92,830.0 | 37,118.2 | 54,386.3 |
| P7 | 233,412.9 | 155,188.2 | 94,067.7 | 37,760.8 | 56,736.2 |
| P8 | 236,356.1 | 157,937.6 | 95,018.4 | 38,293.5 | 58,971.1 |
| P9 | 239,127.6 | 160,597.4 | 95,892.7 | 38,800.2 | 61,211.1 |
| P10 | 241,756.6 | 163,185.7 | 96,702.6 | 39,285.5 | 63,461.1 |

### Income and owner cash

| P | Gross margin | Operating income | Net income | D&A | Capex | WC | Other reinvest. | Owner cash | OCF margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 48.1% | 158,917.8 | 129,019.6 | 13,400.4 | 13,156.7 | 818.5 | 2,436.4 | 126,008.3 | 25.9% |
| P2 | 48.3% | 167,625.4 | 136,133.8 | 13,950.3 | 13,696.7 | 799.9 | 2,536.4 | 133,051.1 | 26.2% |
| P3 | 48.4% | 174,700.7 | 141,729.4 | 14,439.6 | 13,914.5 | 711.6 | 2,625.4 | 138,917.5 | 26.5% |
| P4 | 48.3% | 180,522.5 | 146,279.3 | 14,867.6 | 14,056.6 | 622.6 | 2,703.2 | 143,764.5 | 26.6% |
| P5 | 48.2% | 185,197.7 | 149,875.3 | 15,231.2 | 14,400.4 | 528.8 | 2,769.3 | 147,407.9 | 26.6% |
| P6 | 48.1% | 188,460.4 | 152,116.9 | 15,285.2 | 14,436.0 | 490.3 | 2,830.6 | 149,645.1 | 26.4% |
| P7 | 48.0% | 192,712.7 | 155,534.6 | 15,583.5 | 14,429.1 | 441.9 | 2,885.8 | 153,361.2 | 26.6% |
| P8 | 47.9% | 195,162.5 | 157,474.3 | 15,837.6 | 14,664.4 | 376.4 | 2,932.9 | 155,338.1 | 26.5% |
| P9 | 47.8% | 197,967.0 | 159,704.8 | 16,082.0 | 14,890.7 | 362.1 | 2,978.1 | 157,555.8 | 26.5% |
| P10 | 47.9% | 200,968.2 | 162,027.4 | 16,318.6 | 15,109.8 | 350.5 | 3,022.0 | 159,863.7 | 26.5% |

### Operating balance sheet

| P | Operating NWC | Net PP&E | Other operating assets | Invested capital |
|---|---:|---:|---:|---:|
| P1 | (48,084.5) | 55,423.5 | 46,094.3 | 83,433.3 |
| P2 | (47,284.5) | 59,579.9 | 44,220.7 | 86,516.0 |
| P3 | (46,572.9) | 63,619.5 | 42,281.4 | 89,328.0 |
| P4 | (45,950.3) | 67,508.5 | 40,284.6 | 91,842.8 |
| P5 | (45,421.5) | 71,492.6 | 38,239.0 | 94,310.1 |
| P6 | (44,931.1) | 75,475.5 | 36,237.6 | 96,781.9 |
| P7 | (44,489.3) | 79,247.4 | 34,197.1 | 98,955.2 |
| P8 | (44,112.9) | 83,080.9 | 32,123.4 | 101,091.4 |
| P9 | (43,750.8) | 86,973.5 | 30,017.7 | 103,240.4 |
| P10 | (43,400.3) | 90,923.4 | 27,881.0 | 105,404.1 |

No principal new engine, material alternative-channel adoption, attributed moat erosion or default occurs. O2 therefore passes as the ordered residual throughout.

P11 revenue is $617,990.4 million. Net reinvestment is $2,397.9 million, implying a 152.0% return at 2.25% terminal growth; the balance-sheet check is 154.6%. These returns remain below the 169.0% TTM accounting return and rely on the three structural moats.

| PV explicit | PV terminal | Excess assets | Equity value | Per share | r−100 bp | r+100 bp | Hold P5 ratios |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 915,660.1 | 977,006.4 | 116,517.0 | 2,009,183.5 | **$137.12** | $158.81 | $120.88 | $141.40 |

## O3 — Platform unbundling

Probability: **0.180**

Hardware demand remains positive, but alternative distribution, payment, default and AI interfaces become available across at least half of rolling revenue and achieve material adoption. Services growth stalls and its gross margin falls to 65%.

P1 bridge:

```text
120,137.5 + 12,941.3 − 12,462.0 − 998.6 − 2,156.9
= 117,461.3
```

### Revenue schedule

| P | iPhone | Mac | iPad | Wearables | Services | Total | Product growth | Total growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 250,450.8 | 36,580.3 | 28,938.5 | 36,834.4 | 126,501.9 | 479,305.8 | 1.9% | 2.7% |
| P2 | 255,459.8 | 37,311.9 | 29,372.6 | 37,386.9 | 131,562.0 | 491,093.1 | 1.9% | 2.5% |
| P3 | 259,291.7 | 37,871.5 | 29,666.3 | 37,760.7 | 134,193.2 | 498,783.5 | 1.4% | 1.6% |
| P4 | 263,181.1 | 38,439.6 | 29,963.0 | 38,138.3 | 134,193.2 | 503,915.2 | 1.4% | 1.0% |
| P5 | 265,812.9 | 38,824.0 | 30,262.6 | 38,519.7 | 131,509.4 | 504,928.6 | 1.0% | 0.2% |
| P6 | 268,471.0 | 39,212.3 | 30,565.2 | 38,904.9 | 130,194.3 | 507,347.7 | 1.0% | 0.5% |
| P7 | 271,155.7 | 39,604.4 | 30,870.9 | 39,294.0 | 130,194.3 | 511,119.2 | 1.0% | 0.7% |
| P8 | 273,867.3 | 40,000.4 | 31,179.6 | 39,686.9 | 130,845.2 | 515,579.5 | 1.0% | 0.9% |
| P9 | 276,606.0 | 40,400.4 | 31,491.4 | 40,083.8 | 132,153.7 | 520,735.3 | 1.0% | 1.0% |
| P10 | 279,372.0 | 40,804.4 | 31,806.3 | 40,484.6 | 134,136.0 | 526,603.4 | 1.0% | 1.1% |

| P | Americas | Europe | Greater China | Japan | Rest APAC |
|---|---:|---:|---:|---:|---:|
| P1 | 197,587.5 | 127,801.7 | 80,497.6 | 31,765.2 | 41,653.8 |
| P2 | 201,233.3 | 131,128.1 | 81,498.0 | 32,476.9 | 44,756.9 |
| P3 | 203,152.2 | 133,367.8 | 81,779.6 | 32,914.9 | 47,569.0 |
| P4 | 203,997.2 | 134,928.1 | 81,616.2 | 33,182.3 | 50,191.4 |
| P5 | 203,159.9 | 135,388.0 | 80,773.5 | 33,177.6 | 52,429.7 |
| P6 | 202,879.7 | 136,226.1 | 80,148.8 | 33,264.7 | 54,828.4 |
| P7 | 203,125.0 | 137,429.6 | 79,725.4 | 33,439.7 | 57,399.4 |
| P8 | 203,623.7 | 138,821.4 | 79,393.1 | 33,658.6 | 60,082.7 |
| P9 | 204,373.4 | 140,404.1 | 79,148.6 | 33,921.5 | 62,887.7 |
| P10 | 205,375.3 | 142,182.9 | 78,990.5 | 34,229.2 | 65,825.4 |

### Income and owner cash

| P | Gross margin | Operating income | Net income | D&A | Capex | WC | Other reinvest. | Owner cash | OCF margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 46.7% | 148,151.5 | 120,137.5 | 12,941.3 | 12,462.0 | 998.6 | 2,156.9 | 117,461.3 | 24.5% |
| P2 | 45.3% | 143,913.8 | 116,430.5 | 13,259.5 | 12,768.4 | 943.0 | 2,209.9 | 113,768.7 | 23.2% |
| P3 | 44.4% | 141,837.6 | 114,371.9 | 13,467.2 | 12,719.0 | 615.2 | 2,244.5 | 112,260.4 | 22.5% |
| P4 | 43.7% | 140,203.0 | 112,684.1 | 13,605.7 | 12,597.9 | 410.5 | 2,267.6 | 111,013.8 | 22.0% |
| P5 | 43.6% | 140,133.3 | 112,557.8 | 13,633.1 | 12,623.2 | 81.1 | 2,272.2 | 111,214.4 | 22.0% |
| P6 | 43.4% | 141,255.3 | 113,408.6 | 13,698.4 | 12,430.0 | 193.5 | 2,283.1 | 112,200.4 | 22.1% |
| P7 | 43.4% | 142,535.8 | 114,389.5 | 13,800.2 | 12,266.9 | 301.7 | 2,300.0 | 113,321.1 | 22.2% |
| P8 | 43.4% | 144,154.5 | 115,647.7 | 13,920.6 | 12,373.9 | 356.8 | 2,320.1 | 114,517.5 | 22.2% |
| P9 | 43.4% | 146,116.8 | 117,187.6 | 14,059.9 | 12,497.6 | 412.5 | 2,343.3 | 115,994.0 | 22.3% |
| P10 | 43.4% | 147,906.3 | 118,516.7 | 14,218.3 | 12,638.5 | 469.4 | 2,369.7 | 117,257.4 | 22.3% |

### Operating balance sheet

| P | Operating NWC | Net PP&E | Other operating assets | Invested capital |
|---|---:|---:|---:|---:|
| P1 | (47,904.4) | 55,042.7 | 45,959.9 | 83,098.2 |
| P2 | (46,961.4) | 58,743.3 | 43,978.1 | 85,760.0 |
| P3 | (46,346.2) | 62,252.3 | 41,965.4 | 87,871.6 |
| P4 | (45,935.6) | 65,545.6 | 39,931.9 | 89,541.9 |
| P5 | (45,854.6) | 68,845.4 | 37,894.4 | 90,885.3 |
| P6 | (45,661.0) | 71,907.4 | 35,847.1 | 92,093.5 |
| P7 | (45,359.3) | 74,736.6 | 33,784.6 | 93,161.9 |
| P8 | (45,002.5) | 77,590.5 | 31,704.1 | 94,292.1 |
| P9 | (44,590.0) | 80,473.0 | 29,602.7 | 95,485.7 |
| P10 | (44,120.6) | 83,387.9 | 27,477.7 | 96,745.0 |

### Partition tests

| P | Active devices / growth | Access share | Adoption | Leakage | OCF ≤23% | Stable demand | Period pass | Confirmed |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2,550.0m / 2.0% | 40% | 0 | 0 | 0 | 1 | 0 | 0 |
| P2 | 2,601.0m / 2.0% | 50% | 1 | 1 | 0 | 1 | 0 | 0 |
| P3 | 2,640.0m / 1.5% | 55% | 1 | 1 | 1 | 1 | 1 | 0 |
| P4 | 2,679.6m / 1.5% | 60% | 1 | 1 | 1 | 1 | 1 | 1 |
| P5 | 2,706.4m / 1.0% | 62% | 1 | 1 | 1 | 1 | 1 | 1 |
| P6 | 2,733.5m / 1.0% | 64% | 1 | 1 | 1 | 1 | 1 | 1 |
| P7 | 2,760.8m / 1.0% | 66% | 1 | 1 | 1 | 1 | 1 | 1 |
| P8 | 2,788.4m / 1.0% | 68% | 1 | 1 | 1 | 1 | 1 | 1 |
| P9 | 2,816.3m / 1.0% | 70% | 1 | 1 | 1 | 1 | 1 | 1 |
| P10 | 2,844.5m / 1.0% | 72% | 1 | 1 | 1 | 1 | 1 | 1 |

P2 does not pass because its owner-cash margin is 23.2%, above the strict threshold. P3 and P4 supply the required consecutive tests.

P11 revenue is $534,502.4 million. Net reinvestment is $1,433.7 million, implying a 124.0% return at 1.5% growth; the balance-sheet check is 126.9%. Brand, switching and the app/developer network remain structural even though distribution control is lost.

| PV explicit | PV terminal | Excess assets | Equity value | Per share | r−100 bp | r+100 bp | Hold P5 ratios |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 724,361.4 | 641,852.4 | 116,517.0 | 1,482,730.8 | **$101.19** | $114.83 | $90.68 | $98.13 |

## O4 — Franchise erosion

Probability: **0.078**

Rival interfaces and developer/customer migration damage the structural barriers. Product and active-device contraction begin before P3, Services fails to offset the decline, and owner-cash margin falls below 18% from P3.

P1 bridge:

```text
105,518.8 + 12,592.1 − 11,192.9 − (−22.5) − 1,865.5
= 105,075.0
```

### Revenue schedule

| P | iPhone | Mac | iPad | Wearables | Services | Total | Product growth | Total growth |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 240,629.2 | 35,504.4 | 28,652.0 | 36,290.0 | 125,297.1 | 466,372.7 | (1.5%) | (0.1%) |
| P2 | 228,597.7 | 34,084.2 | 27,792.4 | 35,201.3 | 126,550.1 | 452,225.8 | (4.5%) | (3.0%) |
| P3 | 212,595.9 | 32,039.1 | 26,402.8 | 33,441.2 | 124,019.1 | 428,498.2 | (6.5%) | (5.2%) |
| P4 | 195,588.2 | 29,796.4 | 24,818.6 | 31,434.8 | 117,818.1 | 399,456.2 | (7.5%) | (6.8%) |
| P5 | 181,897.1 | 28,008.6 | 23,577.7 | 29,863.0 | 110,749.0 | 374,095.5 | (6.5%) | (6.3%) |
| P6 | 172,802.2 | 26,888.3 | 22,870.4 | 28,967.1 | 105,211.6 | 356,739.6 | (4.5%) | (4.6%) |
| P7 | 167,618.1 | 26,350.5 | 22,413.0 | 28,387.8 | 102,055.2 | 346,824.7 | (2.7%) | (2.8%) |
| P8 | 164,265.8 | 26,087.0 | 22,188.8 | 28,103.9 | 100,014.1 | 340,659.7 | (1.7%) | (1.8%) |
| P9 | 162,623.1 | 26,087.0 | 22,188.8 | 28,103.9 | 99,014.0 | 338,016.9 | (0.7%) | (0.8%) |
| P10 | 162,623.1 | 26,087.0 | 22,188.8 | 28,103.9 | 99,014.0 | 338,016.9 | 0.0% | 0.0% |

| P | Americas | Europe | Greater China | Japan | Rest APAC |
|---|---:|---:|---:|---:|---:|
| P1 | 193,188.7 | 124,819.6 | 75,993.7 | 31,141.3 | 41,229.4 |
| P2 | 187,115.6 | 121,654.4 | 70,525.6 | 30,358.8 | 42,571.3 |
| P3 | 177,096.3 | 115,859.9 | 63,828.3 | 28,919.5 | 42,794.2 |
| P4 | 164,905.3 | 108,556.0 | 56,708.4 | 27,102.7 | 42,183.8 |
| P5 | 154,259.7 | 102,177.8 | 50,491.7 | 25,516.1 | 41,650.2 |
| P6 | 146,935.0 | 97,927.3 | 45,654.1 | 24,460.2 | 41,763.0 |
| P7 | 142,687.9 | 95,681.9 | 41,959.6 | 23,904.7 | 42,590.6 |
| P8 | 139,991.2 | 94,449.0 | 38,831.1 | 23,601.9 | 43,786.5 |
| P9 | 138,746.0 | 94,180.5 | 36,165.8 | 23,540.0 | 45,384.6 |
| P10 | 138,586.9 | 94,644.7 | 33,801.7 | 23,661.2 | 47,322.4 |

### Income and owner cash

| P | Gross margin | Operating income | Net income | D&A | Capex | WC | Other reinvest. | Owner cash | OCF margin |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 45.1% | 131,211.8 | 105,518.8 | 12,592.1 | 11,192.9 | (22.5) | 1,865.5 | 105,075.0 | 22.5% |
| P2 | 42.0% | 109,686.6 | 87,799.0 | 12,210.1 | 10,853.4 | (707.3) | 1,808.9 | 88,054.1 | 19.5% |
| P3 | 38.7% | 86,483.0 | 68,702.9 | 11,569.5 | 9,855.5 | (1,186.4) | 1,714.0 | 69,889.3 | 16.3% |
| P4 | 35.6% | 68,121.0 | 53,576.9 | 10,785.3 | 9,187.5 | (1,452.1) | 1,597.8 | 55,029.0 | 13.8% |
| P5 | 33.6% | 59,052.1 | 46,071.2 | 10,100.6 | 8,230.1 | (1,268.0) | 1,496.4 | 47,713.3 | 12.8% |
| P6 | 32.6% | 55,126.4 | 42,783.0 | 9,632.0 | 7,848.3 | (867.8) | 1,427.0 | 44,007.5 | 12.3% |
| P7 | 32.5% | 55,607.9 | 43,108.6 | 9,364.3 | 7,630.1 | (495.7) | 1,387.3 | 43,951.2 | 12.7% |
| P8 | 32.5% | 56,256.9 | 43,571.6 | 9,197.8 | 7,494.5 | (308.2) | 1,362.6 | 44,220.5 | 13.0% |
| P9 | 32.6% | 57,940.6 | 44,883.1 | 9,126.5 | 7,436.4 | (132.1) | 1,352.1 | 45,353.3 | 13.4% |
| P10 | 32.8% | 58,435.6 | 45,150.7 | 9,126.5 | 7,436.4 | 0.0 | 1,352.1 | 45,488.8 | 13.5% |

### Operating balance sheet

| P | Operating NWC | Net PP&E | Other operating assets | Invested capital |
|---|---:|---:|---:|---:|
| P1 | (48,925.5) | 54,012.5 | 45,778.9 | 80,865.9 |
| P2 | (49,632.9) | 56,515.7 | 43,727.9 | 80,610.7 |
| P3 | (50,819.2) | 58,459.1 | 41,784.5 | 79,424.4 |
| P4 | (52,271.3) | 60,270.7 | 39,972.8 | 77,972.3 |
| P5 | (53,539.4) | 61,593.3 | 38,276.2 | 76,330.1 |
| P6 | (54,407.2) | 62,854.5 | 36,658.3 | 75,105.6 |
| P7 | (54,902.9) | 64,080.6 | 35,085.3 | 74,263.0 |
| P8 | (55,211.2) | 65,284.9 | 33,540.3 | 73,614.1 |
| P9 | (55,343.3) | 66,479.9 | 32,007.3 | 73,144.0 |
| P10 | (55,343.3) | 67,674.9 | 30,474.3 | 72,805.9 |

### Partition tests

| P | Active devices / growth | Persistent defection | Services fails to offset | OCF <18% | Attribution | Period pass | Confirmed |
|---|---:|---:|---:|---:|---:|---:|---:|
| P1 | 2,500.0m / 0.0% | 0 | 0 | 0 | 0 | 0 | 0 |
| P2 | 2,450.0m / (2.0%) | 1 | 0 | 0 | 0 | 0 | 0 |
| P3 | 2,352.0m / (4.0%) | 1 | 1 | 1 | 1 | 1 | 0 |
| P4 | 2,210.9m / (6.0%) | 1 | 1 | 1 | 1 | 1 | 1 |
| P5 | 2,056.1m / (7.0%) | 1 | 1 | 1 | 1 | 1 | 1 |
| P6 | 1,932.8m / (6.0%) | 1 | 1 | 1 | 1 | 1 | 1 |
| P7 | 1,855.4m / (4.0%) | 1 | 1 | 1 | 1 | 1 | 1 |
| P8 | 1,799.8m / (3.0%) | 1 | 1 | 1 | 1 | 1 | 1 |
| P9 | 1,763.8m / (2.0%) | 1 | 1 | 1 | 1 | 1 | 1 |
| P10 | 1,746.1m / (1.0%) | 1 | 1 | 1 | 1 | 1 | 1 |

P11 revenue is $339,707.0 million. Net reinvestment is $2,607.0 million, or 5.8% of P10 net income. Terminal growth of 0.5% implies an 8.7% return; the balance-sheet check is 9.2%, effectively the 9.19% hurdle after rounding. No excess return is allowed after the structural moats erode.

| PV explicit | PV terminal | Excess assets | Equity value | Per share | r−100 bp | r+100 bp | Hold P5 ratios |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 404,272.9 | 204,374.1 | 116,517.0 | 725,164.0 | **$49.49** | $53.85 | $46.00 | $34.74 |

## O5 — Financial failure

Probability: **0.002**

The representative path has no pre-event common distribution and enters restructuring at P3. Liquidation recovery replaces the owner-cash statements.

| Estate item | Recovery |
|---|---:|
| Cash and marketable securities | 146,517.0 |
| Receivables at 75% | 44,180.3 |
| Inventory at 50% | 5,546.0 |
| PP&E at 35% | 18,000.9 |
| Other assets at 20%; intangibles zero | 18,995.4 |
| **Gross proceeds** | **233,239.5** |
| Less: total liabilities | (275,746.0) |
| Less: restructuring costs | (10,000.0) |
| **Unfloored common equity** | **(52,506.5)** |
| Unfloored per share | **$(3.58)** |
| **Reported value after floor** | **$0.00** |

The entire $146.517 billion liquid-asset balance is inside the estate, so excess assets are not added again.

## Terminal, financing and limitations

P6–P10 are the explicit fade years. P10 growth is within two percentage points of terminal growth in every outcome. The “hold P5 ratios” sensitivity keeps all P5 growth and operating ratios through P10 before applying the same terminal growth.

No operating outcome needs net borrowing, acquisitions or outside owner funding. P1 owner cash is at least $105.075 billion, versus $13.004 billion of current debt at June 2026.

Material limitations remain:

- No September 2026 balance sheet or post-July share count had been filed. The June excess-asset estimate and 14.652746 billion diluted shares are held unchanged.
- Apple does not disclose unit volumes, annual active-device counts, AI compute cost, jurisdictional App Store leakage, a single all-in interest rate, or the composition of the $13.270 billion increase in gross intangibles.
- TTM working capital contains the Irish settlement timing, while Q3 margin contains tariff refunds.
- O5 recoveries are hypothetical because no current insolvency exists.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform renewal | 0.300 | **$207.59** |
| O2 | Ecosystem harvest | 0.440 | **$137.12** |
| O3 | Platform unbundling | 0.180 | **$101.19** |
| O4 | Franchise erosion | 0.078 | **$49.49** |
| O5 | Financial failure | 0.002 | **$0.00** |
| **Probability-weighted scenario value** |  | **1.000** | **$144.68** |

Change log:

| Finding | ID | Probability before → after | Value before → after |
|---|---|---:|---:|
| Renewal DCF completed | O1 | 0.300 → 0.300 | Not set → $207.59 |
| Harvest DCF completed | O2 | 0.440 → 0.440 | Not set → $137.12 |
| Unbundling DCF completed | O3 | 0.180 → 0.180 | Not set → $101.19 |
| Erosion DCF completed | O4 | 0.078 → 0.078 | Not set → $49.49 |
| Estate recovery completed; floor binds | O5 | 0.002 → 0.002 | Not set → $0.00 |