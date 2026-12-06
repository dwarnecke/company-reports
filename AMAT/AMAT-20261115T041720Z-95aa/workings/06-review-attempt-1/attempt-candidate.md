# AMAT — Review

The corrected model passes its final arithmetic and evidence checks. The probability-weighted fair value remains **$249.05 per share**.

Two display-only transcription errors were fixed: Refute overstated W3 and W4 total equity value by $0.01 million each. Exact DCF results and per-share values were already correct, so neither correction changes the outcome table or weighted value.

All amounts below are USD millions except per-share values.

## Opening inputs rechecked

| Input | Calculation | Value |
|---|---:|---:|
| Cash and investments | 7,239 + 2,100 + 4,756 | 14,095 |
| Minimum operating cash | Judgment retained | (3,000) |
| Original excess assets | 14,095 − 3,000 | 11,095 |
| Refundable investment-tax-credit receivable | Filed approximate amount | 1,200 |
| **Corrected excess assets** | 11,095 + 1,200 | **12,295** |
| Original operating invested capital | 3,000 + 7,519 + 5,854 + 5,170 | 21,543 |
| Refundable receivable reclassification |  | (1,200) |
| **Corrected operating invested capital** |  | **20,343** |
| Debt | 1,299 + 5,233 | 6,532 |
| **Debt share `L`** | 6,532 / 20,343 | **32.1093251%** |
| Diluted shares | Q4 diluted weighted-average count | **798 million** |
| Equity hurdle | 5.15% Treasury + 4.41% ERP | **9.56%** |

The July 2026 filing reports approximately $1.2 billion of investment credits expected to be refunded. At October 25, deferred taxes and other assets were $3.437 billion, while FY2026 tax refunds were only $35 million, including $13 million in Q4. Treating the refundable receivable as still present at approximately $1.2 billion remains a labeled estimate, but the primary evidence supports its classification outside operating capital. [Applied Materials, July 2026 Form 10-Q, Note 8, pp. 18–19](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm); [Applied Materials, Q4 FY2026 earnings release, pp. 9–11](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm). Retrieved November 14, 2026, 23:40 CST.

## Changed schedules rechecked

Period 1 again combines the remaining 78 days of guided Q1, the rest of FY2027 and 14/91 of an average FY2028 quarter. Cash occurs at each period end. Each balance sheet satisfies `closing debt = L × closing invested capital`, and every owner-cash row reconciles as:

`net income + D&A − capex − working-capital investment − other reinvestment + net borrowing`.

