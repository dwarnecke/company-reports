# ServiceNow (NOW) — model stage

**Valuation date:** 2026-10-29  
**Forecast periods:** P1 ends 2027-10-29; P10 ends 2036-10-29.  
**Units:** USD millions except per-share values. **[S]** sourced fact, **[D]** derived amount, **[J]** judgment.

All calculations were reproduced with PowerShell `[decimal]` arithmetic in [model.ps1](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NOW-20261029T235003Z-86af/model.ps1). The full model is also in [model.md](C:/Users/Dylan/AppData/Local/Temp/claude/C--Users-Dylan-projects-agent-targets/88a136bc-2e9e-444b-bb74-7be4b69f0a1c/scratchpad/head/runs/NOW-20261029T235003Z-86af/model.md).

## Findings

No model-specific evidence contradicts the five outcomes or their probabilities. Representative per-share values are:

- O1 AI execution standard: **$110.86**
- O2 Workflow compounder: **$70.91**
- O3 Open-agent squeeze: **$19.69**
- O4 Integration fracture: **$13.42**
- O5 Capital reset: **$0.00**, with an unfloored value of **$(2.46)**

The probability-weighted scenario value is **$71.44 [D]**. It is not a statistical expectation or reverse DCF.

The principal valuation distinction is whether AI creates a recurring cross-vendor execution layer. O1 passes that observable gate in P5 and reaches a 22.0% owner-cash margin. O2 compounds through installed-workflow switching costs without passing the AI-standard gate and reaches 17.3%. O3 and O4 finish at 6.2% and 5.9%, respectively.

## Evidence and updated baseline

