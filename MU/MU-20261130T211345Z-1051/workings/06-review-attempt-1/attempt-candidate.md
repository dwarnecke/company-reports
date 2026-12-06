# Micron Technology | Review | November 30, 2026

**The reviewed fair value is $802.80 per Nasdaq MU common share.** The rebuilt values for A through E match Refute and Compare to the cent. All 20 published going-concern sensitivities and all seven entries in Refute’s change log also match. Compare applied no changes. No review fixes were needed. [PowerShell review calculations](</C:/Users/Dylan/projects/company-reports/MU/MU-20261130T211345Z-1051/workings/06-review-recompute.ps1>)

## Applied findings checked

All linked external sources were reopened on November 30, 2026. The filings establish the contract terms, product scope and cash payment. Terminal returns are model judgments, and the valuation effects are derived.

- **R1, Contract renewal.** Micron expected to recognize its September performance obligations within five years, and the September 30 call disclosed agreements extending into 2031. SK hynix also offers multiyear agreements with pricing bands. Even the SanDisk–Kioxia manufacturing joint venture extension ends in 2034. The disclosed terms support near-term contract protection and give no basis for a premium after period 10 ends in 2036. The reduction in terminal return from **16.00% to 9.34%** reproduces a **−$22.35** effect per share on the weighted value. [Micron FY2026 Form 10-K, Note 16](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) · [Micron FY2026 Q4 prepared remarks, p. 3](https://s25.q4cdn.com/621799436/files/doc_financials/2026/q4/Q4-FY26-Prepared-Remarks.pdf#page=3) · [SK hynix Q3 2026 results, long-term agreements](https://news.skhynix.com/en/q3-2026-business-results/) · [SanDisk fiscal Q1 2027 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/2023554/000162828026068601/sndk-20261002.htm)
- **R2, Platform differentiation.** Micron disclosed volume shipments of HBM4 for Vera Rubin. Its Cloud Memory segment also sells DDR, LPDDR and GDDR. Using Kioxia’s reported **18%** FY2024 accounting return as the protected return, a **15.00%** group terminal return would require **78.43%** of terminal NOPAT to earn that protected return. The rebuilt upper bound is **70.95%**, even before deducting expenses from all Cloud Memory gross profit. The reduction to **9.34%** reproduces a **−$15.82** weighted effect per share. [Micron FY2026 Form 10-K, Products by Business Unit and Note 20](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) · [Micron March 16 HBM4 volume-production release](https://investors.micron.com/news/press-release/2026/Micron-in-High-Volume-Production-of-HBM4-Designed-for-NVIDIA-Vera-Rubin-PCIe-Gen6-SSD-and-SOCAMM2-03-16-2026/default.aspx) · [Kioxia Investor Day 2026, p. 40](https://www.kioxia-holdings.com/content/dam/kioxia-hd/en-jp/ir/library/event/asset/Kioxia_Investor_Day_2026_en_script.pdf#page=40)
- **R3, Netlist payment.** Netlist confirms the October 7 closing, the **$1 million** cash payment for 10 million shares and the five-year schedule for releasing transfer restrictions. The correction belongs in the post-balance-sheet bridge. Recomputing that bridge reduces estimated opening excess assets from **$88.084369 billion to $88.083369 billion**. The weighted effect reproduces at **−$0.00086** per share and moves C’s displayed value from **$761.82 to $761.81**. [Netlist Q3 2026 Form 10-Q, Note 10 and Liquidity and Capital Resources, Securities Purchase Agreements](https://www.sec.gov/Archives/edgar/data/1282631/000110465926125311/nlst-20260926x10q.htm)

## Calculation checks

I rebuilt the five going concerns from the segment, cost and reinvestment drivers. Period 1 includes **3/91** of FY2027 Q1, all of its next three quarters and **89/91** of FY2028 Q1. Each operating balance sheet reconciles. I recalculated annual owner cash, discounted it at each year-end and independently checked terminal investment as \((g/R)\times\mathrm{NOPAT}\). The rate is **9.34%**, the exact sum of the November 30 Treasury 10-year par yield of **4.93%** and Damodaran’s November 1 adjusted-payout premium of **4.41%**. [Micron FY2026 Form 10-K, Note 1, fiscal calendar](https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/mu-20260903.htm) · [U.S. Treasury, November 30 nominal par yield curve, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve) · [Aswath Damodaran, November 1 implied equity risk premium](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

The six probabilities sum to **1.00** exactly and use the prescribed increments. Multiplying the probabilities by the per-share values as printed gives **$802.8021**, which rounds to the same cent as the unrounded model value of **$802.8038679704**. The JSON parses as a bare array with the three required fields and matches the table.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Contract renewal | 0.20 | $1,086.29 |
| B | Platform differentiation | 0.15 | $1,058.02 |
| C | Competitive cycle | 0.45 | $761.81 |
| D | Competitive displacement | 0.15 | $427.22 |
| E | Regional disruption | 0.04 | $498.59 |
| F | Financial restructuring | 0.01 | $0.00 |

**Weighted fair value per share is $802.80.**

## Findings

| ID | Type | Finding and source | Disposition | Effect on weighted value |
|---|---|---|---|---:|

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|

## Sensitivities

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|

```json
[
  {"name": "Contract renewal", "probability": 0.20, "fair_value": 1086.29},
  {"name": "Platform differentiation", "probability": 0.15, "fair_value": 1058.02},
  {"name": "Competitive cycle", "probability": 0.45, "fair_value": 761.81},
  {"name": "Competitive displacement", "probability": 0.15, "fair_value": 427.22},
  {"name": "Regional disruption", "probability": 0.04, "fair_value": 498.59},
  {"name": "Financial restructuring", "probability": 0.01, "fair_value": 0.00}
]
```