| ID | Period ending | Revenue | Net income | Owner cash | Closing debt | Discount factor | PV owner cash |
|---|---|---:|---:|---:|---:|---:|---:|
| W1 | 2027-11-14 | 45,014.11 | 14,055.55 | 11,580.16 | 7,702.75 | 0.912742 | 10,569.70 |
| W1 | 2028-11-14 | 50,577.33 | 16,321.61 | 13,643.30 | 8,969.47 | 0.833098 | 11,366.20 |
| W1 | 2029-11-14 | 55,943.83 | 18,401.01 | 15,932.27 | 10,137.08 | 0.760403 | 12,114.95 |
| W1 | 2030-11-14 | 61,354.50 | 20,168.95 | 18,002.94 | 11,161.51 | 0.694052 | 12,494.97 |
| W1 | 2031-11-14 | 66,702.02 | 21,924.34 | 20,112.97 | 12,018.21 | 0.633490 | 12,741.37 |
| W1 | 2032-11-14 | 71,742.53 | 23,430.14 | 21,774.12 | 12,801.44 | 0.578213 | 12,590.08 |
| W1 | 2033-11-14 | 76,319.07 | 24,452.76 | 22,898.35 | 13,536.60 | 0.527759 | 12,084.82 |
| W1 | 2034-11-14 | 80,439.34 | 25,431.51 | 23,957.01 | 14,233.97 | 0.481708 | 11,540.28 |
| W1 | 2035-11-14 | 84,213.68 | 26,266.61 | 24,894.45 | 14,882.94 | 0.439675 | 10,945.47 |
| W1 | 2036-11-14 | 87,659.50 | 26,968.40 | 25,599.61 | 15,530.32 | 0.401310 | 10,273.37 |
| W2 | 2027-11-14 | 42,116.13 | 12,219.27 | 10,189.17 | 7,492.15 | 0.912742 | 9,300.09 |
| W2 | 2028-11-14 | 45,173.59 | 13,186.06 | 11,315.27 | 8,376.95 | 0.833098 | 9,426.72 |
| W2 | 2029-11-14 | 47,658.52 | 13,596.75 | 12,140.75 | 9,065.58 | 0.760403 | 9,231.86 |
| W2 | 2030-11-14 | 47,537.36 | 12,948.94 | 12,174.38 | 9,431.91 | 0.694052 | 8,449.65 |
| W2 | 2031-11-14 | 51,251.82 | 14,225.53 | 13,146.88 | 9,942.07 | 0.633490 | 8,328.42 |
| W2 | 2032-11-14 | 53,990.81 | 14,662.59 | 13,672.92 | 10,410.14 | 0.578213 | 7,905.86 |
| W2 | 2033-11-14 | 56,356.81 | 14,973.87 | 13,979.08 | 10,880.63 | 0.527759 | 7,377.59 |
| W2 | 2034-11-14 | 58,620.96 | 15,325.34 | 14,370.18 | 11,332.38 | 0.481708 | 6,922.23 |
| W2 | 2035-11-14 | 60,780.67 | 15,630.73 | 14,722.91 | 11,761.73 | 0.439675 | 6,473.30 |
| W2 | 2036-11-14 | 62,788.82 | 15,879.21 | 14,941.40 | 12,205.28 | 0.401310 | 5,996.13 |
| W3 | 2027-11-14 | 40,772.41 | 10,695.81 | 9,228.74 | 7,225.86 | 0.912742 | 8,423.46 |
| W3 | 2028-11-14 | 40,889.81 | 8,156.91 | 7,018.73 | 7,764.17 | 0.833098 | 5,847.29 |
| W3 | 2029-11-14 | 39,832.44 | 7,691.33 | 6,934.14 | 8,122.29 | 0.760403 | 5,272.74 |
| W3 | 2030-11-14 | 38,953.28 | 7,601.27 | 6,966.58 | 8,422.47 | 0.694052 | 4,835.16 |
| W3 | 2031-11-14 | 38,765.12 | 7,772.78 | 7,167.47 | 8,708.76 | 0.633490 | 4,540.52 |
| W3 | 2032-11-14 | 39,240.00 | 8,133.60 | 7,520.87 | 8,998.55 | 0.578213 | 4,348.66 |
| W3 | 2033-11-14 | 40,113.77 | 8,589.91 | 7,963.54 | 9,294.80 | 0.527759 | 4,202.83 |
| W3 | 2034-11-14 | 41,393.92 | 9,031.57 | 8,413.31 | 9,587.20 | 0.481708 | 4,052.76 |
| W3 | 2035-11-14 | 42,715.85 | 9,316.21 | 8,707.21 | 9,875.24 | 0.439675 | 3,828.34 |
| W3 | 2036-11-14 | 44,031.38 | 9,416.63 | 8,788.87 | 10,172.14 | 0.401310 | 3,527.06 |
| W4 | 2027-11-14 | 41,640.65 | 11,649.02 | 9,726.65 | 7,441.20 | 0.912742 | 8,877.92 |
| W4 | 2028-11-14 | 39,857.62 | 8,278.21 | 7,439.37 | 7,837.93 | 0.833098 | 6,197.72 |
| W4 | 2029-11-14 | 37,154.99 | 6,673.89 | 6,043.27 | 8,136.19 | 0.760403 | 4,595.32 |
| W4 | 2030-11-14 | 35,494.22 | 5,989.93 | 5,556.18 | 8,341.34 | 0.694052 | 3,856.28 |
| W4 | 2031-11-14 | 34,886.68 | 5,789.66 | 5,387.02 | 8,531.77 | 0.633490 | 3,412.62 |
| W4 | 2032-11-14 | 34,899.88 | 5,887.83 | 5,461.34 | 8,733.48 | 0.578213 | 3,157.82 |
| W4 | 2033-11-14 | 35,248.88 | 6,048.64 | 5,593.95 | 8,948.52 | 0.527759 | 2,952.26 |
| W4 | 2034-11-14 | 35,953.86 | 6,164.10 | 5,651.51 | 9,190.96 | 0.481708 | 2,722.38 |
| W4 | 2035-11-14 | 36,845.84 | 6,465.21 | 5,939.89 | 9,439.41 | 0.439675 | 2,611.62 |
| W4 | 2036-11-14 | 37,937.19 | 6,653.86 | 6,112.99 | 9,695.22 | 0.401310 | 2,453.20 |
| W5 | 2027-11-14 | 38,063.25 | 7,531.71 | 6,678.94 | 6,935.32 | 0.912742 | 6,096.15 |
| W5 | 2028-11-14 | 30,440.47 | 3,612.94 | 3,592.27 | 6,945.10 | 0.833098 | 2,992.71 |
| W5 | 2029-11-14 | 29,084.25 | 2,689.14 | 2,491.68 | 7,038.48 | 0.760403 | 1,894.68 |
| W5 | 2030-11-14 | 29,579.28 | 3,201.85 | 2,940.79 | 7,161.95 | 0.694052 | 2,041.06 |
| W5 | 2031-11-14 | 30,946.77 | 3,846.41 | 3,321.16 | 7,410.37 | 0.633490 | 2,103.92 |
| W5 | 2032-11-14 | 32,457.44 | 4,279.39 | 3,662.39 | 7,702.19 | 0.578213 | 2,117.64 |
| W5 | 2033-11-14 | 33,799.67 | 4,567.39 | 4,016.66 | 7,962.65 | 0.527759 | 2,119.83 |
| W5 | 2034-11-14 | 35,126.23 | 4,890.97 | 4,342.48 | 8,222.07 | 0.481708 | 2,091.81 |
| W5 | 2035-11-14 | 36,336.19 | 5,056.70 | 4,538.65 | 8,467.08 | 0.439675 | 1,995.53 |
| W5 | 2036-11-14 | 37,413.04 | 5,202.99 | 4,669.59 | 8,719.35 | 0.401310 | 1,873.95 |