Primary sources include ServiceNow’s [Q3 2026 10-Q](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000096/now-20260930.htm), [Q3 results and guidance](https://investor.servicenow.com/news/news-details/2026/ServiceNow-Reports-Third-Quarter-2026-Financial-Results/default.aspx), [FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000007/now-20251231.htm), [FY2023 10-K](https://www.sec.gov/Archives/edgar/data/1373715/000137371524000030/now-20231231.htm), and the [Q2 2026 SEC exhibit containing the long-term targets](https://www.sec.gov/Archives/edgar/data/1373715/000137371526000072/erq2fy26.htm).

The TTM baseline is FY2025 + 9M2026 − 9M2025.

| Line | FY2025 | 9M2026 | 9M2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 13,278 | 11,863 | 9,710 | **15,431** |
| Subscription revenue | 12,883 | 11,536 | 9,417 | **15,002** |
| Net income attributable to common | 1,748 | 1,044 | 1,347 | **1,445** |
| D&A | 738 | 1,055 | 526 | **1,267** |
| Capex | 868 | 346 | 630 | **584** |
| Working-capital investment | (787) | 665 | 335 | **(457)** |
| Deferred-commission investment | 137 | 70 | 8 | **199** |
| SBC expense | 1,955 | 1,829 | 1,461 | **2,323** |

Policy owner cash before business-combination purchases is:

```text
1,445 + 1,267 − 584 − (−457) − 199 = 2,386
2,386 / 15,431 = 15.46%
```

TTM acquisition cash was $10,036, making acquisition-inclusive owner cash $(7,650). No future major acquisition is forecast. If maintaining an outcome requires additional deals, its owner cash and value are overstated by the discounted purchase price.

### Historical ratios

| Ratio | 2021 | 2022 | 2023 | 2024 | 2025 | TTM Sep. 2026 |
|---|---:|---:|---:|---:|---:|---:|
| Gross margin | 77.1% | 78.3% | 78.6% | 79.2% | 77.5% | 73.1% |
| GAAP operating margin | 4.4% | 4.9% | 8.5% | 12.4% | 13.7% | 9.7% |
| Net margin | 3.9% | 4.5% | 19.3%* | 13.0% | 13.2% | 9.4% |
| D&A/revenue | 8.0% | 6.0% | 6.3% | 5.1% | 5.6% | 8.2% |
| Capex/revenue | 6.6% | 7.6% | 7.7% | 7.8% | 6.5% | 3.8% |
| WC investment/revenue | (10.6)% | (10.2)% | (6.9)% | (5.9)% | (5.9)% | (3.0)% |
| Commission investment/revenue | 4.6% | 2.9% | 2.9% | 1.5% | 1.0% | 1.3% |
| SBC/revenue | 19.2% | 19.3% | 17.9% | 15.9% | 14.7% | 15.1% |

\*2023 includes a material tax valuation-allowance release and is not a normalized margin.

## Common valuation inputs

At September 30, analytical operating working capital excluding commissions is $(6,598), deferred commissions are $1,764, and long-lived operating assets are $16,530. Including $1,500 minimum operating cash gives **$13,196 starting invested capital [D]**.

Separately valued excess assets are:

```text
2,393 cash
+ 2,214 current securities
+ 2,354 long-term securities
− 1,500 operating cash
+ 2,050 strategic investments
= 7,511
```

Strategic investments enter at carrying value. Their income and excess-cash interest are removed from forecast earnings.

Debt principal remains $7,600 under zero net borrowing and sustainable refinancing. Because owner cash begins with net income after interest, debt is counted through recurring interest expense; subtracting principal again would double-count the claim. Interest expense rises from $315 in P1 to $410 in P10 as low-coupon maturities refinance.

The diluted share count is **1,050 million**, held constant. The hurdle is **9.18%**, and:

```text
TV10 = owner cash10 × (1 + g) / (0.0918 − g)
```

## Assumption register

| Assumption | Values | Basis and uncertainty |
|---|---|---|
| O1 subscription growth | 21.5%, 18%, 16%, 13.5%, 11%, 9%, 8%, 7%, 6%, 5% | Current growth, AI metrics and management’s $30bn/30% targets; organic bridge and third-party usage are undisclosed. |
| O2 subscription growth | 19.9%, 14%, 12%, 10%, 8%, 7%, 6%, 5%, 4.5%, 4% | 98% renewal, RPO and installed switching costs; shorter federal terms and competition temper the fade. |
| O3 subscription growth | 8.7%, 7%, 5%, 3%, 1%, 0%, (1)%, (1.5)%, (1)%, 0% | Salesforce, Atlassian and Microsoft establish a present displacement mechanism, not its magnitude. |
| O4 subscription growth | (0.3)%, (5)%, (2)%, 1%, 2%, 3%, 3%, 2%, 1.5%, 1% | Representative fracture and recovery path. |
| Operating margins | O1 12.5%→31.5%; O2 12.0%→25.5%; O3 10.0%→11.0%; O4 (5.0)%→11.0% | Five-year history, Q4 12% GAAP guide, acquisition amortization and integration risk. |
| SBC/revenue | O1 14.0%→6.8%; O2 14.0%→8.3%; O3 14.5%→10.0%; O4 15.0%→11.0% | TTM 15.1%; management targets below 10% by 2029. SBC is never added back. |
| D&A/revenue | O1/O2/O3 start at 7.5%; O4 at 8.5%; terminal 3.3%–4.0% | Acquired-intangible amortization fades over finite lives. |
| Capex/revenue | O1/O2 3.5%→4.5%; O3 3.0%→3.8%; O4 2.5%→4.3% | FY history 6.5%–7.8%, TTM 3.8%, FY2026 guide 3%. |
| WC investment | O1 −12%, O2 −10%, O3/O4 −5% of annual revenue change | Advance billing historically generated large WC releases; slower growth reverses some benefit. |
| Commission investment | O1 1.1%→1.5%; O2 1.1%→1.3%; O3 1.1%→1.0%; O4 1.0%→0.6% of revenue | Historical ratio declined from 4.6% to 1.3% TTM. |
| Tax | 22% P1, 21% thereafter; no benefit on O4/O5 losses | FY2025 22.7%, statutory 21%, Q3 25.1%. |
| Operating cash | $1,500 every period | Research-stage minimum. A required scaled reserve would reduce value by the discounted build. |
| Terminal growth | O1 3.0%; O2 2.5%; O3/O4 1.0% | P10 growth finishes within two points of g. |
| Third-party-action threshold | 20% of metered actions | **[J]** convention translating “material recurring share” into an observable O1 gate; not a company target. |

## Period 1 construction and deviations

Only cash after October 29 is valued. The Q4 reference is the $4,250 subscription midpoint plus $118 Q3 services, or $4,368 quarterly/$17,472 annualized. The remaining Q4 portion is 63/92 days.

Revenue builds are:

```text
O1: 2,991 remaining Q4 + 4,545 Q1 + 4,730 Q2 + 4,920 Q3 + 1,574 Q4 slice = 18,760
O2: 2,991 + 4,490 + 4,630 + 4,840 + 1,549 = 18,500
O3: 2,991 + 4,400 + 4,430 + 4,540 + 1,439 = 16,800
O4: 2,800 + 3,900 + 3,800 + 3,700 + 1,200 = 15,400
O5: 2,500 + 3,500 + 3,200 + 3,100 + 1,100 = 13,400
```

October 1–29 cash generated or spent after the September balance-sheet date is not estimated into excess assets and is not included as a future receipt. This conservatively avoids inventing a seasonally distorted one-month cash figure.

### Period 1 comparisons

| Outcome | Line | Forecast | Guidance/reference | Q3 annualized run rate excluding one-offs | Target or contract evidence |
|---|---|---:|---:|---:|---|
| O1 | Revenue | 18,760 | 17,472 | 16,424 | $1.7bn 2026 AI ACV; $29.7bn RPO |
| O1 | Operating margin | 12.5% | 12.0% | 12.5% adjusted | None |
| O1 | Capex | 657 / 3.5% | 3.0% FY | 364 / 2.2% | None |
| O1 | D&A | 1,407 / 7.5% | Not guided | 1,560 / 9.5% | None |
| O1 | Tax | 447 / 22% | Not guided | 25.1% | 21% non-GAAP reference |
| O2 | Revenue | 18,500 | 17,472 | 16,424 | $29.7bn RPO |
| O2 | Operating margin | 12.0% | 12.0% | 12.5% adjusted | None |
| O2 | Capex | 647 / 3.5% | 3.0% FY | 364 / 2.2% | None |
| O2 | D&A | 1,387 / 7.5% | Not guided | 1,560 / 9.5% | None |
| O2 | Tax | 419 / 22% | Not guided | 25.1% | 21% reference |
| O3 | Revenue | 16,800 | 17,472 | 16,424 | None specific to displacement |
| O3 | Operating margin | 10.0% | 12.0% | 12.5% adjusted | None |
| O3 | Capex | 504 / 3.0% | 3.0% FY | 364 / 2.2% | None |
| O3 | D&A | 1,260 / 7.5% | Not guided | 1,560 / 9.5% | None |
| O3 | Tax | 300 / 22% | Not guided | 25.1% | 21% reference |
| O4 | Revenue | 15,400 | 17,472 | 16,424 | Fracture overrides guidance |
| O4 | Operating margin | (5.0)% | 12.0% | 12.5% adjusted | None |
| O4 | Capex | 385 / 2.5% | 3.0% FY | 364 / 2.2% | None |
| O4 | D&A | 1,309 / 8.5% | Not guided | 1,560 / 9.5% | None |
| O4 | Tax | 0 | Not guided | 25.1% | Loss benefit unrecognized |
| O5 | Revenue | 13,400 | 17,472 | 16,424 | Capital shock overrides guidance |
| O5 | Operating margin | (10.0)% | 12.0% | 12.5% adjusted | None |
| O5 | Capex | 268 / 2.0% | 3.0% FY | 364 / 2.2% | None |
| O5 | D&A | 1,206 / 9.0% | Not guided | 1,560 / 9.5% | None |
| O5 | Tax | 0 | Not guided | 25.1% | Loss benefit unrecognized |

O1/O2 revenue exceeds both thresholds because P1 contains ten months of 2027 growth after the guided quarter. O4 is 11.9% and O5 23.3% below the annualized Q4 reference because their defining fracture/reset begins within P1. Capex rises from Q3’s unusually low run rate toward guidance and history. D&A declines from the acquisition-amortization-heavy Q3 run rate. The 22% tax rate is near FY2025 and statutory rates.

# O1 — AI execution standard

The modeled mechanism is recurring third-party execution through ServiceNow rather than AI product sales alone.

## O1 income schedule

| P | End date | Subscription | Services | Revenue | Sub growth | Gross profit | OpEx | Operating income | SBC/revenue | Interest | Pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 18,220 | 540 | 18,760 | 21.5% | 13,507 | 11,162 | 2,345 | 14.0% | 315 | 2,030 | 447 | 1,583 |
| 2 | 2028-10-29 | 21,500 | 605 | 22,104 | 18.0% | 16,247 | 12,268 | 3,979 | 12.5% | 320 | 3,659 | 768 | 2,890 |
| 3 | 2029-10-29 | 24,939 | 665 | 25,605 | 16.0% | 19,204 | 13,314 | 5,889 | 11.0% | 330 | 5,559 | 1,167 | 4,392 |
| 4 | 2030-10-29 | 28,306 | 718 | 29,025 | 13.5% | 22,059 | 14,222 | 7,837 | 9.5% | 370 | 7,467 | 1,568 | 5,899 |
| 5 | 2031-10-29 | 31,420 | 762 | 32,182 | 11.0% | 24,780 | 15,447 | 9,333 | 8.5% | 380 | 8,953 | 1,880 | 7,073 |
| 6 | 2032-10-29 | 34,248 | 792 | 35,040 | 9.0% | 27,156 | 16,644 | 10,512 | 8.0% | 385 | 10,127 | 2,127 | 8,000 |
| 7 | 2033-10-29 | 36,988 | 816 | 37,803 | 8.0% | 29,487 | 17,957 | 11,530 | 7.5% | 390 | 11,140 | 2,339 | 8,801 |
| 8 | 2034-10-29 | 39,577 | 832 | 40,409 | 7.0% | 31,600 | 19,073 | 12,527 | 7.2% | 400 | 12,127 | 2,547 | 9,580 |
| 9 | 2035-10-29 | 41,951 | 849 | 42,800 | 6.0% | 33,598 | 20,202 | 13,396 | 7.0% | 405 | 12,991 | 2,728 | 10,263 |
| 10 | 2036-10-29 | 44,049 | 866 | 44,915 | 5.0% | 35,393 | 21,245 | 14,148 | 6.8% | 410 | 13,738 | 2,885 | 10,853 |

## O1 owner cash

| P | Net income | + D&A | − Capex | − WC investment | − Commissions | Owner cash | Margin | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,583 | 1,407 | 657 | (399) | 206 | 2,527 | 13.5% | 1.0918 | 2,314 |
| 2 | 2,890 | 1,503 | 796 | (401) | 243 | 3,756 | 17.0% | 1.1920 | 3,151 |
| 3 | 4,392 | 1,485 | 947 | (420) | 307 | 5,042 | 19.7% | 1.3015 | 3,874 |
| 4 | 5,899 | 1,451 | 1,103 | (410) | 377 | 6,280 | 21.6% | 1.4209 | 4,420 |
| 5 | 7,073 | 1,416 | 1,255 | (379) | 451 | 7,162 | 22.3% | 1.5514 | 4,616 |
| 6 | 8,000 | 1,402 | 1,402 | (343) | 526 | 7,818 | 22.3% | 1.6938 | 4,616 |
| 7 | 8,801 | 1,399 | 1,588 | (332) | 567 | 8,376 | 22.2% | 1.8493 | 4,529 |
| 8 | 9,580 | 1,414 | 1,738 | (313) | 606 | 8,963 | 22.2% | 2.0190 | 4,439 |
| 9 | 10,263 | 1,455 | 1,883 | (287) | 642 | 9,480 | 22.1% | 2.2044 | 4,301 |
| 10 | 10,853 | 1,482 | 2,021 | (254) | 674 | 9,894 | 22.0% | 2.4067 | 4,111 |

## O1 operating balance sheet

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt | Owner distribution |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,997) | 1,970 | 15,780 | 1,500 | 12,252 | 7,600 | 2,527 |
| 2 | (7,399) | 2,214 | 15,072 | 1,500 | 11,387 | 7,600 | 3,756 |
| 3 | (7,819) | 2,521 | 14,535 | 1,500 | 10,736 | 7,600 | 5,042 |
| 4 | (8,229) | 2,898 | 14,186 | 1,500 | 10,355 | 7,600 | 6,280 |
| 5 | (8,608) | 3,349 | 14,025 | 1,500 | 10,266 | 7,600 | 7,162 |
| 6 | (8,951) | 3,874 | 14,025 | 1,500 | 10,449 | 7,600 | 7,818 |
| 7 | (9,283) | 4,441 | 14,214 | 1,500 | 10,873 | 7,600 | 8,376 |
| 8 | (9,595) | 5,047 | 14,538 | 1,500 | 11,490 | 7,600 | 8,963 |
| 9 | (9,882) | 5,689 | 14,966 | 1,500 | 12,273 | 7,600 | 9,480 |
| 10 | (10,136) | 6,363 | 15,505 | 1,500 | 13,232 | 7,600 | 9,894 |

