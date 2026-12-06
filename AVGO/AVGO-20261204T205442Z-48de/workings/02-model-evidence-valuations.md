# Model evidence and sensitivity checks

Valuation date December 4, 2026. Treasury nominal 10-year 5.08% December 3, Damodaran ERP 4.62% December 1, required return 9.70%. Terminal growth 3.60%. Shares 4.894629865bn. Excess assets $35.4318901099bn. Debt share 61.079/140.794 = 43.381820248%. Weighted value $202.48/share.

| ID | Assumption | Base and tested range | Weighted $/share at low/high | Finding |
|---|---|---|---|---|
| N1 | AI deliverable volumes, all continuing | Path multiplier 1.00, .70–1.27 by P6 | 166.12 / 235.20 | Hold. Core Scientific 485 MW billing vs 590 signed and Applied Digital 1,560 MW scheduled by 2028. LBNL reference 649 TWh U.S. demand in 2030, not a company volume forecast. |
| N2 | Revenue per served GW, all continuing | Terminal 4.12–7.07 USD bn/GW across cases, .75–1.20 multipliers | 172.18 / 226.72 | Hold or unsettled. AMD/Meta first 1 GW firm, 6 GW includes conditional tranches and warrants. CoreWeave $56.778bn net PP&E and >1.7 GW live is a total system stock, no AVC transaction price. |
| N3 | AI direct cost, all continuing | Final accelerator/rack 44%–58% by case, common −7.5/+10.5pp test | 219.88 / 178.13 | Raise B cost from 55% to 58% by P5–10. Dell FY26 13.7% product GM, SMCI Sep 2026 12.7% GM and Arista Q3 63.6% bound the component mix. Maintain others. |
| N4 | Terminal growth, all continuing | 3.6%, 2.6–4.4% | 191.54 / 214.13 | Hold. CBO nominal long-run comparison 3.8% in 2031–36; Fed long-run real and PCE both 2%. Discount for hardware price/product cycles. |
| N5 | Cash-normalized tax, all continuing | 15.5% → 18%, terminal 15.5–23% test | 208.46 / 190.53 | Hold. US 21%, OECD 15% with scope and safe harbors. Filing’s Q3 cash and book rates differ; model pays known August $2.186bn global minimum tax liability as a separate P1 operating reinvestment. |

Sources retrieved 2026-12-04. [Treasury yield curve](https://www.treas.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve) [Damodaran home](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) [LBNL 2025 update](https://seta.lbl.gov/publications/united-states-data-center-energy-2025) [Core Scientific Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1839341/000183934126000030/core-20260930.htm) [Applied Digital November slides](https://www.sec.gov/Archives/edgar/data/1144879/000114487926000069/apldpresentation11232026.htm) [AMD Meta 8-K](https://www.sec.gov/Archives/edgar/data/2488/000000248826000045/amd-20260223.htm) [CoreWeave Q3 10-Q](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm) [CoreWeave Q3 earnings](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000461/coreweave3q26earningspress.htm) [Dell FY26 10-K](https://www.sec.gov/Archives/edgar/data/1571996/000157199626000008/dell-20260130.htm) [SMCI FY27 Q1](https://www.sec.gov/Archives/edgar/data/1375365/000137536526000026/exhibit991_20260930.htm) [Arista Q3 2026 financial results](https://www.sec.gov/Archives/edgar/data/1596532/000159653226000252/ex991q326-earningsrelease.htm) [CBO outlook Table 2-1](https://www.cbo.gov/system/files/2026-02/61882-Outlook-2026.pdf#page=35) [Fed September projections](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm) [OECD global minimum tax](https://www.oecd.org/en/topics/global-minimum-tax.html) [IRS Publication 542](https://www.irs.gov/publications/p542).

| ID | Probability | Value/share | Minus 100bp | Plus 100bp | No new borrow | P6 ratios held |
|---|---:|---:|---:|---:|---:|---:|
| A | .35 | 231.12 | 273.05 | 200.86 | 214.77 | 238.30 |
| B | .20 | 292.46 | 349.34 | 251.57 | 268.81 | 304.70 |
| C | .15 | 115.03 | 129.33 | 104.10 | 105.36 | 115.98 |
| D | .10 | 203.60 | 239.33 | 177.77 | 189.63 | 212.09 |
| E | .10 | 145.49 | 171.11 | 127.04 | 135.39 | 144.93 |
| F | .02 | 0 | 0 | 0 | 0 | 0 |
| G | .08 | 136.70 | 159.26 | 120.38 | 127.84 | 136.80 |

| ID | Normalized last-year EBIT margin | R | Reinvestment/NOPAT |
|---|---:|---:|---:|
| A | 49.35% | 14.00% | 25.71% |
| B | 38.35% | 14.00% | 25.71% |
| C | 44.86% | 9.70% | 37.11% |
| D | 45.98% | 14.00% | 25.71% |
| E | 47.65% | 14.00% | 25.71% |
| G | 46.25% | 14.00% | 25.71% |

F valuation uses $72bn enterprise proceeds plus $8bn cash less $61.079bn contractual debt, $32bn net lease claims, $12bn uncovered supplier unwind and $5bn administration and priority claims. P3 raw -$30.079bn, discounted -$4.66/share, floor $0. A–E and G all positive before the floor. No external stock price, targets or consensus used.