## Terminal values and valuation

Terminal owner cash uses period-10 margins and reinvestment ratios, the applicable terminal growth rate, the corrected debt share and `TV = terminal owner cash / (9.56% − g)`.

| ID | Terminal growth | Explicit PV | Terminal revenue | Terminal owner cash | Terminal value | PV terminal | Excess assets | Total equity | Per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| W1 | 3.5% | 116,721.21 | 90,727.58 | 26,489.82 | 437,125.77 | 175,422.85 | 12,295.00 | 304,439.06 | **$381.50** |
| W2 | 3.0% | 79,411.85 | 64,672.49 | 15,385.51 | 234,535.14 | 94,121.25 | 12,295.00 | 185,828.10 | **$232.87** |
| W3 | 3.0% | 48,878.84 | 45,352.32 | 9,052.51 | 137,995.53 | 55,378.96 | 12,295.00 | **116,552.79** | **$146.06** |
| W4 | 2.5% | 40,837.14 | 38,885.62 | 6,264.91 | 88,738.09 | 35,611.47 | 12,295.00 | **88,743.60** | **$111.21** |
| W5 | 2.5% | 25,327.30 | 38,348.37 | 4,784.47 | 67,768.74 | 27,196.26 | 12,295.00 | 64,818.56 | **$81.23** |

## Applied-finding audit