## O1 partition tests

Flags are value/pass. O1 requires by P5 AI ≥30% of ACV, subscription ≥$30bn, third-party actions ≥20%, renewal ≥97%, and owner-cash margin ≥18% in P4 and P5.

| P | Capital | Fracture | Displacement | Adj. growth | AI ACV | Third-party actions | Subscription | Renewal | Owner margin | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | 21.5% | 12% | 3% | 18,220 | 98% | 13.5% | 0 |
| 2 | 0/0 | 0/0 | 0/0 | 18.0% | 18% | 8% | 21,500 | 98% | 17.0% | 0 |
| 3 | 0/0 | 0/0 | 0/0 | 16.0% | 24% | 14% | 24,939 | 98% | 19.7% | 0 |
| 4 | 0/0 | 0/0 | 0/0 | 13.5% | 28% | 20% | 28,306 | 98% | 21.6% | 0 |
| 5 | 0/0 | 0/0 | 0/0 | 11.0% | 32% | 27% | 31,420 | 97.5% | 22.3% | **O1/1** |
| 6 | 0/0 | 0/0 | 0/0 | 9.0% | 35% | 32% | 34,248 | 97.5% | 22.3% | O1/1 |
| 7 | 0/0 | 0/0 | 0/0 | 8.0% | 38% | 36% | 36,988 | 97.5% | 22.2% | O1/1 |
| 8 | 0/0 | 0/0 | 0/0 | 7.0% | 40% | 40% | 39,577 | 97.5% | 22.2% | O1/1 |
| 9 | 0/0 | 0/0 | 0/0 | 6.0% | 42% | 43% | 41,951 | 97% | 22.1% | O1/1 |
| 10 | 0/0 | 0/0 | 0/0 | 5.0% | 44% | 45% | 44,049 | 97% | 22.0% | O1/1 |

