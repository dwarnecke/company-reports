# NVIDIA Corporation — Review stage

The final review found no model, transcription, probability, change-log, or JSON error requiring correction. All five outcomes independently reproduce the Refute-stage values; Compare added no outcome or valuation change. Because no schedule changed, no schedules are reprinted.

Labels: SF = sourced fact; D = derived amount; J = judgment. Monetary amounts are USD billions unless stated otherwise.

## Recalculation

The review rebuilt segment revenue from the stated drivers, every annual owner-cash bridge, repeated-decimal discount factors, terminal owner cash, terminal value, operating balance sheets, and per-share values. The valuation date remains November 12, 2026; Period 1 ends November 12, 2027, and Period 10 ends November 12, 2036.

| Outcome | Earlier final value | Recomputed exact value D | PV explicit D | PV terminal D | Terminal owner cash D | Difference at cents |
|---|---:|---:|---:|---:|---:|---:|
| O1 | $351.92 | $351.92132368 | $3,165.927 | $5,296.340 | $723.878 | $0.00 |
| O2 | 155.04 | 155.04142732 | 1,689.356 | 2,009.403 | 299.557 | 0.00 |
| O3 | 55.82 | 55.82275029 | 776.427 | 521.736 | 84.250 | 0.00 |
| O4 | 10.58 | 10.57925323 | 65.276 | 138.220 | 24.034 | 0.00 |
| O5 | 37.54 | 37.54473951 | 423.283 | 432.643 | 69.863 | 0.00 |

All revenue and owner-cash bridge differences were zero. The largest balance-sheet residual was \(10^{-23}\) million, immaterial decimal operation-order noise.

## Applied-finding review

### R1 — Working-capital correction upheld

The filed operating-NWC history was independently re-derived:

| Period | Operating NWC SF/D | Revenue SF | NWC/revenue D |
|---|---:|---:|---:|
| FY2022 | $3.286 | $26.914 | 12.2093% |
| FY2023 | 4.464 | 26.974 | 16.5493% |
| FY2024 | 8.980 | 60.922 | 14.7402% |
| FY2025 | 18.869 | 130.497 | 14.4593% |
| FY2026 | 31.885 | 215.938 | 14.7658% |
| July 2026 / TTM revenue | 56.024 | 302.970 | 18.4916% |

The balance-sheet inputs agree with NVIDIA’s filed statements. The July filing also reports extended payment terms for certain large purchases, supporting the objection to an otherwise unsupported fade to 7%–8%. Applying the five-year minimum of 12.2093% remains a conservative J, not a claim that this is the uniquely correct future ratio. Sources: NVIDIA [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), consolidated statements pp. 52–53; [FY2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581025000023/nvda-20250126.htm), pp. 53–54; [FY2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581024000029/nvda-20240128.htm), pp. 51–52; [FY2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581023000017/nvda-20230129.htm), pp. 55–56; and [July 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), balance sheet p. 5 and MD&A pp. 31–32. Retrieved November 12, 2026, 19:56 CST.

R1’s exact weighted effect reproduces as \(-$1.36429153\) per share, or **-$1.36**:

| Outcome | Before | After | Recomputed effect |
|---|---:|---:|---:|
| O1 | $354.74480379 | $351.92132368 | -$2.82 |
| O2 | 156.15213612 | 155.04142732 | -1.11 |
| O3 | 56.41204341 | 55.82275029 | -0.59 |
| O4 | 10.92425499 | 10.57925323 | -0.35 |
| O5 | 37.96122659 | 37.54473951 | -0.42 |

All five changed outcomes appear separately in Refute’s change log.

### R2 — Target characterization upheld

Management described approximately 70% growth as a preliminary expectation for the complete FY2028, not the model’s November-to-November Period 1 and not a signed contract. Relabeling the $615.542 billion comparator as a model illustration is therefore supported. It changes no driver or value. Source: NVIDIA, [corrected Q2 FY2027 earnings-call transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf), prepared remarks and outlook, pp. 6–13. Retrieved November 12, 2026, 19:56 CST.

### C7 — Repurchase topic upheld

NVIDIA’s announcement confirms an additional $150 billion authorization, a $235 billion remaining program, and expected execution through FY2028. Adding the previously omitted capital-allocation topic therefore satisfies the change rule. The $0 valuation effect is correct because the model’s required convention holds diluted shares constant and allows no buyback accretion; an authorization alone also does not establish execution price, timing, or shares retired. Source: NVIDIA, [“NVIDIA Announces a $150 Billion Share Repurchase Authorization Increase”](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-a-150-Billion-Share-Repurchase-Authorization-Increase/default.aspx), September 28, 2026, news summary and first paragraph. Retrieved November 12, 2026, 19:56 CST.

## Final integrity checks

- Probability sum: **1.0000000000**, within the required \(10^{-9}\).
- Exact probability-weighted value: **$168.0186375546** per share.
- Weighted value using displayed cent-rounded outcome values: **$168.0170**, also rounding to **$168.02**.
- R1, R2, and C7 change-log entries are present and reproduce.
- The final JSON parses as five objects, contains exactly `name`, `probability`, and `fair_value`, and matches the table.

Calculations: [06-review-verify.ps1](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261113T000658Z-8f7d/workings/06-review-verify.ps1) and [output](C:/Users/Dylan/projects/company-reports/NVDA/NVDA-20261113T000658Z-8f7d/workings/06-review-verify-output.txt).

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Expansion | 28% | $351.92 |
| O2 | Merchant Leadership | 35% | $155.04 |
| O3 | Custom Migration | 22% | $55.82 |
| O4 | Capital Unwind | 10% | $10.58 |
| O5 | Succession Breakdown | 5% | $37.54 |

**Weighted fair value: $168.02 per share**

**Ledger:** No rows. No error required correction, and no larger unsupported problem was left unchanged.

```json
[
  {"name": "Platform Expansion", "probability": 0.28, "fair_value": 351.92},
  {"name": "Merchant Leadership", "probability": 0.35, "fair_value": 155.04},
  {"name": "Custom Migration", "probability": 0.22, "fair_value": 55.82},
  {"name": "Capital Unwind", "probability": 0.1, "fair_value": 10.58},
  {"name": "Succession Breakdown", "probability": 0.05, "fair_value": 37.54}
]
```