| Finding | Evidence re-opened | Review result |
|---|---|---|
| R1 — refundable credit | July 2026 Form 10-Q Note 8 reports approximately $1.2bn expected to be refunded; Q4 balance sheet and refund data remain consistent with the receivable’s continued presence. | Supported as an estimate. Exact value effects reproduce: W1 +$1.97; W2 +$1.81; W3 +$1.70; W4 +$1.67; W5 +$1.65; weighted +$1.82. |
| R2 — historical ROIC | FY2024–25 balance sheets and FY2025 income statement; FY2026 earnings release. | Supported. Using $3bn operating cash gives FY2025 ROIC of 37.8372% and FY2026 ROIC of 50.2138%, reproducing the correction. [FY2025 Form 10-K, pp. 47–49](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm); [FY2026 release, pp. 9–10](https://www.sec.gov/Archives/edgar/data/6951/000162828026073360/exhibit991q42026earningsre.htm). |
| R3 — financing descriptions | Weigh said “no net borrowing”; Model used `L × net investment`, as required by policy. | Supported. This was a description correction; the original schedules already contained borrowing, so direct value effect remains $0.00. |
| R4 — BIS trigger | Settlement pp. 14–15 says suspension may be modified or revoked for failure to pay or timely complete and submit the audits. Reports are due July 1, 2027 and July 1, 2028. AMAT reports the penalty was paid in full. | Supported. The corrected W5 wording and unchanged 2% probability remain internally consistent. [BIS settlement and order, pp. 14–15](https://www.bis.gov/media/documents/2026.02.11-amat-settlement-documents-combined.pdf); [AMAT July 2026 Form 10-Q, legal proceedings](https://www.sec.gov/Archives/edgar/data/6951/000162828026058235/amat-20260726.htm). |
| R9 — patents | The filing states more than 23,500 active patents plus pending applications, along with know-how and trade secrets. | Supported; no value effect. [Applied Materials, FY2025 Form 10-K, Item 1, p. 7](https://www.sec.gov/Archives/edgar/data/6951/000162828025056742/amat-20251026.htm). |

The BIS PDF itself timed out on the final direct-fetch attempt; the indexed text of the same primary BIS document, including pp. 14–15, was available and matched the previously recorded text. Sources were rechecked November 14, 2026, 23:40–23:41 CST.

The reproducible calculation and JSON validation are in [06-review-amat.ps1](</C:/Users/Dylan/projects/company-reports/AMAT/AMAT-20261115T041720Z-95aa/workings/06-review-amat.ps1:1>).

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| W1 | Co-innovation leadership | 28% | **$381.50** |
| W2 | Durable incumbency | 47% | **$232.87** |
| W3 | China localization | 16% | **$146.06** |
| W4 | Global displacement | 7% | **$111.21** |
| W5 | Compliance exclusion | 2% | **$81.23** |

**Weighted fair value: $249.05**

The probabilities sum to exactly **1.00**. Using unrounded outcome values gives **$249.046385**, which rounds to $249.05; using displayed outcome values gives $249.0478, also $249.05.

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Refute’s valuation summary displayed W3 total equity as $116,552.80m. Recomputed components are $48,878.837344m explicit PV + $55,378.956893m terminal PV + $12,295m excess assets = $116,552.794238m, which rounds to **$116,552.79m**. | Confirmed | Yes | W3 **$0.00**; weighted **$0.00**. Exact per-share value was already correct. |
| V2 | Calculation error | Refute’s valuation summary displayed W4 total equity as $88,743.61m. Recomputed components are $40,837.137265m explicit PV + $35,611.466406m terminal PV + $12,295m excess assets = $88,743.603671m, which rounds to **$88,743.60m**. | Confirmed | Yes | W4 **$0.00**; weighted **$0.00**. Exact per-share value was already correct. |

```json
[
  {"name": "Co-innovation leadership", "probability": 0.28, "fair_value": 381.50},
  {"name": "Durable incumbency", "probability": 0.47, "fair_value": 232.87},
  {"name": "China localization", "probability": 0.16, "fair_value": 146.06},
  {"name": "Global displacement", "probability": 0.07, "fair_value": 111.21},
  {"name": "Compliance exclusion", "probability": 0.02, "fair_value": 81.23}
]
```