## O1 terminal and value

| Explicit PV | g | P10 owner cash | Terminal value | PV terminal | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5-ratio sensitivity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 40,372 | 3.0% | 9,894 | 164,903 | 68,517 | 7,511 | 116,399 | **$110.86** | $133.09 | $94.89 | $110.18 |

P10 net reinvestment is $959, or 8.8% of net income. The terminal RONIC is `3.0% / 8.8% = 34.0%`, above `r`. This rests on the structural installed-workflow switching-cost moat plus O1’s demonstrated distribution/ecosystem control. The P9–P10 balance-sheet incremental return is 61.5%, including final margin expansion, and is not perpetuated.

# O2 — Workflow compounder

O2 retains the structural customized-workflow switching-cost moat but never satisfies the O1 gate by P5.

## O2 income schedule

| P | End date | Subscription | Services | Revenue | Sub growth | Gross profit | OpEx | Operating income | SBC/revenue | Interest | Pretax | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 17,980 | 520 | 18,500 | 19.9% | 13,227 | 11,007 | 2,220 | 14.0% | 315 | 1,905 | 419 | 1,486 |
| 2 | 2028-10-29 | 20,497 | 572 | 21,069 | 14.0% | 15,275 | 12,115 | 3,160 | 13.0% | 320 | 2,840 | 596 | 2,244 |
| 3 | 2029-10-29 | 22,957 | 618 | 23,574 | 12.0% | 17,327 | 13,202 | 4,126 | 12.0% | 330 | 3,796 | 797 | 2,998 |
| 4 | 2030-10-29 | 25,252 | 655 | 25,907 | 10.0% | 19,223 | 14,171 | 5,052 | 11.0% | 370 | 4,682 | 983 | 3,699 |
| 5 | 2031-10-29 | 27,273 | 688 | 27,960 | 8.0% | 20,914 | 14,903 | 6,011 | 10.0% | 380 | 5,631 | 1,183 | 4,449 |
| 6 | 2032-10-29 | 29,182 | 715 | 29,897 | 7.0% | 22,482 | 15,606 | 6,876 | 9.5% | 385 | 6,491 | 1,363 | 5,128 |
| 7 | 2033-10-29 | 30,933 | 737 | 31,669 | 6.0% | 23,910 | 16,310 | 7,601 | 9.0% | 390 | 7,211 | 1,514 | 5,696 |
| 8 | 2034-10-29 | 32,479 | 751 | 33,230 | 5.0% | 25,155 | 17,014 | 8,141 | 8.7% | 400 | 7,741 | 1,626 | 6,116 |
| 9 | 2035-10-29 | 33,941 | 766 | 34,707 | 4.5% | 26,343 | 17,666 | 8,677 | 8.5% | 405 | 8,272 | 1,737 | 6,535 |
| 10 | 2036-10-29 | 35,298 | 782 | 36,080 | 4.0% | 27,421 | 18,220 | 9,200 | 8.3% | 410 | 8,790 | 1,846 | 6,944 |

