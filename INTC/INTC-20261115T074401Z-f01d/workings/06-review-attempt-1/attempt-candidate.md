# Intel Corporation — Review

The final valuation remains **$15.87 per INTC share**. All five outcomes, discounting, terminal values, probabilities, prior change logs, and the final JSON reconcile.

One small error was fixed: the refute-stage checker entered O3’s one-third PP&E impairment in the wrong units. It affected only the operating balance sheet—not owner cash flow, terminal value, or per-share value.

Figures are USD billions unless stated otherwise. `[S]` denotes sourced facts and `[D]` derived amounts. Sources were reopened November 15, 2026 at approximately 03:14 CST.

## Constants and timing

- Valuation date: November 15, 2026.
- Periods end annually on November 15; end-period cash timing is retained.
- Equity hurdle: `r = 0.0956`.
- Discount factors: P1 `1.095600000000`; P2 `1.200339360000`; P10 `2.491840475098`.
- Diluted shares: 5,440 million.
- Excess assets: $52.803 billion.
- Probabilities: `0.18 + 0.32 + 0.25 + 0.20 + 0.05 = 1.000000000000`.

## Applied-finding audit

| Finding | Review result |
|---|---|
| R1 — terminal RONIC | Reproduced. Before the R2 correction, terminal marginal returns were O1 7.606%, O2 16.336%, O3 19.071%, and O4 4.109%. R1 only corrected the displayed calculation and had no value effect. |
| R2 — x86 switching moat | Supported. Intel says its AMD collaboration seeks consistent, compatible implementations and greater customer choice across Intel and AMD products. That evidence supports treating x86 compatibility as ecosystem support rather than Intel-specific customer captivity. The O2 and O3 terminal RONIC caps reproduce effects of −$1.039254 and −$0.968898 per share, respectively; weighted effect −$0.574786. [Intel, “Intel and AMD Form x86 Ecosystem Advisory Group,” lines 43–50](https://www.intel.com/content/www/us/en/newsroom/news/october-2024-intel-news.html). |
| R4 — O5 capex floor | Supported. Intel disclosed $19.6 billion of enforceable capital-expenditure commitments, with a substantial majority due within twelve months. The $9.8 billion lower bound is conservative and leaves reported common value at zero. [Intel 2026 Q3 Form 10-Q, Note 14, p. 24](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). |
| C2 — near-term NCI | Supported. Intel expects approximately $250 million of Q4 2026 NCI and $1.1 billion in each of 2027 and 2028. Day rebasing gives P1 NCI of $1.091758 billion and P2 NCI of $1.100000 billion. [Intel, Q3 2026 Prepared Remarks, p. 6, lines 254–255](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf). |
| C3 — diluted shares | Supported. Intel’s directly applicable Q4 estimate is 5.44 billion fully diluted shares, reflecting a full quarter of shares issued in the August offering. [Intel, Q3 2026 Prepared Remarks, p. 6, lines 256–257](https://d1io3yog0oux5.cloudfront.net/_ae41de1e3c92a2d70014908a6d92f612/intel/db/887/9273/prepared_remarks/Q3%2726_Prepared_Remarks.pdf). The latest 10-Q independently reports 5.315 billion outstanding shares on October 23 and a 63 million Q3 dilutive effect in Note 4. [Intel 2026 Q3 Form 10-Q, cover and Note 4, p. 13](https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm). |

The C2 rebasing reproduces:

`P1 NCI = 0.250 × 41/91 + 1.100 × 324/364 = $1.091758242bn`

`P2 NCI = 1.100 × 40/364 + 1.100 × 324/364 = $1.100000000bn`

## Changed near-term schedules

These are the P1–P2 lines changed by C2. C3 changes only the per-share denominator.

| Outcome | Period ending | Revenue | NCI | NI attributable to common | Owner cash | Discount factor | PV owner cash |
|---|---|---:|---:|---:|---:|---:|---:|
| O1 | 2027-11-15 | 68.000 | 1.091758 | 3.146776 | (9.625855) | 1.095600 | (8.785921) |
| O1 | 2028-11-15 | 75.780 | 1.100000 | 5.650729 | (5.438554) | 1.200339 | (4.530847) |
| O2 | 2027-11-15 | 67.000 | 1.091758 | 2.183176 | (9.256546) | 1.095600 | (8.448837) |
| O2 | 2028-11-15 | 71.655 | 1.100000 | 3.974316 | (4.320081) | 1.200339 | (3.599050) |
| O3 | 2027-11-15 | 63.800 | 1.091758 | 1.129816 | (8.317013) | 1.095600 | (7.591286) |
| O3 | 2028-11-15 | 61.850 | 1.100000 | (1.521615) | (8.261863) | 1.200339 | (6.882939) |
| O4 | 2027-11-15 | 60.700 | 1.091758 | (1.181242) | (14.548505) | 1.095600 | (13.279030) |
| O4 | 2028-11-15 | 59.240 | 1.100000 | (3.415172) | (14.656640) | 1.200339 | (12.210413) |

## Changed terminal schedules

R2 changed only the O2 and O3 terminal reinvestment schedules.

| Outcome | Terminal revenue | NOPAT | Reported net investment | Net investment used | RONIC used | Owner cash | Terminal value | PV terminal |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O2 | 99.890401 | 14.009629 | 2.143989 | 3.663606 | 9.56% | 8.002869 | 113.355085 | 45.490506 |
| O3 | 76.072400 | 10.863139 | 1.424038 | 2.840779 | 9.56% | 5.944512 | 84.199880 | 33.790237 |

For O5, R4 changes P1 gross capex from $9.36 billion to at least $9.80 billion and P1 owner cash from $(7.61) billion to no more than $(8.05) billion. The final unfloored equity value is $(12.975528) billion, or approximately $(2.3852) per share; the common-equity floor therefore remains binding at zero.

## O3 balance-sheet correction

The policy and original model used an impairment equal to one-third of opening PP&E:

`$105,314m / 3 = $35,104.666667m`

The refute checker mistakenly entered `$35.104667m`, a factor-of-1,000 unit transcription. The corrected P2 row is:

| O3 P2 item | Erroneous checker | Corrected |
|---|---:|---:|
| Impairment | $0.035105bn | $35.104667bn |
| Ending PP&E | $120.608395bn | $85.538833bn |
| Ending invested capital | $167.021895bn | $131.952333bn |

The impairment is noncash and was excluded from owner cash in both versions. O3’s DCF and per-share value are unchanged.

## Independent valuation recomputation

| Outcome | Prior final value | Review value | PV explicit owner cash | PV terminal | Equity value | Maximum balance-sheet residual |
|---|---:|---:|---:|---:|---:|---:|
| O1 External scale | $27.842536540 | $27.842536540 | $20.560022bn | $78.100377bn | $151.463399bn | $0.000000 |
| O2 Product engine | $20.339421629 | $20.339421629 | $12.352947bn | $45.490506bn | $110.646454bn | $0.000000 |
| O3 Fab-lite reset | $17.208900333 | $17.208900333 | $7.023181bn | $33.790237bn | $93.616418bn | $0.000000 |
| O4 Capital drag | $0.231596770 | $0.231596770 | $(51.530499)bn | $(0.012615)bn | $1.259886bn | $0.000000 |
| O5 Forced restructuring | $0.000000000 | $0.000000000 | Distress mechanism | None | $(12.975528)bn unfloored | Not applicable |

The exact probability-weighted calculation is:

`Σ(p × V) = $15.868815935920 per share`

Using the cent-rounded values emitted in the JSON gives $15.868500, which also rounds to **$15.87**. The JSON parses successfully, contains exactly five objects and the required three fields, and matches the outcome table.

Existing unresolved limitations remain unchanged: O3’s impairment size is a judgment; O5 lacks a sourced recovery waterfall; and an outcome-specific Arizona SCIP/NCI schedule after 2028 is unavailable. No applied correction was found to lack evidentiary support.

## Final outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | External scale | 0.18 | $27.84 |
| O2 | Product engine | 0.32 | $20.34 |
| O3 | Fab-lite reset | 0.25 | $17.21 |
| O4 | Capital drag | 0.20 | $0.23 |
| O5 | Forced restructuring | 0.05 | $0.00 |

**Weighted fair value: $15.87 per share**

## Ledger

| ID | Type | Finding and evidence | Disposition | Applied | Signed per-share effect |
|---|---|---|---|---|---|
| V1 | Calculation error | The refute checker transcribed O3’s one-third PP&E impairment as $35.104667 million rather than $35,104.666667 million. Correcting it changes P2 ending PP&E from $120.608395bn to $85.538833bn and invested capital from $167.021895bn to $131.952333bn. The original model and report used the correct $35.105bn impairment, and the item is noncash. | Confirmed | Yes | O1 $0.00; O2 $0.00; O3 $0.00; O4 $0.00; O5 $0.00; weighted $0.00. |

```json
[
  {"name": "External scale", "probability": 0.18, "fair_value": 27.84},
  {"name": "Product engine", "probability": 0.32, "fair_value": 20.34},
  {"name": "Fab-lite reset", "probability": 0.25, "fair_value": 17.21},
  {"name": "Capital drag", "probability": 0.20, "fair_value": 0.23},
  {"name": "Forced restructuring", "probability": 0.05, "fair_value": 0.00}
]
```