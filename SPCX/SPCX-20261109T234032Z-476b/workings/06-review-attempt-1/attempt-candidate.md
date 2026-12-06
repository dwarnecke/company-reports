# SPCX review stage

The corrected model recomputes without a valuation error. Final probability-weighted fair value remains **$73.13 per share**.

Review produced:

- One applied disclosure correction: the GPU financing is a binding commitment letter subject to closing, not an executed lease. No modeled amount changed.
- One unresolved limitation left unapplied: full, immediate utilization of the $5.629 billion federal tax-attribute pool is not established. Its maximum weighted downside is **$0.28 per share**.
- No outcome, probability, schedule, terminal value, or reported fair value changed.

All monetary schedule amounts below are USD billions except per-share values. Sourced facts are identified as such; calculations are derived amounts; the tax-utilization concern is a judgment based on the filing’s stated limitations. Primary documents were reopened November 9, 2026 at 19:08 Central Time.

## Recalculation basis

Valuation date: **November 9, 2026**.

The common equity hurdle recomputes as:

\[
r=0.0488+0.0441=0.0929
\]

The 4.88% nominal ten-year Treasury yield is the November 9 observation in Treasury’s Daily Treasury Par Yield Curve Rates. Damodaran’s November 1 update reports a 4.41% trailing-twelve-month adjusted-payout implied ERP. These are sourced facts; 9.29% is derived. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 9 row, line 783](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran Online, Equity Risk Premiums, November 1 update, line 13](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

Other re-entered constants:

| Input | Amount |
|---|---:|
| Diluted shares | 14.231063709 billion |
| Excess assets | $67.378 billion |
| Opening debt | $38.844 billion |
| Opening invested capital | $148.234 billion |
| Debt share, `L` | 26.20451448% |
| Federal tax rate | 21.00% |

Discount factors were rebuilt by repeated decimal multiplication. The arithmetic test was `10 / 4 = 2.5`.

## Touched baseline

The finance-lease repayments omitted from the original TTM bridge were $295 million in FY2025, $270 million in nine-month 2026, and $213 million in nine-month 2025. The filings report these as financing cash outflows or principal repayments. [SpaceX final prospectus, audited cash-flow statement and Note 11, pp. F-9 and finance-lease table, especially lines 22715–22720](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SpaceX Q3 2026 Form 10-Q, cash-flow statement p. 9, lines 436–439](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

Derived calculation:

| Component | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Debt proceeds less ordinary repayments and finance-lease repayments | 8.902 | 11.719 | 4.720 | **15.901** |

\[
\begin{aligned}
\text{Owner cash}={}&-3.431+10.851-54.960\\
&-(-2.009)-0.866+15.901\\
={}&\mathbf{-30.496}
\end{aligned}
\]

The baseline therefore reproduces R1 exactly. It remains diagnostic and does not enter the DCF.

## Outcome-value recomputation

Every outcome touched by Refute was independently rebuilt from its segment drivers, interest path, taxes, reinvestment, financing, repeated discount factors, terminal value, excess assets, and diluted shares.

| Outcome | Refute value | Review value | Difference | Review unfloored value |
|---|---:|---:|---:|---:|
| O1 Orbital platform | $168.44165537 | $168.44165537 | Less than $0.00000001 | $168.44165537 |
| O2 Terrestrial platform | $87.86189060 | $87.86189060 | Less than $0.00000001 | $87.86189060 |
| O3 Connectivity core | $39.62197225 | $39.62197225 | Less than $0.00000001 | $39.62197225 |
| O4 Capital trap | $0.00000000 | $0.00000000 | $0.00000000 | $(16.45597456) |
| O5 Restructuring | $0.00000000 | $0.00000000 | $0.00000000 | $(13.70741993) |

Maximum invested-capital identity error was zero. Maximum debt identity error was below $0.00000000000000000001 billion and is decimal representation noise.

## Reprinted changed schedules

Owner cash in each row equals:

\[
\text{net income}-\text{net investment}+\text{net borrowing}.
\]

### O1 Orbital platform

| P | End date | Revenue | Net income | Net investment | Net borrowing | Owner cash | Present value |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 165.500 | 19.978 | 119.000 | 36.000 | (63.022) | (57.665) |
| 2 | 2028-11-09 | 253.000 | 34.135 | 163.500 | 42.844 | (86.520) | (72.436) |
| 3 | 2029-11-09 | 370.000 | 46.471 | 158.700 | 41.587 | (70.642) | (54.116) |
| 4 | 2030-11-09 | 560.000 | 72.558 | 166.900 | 43.735 | (50.607) | (35.472) |
| 5 | 2031-11-09 | 760.000 | 112.704 | 137.000 | 35.900 | 11.604 | 7.442 |
| 6 | 2032-11-09 | 850.000 | 158.891 | 100.900 | 26.440 | 84.431 | 49.547 |
| 7 | 2033-11-09 | 1,050.000 | 212.047 | 82.000 | 21.488 | 151.534 | 81.367 |
| 8 | 2034-11-09 | 1,280.000 | 291.157 | 72.300 | 18.946 | 237.803 | 116.835 |
| 9 | 2035-11-09 | 1,475.000 | 351.003 | 81.700 | 21.409 | 290.712 | 130.689 |
| 10 | 2036-11-09 | 1,545.000 | 385.316 | 100.750 | 26.401 | 310.967 | 127.911 |

### O2 Terrestrial platform

| P | End date | Revenue | Net income | Net investment | Net borrowing | Owner cash | Present value |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 165.500 | 19.978 | 119.000 | 36.000 | (63.022) | (57.665) |
| 2 | 2028-11-09 | 251.000 | 33.654 | 138.700 | 36.346 | (68.701) | (57.518) |
| 3 | 2029-11-09 | 315.000 | 47.732 | 109.100 | 28.589 | (32.779) | (25.110) |
| 4 | 2030-11-09 | 410.000 | 74.405 | 88.950 | 23.309 | 8.764 | 6.143 |
| 5 | 2031-11-09 | 500.000 | 101.948 | 60.900 | 15.959 | 57.007 | 36.562 |
| 6 | 2032-11-09 | 585.000 | 128.888 | 40.850 | 10.705 | 98.742 | 57.946 |
| 7 | 2033-11-09 | 660.000 | 155.287 | 42.750 | 11.202 | 123.739 | 66.442 |
| 8 | 2034-11-09 | 725.000 | 174.876 | 50.650 | 13.273 | 137.498 | 67.555 |
| 9 | 2035-11-09 | 770.000 | 180.430 | 58.450 | 15.317 | 137.296 | 61.721 |
| 10 | 2036-11-09 | 810.000 | 185.443 | 67.400 | 17.662 | 135.705 | 55.820 |

### O3 Connectivity core

| P | End date | Revenue | Net income | Net investment | Net borrowing | Owner cash | Present value |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 110.000 | 6.978 | 70.000 | 36.000 | (27.022) | (24.725) |
| 2 | 2028-11-09 | 140.000 | 6.795 | 72.500 | 18.998 | (46.707) | (39.104) |
| 3 | 2029-11-09 | 170.000 | 15.847 | 30.500 | 7.992 | (6.661) | (5.103) |
| 4 | 2030-11-09 | 205.000 | 24.787 | 15.350 | 4.022 | 13.459 | 9.434 |
| 5 | 2031-11-09 | 240.000 | 36.756 | 6.350 | 1.664 | 32.070 | 20.568 |
| 6 | 2032-11-09 | 275.000 | 49.465 | 0.350 | 0.092 | 49.207 | 28.876 |
| 7 | 2033-11-09 | 305.000 | 60.108 | 0.300 | 0.079 | 59.886 | 32.156 |
| 8 | 2034-11-09 | 330.000 | 68.059 | 6.250 | 1.638 | 63.447 | 31.172 |
| 9 | 2035-11-09 | 347.000 | 70.959 | 13.170 | 3.451 | 61.240 | 27.530 |
| 10 | 2036-11-09 | 364.000 | 75.382 | 27.170 | 7.120 | 55.332 | 22.760 |

### O4 Capital trap

| P | End date | Revenue | Net income | Net investment | Net borrowing | Owner cash | Present value |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 130.000 | 11.328 | 135.000 | 36.000 | (87.672) | (80.220) |
| 2 | 2028-11-09 | 190.000 | 17.701 | 139.000 | 36.424 | (84.874) | (71.058) |
| 3 | 2029-11-09 | 245.000 | 12.958 | 94.500 | 24.763 | (56.779) | (43.496) |
| 4 | 2030-11-09 | 290.000 | 10.127 | 72.450 | 18.985 | (43.337) | (30.377) |
| 5 | 2031-11-09 | 325.000 | 7.501 | 52.350 | 13.718 | (31.131) | (19.966) |
| 6 | 2032-11-09 | 350.000 | 4.086 | 35.250 | 9.237 | (21.927) | (12.868) |
| 7 | 2033-11-09 | 365.000 | 1.488 | 17.150 | 4.494 | (11.168) | (5.997) |
| 8 | 2034-11-09 | 375.000 | (0.814) | 8.100 | 2.123 | (6.791) | (3.336) |
| 9 | 2035-11-09 | 382.000 | (3.875) | 4.070 | 1.067 | (6.879) | (3.092) |
| 10 | 2036-11-09 | 387.000 | (4.367) | 3.050 | 0.799 | (6.617) | (2.722) |

### O5 Restructuring

| P | End date | Revenue | Net income | Net investment | Net borrowing | Owner cash | Present value |
|---:|---|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-09 | 119.000 | (3.522) | 146.000 | 38.259 | (111.264) | (101.806) |
| 2 | 2028-11-09 | 153.520 | (25.325) | 137.500 | 36.031 | (126.794) | (106.155) |
| 3 | 2029-11-09 | 59.500 | (26.114) | 61.000 | 15.985 | (71.129) | (54.489) |

The qualifying restructuring occurs in P3. P4–P10 common-equity receipts and terminal recovery remain zero.

## Terminal and valuation check

| Outcome | Terminal revenue | Margin | RONIC | Net investment | Owner cash | Terminal value | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | 1,602.165 | 32.8608% | 9.29% | 165.653 | 276.639 | 4,948.819 | 2,035.623 |
| O2 | 839.970 | 30.7086% | 9.29% | 81.159 | 131.971 | 2,360.836 | 971.094 |
| O3 | 377.468 | 28.1044% | 9.29% | 33.379 | 53.397 | 955.230 | 392.920 |
| O4 | 390.870 | 3.0879% | 5.00% | 1.907 | (5.730) | (69.122) | (28.432) |
| O5 | — | — | — | — | — | Zero recovery | — |

| Outcome | PV explicit | PV terminal | Excess assets | Unfloored equity | Unfloored/share | Reported/share |
|---|---:|---:|---:|---:|---:|---:|
| O1 | 294.103 | 2,035.623 | 67.378 | 2,397.104 | $168.44165537 | **$168.44** |
| O2 | 211.896 | 971.094 | 67.378 | 1,250.368 | $87.86189060 | **$87.86** |
| O3 | 103.565 | 392.920 | 67.378 | 563.863 | $39.62197225 | **$39.62** |
| O4 | (273.132) | (28.432) | 67.378 | (234.186) | $(16.45597456) | **$0.00** |
| O5 | (262.449) | — | 67.378 | (195.071) | $(13.70741993) | **$0.00** |

## Applied-change audit

| Finding | Reproduced effect | Primary-evidence review |
|---|---|---|
| R1 finance-lease repayments | TTM net borrowing $15.901bn; owner cash $(30.496)bn | Confirmed by the audited prospectus and Q3 cash-flow statements. |
| R2 federal tax attributes | O1 +$0.3506; O2 +$0.3506; O3 +$0.3266; O4 +$0.3442 unfloored; weighted +$0.2778 | The $9.728bn federal NOL and $3.586bn credits are reported facts, but full and immediate utilization is not established; see V2. |
| R3 terminal moat scope | O1 −$21.2651; O3 −$1.9799; weighted −$4.3425 | Confirmed. The filing says orbital AI has never been operated, full reusability is needed for compelling economics, and profitability may never occur. [SpaceX Australian prospectus supplement, §§1.1–1.2, lines 1044–1080](https://www.sec.gov/Archives/edgar/data/1181412/000162828026040610/spacexfwp.htm). |
| R4 capacity ramp | O1 +$0.2465; O2 +$0.3371; weighted +$0.1691 | Partly confirmed. Management stated 2.5–3 GW at 2026 year-end and an incremental 10 GW during 2027. The 7-GW and 13-GW averages remain disclosed judgments. [SpaceX Q3 2026 webcast transcript, p. 2, lines 87–99](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf). |
| R5 GPU financing | O1 +$0.0999; O2 +$0.0999; O3 +$0.3650; O4 +$0.0180 unfloored; weighted +$0.1498 | The amount and quarterly-payment structure are confirmed, but the instrument is a binding commitment letter subject to closing, not an executed lease. Wording corrected in V1. [SpaceX October 24, 2026 Form 8-K, Item 8.01, lines 91–101](https://www.sec.gov/Archives/edgar/data/1181412/000110465926118614/tm2628247d1_8k.htm). |
| R6 adverse financing rates | O4 −$2.8215 unfloored; O5 −$0.3895 unfloored; reported and weighted effects zero | Confirmed as adverse-path judgments. The 10-Q reports prior 9.5% and 12.5% subsidiary borrowing, a $5bn revolver, and the 2026 default waiver. [SpaceX Q3 2026 Form 10-Q, Note 9, lines 870–919](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm). |
| R7 P7-ratio sensitivity | O1 $146.4856→$145.5393; O2 $100.3720→$100.1221; O3 $50.0641→$49.9738; O4 −$0.0314 unfloored | Reproduced. Base values remain unchanged. |
| R8 terminal-value shares | Original O1 89.2285%; O2 83.0191%; O3 83.0112% | Reproduced. Corrected-model shares are 87.3761%, 82.0881%, and 79.1403%. |
| R9 ARR topic | No valuation effect | Confirmed. Management stated $500bn–$1tn end-2027 ARR and immediately characterized the statement as a “crazy note”; no GAAP bridge was supplied. [SpaceX Q3 2026 webcast transcript, pp. 2–3, lines 112–117](https://s21.q4cdn.com/184289198/files/content_files/SpaceX-Third-Quarter-2026-Webcast-Transcript.pdf). |

The Compare stage adopted no changes.

### Change-log completeness

| Outcome | Original model | Final model | Findings recorded in Refute |
|---|---:|---:|---|
| O1 | $189.01 | $168.44 | R2, R3, R4, R5 |
| O2 | $87.07 | $87.86 | R2, R4, R5 |
| O3 | $40.91 | $39.62 | R2, R3, R5 |
| O4 | $0.00 | $0.00; unfloored $(14.00)→$(16.46) | R2, R5, R6 |
| O5 | $0.00 | $0.00; unfloored $(13.32)→$(13.71) | R6 |

Every changed or touched outcome therefore appears in the existing change log with before-and-after values.

## Tax-attribute limitation left unresolved

The model uses a federal benefit pool of:

\[
9.728\times21\%+3.586=\$5.62888\text{ billion}.
\]

The amounts are sourced facts, but the filing also says:

- most U.S. deferred tax assets were subject to a full valuation allowance at year-end 2025;
- ownership-change and other restrictions may limit utilization; and
- the timing and amount of any valuation-allowance release depend on actual results and ongoing evidence.

[SpaceX final prospectus, Note 16, pp. F-52–F-53, lines 23736–23806](https://www.sec.gov/Archives/edgar/data/1181412/000162828026042639/spaceexplorationtechnologi.htm); [SpaceX Q3 2026 Form 10-Q, MD&A p. 45, lines 1956–1959](https://www.sec.gov/Archives/edgar/data/1181412/000162828026066880/spcx-20260930.htm).

This does not prove the pool is unusable: O1–O4 forecast substantial taxable income. It does mean full use in P1–P2 is not established. Review rules do not permit replacing it with an unsupported alternative, so the model is unchanged and the no-utilization case is reported only as a per-finding downside bound in V2.

## Partition and JSON checks

The partition remains mutually exclusive and exhaustive:

1. Test O5 restructuring first at every period end.
2. If O5 fails, test O1 orbital platform.
3. If O1 fails, test O2 terrestrial platform.
4. If O2 fails, test O3 connectivity core.
5. Assign every remaining solvent future to O4 capital trap.

O1’s representative schedule may also meet later terrestrial conditions, but the ordering assigns it only to O1. Cross-cutting shocks follow their actual operating and financing consequences. O4 captures every solvent residual and O5 captures every qualifying restructuring; therefore no future is unassigned.

Probability sum:

\[
0.18+0.37+0.26+0.15+0.04=1.000000000000.
\]

The final JSON was serialized and parsed. It contains five unique IDs; probabilities and fair values are numeric; its probability sum is one; and every ID, name, probability, and cent-rounded fair value matches the outcome table.

The reproducible review calculation is [06-review-final.ps1](C:/Users/Dylan/projects/company-reports/SPCX/SPCX-20261109T234032Z-476b/workings/06-review-final.ps1:1), SHA-256 `3F7F249467414A231890ADED4FAD442D74FAE1302D1E2B813E410055DAACE03F`.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Orbital platform | 18% | **$168.44** |
| O2 | Terrestrial platform | 37% | **$87.86** |
| O3 | Connectivity core | 26% | **$39.62** |
| O4 | Capital trap | 15% | **$0.00** |
| O5 | Restructuring | 4% | **$0.00** |

**Weighted fair value: $73.13**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Assumption | R5 described a “signed GPU finance lease,” but the October 24 Form 8-K, Item 8.01, lines 92–101 reports a binding commitment letter for a master lease still subject to closing conditions and warns that it may not close. Correct the description; the disclosed amount, payment structure, and representative-path estimate remain unchanged. | Confirmed | Yes | O1–O5 and weighted value **$0.00**; disclosure correction |
| V2 | Assumption | R2 uses the entire $5.62888bn federal tax-attribute pool immediately, while the final prospectus, Note 16, pp. F-52–F-53 states that most U.S. deferred tax assets carried a full valuation allowance and utilization may be limited by ownership changes and other restrictions; the Q3 MD&A says timing and amount remain contingent. The usable amount and timing cannot be computed from the disclosed information, so the assumption is left unchanged. | Unresolved | No | If none is usable: O1 **−$0.35**, O2 **−$0.35**, O3 **−$0.33**, O4 **$0.00 reported / −$0.34 unfloored**, O5 **$0.00**; weighted **−$0.28 bound** |

```json
[
  {
    "id": "O1",
    "name": "Orbital platform",
    "description": "Full-stack reuse and paid orbital compute create an integrated orbital, connectivity, and terrestrial platform with positive capital cash by P10.",
    "probability": 0.18,
    "fair_value": 168.44
  },
  {
    "id": "O2",
    "name": "Terrestrial platform",
    "description": "Orbital compute remains immaterial while diversified terrestrial compute and Connectivity mature into positive owner cash.",
    "probability": 0.37,
    "fair_value": 87.86
  },
  {
    "id": "O3",
    "name": "Connectivity core",
    "description": "SI is curtailed or funded internally, leaving Connectivity and Space to generate the company's positive capital cash.",
    "probability": 0.26,
    "fair_value": 39.62
  },
  {
    "id": "O4",
    "name": "Capital trap",
    "description": "Continued heavy investment fails to earn durable returns, but asset monetization and financing keep the company solvent through P10.",
    "probability": 0.15,
    "fair_value": 0.00
  },
  {
    "id": "O5",
    "name": "Restructuring",
    "description": "Investment and commitments exhaust funding, causing a qualifying restructuring with no modeled recovery for current common equity.",
    "probability": 0.04,
    "fair_value": 0.00
  }
]
```