## O2 owner cash

| P | Net income | + D&A | − Capex | − WC investment | − Commissions | Owner cash | Margin | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,486 | 1,387 | 647 | (307) | 203 | 2,329 | 12.6% | 1.0918 | 2,133 |
| 2 | 2,244 | 1,433 | 758 | (257) | 232 | 2,943 | 14.0% | 1.1920 | 2,469 |
| 3 | 2,998 | 1,414 | 872 | (251) | 271 | 3,520 | 14.9% | 1.3015 | 2,705 |
| 4 | 3,699 | 1,373 | 984 | (233) | 311 | 4,010 | 15.5% | 1.4209 | 2,822 |
| 5 | 4,449 | 1,314 | 1,090 | (205) | 350 | 4,528 | 16.2% | 1.5514 | 2,919 |
| 6 | 5,128 | 1,286 | 1,196 | (194) | 389 | 5,023 | 16.8% | 1.6938 | 2,965 |
| 7 | 5,696 | 1,267 | 1,298 | (177) | 412 | 5,430 | 17.1% | 1.8493 | 2,936 |
| 8 | 6,116 | 1,263 | 1,396 | (156) | 432 | 5,707 | 17.2% | 2.0190 | 2,827 |
| 9 | 6,535 | 1,249 | 1,492 | (148) | 451 | 5,988 | 17.3% | 2.2044 | 2,716 |
| 10 | 6,944 | 1,263 | 1,624 | (137) | 469 | 6,252 | 17.3% | 2.4067 | 2,598 |

## O2 operating balance sheet

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt | Owner distribution |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,905) | 1,967 | 15,790 | 1,500 | 12,353 | 7,600 | 2,329 |
| 2 | (7,162) | 2,199 | 15,116 | 1,500 | 11,653 | 7,600 | 2,943 |
| 3 | (7,412) | 2,470 | 14,574 | 1,500 | 11,132 | 7,600 | 3,520 |
| 4 | (7,646) | 2,781 | 14,185 | 1,500 | 10,821 | 7,600 | 4,010 |
| 5 | (7,851) | 3,131 | 13,961 | 1,500 | 10,741 | 7,600 | 4,528 |
| 6 | (8,045) | 3,519 | 13,872 | 1,500 | 10,846 | 7,600 | 5,023 |
| 7 | (8,222) | 3,931 | 13,903 | 1,500 | 11,113 | 7,600 | 5,430 |
| 8 | (8,378) | 4,363 | 14,036 | 1,500 | 11,521 | 7,600 | 5,707 |
| 9 | (8,526) | 4,814 | 14,279 | 1,500 | 12,068 | 7,600 | 5,988 |
| 10 | (8,663) | 5,283 | 14,640 | 1,500 | 12,760 | 7,600 | 6,252 |

## O2 partition tests

| P | Capital | Fracture | Displacement | Adj. growth | AI ACV | Third-party actions | Subscription | Renewal | Owner margin | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | 19.9% | 10% | 1% | 17,980 | 98% | 12.6% | 0 |
| 2 | 0/0 | 0/0 | 0/0 | 14.0% | 15% | 2% | 20,497 | 98% | 14.0% | 0 |
| 3 | 0/0 | 0/0 | 0/0 | 12.0% | 20% | 4% | 22,957 | 97.5% | 14.9% | 0 |
| 4 | 0/0 | 0/0 | 0/0 | 10.0% | 24% | 6% | 25,252 | 97.5% | 15.5% | 0 |
| 5 | 0/0 | 0/0 | 0/0 | 8.0% | 27% | 8% | 27,273 | 97.5% | 16.2% | O1=0 |
| 6 | 0/0 | 0/0 | 0/0 | 7.0% | 29% | 10% | 29,182 | 97% | 16.8% | 0 |
| 7 | 0/0 | 0/0 | 0/0 | 6.0% | 30% | 12% | 30,933 | 97% | 17.1% | 0 |
| 8 | 0/0 | 0/0 | 0/0 | 5.0% | 31% | 13% | 32,479 | 96.5% | 17.2% | 0 |
| 9 | 0/0 | 0/0 | 0/0 | 4.5% | 32% | 14% | 33,941 | 96.5% | 17.3% | 0 |
| 10 | 0/0 | 0/0 | 0/0 | 4.0% | 33% | 15% | 35,298 | 96% | 17.3% | **O2 residual/1** |

O2 does not accidentally satisfy O1 because subscription, third-party action and owner-cash tests miss the P5 deadline.

## O2 terminal and value

