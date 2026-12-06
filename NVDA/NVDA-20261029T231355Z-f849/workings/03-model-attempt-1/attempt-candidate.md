# NVDA model stage

**Valuation date:** October 29, 2026  
**Security:** NVIDIA Corporation common stock, $0.001 par value, ticker NVDA, Nasdaq Global Select Market  
**Units:** USD millions except per-share values, ratios and driver indices  
**Evidence labels:** **Fact** = reported; **Derived** = calculated from cited facts; **Judgment** = model assumption.

The probability-weighted scenario value is **$160.98 per share**. This is not a statistical expectation or a market-price target.

| ID | Representative value | Weighted contribution |
|---|---:|---:|
| O1 Platform Compounding | $278.57 | $103.07 |
| O2 Workload Bifurcation | $150.18 | $46.56 |
| O3 Open Compute | $49.33 | $7.89 |
| O4 Demand Retrenchment | $23.04 | $3.46 |
| O5 Corporate Restructuring | $0.00 | $0.00 |
| **Scenario value** |  | **$160.98** |

## Findings and model conflicts

- **O1-O3 P1 growth exceeds the Weigh ranges.** P1 growth versus the July-2026 TTM baseline is 101.3%, 88.1% and 65.0%, respectively, versus Weigh ranges of 50%-70%, 40%-65% and 30%-55%. This is a timing finding: P1 is October 30, 2026–October 29, 2027, approximately the remaining Q4 FY2027 plus Q1-Q3 FY2028, while the TTM baseline ends July 26, 2026. Management’s preliminary FY2028 growth statement is approximately 70%. The outcomes and probabilities remain unchanged.
- O4’s P3 owner-cash margin is **negative 15.0%**, and its P10 owner-cash margin is **8.8%**, consistent with Weigh.
- O3’s former CUDA excess returns disappear: terminal implied RONIC is **9.16%** and balance-sheet RONIC **9.04%**, approximately equal to or below `r = 9.18%`.
- O5 produces an unfloored present common deficit of **$67.19 billion**; limited liability therefore binds and reported common value is zero.
- No market quote, analyst estimate, price target or reverse DCF entered any forecast.

## Calculation audit and conventions

The reproducible decimal calculation is in [model-calcs.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NVDA-20261029T231355Z-f849/model-calcs.ps1).

```text
Known test: 100 / 1.10 = 90.90909090909090909090909091
Probability sum = 1.00
Non-zero balance checks = 0
Scenario value = 160.97680924954838374477949858 per share
```

For each going concern:

```text
Owner cash = net income attributable to common
           + D&A
           - capex
           - working-capital investment
           - other identified reinvestment

TV10 = OwnerCash11 / (r - g)

Equity value = PV(P1:P10 owner cash) + PV(TV10) + 96,892 excess assets
Per-share value = Equity value / 24,242 shares
```

SBC remains an expense and is not added back. Income on the separately valued excess assets—including interest income and equity-security gains—is removed. Debt remains $33,366 with zero net borrowing and sustainable refinancing. Positive owner cash is conceptually distributed; owners fund negative cash at `r` without dilution. Minimum operating cash stays at $15,000.

## Period 1 bridge

P1 begins after the valuation date. The current-quarter component below is therefore only the part of Q4 FY2027 after October 29, not an already completed receipt.

| Outcome | Remaining Q4 FY27 | Q1 FY28 | Q2 FY28 | Q3 FY28 | P1 revenue |
|---|---:|---:|---:|---:|---:|
| O1 | 125,000 | 145,000 | 160,000 | 180,000 | **610,000** |
| O2 | 120,000 | 135,000 | 150,000 | 165,000 | **570,000** |
| O3 | 115,000 | 120,000 | 125,000 | 140,000 | **500,000** |
| O4 | 110,000 | 110,000 | 115,000 | 125,000 | **460,000** |

The latest-quarter comparison is Q2 FY2027. **Derived:** annualized revenue is `96,221 × 4 = 384,884`; capex is `(4,434 H1 - 1,757 Q1) × 4 = 10,708`; D&A is `(2,124 H1 - 997 Q1) × 4 = 4,508`. Q2 gross margin was 75.0% and its effective tax rate was 16.5%. [NVIDIA Q2 FY2027 10-Q, statements pp. 3 and 8, tax Note 11](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm); [NVIDIA Q1 FY2027 10-Q, cash-flow statement p. 7](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000052/nvda-20260426.htm).

| Outcome/line | Model P1 | Formal guidance | Latest-quarter annualized run rate | P1 target or signed contract |
|---|---:|---|---:|---|
| O1 revenue | 610,000 | Q3: 108,000 ±2%; 432,000 annualized | 384,884 | Preliminary FY2028 growth ~70%; AWS two million GPUs through Q2 FY2029 |
| O1 gross margin | 72.0% | Q3 74.0% ±0.5 pp | 75.0% | Q4 FY27 71%-72%; FY2028 72%-73% |
| O1 capex | 21,350 | None | 10,708 | None |
| O1 D&A | 7,320 | None | 4,508 | None |
| O1 tax rate | 17.0% | FY2027 16%-18% | 16.5% | None |
| O2 revenue | 570,000 | Same | 384,884 | Same contracts, with custom-silicon substitution |
| O2 gross margin | 71.0% | Same | 75.0% | Same near-term target |
| O2 capex | 19,950 | None | 10,708 | None |
| O2 D&A | 6,840 | None | 4,508 | None |
| O2 tax rate | 17.0% | 16%-18% | 16.5% | None |
| O3 revenue | 500,000 | Same | 384,884 | Existing deployments arrive before broad portability |
| O3 gross margin | 69.0% | Same | 75.0% | No separate target |
| O3 capex | 16,000 | None | 10,708 | None |
| O3 D&A | 6,000 | None | 4,508 | None |
| O3 tax rate | 17.0% | 16%-18% | 16.5% | None |
| O4 revenue | 460,000 | Same | 384,884 | Committed early deployments precede cancellations |
| O4 gross margin | 68.0% | Same | 75.0% | No separate target |
| O4 capex | 13,800 | None | 10,708 | None |
| O4 D&A | 5,520 | None | 4,508 | None |
| O4 tax rate | 17.0% | 16%-18% | 16.5% | None |

