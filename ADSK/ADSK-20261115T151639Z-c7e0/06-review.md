# ADSK — Review

The corrected DCF schedules recompute successfully. No outcome probability or per-share value changes. One presentation-level calculation error is fixed: the probability-weighted value from the published, cent-rounded outcome table is **$188.53**, not $188.54.

Valuation date: **November 15, 2026**. Security: Autodesk, Inc. common stock, Nasdaq Global Select Market, ticker ADSK.

All schedule amounts are USD millions except per-share values. Constants retained from the corrected model: \(r=9.56\%\), diluted shares **210 million**, excess assets **$719 million**, opening debt **$4,500 million**, opening invested capital **$7,164 million**, and \(L=62.81407035\%\).

The independent calculation is in [06-review-final-check.ps1](C:/Users/Dylan/projects/company-reports/ADSK/ADSK-20261115T151639Z-c7e0/workings/06-review-final-check.ps1).

## Source and applied-change verification

All sources below were reopened on November 15, 2026 at 10:35 CST.

| Finding | Primary-evidence check | Reproduced effect and disposition |
|---|---|---|
| R1 — operating-cash interest | Autodesk’s Q2 FY2027 Form 10-Q reports July cash, short-term securities and long-term securities of $4,098m, $57m and $202m; January balances of $2,249m, $348m and $376m; and six-month interest income of $52m. See Condensed Consolidated Balance Sheets and Note 16, pp. 5 and 27. [Autodesk, Form 10-Q for quarter ended July 31, 2026](https://investors.autodesk.com/static-files/e849d41a-588b-4466-a5f2-bfc42951ee37). | Confirmed. Derived liquid balances are $4,357m and $2,973m. Annualized yield \(=104/3,665=2.8376535\%\); $1,500m operating cash therefore earns $42.564802m annually. Effects: O1 +$2.118089, O2 +$2.118089, O3 +$2.035221, O4 +$1.654779, O5 $0; weighted +$2.011968. |
| R2 — terminal return correction | The FY2026 10-K reports FY2024–FY2026 revenue, operating income, tax, D&A, capex and working-capital movements in the consolidated statements, pp. 65 and 68; restructuring is detailed on p. 97. [SEC, Autodesk FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm). | Confirmed. Historical implied returns on new capital are 23.708886%, 33.385053% and 57.706783%; the median reference is 33.385053%. Effects: O1 −$6.487481, O2 −$6.259726, O3 −$4.553342, O4 and O5 $0; weighted −$4.877268. |
| R3 — distribution is not a moat | Autodesk reports that 37% of FY2026 revenue came through indirect channels, it has been moving customers to direct transactions without substantial revenue disruption, and resellers can move to competing products. See Marketing and Sales and Risk Factors, pp. 8 and 41–42. [SEC, Autodesk FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/769397/000076939726000015/adsk-20260131.htm). | Confirmed classification correction. Reach exists, but Autodesk has not demonstrated an exclusive channel barrier. No schedule input or valuation changed: O1–O5 and weighted effect $0. |
| R4 — portability limits data lock-in | Autodesk states customers own their content and may retrieve it after termination, subject to the stated conditions. Autodesk also confirms customers can download files or export IFC without using the priced AEC Data Model APIs. See General Terms §§5 and 16.3 and “What customers should know.” [Autodesk General Terms](https://www.autodesk.com/company/terms-of-use/en/general-terms), [Autodesk, “AEC Data Model APIs: What customers should know about access, value and pricing,” November 12, 2026](https://adsknews.autodesk.com/en/views/aec-data-model-api-pricing/). | Confirmed classification correction. Data interoperability can still create switching friction, but ownership and export routes prevent treating all hosted data as proprietary lock-in. No schedule input or valuation changed: O1–O5 and weighted effect $0. |
| C6 — FY2027 timing | The Q2 FY2027 presentation says MaintainX contributes about $60m of second-half revenue, slightly weighted to Q4; the largest EBA cohort also falls in Q4; and free cash flow is significantly Q4-weighted. See p. 7. [Autodesk Q2 FY2027 Earnings Presentation](https://investors.autodesk.com/static-files/1c44dc7d-9678-4ee5-aad2-149044c65872). | Confirmed. The annual period-one construction already includes these receipts, so this changes the topic record but not annual cash flow: O1–O5 and weighted effect $0. |

The prior change logs are complete: R1 changed O1–O4; R2 changed O1–O3; R3, R4 and C6 changed no outcome values; O5 was unchanged.

## Touched baseline calculations

These are derived amounts.

| Period | Normalized NOPAT | Net investment | Revenue growth | Reinvestment rate | Implied return on new capital |
|---|---:|---:|---:|---:|---:|
| FY2024 | 899.619718 | 373.00 | 9.830170% | 41.461964% | 23.708886% |
| FY2025 | 1,099.947977 | 380.00 | 11.533564% | 34.547088% | 33.385053% |
| FY2026 | 1,257.225203 | 382.00 | 17.533844% | 30.384373% | 57.706783% |

For example, FY2025 normalized NOPAT is  
\((1,354+15)\times(1-272/1,384)=1,099.947977\),  
and net investment is \(40-180+458+62=380\).

The revenue, net-income, D&A, capex and working-capital trailing baseline otherwise remains unchanged.

## Recomputed changed schedules

### O1 — Platform takeoff

| Period | End date | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 9,040.00 | 1,816.72 | 271.20 | 81.36 | 271.20 | 72.32 | 96.53 | 1,759.57 | 1.095600000 | 1,606.04 |
| 2 | 2028-11-15 | 10,142.70 | 2,143.09 | 284.00 | 101.43 | 253.57 | 76.07 | 92.38 | 2,088.40 | 1.200339360 | 1,739.84 |
| 3 | 2029-11-15 | 11,413.01 | 2,540.69 | 296.74 | 125.54 | 228.26 | 79.89 | 86.03 | 2,489.76 | 1.315091803 | 1,893.22 |
| 4 | 2030-11-15 | 12,782.59 | 2,958.87 | 306.78 | 140.61 | 191.74 | 83.09 | 68.25 | 2,918.46 | 1.440814579 | 2,025.56 |
| 5 | 2031-11-15 | 14,211.94 | 3,414.79 | 326.87 | 156.33 | 142.12 | 85.27 | 35.71 | 3,393.65 | 1.578556453 | 2,149.85 |
| 6 | 2032-11-15 | 15,241.04 | 3,729.58 | 335.30 | 167.65 | 160.03 | 150.67 | 89.85 | 3,676.39 | 1.729466450 | 2,125.74 |
| 7 | 2033-11-15 | 16,201.04 | 4,032.55 | 340.22 | 170.11 | 178.21 | 223.11 | 145.23 | 3,946.57 | 1.894803442 | 2,082.84 |
| 8 | 2034-11-15 | 17,064.58 | 4,274.00 | 341.29 | 170.65 | 196.24 | 301.31 | 205.34 | 4,152.44 | 2.075946652 | 2,000.26 |
| 9 | 2035-11-15 | 17,860.84 | 4,483.36 | 357.22 | 178.61 | 214.33 | 384.77 | 264.13 | 4,326.99 | 2.274407151 | 1,902.47 |
| 10 | 2036-11-15 | 18,599.09 | 4,658.60 | 371.98 | 185.99 | 223.19 | 472.95 | 320.44 | 4,468.89 | 2.491840475 | 1,793.41 |
| Terminal | 2037-11-15 | 19,250.06 | 4,815.02 | 385.00 | 192.50 | 231.00 | 489.50 | 331.66 | 4,618.68 | — | — |

Explicit cash-flow PV is $19,319.23m. Terminal return on new capital is 33.385053%; terminal value is $76,215.87m and its PV is $30,586.18m. Including $719m of excess assets gives equity value of $50,624.41m and **$241.068611 per share**, matching the corrected $241.07.

### O2 — Operations breakout

| Period | End date | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 8,975.00 | 1,729.27 | 305.15 | 80.78 | 314.13 | 107.70 | 124.03 | 1,655.85 | 1.095600000 | 1,511.36 |
| 2 | 2028-11-15 | 9,781.60 | 1,901.73 | 332.57 | 92.93 | 293.45 | 127.16 | 113.67 | 1,834.44 | 1.200339360 | 1,528.27 |
| 3 | 2029-11-15 | 10,722.27 | 2,116.06 | 353.84 | 107.22 | 235.89 | 139.39 | 80.82 | 2,068.22 | 1.315091803 | 1,572.68 |
| 4 | 2030-11-15 | 11,922.63 | 2,458.52 | 381.52 | 119.23 | 178.84 | 149.03 | 41.19 | 2,434.13 | 1.440814579 | 1,689.41 |
| 5 | 2031-11-15 | 13,566.93 | 2,922.51 | 434.14 | 135.67 | 162.80 | 162.80 | 17.04 | 2,912.42 | 1.578556453 | 1,844.99 |
| 6 | 2032-11-15 | 14,475.39 | 3,241.19 | 434.26 | 144.75 | 166.47 | 231.32 | 68.01 | 3,200.92 | 1.729466450 | 1,850.82 |
| 7 | 2033-11-15 | 15,316.78 | 3,518.97 | 428.87 | 145.51 | 168.48 | 305.72 | 119.88 | 3,448.00 | 1.894803442 | 1,819.72 |
| 8 | 2034-11-15 | 16,107.51 | 3,765.48 | 434.90 | 144.97 | 169.13 | 385.61 | 166.34 | 3,667.01 | 2.075946652 | 1,766.43 |
| 9 | 2035-11-15 | 16,815.84 | 3,968.50 | 437.21 | 151.34 | 168.16 | 469.50 | 220.97 | 3,837.69 | 2.274407151 | 1,687.33 |
| 10 | 2036-11-15 | 17,434.14 | 4,105.32 | 435.85 | 156.91 | 174.34 | 556.15 | 283.63 | 3,937.41 | 2.491840475 | 1,580.12 |
| Terminal | 2037-11-15 | 18,044.33 | 4,243.78 | 451.11 | 162.40 | 180.44 | 575.62 | 293.56 | 4,069.99 | — | — |

Explicit cash-flow PV is $16,851.12m. Terminal return on new capital is 33.385053%; terminal value is $67,161.54m and its PV is $26,952.59m. Including excess assets gives equity value of $44,522.71m and **$212.012902 per share**, matching $212.01.

### O3 — Core compounding

| Period | End date | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 8,780.00 | 1,797.29 | 272.18 | 74.63 | 263.40 | 52.68 | 74.45 | 1,753.21 | 1.095600000 | 1,600.23 |
| 2 | 2028-11-15 | 9,434.00 | 2,023.49 | 264.15 | 80.19 | 188.68 | 56.60 | 38.52 | 2,000.69 | 1.200339360 | 1,666.77 |
| 3 | 2029-11-15 | 10,135.78 | 2,284.54 | 253.39 | 81.09 | 152.04 | 65.88 | 28.65 | 2,267.58 | 1.315091803 | 1,724.28 |
| 4 | 2030-11-15 | 10,835.41 | 2,534.66 | 249.21 | 86.68 | 108.35 | 75.85 | 13.61 | 2,526.60 | 1.440814579 | 1,753.59 |
| 5 | 2031-11-15 | 11,523.64 | 2,793.74 | 253.52 | 92.19 | 80.67 | 92.19 | 7.24 | 2,789.45 | 1.578556453 | 1,767.09 |
| 6 | 2032-11-15 | 12,040.83 | 2,970.41 | 252.86 | 93.92 | 72.24 | 150.89 | 40.32 | 2,946.54 | 1.729466450 | 1,703.73 |
| 7 | 2033-11-15 | 12,547.33 | 3,126.77 | 250.95 | 94.10 | 69.01 | 214.09 | 79.31 | 3,079.82 | 1.894803442 | 1,625.41 |
| 8 | 2034-11-15 | 13,025.83 | 3,265.98 | 247.49 | 95.09 | 65.13 | 281.27 | 121.86 | 3,193.84 | 2.075946652 | 1,538.50 |
| 9 | 2035-11-15 | 13,472.73 | 3,374.62 | 249.25 | 94.31 | 60.63 | 351.97 | 161.85 | 3,278.80 | 2.274407151 | 1,441.61 |
| 10 | 2036-11-15 | 13,892.99 | 3,472.28 | 250.07 | 97.25 | 55.57 | 425.90 | 206.44 | 3,350.07 | 2.491840475 | 1,344.42 |
| Terminal | 2037-11-15 | 14,309.78 | 3,573.05 | 257.58 | 100.17 | 57.24 | 438.68 | 212.63 | 3,447.18 | — | — |

Explicit cash-flow PV is $16,165.61m. Terminal return on new capital is 33.385053%; terminal value is $52,548.43m and its PV is $21,088.20m. Including excess assets gives equity value of $37,972.81m and **$180.822891 per share**, matching $180.82.

### O4 — Open-stack erosion

| Period | End date | Revenue | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Discount factor | PV owner cash |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 8,452.00 | 1,622.05 | 270.46 | 76.07 | 169.04 | 67.62 | 26.55 | 1,606.34 | 1.095600000 | 1,466.17 |
| 2 | 2028-11-15 | 8,663.95 | 1,602.34 | 259.92 | 77.98 | 86.64 | 69.31 | −16.33 | 1,612.01 | 1.200339360 | 1,342.96 |
| 3 | 2029-11-15 | 8,871.57 | 1,591.06 | 248.40 | 88.72 | 44.36 | 70.97 | −27.86 | 1,607.56 | 1.315091803 | 1,222.39 |
| 4 | 2030-11-15 | 8,995.29 | 1,539.66 | 233.88 | 89.95 | 17.99 | 71.96 | −33.90 | 1,559.73 | 1.440814579 | 1,082.53 |
| 5 | 2031-11-15 | 9,026.87 | 1,506.67 | 225.67 | 90.27 | 18.05 | 72.21 | −28.35 | 1,523.45 | 1.578556453 | 965.09 |
| 6 | 2032-11-15 | 8,822.67 | 1,216.85 | 211.74 | 92.64 | −17.65 | 70.58 | −41.56 | 1,241.46 | 1.729466450 | 717.83 |
| 7 | 2033-11-15 | 8,606.70 | 1,042.29 | 197.95 | 94.67 | −34.43 | 68.85 | −43.25 | 1,067.89 | 1.894803442 | 563.59 |
| 8 | 2034-11-15 | 8,427.14 | 879.28 | 185.40 | 96.91 | −50.56 | 67.42 | −44.99 | 905.92 | 2.075946652 | 436.39 |
| 9 | 2035-11-15 | 8,280.97 | 725.76 | 173.90 | 99.37 | −66.25 | 66.25 | −46.81 | 753.47 | 2.274407151 | 331.28 |
| 10 | 2036-11-15 | 8,165.88 | 611.24 | 163.32 | 97.99 | −81.66 | 65.33 | −51.29 | 641.60 | 2.491840475 | 257.48 |
| Terminal | 2037-11-15 | 8,084.22 | 605.85 | 161.68 | 97.01 | −80.84 | 64.67 | −50.78 | 635.92 | — | — |

Explicit cash-flow PV is $8,385.72m. Terminal return on new capital is 9.3150%; terminal value is $6,021.93m and its PV is $2,416.66m. Including excess assets gives equity value of $11,521.38m and **$54.863707 per share**, matching $54.86.

O5 was not changed by Refute or Compare and therefore is not reprinted. Its common-equity recovery remains floored at zero.

## Final integrity checks

- Probability sum: **1.000000000000**, within \(10^{-9}\).
- Every outcome has a unique ID, name, probability and per-share value.
- Independent schedule values match the corrected values for O1–O4.
- The bare JSON array parses successfully, has five objects, and each object has exactly `name`, `probability` and `fair_value`.
- Full-precision DCF values produce \(188.535169458\), or $188.54. This is only a hidden-precision diagnostic.
- The published outcome values produce  
  \(0.30(241.07)+0.17(212.01)+0.41(180.82)+0.11(54.86)+0.01(0)=188.5335\), or **$188.53**. This is the required final value because it reproduces directly from the final table and JSON.

Outcome table:

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform takeoff | 0.30 | $241.07 |
| O2 | Operations breakout | 0.17 | $212.01 |
| O3 | Core compounding | 0.41 | $180.82 |
| O4 | Open-stack erosion | 0.11 | $54.86 |
| O5 | Funding break | 0.01 | $0.00 |

**Weighted fair value: $188.53**

Ledger:

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | Compare reported $188.54 using hidden full-precision outcome values, but the required final table and JSON report each outcome to cents. The published values calculate to $188.5335, which rounds to $188.53. Corrected weighted value from $188.54 to $188.53; outcome values and probabilities are unchanged. | Confirmed | Yes | O1–O5: $0.00 each; weighted value: **−$0.01**, exact at the required published-input precision. |

```json
[
  {"name": "Platform takeoff", "probability": 0.30, "fair_value": 241.07},
  {"name": "Operations breakout", "probability": 0.17, "fair_value": 212.01},
  {"name": "Core compounding", "probability": 0.41, "fair_value": 180.82},
  {"name": "Open-stack erosion", "probability": 0.11, "fair_value": 54.86},
  {"name": "Funding break", "probability": 0.01, "fair_value": 0.00}
]
```