| Explicit PV | g | P10 owner cash | Terminal value | PV terminal | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5-ratio sensitivity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 27,091 | 2.5% | 6,252 | 95,931 | 39,859 | 7,511 | 74,461 | **$70.91** | $83.28 | $61.81 | $67.23 |

P10 net reinvestment is $693, or 10.0% of net income. Terminal RONIC is 25.1%, supported by the structural installed-workflow switching-cost moat. The 59.2% P9–P10 balance-sheet return includes final margin expansion and is not perpetuated.

# O3 — Open-agent squeeze

O3 models sustained external-vendor displacement of ServiceNow’s front-door or control role.

## O3 income and owner cash schedules

| P | End date | Subscription | Services | Revenue | Sub growth | Operating income | Net income | D&A | Capex | WC investment | Commissions | Owner cash | Margin | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 16,300 | 500 | 16,800 | 8.7% | 1,680 | 1,065 | 1,260 | 504 | (68) | 185 | 1,704 | 10.1% | 1,561 |
| 2 | 2028-10-29 | 17,441 | 525 | 17,966 | 7.0% | 1,437 | 883 | 1,258 | 539 | (58) | 198 | 1,462 | 8.1% | 1,226 |
| 3 | 2029-10-29 | 18,313 | 541 | 18,853 | 5.0% | 1,131 | 633 | 1,225 | 603 | (44) | 207 | 1,092 | 5.8% | 839 |
| 4 | 2030-10-29 | 18,862 | 541 | 19,403 | 3.0% | 970 | 474 | 1,164 | 640 | (27) | 204 | 822 | 4.2% | 578 |
| 5 | 2031-10-29 | 19,051 | 530 | 19,581 | 1.0% | 1,175 | 628 | 1,077 | 666 | (9) | 196 | 852 | 4.4% | 549 |
| 6 | 2032-10-29 | 19,051 | 514 | 19,565 | 0.0% | 1,370 | 778 | 978 | 685 | 1 | 196 | 875 | 4.5% | 516 |
| 7 | 2033-10-29 | 18,860 | 499 | 19,359 | (1.0)% | 1,549 | 915 | 891 | 697 | 10 | 194 | 905 | 4.7% | 489 |
| 8 | 2034-10-29 | 18,577 | 489 | 19,066 | (1.5)% | 1,716 | 1,040 | 820 | 705 | 15 | 191 | 949 | 5.0% | 470 |
| 9 | 2035-10-29 | 18,392 | 484 | 18,875 | (1.0)% | 1,888 | 1,171 | 774 | 717 | 10 | 189 | 1,030 | 5.5% | 467 |
| 10 | 2036-10-29 | 18,392 | 484 | 18,875 | 0.0% | 2,076 | 1,316 | 755 | 717 | 0 | 189 | 1,165 | 6.2% | 484 |

Interest rises from $315 to $410, and positive pretax income is taxed at 22% in P1 and 21% thereafter. SBC declines from 14.5% to 10.0% of revenue.

## O3 operating balance sheet

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,666) | 1,949 | 15,774 | 1,500 | 12,556 | 7,600 |
| 2 | (6,725) | 2,146 | 15,055 | 1,500 | 11,977 | 7,600 |
| 3 | (6,769) | 2,354 | 14,433 | 1,500 | 11,518 | 7,600 |
| 4 | (6,797) | 2,558 | 13,909 | 1,500 | 11,170 | 7,600 |
| 5 | (6,805) | 2,753 | 13,498 | 1,500 | 10,946 | 7,600 |
| 6 | (6,805) | 2,949 | 13,205 | 1,500 | 10,849 | 7,600 |
| 7 | (6,794) | 3,143 | 13,011 | 1,500 | 10,859 | 7,600 |
| 8 | (6,780) | 3,333 | 12,897 | 1,500 | 10,950 | 7,600 |
| 9 | (6,770) | 3,522 | 12,840 | 1,500 | 11,092 | 7,600 |
| 10 | (6,770) | 3,711 | 12,802 | 1,500 | 11,243 | 7,600 |

## O3 partition tests

| P | Capital | Fracture | Displacement | Adj. growth | AI ACV | Third-party actions | Subscription | Renewal | Owner margin | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | 8.7% | 8% | 1% | 16,300 | 97% | 10.1% | 0 |
| 2 | 0/0 | 0/0 | 1/0 | 7.0% | 10% | 2% | 17,441 | 96% | 8.1% | 0 |
| 3 | 0/0 | 0/0 | 1/0 | 5.0% | 12% | 2% | 18,313 | 95% | 5.8% | 0 |
| 4 | 0/0 | 0/0 | 1/0 | 3.0% | 13% | 2% | 18,862 | 94% | 4.2% | 0 |
| 5 | 0/0 | 0/0 | 1/0 | 1.0% | 13% | 2% | 19,051 | 93% | 4.4% | 0 |
| 6 | 0/0 | 0/0 | 1/0 | 0.0% | 12% | 2% | 19,051 | 92% | 4.5% | 0 |
| 7 | 0/0 | 0/0 | 1/0 | (1.0)% | 11% | 2% | 18,860 | 91% | 4.7% | 0 |
| 8 | 0/0 | 0/0 | 1/0 | (1.5)% | 10% | 2% | 18,577 | 90% | 5.0% | 0 |
| 9 | 0/0 | 0/0 | 1/0 | (1.0)% | 9% | 2% | 18,392 | 89% | 5.5% | 0 |
| 10 | 0/0 | 0/0 | **1/1** | 0.0% | 8% | 2% | 18,392 | 88% | 6.2% | **O3/1** |