All P1 revenue estimates are more than 2% above the annualized Q3 guidance midpoint and more than 10% from Q2’s run rate. O1 is justified by the preliminary FY2028 target, supply-constrained demand, Rubin production and the AWS commitment. O2-O3 retain the same delivery base but impose progressively earlier substitution and pricing loss. O4 assumes already committed equipment arrives before the demand failure appears in P2. Capex and D&A exceed the latest-quarter annualized amounts because revenue and the deployed asset base expand; their revenue ratios remain within or near the filed historical ranges.

Management’s formal guidance and FY2028 statements are in [NVIDIA’s Q2 FY2027 release, “Outlook”](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/) and [Q2 FY2027 call transcript, pp. 2 and 6-9](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf).

Cash generated or spent from July 27 through October 29, 2026 is already elapsed and is not a future receipt. Because no later balance sheet was filed, the model retains the July 26 operating balances and does not invent an interim cash increase. This leaves the opening balance and $96,892 excess-asset amount stale by approximately three months.

## Revenue drivers

NVIDIA does not disclose accelerator unit volumes or comparable system ASPs. Accordingly, the model uses disclosed segment revenue and normalized volume and price/mix indices rather than inventing physical units.

```text
Compute revenue = 275,409 TTM Compute revenue × volume index × price/mix index
Graphics revenue = 27,561 TTM Graphics revenue × normalized demand index
```

The Compute price/mix index includes accelerator pricing, networking/system content and product mix. Graphics price/mix is held at 1.0, making its demand index equal to forecast revenue divided by $27,561.

| Outcome | Compute price/mix index, P1→P10 | Compute volume index, P1→P10 | Graphics demand index, P1→P10 |
|---|---|---|---|
| O1 | 1.15, 1.18, 1.18, 1.16, 1.14, 1.12, 1.10, 1.08, 1.07, 1.06 | 1.831, 2.422, 2.936, 3.384, 3.816, 4.166, 4.496, 4.771, 4.992, 5.285 | 1.088, 1.197, 1.306, 1.415, 1.524, 1.633, 1.742, 1.850, 1.959, 2.068 |
| O2 | 1.12, 1.10, 1.06, 1.02, 0.98, 0.95, 0.92, 0.90, 0.88, 0.86 | 1.751, 2.139, 2.487, 2.862, 3.286, 3.612, 3.919, 4.180, 4.452, 4.779 | 1.088, 1.161, 1.234, 1.306, 1.379, 1.451, 1.524, 1.596, 1.669, 1.742 |
| O3 | 1.08, 1.00, 0.90, 0.82, 0.75, 0.70, 0.68, 0.66, 0.65, 0.64 | 1.580, 1.776, 1.888, 2.112, 2.401, 2.671, 2.851, 3.042, 3.195, 3.353 | 1.088, 1.125, 1.161, 1.197, 1.234, 1.270, 1.306, 1.342, 1.379, 1.415 |
| O4 | 1.05, 0.85, 0.70, 0.68, 0.70, 0.72, 0.73, 0.74, 0.75, 0.76 | 1.487, 1.375, 1.318, 1.458, 1.567, 1.619, 1.691, 1.762, 1.820, 1.868 | 1.088, 1.016, 0.943, 0.980, 1.016, 1.052, 1.088, 1.125, 1.161, 1.197 |