O3 does not satisfy O4 because no acquisition, implementation, security or compliance fracture occurs. It does not satisfy O1 because the AI, third-party-action, renewal and owner-cash tests fail.

## O3 terminal and value

| Explicit PV | g | P10 owner cash | Terminal value | PV terminal | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5-ratio sensitivity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 7,181 | 1.0% | 1,165 | 14,389 | 5,979 | 7,511 | 20,671 | **$19.69** | $21.38 | $18.36 | $17.38 |

P10 net reinvestment is $151, or 11.5% of net income. Terminal RONIC is **8.7%**, below `r`; no terminal excess return survives. The 96.1% P9–P10 balance-sheet return reflects the final margin-recovery year on little incremental capital and is not used in terminal value.

# O4 — Integration fracture

The fracture causes impairment, abandonment or customer-trust damage, renewal below 90%, and two consecutive periods below an 8% owner-cash margin.

## O4 income and owner cash schedules

| P | End date | Subscription | Services | Revenue | Sub growth | Operating income | Net income | D&A | Capex | WC investment | Commissions | Owner cash | Margin | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 14,950 | 450 | 15,400 | (0.3)% | (770) | (1,085) | 1,309 | 385 | 2 | 154 | **(317)** | (2.1)% | (290) |
| 2 | 2028-10-29 | 14,202 | 427 | 14,630 | (5.0)% | (1,170) | (1,490) | 1,170 | 366 | 38 | 132 | **(856)** | (5.9)% | (718) |
| 3 | 2029-10-29 | 13,918 | 415 | 14,333 | (2.0)% | (287) | (617) | 1,075 | 401 | 15 | 115 | **(73)** | (0.5)% | (56) |
| 4 | 2030-10-29 | 14,058 | 415 | 14,472 | 1.0% | 289 | (81) | 941 | 434 | (7) | 101 | 332 | 2.3% | 233 |
| 5 | 2031-10-29 | 14,339 | 419 | 14,758 | 2.0% | 738 | 283 | 856 | 472 | (14) | 103 | 577 | 3.9% | 372 |
| 6 | 2032-10-29 | 14,769 | 427 | 15,196 | 3.0% | 1,064 | 536 | 805 | 517 | (22) | 106 | 740 | 4.9% | 437 |
| 7 | 2033-10-29 | 15,212 | 436 | 15,648 | 3.0% | 1,252 | 681 | 782 | 563 | (23) | 110 | 813 | 5.2% | 440 |
| 8 | 2034-10-29 | 15,516 | 440 | 15,956 | 2.0% | 1,436 | 818 | 750 | 606 | (15) | 96 | 882 | 5.5% | 437 |
| 9 | 2035-10-29 | 15,749 | 445 | 16,193 | 1.5% | 1,619 | 959 | 696 | 664 | (12) | 97 | 906 | 5.6% | 411 |
| 10 | 2036-10-29 | 15,906 | 449 | 16,355 | 1.0% | 1,799 | 1,097 | 654 | 703 | (8) | 98 | 958 | 5.9% | 398 |

Owner funding of $317, $856 and $73 in P1–P3 is valued as negative cash flow at `r`, without changing the share count.

## O4 operating balance sheet

| P | WC balance | Deferred commissions | Long-lived assets | Operating cash | Invested capital | Debt | Distribution/(funding) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | (6,596) | 1,918 | 15,606 | 1,500 | 12,428 | 7,600 | (317) |
| 2 | (6,558) | 2,050 | 14,801 | 1,500 | 11,793 | 7,600 | (856) |
| 3 | (6,543) | 2,164 | 14,128 | 1,500 | 11,249 | 7,600 | (73) |
| 4 | (6,550) | 2,266 | 13,621 | 1,500 | 10,837 | 7,600 | 332 |
| 5 | (6,564) | 2,369 | 13,237 | 1,500 | 10,542 | 7,600 | 577 |
| 6 | (6,586) | 2,475 | 12,949 | 1,500 | 10,338 | 7,600 | 740 |
| 7 | (6,609) | 2,585 | 12,730 | 1,500 | 10,206 | 7,600 | 813 |
| 8 | (6,624) | 2,681 | 12,586 | 1,500 | 10,142 | 7,600 | 882 |
| 9 | (6,636) | 2,778 | 12,554 | 1,500 | 10,195 | 7,600 | 906 |
| 10 | (6,644) | 2,876 | 12,603 | 1,500 | 10,334 | 7,600 | 958 |

## O4 partition tests