These are judgments. The filed Q2 segment facts are Compute & Networking revenue of $88,299 and Graphics revenue of $7,922. [NVIDIA Q2 FY2027 10-Q, Note 13 and MD&A pp. 21-23 and 28](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

## Assumption register

| Assumption | Definition and value | Outcomes | Evidence and uncertainty |
|---|---|---|---|
| Revenue and segments | Annual Compute and Graphics schedules below | O1-O4 | **Judgment** from the driver indices; unit/ASP disclosure is missing |
| Gross margin | O1 72.0%→66.0%; O2 71.0%→58.0%; O3 69.0%→46.5%; O4 68.0%, trough 42.0%, then 53.0% | O1-O4 | Historical gross margins ranged 56.93%-74.99% in FY2022-FY2026; Q2 FY2027 was 75.0% |
| R&D/SG&A | Total opex ratios: O1 9%→18%; O2 10%→24%; O3 11%→30%; O4 14%→38%; split 84% R&D/16% SG&A | O1-O4 | Q2 R&D $7,054 and SG&A $1,354; long-run levels are judgments |
| SBC | Memo expense embedded in costs; O1 2.2%→1.1%, O2 2.3%→1.4%, O3 2.4%→1.6%, O4 2.5%, peaks 3.0%, then 1.8% | O1-O4 | TTM SBC/revenue 2.39%; not added back |
| Interest | $1,170 annually; no excess-asset income | O1-O4 | **Judgment:** approximately 3.5% of $33,366 debt; Q2 annualized expense was $908 after the June issuance had only partial-quarter effect |
| Tax | O1 17%-18%; O2-O4 generally 17%-19%; O4 P3 applies a 15% benefit to its loss | O1-O4 | Q2 actual 16.5%; FY2027 guidance 16%-18%; later rates are judgments |
| Capex | O1 3.5%→3.0%; O2 3.5%→2.6%; O3 3.2%→2.0%; O4 3.0%, trough 2.0%, then 3.2% | O1-O4 | FY2022-FY2026 range 1.75%-6.80%; Q2 annualized ratio 2.78% |
| D&A | O1 1.2%→2.4%; O2 1.2%→2.3%; O3 1.2%→2.3%; O4 1.2%→3.0% | O1-O4 | FY2022-FY2026 range 1.32%-5.72%; PP&E rolls from $14,285 |
| Working capital | Opening NWC $56,024; forecast NWC/revenue O1 18%→12%; O2 18%→11.5%; O3 18%→10.5%; O4 18%→12% | O1-O4 | Opening ratio 18.49%; TTM cash-flow investment was 13.45% of revenue due to rapid growth and extended terms |
| Other reinvestment | O1 4.0%→3.8%; O2 4.0%→3.0%; O3 3.5%→3.65%; O4 5%, 12%, 10%, 4%, then 2.5% | O1-O4 | Judgmental organic ecosystem, software, capacity and commitment allowance; timing of disclosed commitments is not sufficiently granular |
| O4 special charges | $50,000, $57,000, $20,000 and $10,000 in P2-P5 | O4 | Cash loss judgment for guarantee, credit, inventory and capacity claims; separate from continuing capacity reinvestment |
| Debt and shares | Debt $33,366; shares 24,242, both constant | All | Research baseline; no borrowing, buyback accretion or dilution |
| Terminal growth | O1 3.0%; O2-O4 2.5% | O1-O4 | Judgment; P10 growth is within 1.9 points of `g` |
| Excess assets | $96,892 added at research amount; minimum operating cash $15,000 | All | Includes nonmarketable investments at carrying value; liquidity and realization discounts remain a limitation |
| Hugging Face | No acquisition cash flow | All | Required convention excludes acquisitions. The pending $11.9 billion purchase plus up to $1.0 billion retention program would reduce excess assets and add operating intangibles if it closes; the net value effect is not established. [NVIDIA September 2 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm) |

The large commitment allowance is supported as a risk topic by $279 billion of supply/capacity commitments, $36 billion of AI-cloud agreements, $20 billion of uncommenced third-party data-center leases and $25 billion of additional investment commitments, but the annual percentages remain judgments. [NVIDIA Q2 FY2027 10-Q, pp. 24-32](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

## Opening operating balance sheet

| Line | July 26, 2026 |
|---|---:|
| Minimum cash | 15,000 |
| Operating current assets | 98,043 |
| Operating current liabilities | 42,019 |
| Net working capital | 56,024 |
| PP&E | 14,285 |
| Existing goodwill, intangibles and other operating assets | 52,461 |
| Total operating assets | 179,789 |
| Other operating liabilities | 15,903 |
| Debt | 33,366 |
| Operating common equity | 88,501 |

The carve-out is derived from the filed balance sheet. Existing fixed operating assets comprise goodwill, intangibles, leases, deferred-tax assets and non-investment other assets. Forecast “growth assets” accumulate other reinvestment. OCL is forecast at 14% of revenue, close to the opening 13.87%. Equity rolls as prior equity plus NI less owner cash; all forty balance checks equal zero. [NVIDIA Q2 FY2027 10-Q, balance sheet p. 5](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm).

## O1 — Platform Compounding

Rubin, networking, enterprise, sovereign and physical-AI demand compound while CUDA’s switching-cost and complement-network barriers remain structural. P10 growth is 4.9%, gross margin 66.0% and owner-cash margin 34.8%.

### Income and segment schedule

| P/end | Compute | Graphics | Revenue | Growth | GP | R&D | SG&A | OI | Interest | Tax | NI | SBC memo |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 580,000 | 30,000 | 610,000 | 101.3% | 439,200 | 46,116 | 8,784 | 384,300 | 1,170 | 65,132 | 317,998 | 13,420 |
| P2/2028-10-29 | 787,000 | 33,000 | 820,000 | 34.4% | 594,500 | 68,880 | 13,120 | 512,500 | 1,170 | 86,926 | 424,404 | 16,400 |
| P3/2029-10-29 | 954,000 | 36,000 | 990,000 | 20.7% | 712,800 | 91,476 | 17,424 | 603,900 | 1,170 | 105,478 | 497,252 | 17,820 |
| P4/2030-10-29 | 1,081,000 | 39,000 | 1,120,000 | 13.1% | 795,200 | 112,896 | 21,504 | 660,800 | 1,170 | 115,435 | 544,195 | 19,040 |
| P5/2031-10-29 | 1,198,000 | 42,000 | 1,240,000 | 10.7% | 868,000 | 135,408 | 25,792 | 706,800 | 1,170 | 127,013 | 578,617 | 19,840 |
| P6/2032-10-29 | 1,285,000 | 45,000 | 1,330,000 | 7.3% | 917,700 | 156,408 | 29,792 | 731,500 | 1,170 | 131,459 | 598,871 | 19,950 |
| P7/2033-10-29 | 1,362,000 | 48,000 | 1,410,000 | 6.0% | 958,800 | 177,660 | 33,840 | 747,300 | 1,170 | 134,303 | 611,827 | 19,740 |
| P8/2034-10-29 | 1,419,000 | 51,000 | 1,470,000 | 4.3% | 984,900 | 197,568 | 37,632 | 749,700 | 1,170 | 134,735 | 613,795 | 19,110 |
| P9/2035-10-29 | 1,471,000 | 54,000 | 1,525,000 | 3.7% | 1,014,125 | 217,770 | 41,480 | 754,875 | 1,170 | 135,667 | 618,038 | 18,300 |
| P10/2036-10-29 | 1,543,000 | 57,000 | 1,600,000 | 4.9% | 1,056,000 | 241,920 | 46,080 | 768,000 | 1,170 | 138,029 | 628,801 | 17,600 |

COGS equals revenue less GP. Opex equals R&D plus SG&A; SBC is an embedded memo amount.

### Owner-cash bridge

| P | NI | +D&A | -Capex | -WC investment | -Other reinvestment | Owner cash | Margin | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 317,998 | 7,320 | 21,350 | 53,776 | 24,400 | 225,792 | 37.0% | 206,807 |
| P2 | 424,404 | 11,480 | 32,800 | 29,600 | 32,800 | 340,684 | 41.5% | 285,802 |
| P3 | 497,252 | 16,830 | 39,600 | 19,000 | 39,600 | 415,882 | 42.0% | 319,552 |
| P4 | 544,195 | 22,400 | 42,560 | 9,600 | 44,800 | 469,635 | 41.9% | 330,512 |
| P5 | 578,617 | 27,280 | 44,640 | 11,800 | 49,600 | 499,857 | 40.3% | 322,203 |
| P6 | 598,871 | 30,590 | 45,220 | 6,400 | 50,540 | 527,301 | 39.6% | 311,315 |
| P7 | 611,827 | 33,840 | 45,120 | 4,150 | 52,170 | 544,227 | 38.6% | 294,292 |
| P8 | 613,795 | 35,280 | 44,100 | 750 | 52,920 | 551,305 | 37.5% | 273,053 |
| P9 | 618,038 | 36,600 | 44,225 | -475 | 53,375 | 557,513 | 36.6% | 252,911 |
| P10 | 628,801 | 38,400 | 48,000 | 1,375 | 60,800 | 557,026 | 34.8% | 231,443 |

### Operating balance sheet

Fixed operating assets are $52,461 and other operating liabilities $15,903 throughout.

| P | Cash | OCA | OCL | NWC | PPE | Growth assets | Total op assets | Debt | Common equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 15,000 | 195,200 | 85,400 | 109,800 | 28,315 | 24,400 | 315,376 | 33,366 | 180,707 | 0 |
| P2 | 15,000 | 254,200 | 114,800 | 139,400 | 49,635 | 57,200 | 428,496 | 33,366 | 264,427 | 0 |
| P3 | 15,000 | 297,000 | 138,600 | 158,400 | 72,405 | 96,800 | 533,666 | 33,366 | 345,797 | 0 |
| P4 | 15,000 | 324,800 | 156,800 | 168,000 | 92,565 | 141,600 | 626,426 | 33,366 | 420,357 | 0 |
| P5 | 15,000 | 353,400 | 173,600 | 179,800 | 109,925 | 191,200 | 721,986 | 33,366 | 499,117 | 0 |
| P6 | 15,000 | 372,400 | 186,200 | 186,200 | 124,555 | 241,740 | 806,156 | 33,366 | 570,687 | 0 |
| P7 | 15,000 | 387,750 | 197,400 | 190,350 | 135,835 | 293,910 | 884,956 | 33,366 | 638,287 | 0 |
| P8 | 15,000 | 396,900 | 205,800 | 191,100 | 144,655 | 346,830 | 955,846 | 33,366 | 700,777 | 0 |
| P9 | 15,000 | 404,125 | 213,500 | 190,625 | 152,280 | 400,205 | 1,024,071 | 33,366 | 761,302 | 0 |
| P10 | 15,000 | 416,000 | 224,000 | 192,000 | 161,880 | 461,005 | 1,106,346 | 33,366 | 833,077 | 0 |

## O2 — Workload Bifurcation

Captive silicon becomes primary for routine workloads at multiple hyperscalers, while CUDA remains structurally valuable for frontier, flexible and external-platform workloads. P10 growth is 4.9%, gross margin 58.0% and owner-cash margin 23.9%.

### Income and segment schedule

| P/end | Compute | Graphics | Revenue | Growth | GP | R&D | SG&A | OI | Interest | Tax | NI | SBC memo |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 540,000 | 30,000 | 570,000 | 88.1% | 404,700 | 47,880 | 9,120 | 347,700 | 1,170 | 58,910 | 287,620 | 13,110 |
| P2/2028-10-29 | 648,000 | 32,000 | 680,000 | 19.3% | 469,200 | 68,544 | 13,056 | 387,600 | 1,170 | 67,625 | 318,805 | 14,960 |
| P3/2029-10-29 | 726,000 | 34,000 | 760,000 | 11.8% | 509,200 | 89,376 | 17,024 | 402,800 | 1,170 | 72,293 | 329,337 | 15,960 |
| P4/2030-10-29 | 804,000 | 36,000 | 840,000 | 10.5% | 546,000 | 112,896 | 21,504 | 411,600 | 1,170 | 73,877 | 336,553 | 16,800 |
| P5/2031-10-29 | 887,000 | 38,000 | 925,000 | 10.1% | 582,750 | 139,860 | 26,640 | 416,250 | 1,170 | 76,790 | 338,290 | 17,575 |
| P6/2032-10-29 | 945,000 | 40,000 | 985,000 | 6.5% | 610,700 | 157,206 | 29,944 | 423,550 | 1,170 | 78,140 | 344,240 | 17,730 |
| P7/2033-10-29 | 993,000 | 42,000 | 1,035,000 | 5.1% | 631,350 | 173,880 | 33,120 | 424,350 | 1,170 | 80,404 | 342,776 | 17,595 |
| P8/2034-10-29 | 1,036,000 | 44,000 | 1,080,000 | 4.3% | 648,000 | 195,048 | 37,152 | 415,800 | 1,170 | 78,780 | 335,850 | 17,280 |
| P9/2035-10-29 | 1,079,000 | 46,000 | 1,125,000 | 4.2% | 663,750 | 217,350 | 41,400 | 405,000 | 1,170 | 76,728 | 327,102 | 16,875 |
| P10/2036-10-29 | 1,132,000 | 48,000 | 1,180,000 | 4.9% | 684,400 | 237,888 | 45,312 | 401,200 | 1,170 | 76,006 | 324,024 | 16,520 |

### Owner-cash bridge

| P | NI | +D&A | -Capex | -WC investment | -Other reinvestment | Owner cash | Margin | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 287,620 | 6,840 | 19,950 | 46,576 | 22,800 | 205,134 | 36.0% | 187,886 |
| P2 | 318,805 | 10,200 | 27,200 | 13,000 | 27,200 | 261,605 | 38.5% | 219,462 |
| P3 | 329,337 | 13,680 | 30,400 | 6,000 | 28,880 | 277,737 | 36.5% | 213,405 |
| P4 | 336,553 | 17,640 | 31,920 | 4,400 | 30,240 | 287,633 | 34.2% | 202,426 |
| P5 | 338,290 | 20,350 | 32,375 | 3,500 | 31,450 | 291,315 | 31.5% | 187,779 |
| P6 | 344,240 | 22,655 | 31,520 | -1,450 | 32,505 | 304,320 | 30.9% | 179,668 |
| P7 | 342,776 | 23,805 | 31,050 | 1,325 | 33,120 | 301,086 | 29.1% | 162,813 |
| P8 | 335,850 | 24,840 | 30,240 | 225 | 33,480 | 296,745 | 27.5% | 146,974 |
| P9 | 327,102 | 25,875 | 30,375 | 3,150 | 33,750 | 285,702 | 25.4% | 129,606 |
| P10 | 324,024 | 27,140 | 30,680 | 2,950 | 35,400 | 282,134 | 23.9% | 117,226 |

### Operating balance sheet

| P | Cash | OCA | OCL | NWC | PPE | Growth assets | Total op assets | Debt | Common equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 15,000 | 182,400 | 79,800 | 102,600 | 27,395 | 22,800 | 300,056 | 33,366 | 170,987 | 0 |
| P2 | 15,000 | 210,800 | 95,200 | 115,600 | 44,395 | 50,000 | 372,656 | 33,366 | 228,187 | 0 |
| P3 | 15,000 | 228,000 | 106,400 | 121,600 | 61,115 | 78,880 | 435,456 | 33,366 | 279,787 | 0 |
| P4 | 15,000 | 243,600 | 117,600 | 126,000 | 75,395 | 109,120 | 495,576 | 33,366 | 328,707 | 0 |
| P5 | 15,000 | 259,000 | 129,500 | 129,500 | 87,420 | 140,570 | 554,451 | 33,366 | 375,682 | 0 |
| P6 | 15,000 | 265,950 | 137,900 | 128,050 | 96,285 | 173,075 | 602,771 | 33,366 | 415,602 | 0 |
| P7 | 15,000 | 274,275 | 144,900 | 129,375 | 103,530 | 206,195 | 651,461 | 33,366 | 457,292 | 0 |
| P8 | 15,000 | 280,800 | 151,200 | 129,600 | 108,930 | 239,675 | 696,866 | 33,366 | 496,397 | 0 |
| P9 | 15,000 | 290,250 | 157,500 | 132,750 | 113,430 | 273,425 | 744,566 | 33,366 | 537,797 | 0 |
| P10 | 15,000 | 300,900 | 165,200 | 135,700 | 116,970 | 308,825 | 794,156 | 33,366 | 579,687 | 0 |

## O3 — Open Compute

Production portability emerges across accelerator families, causing broad share and pricing loss. Aggregate demand remains healthy, but NVIDIA’s terminal returns fade to the common hurdle.

### Income and segment schedule

| P/end | Compute | Graphics | Revenue | Growth | GP | R&D | SG&A | OI | Interest | Tax | NI | SBC memo |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 470,000 | 30,000 | 500,000 | 65.0% | 345,000 | 46,200 | 8,800 | 290,000 | 1,170 | 49,101 | 239,729 | 12,000 |
| P2/2028-10-29 | 489,000 | 31,000 | 520,000 | 4.0% | 322,400 | 69,888 | 13,312 | 239,200 | 1,170 | 41,655 | 196,375 | 12,480 |
| P3/2029-10-29 | 468,000 | 32,000 | 500,000 | -3.8% | 275,000 | 84,000 | 16,000 | 175,000 | 1,170 | 31,289 | 142,541 | 11,500 |
| P4/2030-10-29 | 477,000 | 33,000 | 510,000 | 2.0% | 265,200 | 98,532 | 18,768 | 147,900 | 1,170 | 26,411 | 120,319 | 11,220 |
| P5/2031-10-29 | 496,000 | 34,000 | 530,000 | 3.9% | 265,000 | 111,300 | 21,200 | 132,500 | 1,170 | 24,296 | 107,034 | 11,130 |
| P6/2032-10-29 | 515,000 | 35,000 | 550,000 | 3.8% | 264,000 | 124,740 | 23,760 | 115,500 | 1,170 | 21,723 | 92,607 | 11,000 |
| P7/2033-10-29 | 534,000 | 36,000 | 570,000 | 3.6% | 267,900 | 134,064 | 25,536 | 108,300 | 1,170 | 20,355 | 86,775 | 10,830 |
| P8/2034-10-29 | 553,000 | 37,000 | 590,000 | 3.5% | 271,400 | 143,724 | 27,376 | 100,300 | 1,170 | 18,835 | 80,295 | 10,620 |
| P9/2035-10-29 | 572,000 | 38,000 | 610,000 | 3.4% | 286,700 | 151,158 | 28,792 | 106,750 | 1,170 | 20,060 | 85,520 | 10,370 |
| P10/2036-10-29 | 591,000 | 39,000 | 630,000 | 3.3% | 292,950 | 158,760 | 30,240 | 103,950 | 1,170 | 19,528 | 83,252 | 10,080 |

### Owner-cash bridge

| P | NI | +D&A | -Capex | -WC investment | -Other reinvestment | Owner cash | Margin | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 239,729 | 6,000 | 16,000 | 33,976 | 17,500 | 178,253 | 35.7% | 163,265 |
| P2 | 196,375 | 7,800 | 18,200 | -1,600 | 18,200 | 169,375 | 32.6% | 142,090 |
| P3 | 142,541 | 9,000 | 15,000 | -8,400 | 16,000 | 128,941 | 25.8% | 99,074 |
| P4 | 120,319 | 10,200 | 14,280 | -3,500 | 15,300 | 104,439 | 20.5% | 73,500 |
| P5 | 107,034 | 11,660 | 13,780 | -2,300 | 13,250 | 93,964 | 17.7% | 60,568 |
| P6 | 92,607 | 12,650 | 13,200 | -2,700 | 14,850 | 79,907 | 14.5% | 47,177 |
| P7 | 86,775 | 13,110 | 13,110 | -3,100 | 16,530 | 73,345 | 12.9% | 39,662 |
| P8 | 80,295 | 13,570 | 12,980 | -550 | 18,290 | 63,145 | 10.7% | 31,275 |
| P9 | 85,520 | 14,030 | 12,810 | -750 | 21,350 | 66,140 | 10.8% | 30,004 |
| P10 | 83,252 | 14,490 | 12,600 | -950 | 22,995 | 63,097 | 10.0% | 26,217 |

### Operating balance sheet

| P | Cash | OCA | OCL | NWC | PPE | Growth assets | Total op assets | Debt | Common equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 15,000 | 160,000 | 70,000 | 90,000 | 24,285 | 17,500 | 269,246 | 33,366 | 149,977 | 0 |
| P2 | 15,000 | 161,200 | 72,800 | 88,400 | 34,685 | 35,700 | 299,046 | 33,366 | 176,977 | 0 |
| P3 | 15,000 | 150,000 | 70,000 | 80,000 | 40,685 | 51,700 | 309,846 | 33,366 | 190,577 | 0 |
| P4 | 15,000 | 147,900 | 71,400 | 76,500 | 44,765 | 67,000 | 327,126 | 33,366 | 206,457 | 0 |
| P5 | 15,000 | 148,400 | 74,200 | 74,200 | 46,885 | 80,250 | 342,996 | 33,366 | 219,527 | 0 |
| P6 | 15,000 | 148,500 | 77,000 | 71,500 | 47,435 | 95,100 | 358,496 | 33,366 | 232,227 | 0 |
| P7 | 15,000 | 148,200 | 79,800 | 68,400 | 47,435 | 111,630 | 374,726 | 33,366 | 245,657 | 0 |
| P8 | 15,000 | 150,450 | 82,600 | 67,850 | 46,845 | 129,920 | 394,676 | 33,366 | 262,807 | 0 |
| P9 | 15,000 | 152,500 | 85,400 | 67,100 | 45,625 | 151,270 | 416,856 | 33,366 | 282,187 | 0 |
| P10 | 15,000 | 154,350 | 88,200 | 66,150 | 43,735 | 174,265 | 439,811 | 33,366 | 302,342 | 0 |

## O4 — Demand Retrenchment

Committed deployments support P1, followed by demand cancellations, customer distress and capacity losses. Special charges are included in OI and are not added back.

### Income and segment schedule

| P/end | Compute | Graphics | Revenue | Growth | GP | R&D | SG&A | Special | OI | Interest | Tax | NI | SBC memo |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1/2027-10-29 | 430,000 | 30,000 | 460,000 | 51.8% | 312,800 | 54,096 | 10,304 | 0 | 248,400 | 1,170 | 42,029 | 205,201 | 11,500 |
| P2/2028-10-29 | 322,000 | 28,000 | 350,000 | -23.9% | 192,500 | 73,500 | 14,000 | 50,000 | 55,000 | 1,170 | 9,151 | 44,679 | 9,800 |
| P3/2029-10-29 | 254,000 | 26,000 | 280,000 | -20.0% | 117,600 | 82,320 | 15,680 | 57,000 | -37,400 | 1,170 | -5,786 | -32,785 | 8,400 |
| P4/2030-10-29 | 273,000 | 27,000 | 300,000 | 7.1% | 135,000 | 85,680 | 16,320 | 20,000 | 13,000 | 1,170 | 2,129 | 9,701 | 8,700 |
| P5/2031-10-29 | 302,000 | 28,000 | 330,000 | 10.0% | 158,400 | 94,248 | 17,952 | 10,000 | 36,200 | 1,170 | 6,656 | 28,374 | 8,910 |
| P6/2032-10-29 | 321,000 | 29,000 | 350,000 | 6.1% | 175,000 | 102,900 | 19,600 | 0 | 52,500 | 1,170 | 9,753 | 41,577 | 8,750 |
| P7/2033-10-29 | 340,000 | 30,000 | 370,000 | 5.7% | 188,700 | 111,888 | 21,312 | 0 | 55,500 | 1,170 | 10,323 | 44,007 | 8,510 |
| P8/2034-10-29 | 359,000 | 31,000 | 390,000 | 5.4% | 202,800 | 121,212 | 23,088 | 0 | 58,500 | 1,170 | 10,893 | 46,437 | 8,190 |
| P9/2035-10-29 | 376,000 | 32,000 | 408,000 | 4.6% | 214,200 | 128,520 | 24,480 | 0 | 61,200 | 1,170 | 11,406 | 48,624 | 7,752 |
| P10/2036-10-29 | 391,000 | 33,000 | 424,000 | 3.9% | 224,720 | 135,341 | 25,779 | 0 | 63,600 | 1,170 | 11,862 | 50,568 | 7,632 |

### Owner-cash bridge

| P | NI | +D&A | -Capex | -WC investment | -Other reinvestment | Owner cash | Margin | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 205,201 | 5,520 | 13,800 | 26,776 | 23,000 | 147,145 | 32.0% | 134,773 |
| P2 | 44,679 | 5,600 | 12,250 | -26,800 | 42,000 | 22,829 | 6.5% | 19,151 |
| P3 | -32,785 | 6,160 | 7,000 | -19,600 | 28,000 | **-42,025** | **-15.0%** | -32,290 |
| P4 | 9,701 | 8,400 | 6,000 | -400 | 12,000 | 501 | 0.2% | 352 |
| P5 | 28,374 | 9,900 | 7,260 | 3,600 | 8,250 | 19,164 | 5.8% | 12,353 |
| P6 | 41,577 | 10,500 | 8,750 | 2,400 | 8,750 | 32,177 | 9.2% | 18,997 |
| P7 | 44,007 | 11,100 | 10,360 | 2,400 | 9,250 | 33,097 | 8.9% | 17,897 |
| P8 | 46,437 | 11,700 | 11,700 | 2,400 | 9,750 | 34,287 | 8.8% | 16,982 |
| P9 | 48,624 | 12,240 | 12,648 | 2,160 | 10,200 | 35,856 | 8.8% | 16,266 |
| P10 | 50,568 | 12,720 | 13,568 | 1,920 | 10,600 | 37,200 | 8.8% | 15,457 |

Owners fund the P3 shortfall at `r`; debt and shares do not change.

### Operating balance sheet

| P | Cash | OCA | OCL | NWC | PPE | Growth assets | Total op assets | Debt | Common equity | Check |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| P1 | 15,000 | 147,200 | 64,400 | 82,800 | 22,565 | 23,000 | 260,226 | 33,366 | 146,557 | 0 |
| P2 | 15,000 | 105,000 | 49,000 | 56,000 | 29,215 | 65,000 | 266,676 | 33,366 | 168,407 | 0 |
| P3 | 15,000 | 75,600 | 39,200 | 36,400 | 30,055 | 93,000 | 266,116 | 33,366 | 177,647 | 0 |
| P4 | 15,000 | 78,000 | 42,000 | 36,000 | 27,655 | 105,000 | 278,116 | 33,366 | 186,847 | 0 |
| P5 | 15,000 | 85,800 | 46,200 | 39,600 | 25,015 | 113,250 | 291,526 | 33,366 | 196,057 | 0 |
| P6 | 15,000 | 91,000 | 49,000 | 42,000 | 23,265 | 122,000 | 303,726 | 33,366 | 205,457 | 0 |
| P7 | 15,000 | 96,200 | 51,800 | 44,400 | 22,525 | 131,250 | 317,436 | 33,366 | 216,367 | 0 |
| P8 | 15,000 | 101,400 | 54,600 | 46,800 | 22,525 | 141,000 | 332,386 | 33,366 | 228,517 | 0 |
| P9 | 15,000 | 106,080 | 57,120 | 48,960 | 22,933 | 151,200 | 347,674 | 33,366 | 241,285 | 0 |
| P10 | 15,000 | 110,240 | 59,360 | 50,880 | 23,781 | 161,800 | 363,282 | 33,366 | 254,653 | 0 |

## O5 — Corporate Restructuring

The representative path assumes an immediate restructuring trigger with no positive pre-event receipt. This is valued through recovery rather than statements.

| Recovery item at P1 | Amount | Basis |
|---|---:|---|
| Excess assets | 96,892 | Full research amount |
| Operating assets recovered | 53,937 | 30% of $179,789; **judgment** |
| On-balance-sheet claims | (91,288) | Filed liabilities |
| Guarantee claim | (105,000) | Disclosed contractual cap |
| Supply/capacity cancellation claim | (27,900) | 10% of $279,000 commitments; **judgment** |
| Event deficit | **(73,359)** | Derived |
| Present unfloored common value | **(67,191)** | Discounted one period at 9.18% |
| Equity after floor | **0** | Limited liability |
| Per-share value | **$0.00** | Derived |

The guarantee cap, conditions and potential twenty-year duration are sourced from [NVIDIA’s August 17 Form 8-K, Items 1.01 and 2.03](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000069/nvda-20260817.htm). Zero recovery is a judgment for this complete path, not a claim that current insolvency is likely.

## Partition-rule tests

Test codes:

- `R`: restructuring/default event; O5 threshold `1`.
- `D`: number of broad demand-failure corroborants; O4 threshold `≥2` at two consecutive period ends.
- `A`: durable aggregate AI demand; O2/O3 require `1`.
- `F`: major accelerator families with routine production portability; O3 threshold `≥3`.
- `L`: broad NVIDIA pricing/share loss across hyperscale and non-hyperscale markets; O3 threshold `1`.
- `C`: hyperscalers/model companies where captive silicon is primary for routine workloads; O2 threshold `≥2`.
- `E`: material external CUDA captivity remains; O2 requires `1`.
- `Pass`: path has satisfied its outcome trigger. Once a higher-priority outcome triggers, classification is absorbing.

These observable-variable paths are judgments consistent with each representative mechanism.

### O1 tests

| Test | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| D | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| A | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F | 1 | 1 | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| L | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| C | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| E | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **Pass: O1 residual** | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

### O2 tests

| Test | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| D | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| A | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F | 1 | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| L | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| C | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| E | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **Pass: O2** | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

### O3 tests

| Test | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| D | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| A | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| F | 2 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 | 3 |
| L | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| C | 1 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| E | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| **Pass: O3, two observations** | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

### O4 tests

| Test | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| D | 1 | 2 | 3 | 2 | 2 | 2 | 2 | 2 | 2 | 2 |
| A | 1 | 0 | 0 | 0 | 0 | 1 | 1 | 1 | 1 | 1 |
| F | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| L | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| C | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| E | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **Pass: O4, two observations** | 0 | 0 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

### O5 tests

| Test | P1 | P2 | P3 | P4 | P5 | P6 | P7 | P8 | P9 | P10 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| R | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |
| **Pass: O5, first priority** | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

The tests confirm pairwise separation. O5 has priority over every operating path; O4 requires failed aggregate economics, unlike O2/O3; O3 has priority over O2 when portability and broad pricing loss coexist; O1 absorbs the residual. Temporary macro, regulatory, cyber, international or supply shocks follow this priority rather than forming another outcome.

## Terminal economics and valuation

| ID | `g` | P11 revenue | P11 NI | D&A | Capex | WC investment | Other reinvestment | P11 owner cash |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 3.0% | 1,648,000 | 647,693 | 39,552 | 49,440 | 5,760 | 62,624 | 569,421 |
| O2 | 2.5% | 1,209,500 | 332,149 | 27,819 | 31,447 | 3,393 | 36,285 | 288,843 |
| O3 | 2.5% | 645,750 | 85,357 | 14,852 | 12,915 | 1,654 | 23,570 | 62,070 |
| O4 | 2.5% | 434,600 | 51,856 | 13,038 | 13,907 | 1,272 | 10,865 | 38,850 |

| ID | Terminal reinvestment | Reinvestment rate | `g / rate` implied RONIC | Balance-sheet RONIC | `r` | Structural-moat treatment |
|---|---:|---:|---:|---:|---:|---|
| O1 | 78,272 | 12.08% | 24.82% | 24.14% | 9.18% | Supported by structural CUDA switching costs and complement network |
| O2 | 43,306 | 13.04% | 19.17% | 18.76% | Supported by the narrower surviving external CUDA moat |
| O3 | 23,286 | 27.28% | 9.16% | 9.04% | No terminal excess return from former CUDA moat |
| O4 | 13,006 | 25.08% | 9.97% | 9.90% | Small excess return from surviving technical switching costs, despite weak demand |

The balance-sheet calculation uses `invested capital = common operating equity + debt - minimum cash` and `ΔNI / Δinvested capital` from P10 to P11. The comparable current point is a derived normalized NI/current invested-capital ratio of **156.5%**, but that figure reflects explosive growth, supplier financing and an unusually small asset base; it is not treated as a sustainable terminal return.

Research classified CUDA workflow lock-in and the CUDA complement ecosystem as structural, subject to portability end conditions. Issued IP lasts through the explicit period, but individual patents are time-boxed and no incremental terminal protection is assumed beyond the existing portfolio.

| ID | PV explicit cash | PV terminal | Excess assets | Equity value | Per share | `r-100 bp` | `r+100 bp` | P5-ratio terminal sensitivity | Terminal share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 2,827,890 | 3,828,374 | 96,892 | 6,753,156 | **$278.57** | $333.24 | $239.13 | $296.31 | 56.7% |
| O2 | 1,747,245 | 1,796,610 | 96,892 | 3,640,747 | **$150.18** | $175.05 | $131.72 | $166.43 | 49.3% |
| O3 | 712,831 | 386,080 | 96,892 | 1,195,803 | **$49.33** | $54.98 | $45.06 | $55.89 | 32.3% |
| O4 | 219,938 | 241,648 | 96,892 | 558,479 | **$23.04** | $26.24 | $20.69 | $23.25 | 43.3% |
| O5 | — | — | Recovery mechanism | 0 | **$0.00** | $0.00 | $0.00 | — | — |

The P5 sensitivity applies P5 gross-margin, opex, tax, capex, D&A, NWC and other-reinvestment ratios to terminal revenue while leaving the explicit schedule unchanged. It is a mechanical pre-fade sensitivity, not a separate outcome.

## Financing and limitations

- The model requires no net borrowing in O1-O4. O4’s negative P3 owner cash is funded directly by owners at `r`. The $33,366 debt balance is refinanced rather than repaid.
- The pending Hugging Face acquisition conflicts with the no-acquisition convention if it closes. It is excluded, as required, and the $96,892 research excess-asset amount is retained unchanged.
- The $51,157 of nonmarketable securities included in the research excess-asset amount enters at carrying value. No tax, liquidity or realization discount is applied.
- The model capitalizes “other reinvestment” into a growth-asset account to reconcile the balance sheet. Exact amortization and impairment timing is unavailable.
- O4 treats its special charges as cash economic losses through NI. If substantial portions were noncash and recoverable, O4 would be understated.
- O5 recovery percentages are judgments; the primary evidence establishes the claims and commitments, not liquidation realization rates.
- The July 26 balance sheet is the latest filed statement available at the October 29 valuation date. No unsupported mark-up for subsequent operating cash was made.

## Primary source register

All model-stage sources were retrieved October 29, 2026 at 18:34:42 CDT unless another time is stated.

- **SEC / NVIDIA**, [FY2026 Form 10-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000021/nvda-20260125.htm), filed February 2026; statements pp. 51, 53 and 55, tax pp. 72-73, segments pp. 77-78, debt pp. 69-70. Retrieved 18:19:53 CDT.
- **SEC / NVIDIA**, [Q1 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000052/nvda-20260426.htm), statements and cash flows pp. 3 and 7; capex line 315 and D&A line 298.
- **SEC / NVIDIA**, [Q2 FY2027 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000075/nvda-20260726.htm), statements pp. 3, 5 and 8; investments pp. 12-13; debt pp. 16-17; segments pp. 21-23 and 28; commitments/liquidity pp. 24-32.
- **NVIDIA Investor Relations**, [“NVIDIA Announces Financial Results for Second Quarter Fiscal 2027”](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Second-Quarter-Fiscal-2027/), August 26, 2026; Q2 summary and “Outlook.”
- **NVIDIA Investor Relations**, [Q2 FY2027 corrected call transcript](https://investor.nvidia.com/files/content_files/TRANSCRIPT_-NVIDIA-Corp-NVDA-US-Q2-2027-Earnings-Call-26-August-2026-5_00-PM-ET.pdf), August 26, 2026; management remarks pp. 2-6 and Q&A pp. 7-14.
- **SEC / NVIDIA**, [August 17, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000069/nvda-20260817.htm), Items 1.01 and 2.03; $105 billion guarantee cap, triggers and duration.
- **SEC / NVIDIA**, [September 2, 2026 Form 8-K](https://www.sec.gov/Archives/edgar/data/1045810/000104581026000078/nvda-20260902.htm), Item 8.01; Hugging Face purchase price, retention program and open-platform commitment.
- **AWS/NVIDIA**, [two-million-GPU partnership announcement](https://press.aboutamazon.com/aws/2026/8/aws-and-nvidia-to-deliver-2-million-additional-gpus-and-next-generation-infrastructure-for-agentic-and-physical-ai), August 26, 2026. Retrieved 18:25:47 CDT.
- **Microsoft**, [“Microsoft to expand Azure Maia system to multi-gigawatt deployments”](https://blogs.microsoft.com/blog/2026/10/12/microsoft-to-expand-azure-maia-system-to-multi-gigawatt-deployments/), October 12, 2026; Maia production and deployment sections. Retrieved 18:25:47 CDT.
- **Meta**, [“Expanding Meta’s Custom Silicon to Power Our AI Workloads”](https://about.fb.com/news/2026/03/expanding-metas-custom-silicon-to-power-our-ai-workloads/amp/), March 2026; inference-first and portfolio sections. Retrieved 18:25:47 CDT.
- **Google Cloud**, [“Bringing Google TPUs to Oracle Cloud Infrastructure”](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure), October 27, 2026; deployment timing. Retrieved 18:25:47 CDT.
- **Amazon**, [“TorchNeuron runs PyTorch on AWS Trainium”](https://www.aboutamazon.com/news/innovation-at-amazon/torchneuron-pytorch-aws-trainium-chips-ai), October 2026; portability and upstream PyTorch sections. Retrieved 18:25:47 CDT.
- **AMD**, [Q2 2026 financial results](https://ir.amd.com/news-events/press-releases/detail/1295/amd-reports-second-quarter-2026-financial-results) and [AMD-Meta infrastructure announcement](https://newsroom.amd.com/news/meta-ai-infrastructure-update/), Data Center results and ROCm/custom-GPU deployment. Retrieved 18:25:47 CDT.
- **Qualcomm**, [agreement to acquire Modular](https://www.qualcomm.com/news/releases/2026/06/qualcomm-to-acquire-modular), and **Modular**, [ModCon 2026](https://www.modular.com/blog/modcon-announcements), silicon-agnostic platform and supported hardware. Retrieved 18:25:47 CDT.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Valuation introduced; P1 timing exceeds Weigh growth range but probability retained | O1 | 37% → 37% | Not set → **$278.57** |
| Captive workload substitution modeled with surviving external CUDA moat | O2 | 31% → 31% | Not set → **$150.18** |
| Terminal excess returns faded to approximately `r` | O3 | 16% → 16% | Not set → **$49.33** |
| Demand failure, charges and owner funding modeled explicitly | O4 | 15% → 15% | Not set → **$23.04** |
| Restructuring recovery mechanism floors common equity at zero | O5 | 1% → 1% | Not set → **$0.00** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Compounding | 37% | **$278.57** |
| O2 | Workload Bifurcation | 31% | **$150.18** |
| O3 | Open Compute | 16% | **$49.33** |
| O4 | Demand Retrenchment | 15% | **$23.04** |
| O5 | Corporate Restructuring | 1% | **$0.00** |