| P | Capital | Named fracture/pass | Displacement | Adj. growth | AI ACV | Third-party actions | Subscription | Renewal | Owner margin | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 1/0 | 0/0 | (0.3)% | 8% | 1% | 14,950 | 92% | (2.1)% | 0 |
| 2 | 0/0 | **1/1** | 0/0 | (5.0)% | 8% | 1% | 14,202 | 86% | (5.9)% | **O4/1** |
| 3 | 0/0 | 1/1 | 0/0 | (2.0)% | 7% | 1% | 13,918 | 88% | (0.5)% | O4/1 |
| 4 | 0/0 | 1/1 | 0/0 | 1.0% | 8% | 1% | 14,058 | 90% | 2.3% | O4/1 |
| 5 | 0/0 | 1/1 | 0/0 | 2.0% | 9% | 1% | 14,339 | 91% | 3.9% | O4/1 |
| 6 | 0/0 | 1/1 | 0/0 | 3.0% | 10% | 1% | 14,769 | 92% | 4.9% | O4/1 |
| 7 | 0/0 | 1/1 | 0/0 | 3.0% | 10% | 1% | 15,212 | 92% | 5.2% | O4/1 |
| 8 | 0/0 | 1/1 | 0/0 | 2.0% | 10% | 1% | 15,516 | 93% | 5.5% | O4/1 |
| 9 | 0/0 | 1/1 | 0/0 | 1.5% | 10% | 1% | 15,749 | 93% | 5.6% | O4/1 |
| 10 | 0/0 | 1/1 | 0/0 | 1.0% | 10% | 1% | 15,906 | 93% | 5.9% | O4/1 |

The earlier fracture gate prevents overlap with O3 even though growth is weak.

## O4 terminal and value

| Explicit PV | g | P10 owner cash | Terminal value | PV terminal | Excess assets | Equity value | Per share | r−100bp | r+100bp | P5-ratio sensitivity |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1,665 | 1.0% | 958 | 11,832 | 4,916 | 7,511 | 14,092 | **$13.42** | $14.75 | $12.40 | $11.34 |

Net reinvestment is $139, or 12.7% of net income. Terminal RONIC is **7.9%**, below `r`. The 99.2% P9–P10 balance-sheet return is a recovery-year margin effect and is not used in terminal value.

# O5 — Capital reset

The representative path enters an equity-wiping restructuring in P2. Common funds pre-event shortfalls and receives zero recovery **[J]**. This represents the outcome mechanism and is not a claim that the current balance sheet is insolvent.

## O5 event schedule

| P | End date | Revenue | Operating income | Interest | Tax | Net income | D&A | Capex | WC investment | Commissions | Owner funding | Discount factor | PV |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-10-29 | 13,400 | (1,340) | 350 | 0 | (1,690) | 1,206 | 268 | 102 | 67 | **(921)** | 1.0918 | (843) |
| 2 | 2028-10-29 | 8,200 | (2,050) | 500 | 0 | (2,550) | 820 | 82 | 260 | 0 | **(2,072)** | 1.1920 | (1,738) |

| Item | Amount |
|---|---:|
| PV of owner funding | (2,582) |
| Common recovery | 0 |
| Excess assets added separately | 0; consumed or available to senior claims |
| Unfloored value/share | **$(2.46)** |
| Reported value/share | **$0.00** |
| Unfloored at r−100bp / r / r+100bp | $(2.50) / $(2.46) / $(2.42) |

## O5 partition tests

| P | Capital event | Fracture | Displacement | Adj. growth | AI ACV | Subscription | Renewal | Owner margin | Assigned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 1 | 0/0 | 0/0 | 0/0 | (13.4)% | 5% | 13,000 | 90% | (6.9)% | 0 |
| 2 | **1/1** | N/A | N/A | (38.5)% | 0% | 8,000 | 75% | (25.3)% | **O5/1** |
| 3–10 | 1/1 | N/A | N/A | N/A | N/A | N/A | N/A | N/A | O5/1 |

After P2 the original common security has been extinguished, so operating tests are no longer defined.

## Terminal and cross-outcome checks

- P10 revenue growth is approximately 5.0%, 4.0%, 0.0% and 1.0% in O1–O4 versus terminal growth of 3.0%, 2.5%, 1.0% and 1.0%. Each is within two points.
- O1 and O2 exceed the 9.18% hurdle only through named structural barriers: installed-workflow switching costs and, in O1, demonstrated ecosystem control.
- O3 and O4 terminal RONIC is below the hurdle.
- Historical 2025 and TTM net reinvestment was negative because deferred-revenue funding and D&A exceeded net capital requirements. Historical `g/reinvestment` RONIC is therefore not meaningful; the invested-capital schedules provide the second check.
- The pre-fade sensitivity holds P5 operating, D&A, capex and commission ratios through P10 while retaining the outcome’s revenue path and terminal growth.
- The $2,050 strategic-investment portfolio enters at carrying value. A write-down changes every operating outcome dollar-for-dollar before division by 1,050 million shares.
- No outcome or probability changed because of its resulting value.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| Initial representative DCF | O1 | 0.30 → 0.30 | Not modeled → $110.86 |
| Initial representative DCF | O2 | 0.49 → 0.49 | Not modeled → $70.91 |
| Initial representative DCF | O3 | 0.12 → 0.12 | Not modeled → $19.69 |
| Initial integration-fracture DCF | O4 | 0.08 → 0.08 | Not modeled → $13.42 |
| Capital-reset valuation; floor binds | O5 | 0.01 → 0.01 | Not modeled → $0.00; unfloored $(2.46) |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | AI execution standard | 0.30 | **$110.86** |
| O2 | Workflow compounder | 0.49 | **$70.91** |
| O3 | Open-agent squeeze | 0.12 | **$19.69** |
| O4 | Integration fracture | 0.08 | **$13.42** |
| O5 | Capital reset | 0.01 | **$0.00** |
|  | Probability-weighted scenario value | **1.00** | **$71.44** |