# Tencent Music Entertainment Group — model

**Constants** — `r = 0.0508 + 0.0462 = 0.0970` (9.70%). U.S. Treasury nominal 10-year par yield **5.08% on December 3, 2026**. Damodaran trailing-12-month adjusted-payout implied U.S. equity risk premium **4.62% on December 1, 2026**. Valuation date **December 4, 2026**. **1,552.570984 million diluted ADS equivalents**, **$9,312.50 million of excess assets net of other claims**, **`L = 70.52485%`**, and **`g = 2.00%`**. Amounts are in USD millions except per-ADS and per-user figures. RMB is translated at the research rate of **6.6710 per USD**. All sources were retrieved December 4, 2026. [U.S. Treasury, Daily Treasury Par Yield Curve CMT Rates, December 3 row](https://home.treasury.gov/?trk=public_post_comment-text), [Aswath Damodaran, Equity Risk Premiums, December 1 adjusted-payout figure](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm)

## 1. Forecasts and values

### Opening balances and period 1

**Period 1 runs from December 5, 2026 through December 4, 2027.** It includes 27 days of forecast Q4 2026 and 338 days of forecast FY2027. Q4 revenue is estimated at **$1,404 million**, comprising $684 million of paid music, $391 million of music marketing and consumption, $150 million of spoken audio and $179 million of social and other sales. This is 4.8% above Q3’s $1,340 million, filed as RMB8,941 million, and 8.4% above Q4 2025’s $1,295 million, filed as RMB8,641 million. The Q4 estimate allows for a full quarter of Ximalaya, holiday-period merchandise and events, continued SVIP growth and weaker gifting. TME did not provide a numerical Q4 group forecast in the results release or prepared remarks. Estimated FY2026 revenue is **$5,267 million**, using the filed nine-month base of RMB25,769 million. [Tencent Music, Q3 2026 6-K, financial review and pp. 7–9](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [Tencent Music, Q3 2026 prepared remarks, pp. 7–9](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf), [Tencent Music, FY2025 results, Q4 income statement](https://www.sec.gov/Archives/edgar/data/1744676/000095010326003848/dp243494_ex9901.htm)

**Cash earned through December 4 enters opening assets.** From September 30 to the valuation date, the model adds $184.56 million of estimated retained cash generation and deducts a $125 million allowance for possible pre-date repurchases. The former is 65/92 of estimated Q4 common net income plus D&A less investment. The estimate assumes flat normalized Q4 working capital and no net debt movement in the bridge. TME’s $1 billion program had used about $700 million by September. The actual interim cash flows, buyback trades and December securities marks are unverified. The $125 million is a cash allowance. The denominator remains the research point estimate of 1.553 billion diluted ADS equivalents, with the filed Q3 average of 1.580 billion as a cross-check. [Tencent Music, Q3 2026 6-K, repurchases, balance sheet, cash flow and EPS tables](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [Tencent Music, June 2026 interim statements, Notes 18 and 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm)

**The excess-asset bridge starts with $7,718.78 million of September liquidity**, filed as RMB51,492 million. After the pre-date movement, deduct $300 million for operations and a $550 million estimate for unavailable balances. Apply a 5% remittance allowance to the remaining cash, leaving about **$6,582 million**. Add about **$2,510 million** for 90% of listed financial assets, filed as RMB18,608 million, and **$287 million** for half of the other financial and equity-accounted investments, filed at a combined RMB3,833 million. Deduct **$67 million** for noncontrolling-interest puts, using the June carrying values of RMB448 million as a September proxy. The 90% and 50% realizability assumptions allow for taxes, restrictions and the operating relevance of some strategic stakes. The filings do not identify September liquidity by legal entity. Interest on these balances, distributions from holdings and investment gains are excluded from earnings. Opening debt stays in the forecast, where its interest and incremental financing affect owners’ cash flow. [Tencent Music, Q3 2026 6-K, pp. 10–11](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [Tencent Music, June 2026 interim statements, Notes 14–17 and 23](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [Tencent Music, FY2025 Form 20-F, condensed legal-entity schedules and Note 10](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm)

**September invested capital is $4,626.64 million.** In filed RMB millions, start with 80,581 of book equity and 21,767 of interest-bearing debt, deduct 51,492 of liquidity and 22,441 of investments, and add 448 of put claims reclassified as financing. Translate and add the $300 million operating reserve. Debt is **$3,262.93 million**, giving the unrounded `L` used in the script. Lease assets and liabilities stay in operating capital and forecast cash rent sits in delivery and overhead. Regular pension contributions sit in payroll. Trade and creator payables, deferred revenue, operating accruals and taxes are operating liabilities. The puts are separate financing claims. The model applies `L` to signed net investment and charges interest on opening debt. Existing notes are refinanced at maturity. The no-new-borrowing sensitivity holds the opening principal in place and refinances it as it matures. [Tencent Music, Q3 2026 6-K, balance sheet](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [Tencent Music, FY2025 Form 20-F, Notes 8, 14 and 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [Tencent Music, September 2026 note term sheets](https://www.sec.gov/Archives/edgar/data/1744676/000119312526381902/d87523dfwp.htm)

### Schedule conventions

Periods 1–10 end each December 4 from 2027 to 2036. All three paths reach growth within two percentage points of `g` by period 10. The research revenue sizes are retained. In the schedules, music is paid recorded-music membership. Ads, shows, merchandise and licensing are other music revenue. Audio includes its own memberships, ads and licensing. NCI is the noncontrolling share of income. WCI is working-capital investment, including changes in the operating cash reserve. Fixed capital includes goodwill and rolls by capex plus other reinvestment less D&A.

For each balance sheet, add **$199.82 million of other operating assets** to working assets and fixed capital. Funding is working liabilities, **$540.40 million of other operating liabilities**, debt, common book equity and **$425.57 million of minority book equity**. The model reconciles all 30 balance sheets and segment totals before rounding. Earnings include recurring SBC. Common equity rolls by common net income less owner cash flow, with a negative owner flow treated as a contribution at fixed shares. Cash flows are discounted at period end. [Forecast inputs](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/02-model-inputs.ps1), [DCF and reconciliation script](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/02-model-dcf.ps1), [Detailed annual schedules](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/02-model-schedules.csv)

### A — Subscription Maturation

**$16.54 per ADS.** Revenue of **$6.55 billion in P5** and **$8.18 billion in P10** is 3.9% below and 0.7% above the research sizes. The music build reaches 156 million payers at $2.01 per month in FY2031 and 181 million at $2.29 in FY2036. Annual revenue growth accelerates from 2.9% in P1 to about 5% as paid conversion and premium tier mix offset gifting losses. It tapers to 3.09% in P10 as conversion slows and free reach contracts. Core margin rebuilds from Q3 2026’s 25.6% to 27.0% in P1 and 30.5% in P5. Product and administrative costs grow more slowly than paid revenue, and early acquisition amortization fades. Later, royalty renewal, promotion and sustaining content spending take the margin back to 28.1%. P10 cash capex is 4.2% of revenue, with additional rights and content reinvestment shown separately. [Tencent Music, FY2025 Form 20-F, Item 5.A and Note 8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [Tencent Music, Q3 2026 prepared remarks, pp. 7–9](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf)

| P | Music | Ads | Shows | Merch. | Lic. | Audio | Social | Revenue | EBIT | Margin | Interest | Tax | NCI | Common NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,770 | 662 | 93 | 477 | 216 | 507 | 695 | 5,420 | 1,464 | 27.0% | 108 | 244 | 41 | 1,071 |
| 2 | 2,983 | 667 | 111 | 512 | 225 | 511 | 639 | 5,648 | 1,578 | 27.9% | 109 | 270 | 42 | 1,156 |
| 3 | 3,216 | 676 | 136 | 561 | 227 | 521 | 583 | 5,920 | 1,704 | 28.8% | 110 | 299 | 44 | 1,251 |
| 4 | 3,483 | 684 | 165 | 612 | 228 | 533 | 530 | 6,234 | 1,850 | 29.7% | 111 | 333 | 47 | 1,360 |
| 5 | 3,741 | 692 | 196 | 663 | 230 | 544 | 479 | 6,546 | 1,998 | 30.5% | 132 | 364 | 49 | 1,453 |
| 6 | 4,004 | 704 | 225 | 724 | 230 | 563 | 441 | 6,892 | 2,089 | 30.3% | 140 | 383 | 52 | 1,514 |
| 7 | 4,251 | 716 | 255 | 786 | 230 | 583 | 405 | 7,227 | 2,167 | 30.0% | 144 | 401 | 54 | 1,568 |
| 8 | 4,532 | 728 | 287 | 851 | 230 | 604 | 371 | 7,604 | 2,261 | 29.7% | 150 | 422 | 57 | 1,632 |
| 9 | 4,771 | 734 | 311 | 908 | 232 | 628 | 353 | 7,938 | 2,277 | 28.7% | 156 | 431 | 60 | 1,630 |
| 10 | 4,959 | 736 | 325 | 943 | 232 | 643 | 344 | 8,182 | 2,300 | 28.1% | 164 | 438 | 61 | 1,637 |

| P | D&A | Capex | WCI | Other inv. | Net borrowing | Owner CF | PV | Working assets | Working liab. | Fixed capital | Debt | Common book |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 249 | 184 | 66 | 39 | 28 | 1,060 | 966 | 1,628 | 2,471 | 5,850 | 3,291 | 949 |
| 2 | 245 | 193 | −19 | 47 | −17 | 1,163 | 967 | 1,700 | 2,562 | 5,845 | 3,275 | 942 |
| 3 | 241 | 204 | −20 | 59 | 2 | 1,250 | 947 | 1,776 | 2,659 | 5,867 | 3,276 | 942 |
| 4 | 237 | 217 | −24 | 71 | 19 | 1,352 | 934 | 1,865 | 2,771 | 5,918 | 3,295 | 950 |
| 5 | 230 | 229 | −20 | 84 | 44 | 1,435 | 903 | 1,951 | 2,877 | 6,001 | 3,340 | 969 |
| 6 | 235 | 248 | −12 | 113 | 80 | 1,481 | 850 | 2,054 | 2,992 | 6,127 | 3,420 | 1,002 |
| 7 | 239 | 267 | −7 | 145 | 117 | 1,519 | 794 | 2,154 | 3,100 | 6,300 | 3,537 | 1,051 |
| 8 | 244 | 288 | −9 | 181 | 153 | 1,568 | 748 | 2,266 | 3,221 | 6,525 | 3,689 | 1,115 |
| 9 | 259 | 320 | 10 | 257 | 231 | 1,534 | 667 | 2,380 | 3,324 | 6,843 | 3,921 | 1,212 |
| 10 | 270 | 343 | 1 | 308 | 270 | 1,525 | 604 | 2,459 | 3,402 | 7,224 | 4,191 | 1,324 |

### B — Artist Commerce

**$19.37 per ADS.** Revenue of **$7.67 billion in P5** and **$11.67 billion in P10** is 3.5% below and 2.2% above the research sizes. Music reaches 166 million payers at $2.11 in FY2031 and 211 million at $2.59 in FY2036. Revenue accelerates through P8 as repeat programs add shows, merchandise, premium features and sponsorship inventory. By P10 the expansion is increasingly in volume and mix across an established roster, and growth slows to 3.73%. Margin rises from 26.7% to 28.6% in P8 as repeat events spread product, administrative and promotion costs. Artist guarantees, merchandise fulfillment and royalties keep the P10 margin at 27.8%. The larger business requires more prepayments, inventory and rights, with 5.0% P10 capex and separately modeled rights reinvestment. [Tencent Music, Q3 2026 prepared remarks, pp. 2–5 and 8](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf), [Live Nation, FY2025 Form 10-K, Items 1 and 7, concert economics](https://www.sec.gov/Archives/edgar/data/1335258/000133525826000009/lyv-20251231.htm)

| P | Music | Ads | Shows | Merch. | Lic. | Audio | Social | Revenue | EBIT | Margin | Interest | Tax | NCI | Common NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,807 | 677 | 104 | 489 | 216 | 513 | 695 | 5,502 | 1,468 | 26.7% | 108 | 245 | 41 | 1,074 |
| 2 | 3,097 | 714 | 148 | 565 | 229 | 549 | 642 | 5,944 | 1,601 | 26.9% | 113 | 275 | 45 | 1,168 |
| 3 | 3,440 | 757 | 206 | 660 | 235 | 597 | 589 | 6,483 | 1,762 | 27.2% | 115 | 313 | 49 | 1,285 |
| 4 | 3,785 | 801 | 273 | 759 | 241 | 648 | 539 | 7,046 | 1,931 | 27.4% | 119 | 353 | 53 | 1,406 |
| 5 | 4,172 | 847 | 351 | 862 | 247 | 702 | 490 | 7,671 | 2,124 | 27.7% | 145 | 396 | 58 | 1,526 |
| 6 | 4,679 | 903 | 456 | 1,020 | 255 | 774 | 449 | 8,536 | 2,386 | 28.0% | 156 | 450 | 64 | 1,716 |
| 7 | 5,230 | 962 | 578 | 1,190 | 264 | 853 | 409 | 9,485 | 2,681 | 28.3% | 163 | 512 | 71 | 1,935 |
| 8 | 5,824 | 1,024 | 717 | 1,372 | 272 | 936 | 372 | 10,518 | 3,009 | 28.6% | 171 | 582 | 79 | 2,177 |
| 9 | 6,278 | 1,065 | 792 | 1,491 | 279 | 993 | 353 | 11,251 | 3,167 | 28.1% | 182 | 621 | 84 | 2,279 |
| 10 | 6,537 | 1,087 | 834 | 1,560 | 283 | 1,026 | 344 | 11,671 | 3,246 | 27.8% | 194 | 641 | 88 | 2,324 |

| P | D&A | Capex | WCI | Other inv. | Net borrowing | Owner CF | PV | Working assets | Working liab. | Fixed capital | Debt | Common book |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 252 | 197 | 101 | 65 | 78 | 1,041 | 949 | 1,698 | 2,506 | 5,885 | 3,341 | 969 |
| 2 | 260 | 222 | −28 | 85 | 14 | 1,162 | 966 | 1,858 | 2,694 | 5,933 | 3,355 | 975 |
| 3 | 267 | 252 | −29 | 109 | 46 | 1,266 | 959 | 2,039 | 2,903 | 6,027 | 3,402 | 995 |
| 4 | 272 | 285 | −23 | 136 | 88 | 1,369 | 945 | 2,227 | 3,115 | 6,176 | 3,490 | 1,032 |
| 5 | 277 | 321 | −23 | 167 | 133 | 1,471 | 926 | 2,438 | 3,349 | 6,387 | 3,623 | 1,087 |
| 6 | 305 | 372 | −50 | 209 | 160 | 1,650 | 947 | 2,737 | 3,698 | 6,663 | 3,782 | 1,154 |
| 7 | 335 | 429 | −46 | 258 | 215 | 1,845 | 965 | 3,065 | 4,072 | 7,014 | 3,997 | 1,244 |
| 8 | 368 | 493 | −42 | 314 | 279 | 2,060 | 982 | 3,422 | 4,471 | 7,453 | 4,277 | 1,360 |
| 9 | 400 | 549 | −49 | 378 | 337 | 2,138 | 929 | 3,651 | 4,748 | 7,979 | 4,614 | 1,501 |
| 10 | 420 | 583 | −26 | 418 | 392 | 2,160 | 856 | 3,778 | 4,901 | 8,560 | 5,005 | 1,665 |

### C — Discovery Migration

**$8.83 per ADS.** Revenue of **$3.88 billion in P5** and **$3.09 billion in P10** is 4.7% and 3.8% below the research sizes. Music falls to 107 million payers at $1.63 in FY2031 and 86 million at $1.60 in FY2036. Revenue falls 3.2% in P1 and 6.8% in P5 as audience loss reaches paid cohorts and ad inventory. By P10 a smaller paid audience stabilizes and realized prices rise slightly from the trough. Growth reaches 1.03%. Margin falls from 24.0% in P1 to 15.4% in P5 as discounting, acquisition costs and royalty commitments absorb a greater share of sales. It recovers to 19.8% after contracts and support costs reset and defensive marketing declines. The business also gives up supplier float and customer prepayments during the contraction. That makes the period cash impact larger than the earnings decline alone. P10 maintenance capex is 3.4% of revenue. [QuestMobile, 2026 spring report, online music app competition](https://www.questmobile.com.cn/research/report/2049018976051183618/), [Tencent Music, FY2025 Form 20-F, royalty commitments and operating costs](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [NetEase Cloud Music, H1 2026, pp. 13–14](https://www.hkexnews.hk/listedco/listconews/sehk/2026/0924/2026092400333.pdf)

| P | Music | Ads | Shows | Merch. | Lic. | Audio | Social | Revenue | EBIT | Margin | Interest | Tax | NCI | Common NI |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,641 | 608 | 88 | 445 | 206 | 471 | 640 | 5,098 | 1,221 | 24.0% | 108 | 200 | 38 | 875 |
| 2 | 2,507 | 541 | 80 | 423 | 206 | 441 | 567 | 4,765 | 1,048 | 22.0% | 121 | 168 | 36 | 723 |
| 3 | 2,370 | 480 | 77 | 411 | 199 | 419 | 499 | 4,454 | 887 | 19.9% | 128 | 138 | 33 | 587 |
| 4 | 2,237 | 424 | 74 | 400 | 192 | 398 | 435 | 4,160 | 738 | 17.7% | 134 | 111 | 31 | 461 |
| 5 | 2,108 | 372 | 71 | 388 | 185 | 377 | 374 | 3,877 | 599 | 15.4% | 168 | 80 | 29 | 322 |
| 6 | 1,949 | 329 | 69 | 373 | 180 | 367 | 331 | 3,599 | 573 | 15.9% | 183 | 74 | 27 | 290 |
| 7 | 1,807 | 289 | 67 | 357 | 175 | 357 | 291 | 3,344 | 561 | 16.8% | 186 | 72 | 25 | 278 |
| 8 | 1,672 | 252 | 66 | 342 | 169 | 347 | 253 | 3,100 | 549 | 17.7% | 189 | 70 | 23 | 266 |
| 9 | 1,622 | 247 | 67 | 347 | 171 | 356 | 248 | 3,058 | 575 | 18.8% | 187 | 77 | 23 | 288 |
| 10 | 1,645 | 245 | 68 | 351 | 172 | 362 | 247 | 3,089 | 611 | 19.8% | 187 | 85 | 23 | 316 |

| P | D&A | Capex | WCI | Other inv. | Net borrowing | Owner CF | PV | Working assets | Working liab. | Fixed capital | Debt | Common book |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 238 | 169 | 231 | 32 | 136 | 818 | 746 | 1,553 | 2,232 | 5,837 | 3,399 | 994 |
| 2 | 223 | 152 | 118 | 29 | 53 | 701 | 582 | 1,474 | 2,035 | 5,795 | 3,452 | 1,016 |
| 3 | 207 | 136 | 106 | 27 | 44 | 569 | 431 | 1,396 | 1,851 | 5,751 | 3,496 | 1,034 |
| 4 | 192 | 122 | 95 | 25 | 35 | 446 | 308 | 1,320 | 1,679 | 5,705 | 3,531 | 1,049 |
| 5 | 178 | 109 | 85 | 23 | 28 | 311 | 196 | 1,245 | 1,519 | 5,659 | 3,559 | 1,060 |
| 6 | 161 | 103 | 38 | 26 | 4 | 288 | 165 | 1,159 | 1,395 | 5,627 | 3,562 | 1,062 |
| 7 | 145 | 98 | 33 | 29 | 10 | 274 | 143 | 1,081 | 1,284 | 5,608 | 3,573 | 1,066 |
| 8 | 131 | 93 | 30 | 31 | 16 | 260 | 124 | 1,005 | 1,177 | 5,601 | 3,589 | 1,073 |
| 9 | 123 | 99 | −6 | 87 | 40 | 272 | 118 | 988 | 1,167 | 5,664 | 3,629 | 1,090 |
| 10 | 121 | 105 | −7 | 124 | 72 | 286 | 113 | 995 | 1,181 | 5,772 | 3,701 | 1,120 |

### D and E — recoveries

| USD millions except per ADS | D — Contractual Control Loss | E — Financial Restructuring |
|---|---:|---:|
| Estimated accessible cash | 1,150 | 1,000 |
| Securities realizable by the affected estate | 2,050 | 1,250 |
| Other realizable assets and claims | 100 | 450 |
| Senior financial claims | −1,500 | −3,263 |
| Other priority claims | −300 | −250 |
| Enforcement, realization and restructuring costs | −300 | −350 |
| Residual before equity floor | 1,200 | −1,163 |
| Assumed period of realization | 5 | 5 |
| Unfloored present value per ADS | $0.49 | −$0.47 |
| **Floored present value per ADS** | **$0.49** | **$0.00** |

D assumes the Cayman group loses access to the core operating franchise but keeps a portion of legally accessible cash and securities. Senior claims in D include all three USD note tranches. Local bank lenders primarily look to local entities and claims, with a separate allowance for other claims reaching the modeled estate. E assumes a broader creditor process and impairment of the balance sheet that is sufficient to exhaust common equity. The liquidation and enforcement amounts and the five-year realization date are judgments. Entity-level positions in the distress states are not disclosed. The FY2025 legal-entity schedules and September debt and investments anchor the recoveries. [Tencent Music, FY2025 Form 20-F, VIE financial schedules and Item 3.D](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [Tencent Music, September 2026 prospectus supplement, ranking and default](https://www.sec.gov/Archives/edgar/data/1744676/000119312526382909/d87523d424b2.htm)

### Terminal value and equity bridge

`R = 9.70%` in all three operating outcomes. Research estimated **40.1% FY2025 and 32.9% TTM** operating returns on the existing book capital proxy. The terminal rule applies to **new** capital after the explicit forecast. At 2.00% growth it requires **20.62% of P11 NOPAT** to be reinvested. P10 net investment is $382 million, $556 million and $102 million in A, B and C, close to the P11 requirements. Existing operating costs and capital needs are carried through the transition. The terminal owner cash flow then follows the stipulated NOPAT reinvestment and borrowing formula. Terminal interest uses P10 closing debt and the refinanced coupon schedule. The perpetuity grows P11 owner cash flow at `g`. [Historical return calculation](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/01-research-financials.ps1), [Terminal and interest calculations](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/02-model-dcf.ps1)

| USD millions except per ADS | A | B | C |
|---|---:|---:|---:|
| P11 revenue | 8,346 | 11,904 | 3,151 |
| P11 EBIT | 2,346 | 3,311 | 623 |
| P11 NOPAT | 1,865 | 2,616 | 498 |
| P11 interest | 174 | 210 | 199 |
| P11 net income to common | 1,665 | 2,361 | 316 |
| P11 net investment | 385 | 539 | 103 |
| P11 net borrowing | 271 | 380 | 72 |
| P11 owner cash flow | 1,551 | 2,202 | 286 |
| Terminal value at P10 | 20,145 | 28,596 | 3,708 |
| Present value of terminal value | 7,982 | 11,330 | 1,469 |
| Present value of explicit cash flows | 8,379 | 9,425 | 2,927 |
| Excess assets, net | 9,313 | 9,313 | 9,313 |
| **Unfloored value per ADS** | **$16.54** | **$19.37** | **$8.83** |
| **Floored value per ADS** | **$16.54** | **$19.37** | **$8.83** |

## 2. Material assumptions

The annual paths interpolate unit and cost assumptions at FY2027, FY2031, FY2034 and FY2036. The payer counts have their own annual paths. These are conditional model judgments. Financial disclosures anchor the starting scale and cost relationships.

| Assumption | Outcomes and values | Evidence and application |
|---|---|---|
| Paid music and tier mix | A–C. FY2036 payer counts **181m / 211m / 86m**, premium mix **29.4% / 34.6% / 15.4%**, realized prices **$2.289 / $2.588 / $1.595** per month. | Payers × weighted light, standard and SVIP net price. FY2025 had 125.1m payers and $1.77 monthly ARPPU, filed as RMB11.8. The current mix and net realization are undisclosed. [TME FY2025 Form 20-F, Item 5.A](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm) |
| Ad inventory and monetization | A–C. FY2036 free music reach **369m / 452m / 206m**. Impressions per free listener **672 / 710 / 560** annually. Fill **68% / 71% / 61%**. Net yield **$4.36 / $4.78 / $3.48** per thousand filled impressions. | Reach × sellable impressions × fill × yield. TME disclosed H1 2026 advertising of **$378m**, from RMB2,524m, including advertising outside recorded music. Standalone inventory and net price are inferred. [TME interim statements, Note 8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) |
| Shows, merchandise and licenses | A–C. FY2036 **285 / 528 / 105** project-equivalent shows, **11.8k / 15.7k / 8.4k** paid seats each, at **$97 / $101 / $77** realized revenue per seat. Merchandise orders **30.7m / 46m / 13.5m** at **$30.80 / $34.00 / $26.00**. License and digital transactions **50m / 54m / 38m** at **$4.65 / $5.25 / $4.53**. | Units × recognized price or fee. Project equivalents combine differing event sizes and commercial roles. Use gross ticket or merchandise revenue where TME controls delivery and earned fees when acting as agent. Model direct event, merchandise and license costs at **81.5%, 73.5% and 44.5%** of each line. These rates are judgments given unavailable project accounts. [TME Q3 remarks, events and merchandise, pp. 3–5 and 8](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf), [Live Nation FY2025 10-K, Items 1 and 7](https://www.sec.gov/Archives/edgar/data/1335258/000133525826000009/lyv-20251231.htm) |
| Audio and social monetization | A–C. FY2036 audio reach **126m / 151m / 93m**, with **13.5% / 16.0% / 10.9%** conversion at **$2.01 / $2.18 / $1.95** a month. Social reaches **35m / 35m / 27m** active users. Payer conversion is about 4%. | Audio adds impressions × fill × yield and license receipts. Social uses participants × payer conversion × gift spend, plus other receipts. Audio rights and delivery absorb roughly 56%–58% of mature-case sales. Gift creator shares are about 47%, with delivery and other service costs additional. The estimates reflect purchase consolidation, a shrinking gifting line and SAMR limits on audio pricing and exclusivity. [TME interim 2026, Notes 8 and 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [SAMR Ximalaya decision, §§IV and VI](https://www.samr.gov.cn/fldes/tzgg/ftj/art/2026/art_871d4600a487446587a93e044216a5e5.html) |
| Royalties, delivery and ad costs | A–C. Music royalties reach **41.6% / 40.2% / 44.3%** of paid music revenue. C peaks at 45.8% around P5. Delivery and payments use **3.7%** of paid revenue plus **$0.36** per modeled paying and free listener annually. The direct advertising cost line is 34% of music ads, with shared listener delivery also charged. | Royalties use the greater of the variable take and an initial $377m commitment floor proxy, applied once. FY2025 aggregate service costs of RMB11,349m, or $1,701m, include royalties, creator shares and delivery. The disclosed floor is across content, so applying it to music as a minimum is an allocation judgment. The floor is below modeled variable royalties in the base paths. [TME FY2025 20-F, Item 3.D and Note 8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME interim 2026, Note 26](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) |
| Marketing, R&D, administration and SBC | A–C. FY2027 cash R&D **$345m / $355m / $350m**, cash administration **$235m / $244m / $244m**. FY2036 combined R&D and administration **$839m / $1,103m / $441m**. Marketing ends at **4.0% / 4.1% / 4.8%** of sales. SBC ends at **1.9% / 2.1% / 2.0%**. | FY2025 disclosed R&D of RMB2,317m, or $347m. Management targets more selective channel spending and headcount efficiency. Q3 showed added Ximalaya expense. A and B spread fixed costs. C defends the business early and resizes later. FY2027 expense was increased during schedule review to reflect the FY2025 R&D base and the acquisition amortization visible in Q3. [TME FY2025 20-F, Note 8](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 prepared remarks, p. 8](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf) |
| Capex, depreciation and additional rights reinvestment | A–C. FY2036 capex **4.2% / 5.0% / 3.4%** of sales, D&A **3.3% / 3.6% / 3.9%**, and other rights and growth capital **3.8% / 3.6% / 4.1%**. | FY2025 cash PP&E and intangibles totaled RMB1,188m, or $178m, at 3.6% of sales, with separate business acquisition cash of RMB1,056m, or $158m. Forecast other reinvestment covers incremental purchases of durable rights and operating assets and is separate from expensed royalties and royalty prepayments. The P10 allocation among the capital lines is uncertain, especially in C. The total approaches the investment implied by terminal `R`. [TME FY2025 20-F, F-10, Notes 14–16 and 28](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME June 2026 interim statements, Notes 13 and 25](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) |
| Working capital and minimum cash | A–C. Minimum cash starts at **$300m** and scales with revenue. In FY2036 operating current assets excluding cash are roughly **24% / 27% / 26%** of sales, and operating current liabilities are **42% / 42% / 38%**. | Forecast trade receivables, content and event advances, inventory, payables, deferred memberships, and other accruals as separate revenue ratios. C loses deferred customer funding and payables float. The trailing balance-sheet change includes acquisition effects, so it was unsuitable as the forecast cash driver. [TME Q3 2026 6-K, balance sheet](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm), [TME June 2026 interim statements, Notes 23–26](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm) |
| Taxes and minority income | A–C. Cash tax begins at **18.0%** and reaches **20.5% / 21.0% / 20.0%**. Minority income is **0.75% of sales**. | FY2025 effective tax was 14.5%, and cash tax was 13.7%, from RMB1,924m and RMB1,821m against pretax income of RMB13,277m. Excluding the RMB2,373m UMG gain gives 17.6% and 16.7%. TTM effective tax was about 17.0%. The statutory PRC rate is 25% and qualifying high-technology entities can pay 15%. The model allows partial erosion of concessions. It assigns no additional value to unrecognized losses of RMB561m and associated RMB90m of tax assets. These are $84m and $13m, with losses expiring from 2026 to 2035. [TME FY2025 20-F, F-4, F-10 and Note 10](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 6-K, income statements](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm) |
| Borrowing and terminal capital | A–C. Debt finances **70.52485%** of signed net investment. Local borrowing starts near 2.5% and reaches **3.1% / 3.3% / 4.0%**. Maturing USD notes refinance at **6.03% / 6.28% / 7.38%**. Stable growth is 2.00%, with `R = r`. | The starting rate blends filed coupons and bank terms. The September 2026 USD tranches priced 60 and 95 bp above Treasury benchmarks. A uses the longer issue spread, B adds funding risk as it expands, and C pays a competitive-distress premium. The current high book debt share has substantial influence. The no-new-borrowing result isolates that assumption. [TME June 2026 interim statements, Note 21](https://www.sec.gov/Archives/edgar/data/1744676/000119312526378354/d18190dex991.htm), [TME September 2026 pricing term sheets](https://www.sec.gov/Archives/edgar/data/1744676/000119312526381902/d87523dfwp.htm), [Federal Reserve, July 2026 longer-run strategy](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm) |
| Excess assets, shares and recoveries | A–C use the opening bridge and fixed share denominator above. D and E realize only their modeled estate recovery in P5. | The placements, entity location and undisclosed post-September buybacks are judgment areas. The market prices of TME securities did not enter the operating model. The recovery exposure is supported by TME’s VIE entity schedules and debt ranking. [TME FY2025 20-F, Item 3 and condensed VIE schedules](https://www.sec.gov/Archives/edgar/data/1744676/000119312526160257/tme-20251231.htm), [TME Q3 2026 6-K, balances and EPS](https://www.sec.gov/Archives/edgar/data/1744676/000095010326017589/dp256931_ex9901.htm) |

## 3. Findings from testing the five key assumptions

I wrote the tests before opening the new sources. The five were selected from 22 one-at-a-time runs by the spread in probability-weighted value. They remained the five largest after the revisions. The pre-evidence run valued the stock at **$14.52 per ADS**. The final **$14.37** reflects the lower ad yield and the near-term R&D, administration and depreciation adjustments described above. Outcome sizes and probabilities stayed at their research settings. [Pre-search evidence plan](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/02-model-evidence-plan.md), [Pre-evidence range results](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/02-model-before-evidence-ranges.csv), [Final range results](C:/Users/Dylan/projects/company-reports/TME/TME-20261204T205447Z-85b8/workings/02-model-ranges.csv)

- **N1. Paid users.** NetEase increased paid music users from 38.3 million to 44.1 million during 2022–23, while MAUs grew from 189.4 million to 205.9 million. That demonstrates conversion beyond audience growth. QuestMobile’s spring 2026 panel put Qishui ahead of NetEase by MAUs and close to QQ Music and Kugou on DAUs. The same panel still measured more than 200 million MAUs at each of QQ Music and Kugou. It also found initial QQ engagement gains around a major release. This raises confidence in C’s competitive mechanism and shows why incumbents can still pull listeners back. The panel measures usage rather than paid migration. I kept the three conditional payer paths. [NetEase Cloud Music, 2023 annual report, pp. 5–6 and 13](https://www.hkexnews.hk/listedco/listconews/sehk/2024/0425/2024042501486.pdf#page=14), [QuestMobile, Spring 2026 mobile internet report, online music section](https://www.questmobile.com.cn/research/report/2049018976051183618/)

- **N2. Realized price.** QQ Music lists **$2.25** automatic standard renewal and **$4.50** super membership, at RMB15 and RMB30. Qishui lists **$1.20** per month and **$13.19** per year, at RMB8 and RMB88. The local price ladder makes A and B’s premium mix feasible and supplies a credible cheaper substitute for C. NetEase’s realized monthly take in FY2023 was about **$1.03**, filed as RMB6.9, despite offering higher sticker prices. The plan menus offer limited evidence about blended net receipts. I kept the paths and their tier discounts. [Tencent QQ Music, China App Store, subscription and in-app purchases](https://apps.apple.com/cn/app/id414603431), [Douyin Qishui, China App Store, subscription terms](https://apps.apple.com/cn/app/id1605585211), [NetEase Cloud Music, 2023 annual report, p. 13](https://www.hkexnews.hk/listedco/listconews/sehk/2024/0425/2024042501486.pdf#page=14)

- **N3. Music royalties.** Warner’s filing confirms that usage royalties can be subject to recoupable minimum guarantees and that rights holders recognize contract shortfalls. The UK CMA found that three majors accounted for over 70% of UK streams in 2021 and documented a rising share for publishing rights. That indicates bargaining power in a mature market. On the lower-cost side, NetEase identified improved copyright cost and creator revenue sharing as contributors to its local margin gains. Spotify’s Q3 2026 Premium cost of revenue fell from 67% to 65%, but this includes delivery and arrangements outside China. The sources support a range of cost shares and the lag in C. TME’s actual music royalty schedules remain undisclosed, so I kept the case rates. [Warner Music Group, FY2025 Form 10-K, revenue recognition and minimum guarantees](https://www.sec.gov/Archives/edgar/data/1319161/000131916125000034/wmg-20250930.htm), [UK CMA, Music and Streaming Market Study, Executive Summary, label concentration and publishing](https://www.gov.uk/government/publications/music-and-streaming-market-study-final-report/executive-summary), [NetEase Cloud Music, 2023 annual report, p. 6](https://www.hkexnews.hk/listedco/listconews/sehk/2024/0425/2024042501486.pdf#page=7), [Spotify, Q3 2026 Form 6-K, Premium cost of revenue](https://www.sec.gov/Archives/edgar/data/1639920/000162828026066889/spot-20260930x6xk.htm)

- **N4. Stable growth.** The IMF projects Chinese real GDP growth of 3.4% in 2030, down from 5.0% in 2025. China’s NBS measured a decline of 3.39 million people in 2025, alongside 9.4% growth in spending per person in the wider education, culture and recreation category. The UK streaming investigation also observed that weekly streaming adoption was flattening by early 2022. Higher spending per listener supports some nominal growth after P10. Population and mature usage make indefinite market-share or volume gains a weak premise. I kept 2.00% nominal USD growth. [IMF, China 2025 Article IV, selected economic indicators](https://www.imf.org/en/news/articles/2026/02/18/pr-26053-china-imf-executive-board-concludes-2025-article-iv-consultation), [China NBS, 2025 Statistical Communiqué, population and consumption](https://www.stats.gov.cn/zwfwck/sjfb/202602/t20260228_1962662.html), [UK CMA, Executive Summary, digitisation and usage](https://www.gov.uk/government/publications/music-and-streaming-market-study-final-report/executive-summary)

- **N5. Ad yield.** Kuaishou’s Q3 online marketing revenue per DAU fell 11.4%, from **$7.24 to $6.42**, filed as RMB48.3 and RMB42.8, as DAUs rose slightly. Its nine-month revenue per DAU was nearly flat. Spotify’s Q3 ad-supported revenue increased 10% against 12% growth in ad-supported users. Automated music impressions helped, while its direct channel sold fewer impressions. These observations agree with TME’s own warning about pressure in traditional advertising and also show that added automated inventory can offset part of the pressure. I phased in a **6% reduction in recorded-music eCPM by P10** relative to the original path. This moves P10 eCPM from **$4.64 / $5.08 / $3.70** to **$4.36 / $4.78 / $3.48**. The size of the reduction remains a judgment because TME does not disclose prices by channel. [Kuaishou, Q3 2026 announcement, operating metrics and financial review](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1119/2026111900310.pdf#page=4), [Spotify, Q3 2026 Form 6-K, ad-supported users and revenue](https://www.sec.gov/Archives/edgar/data/1639920/000162828026066889/spot-20260930x6xk.htm), [Tencent Music, Q3 2026 prepared remarks, p. 8](https://filecache.investorroom.com/mr5irasia_tencent_tc/221/download/TME%20Transcript%203Q26.pdf)

The remaining tests used bounds tied to the capital, cost and unit evidence above. Each entry varies one input. Path adjustments phase in over the forecast where the uncertainty concerns future operating economics.

| Other screened assumption | Tested bounds | Weighted value at the two bounds |
|---|---|---:|
| Cash R&D and administration | 0.91× / 1.13× the cost path, spanning efficiency gains and sustained integration and compliance cost | $14.63 / $13.99 |
| Cash unavailable for distribution | $200m / $1,250m, spanning smaller reserves and material local restrictions | $14.57 / $13.96 |
| Cash tax | P10 path −2.5 pp / +3.5 pp, between qualified and near-statutory rates | $14.58 / $14.07 |
| Diluted ADS equivalents | 1,530m / 1,580m, reflecting the buyback roll-forward and the filed Q3 average | $14.58 / $14.12 |
| Listed investments realizable | 72% / 98% of September carrying value | $14.06 / $14.50 |
| Audio monetization | 0.75× / 1.25× the isolated audio path, reflecting the unknown full-period mix and constrained pricing | $14.17 / $14.56 |
| Debt funding share | 50% / 78%, spanning lower lender support and a smaller eligible capital base | $14.09 / $14.47 |
| Minority share | 0.5% / 1.2% of revenue around the historical consolidated charge | $14.49 / $14.15 |
| Fan transactions | 0.72× / 1.18× event and merchandise activity, spanning pressure on the project slate and repeat sales | $14.20 / $14.48 |
| SBC | P10 path −0.4 pp / +0.6 pp of revenue, reflecting cash and equity pay mix | $14.48 / $14.20 |
| Refinancing cost | P10 path −60 bp / +120 bp, spanning bank and note renewal terms | $14.46 / $14.19 |
| Capex and other growth assets | 0.75× / 1.35× the capital path, spanning ordinary rights spending and a heavier bought-content program | $14.46 / $14.24 |
| D&A | 0.86× / 1.14× the path, reflecting the duration of acquired amortization | $14.47 / $14.26 |
| Other investments realizable | 20% / 75% of carrying value, spanning a high strategic burden and a more liquid portfolio | $14.26 / $14.46 |
| Pre-date repurchase allowance | $0m / $215m of the remaining announced authorization | $14.44 / $14.32 |
| Operating prepayments | P10 path −2.5 pp / +3.5 pp of revenue, reflecting shorter or longer funding of content and events | $14.40 / $14.32 |
| D residual common recovery | $0m / $3,000m, spanning adverse legal allocation and material offshore asset recovery | $14.35 / $14.40 |

## 4. Final tables

### Persistence

| ID | Last period and operating margin | What the margin rests on | Moat beyond it | Return on new capital `R` | Benchmark or peer for `R` |
|---|---|---|---|---:|---|
| A | P10, **28.11%** | Direct paid scale spreads shared costs. A 41.6% rights take and renewed channel spending limit the margin after its P5 peak. | None established beyond P10 | **9.70%** | None at `r` |
| B | P10, **27.82%** | Paid tiers and repeated programs absorb fixed costs. Artist guarantees, merchandise and rights costs persist. | None established. Artist relationships and release windows renew on commercial terms. | **9.70%** | None at `r` |
| C | P10, **19.77%** | Lower promotion and renegotiated content costs let a smaller service earn a margin after its subscriber and pricing reset. | None | **9.70%** | None at `r` |

### Evidence

| ID | Assumption and outcomes | Figure and range | Weighted value at each end | What would raise or lower it | Evidence | Figure after and why |
|---|---|---|---|---|---|---|
| N1 | P10 paid music users, A–C | **181m / 211m / 86m**. Tested **152–203m / 177–236m / 72–96m**. | **$13.27 / $15.19** | Higher dated paid renewals and conversion would raise it. Verified paid switching or declining renewals would lower it. | NetEase demonstrated paid conversion. Qishui gained usage and incumbent apps retained substantial reach. [NetEase 2023 report](https://www.hkexnews.hk/listedco/listconews/sehk/2024/0425/2024042501486.pdf#page=14), [QuestMobile Spring 2026](https://www.questmobile.com.cn/research/report/2049018976051183618/) | **Kept.** Paid migration remains unmeasured. |
| N2 | P10 monthly realized music price, A–C | **$2.29 / $2.59 / $1.60**. Tested **$2.01–$2.59 / $2.28–$2.92 / $1.40–$1.80**. | **$13.52 / $15.29** | Higher realized receipts with stable renewals would raise it. Persistent discounting and lower-priced comparable packages would lower it. | QQ Music’s tier ladder and Qishui’s $1.20 monthly option bound the choice. Peer filed receipts show the need for a discount to list. [QQ Music](https://apps.apple.com/cn/app/id414603431), [Qishui](https://apps.apple.com/cn/app/id1605585211), [NetEase 2023 report](https://www.hkexnews.hk/listedco/listconews/sehk/2024/0425/2024042501486.pdf#page=14) | **Kept.** Posted prices establish options. Realized mix and retention are unsettled. |
| N3 | P10 paid music royalty share, A–C | **41.6% / 40.2% / 44.3%**. Tested **37.1%–48.1% / 35.7%–46.7% / 39.8%–50.8%**. | **$15.08 / $13.34** | Higher guarantees, rate resets or added publishing costs would raise it. Better renewals or a shift to cheaper rights would lower it. | Warner filings confirm contract floors and NetEase documents a local copyright-cost improvement. [Warner FY2025 10-K](https://www.sec.gov/Archives/edgar/data/1319161/000131916125000034/wmg-20250930.htm), [NetEase FY2023, copyright cost discussion](https://www.hkexnews.hk/listedco/listconews/sehk/2024/0425/2024042501486.pdf#page=7) | **Kept.** Evidence supports fixed floors and eventual repricing. TME’s own paid-music rate is unsettled. |
| N4 | Stable nominal USD growth, A–C | **2.00%**, tested **0.50%–3.25%**. | **$13.81 / $15.02** | Sustained real paid consumption gains in mature markets would raise it. A shrinking audience and flat nominal receipts would lower it. | Domestic household recreation spending grew while population fell. The IMF projects a slowing real economy. [China NBS 2025 Statistical Communiqué](https://www.stats.gov.cn/zwfwck/sjfb/202602/t20260228_1962662.html), [IMF Article IV, selected indicators](https://www.imf.org/en/news/articles/2026/02/18/pr-26053-china-imf-executive-board-concludes-2025-article-iv-consultation) | **Kept.** Spending per listener provides room for growth after reach matures, with limited long-run volume gains. |
| N5 | P10 music eCPM, A–C | **$4.36 / $4.78 / $3.48**. Tested **$3.53–$5.52 / $3.86–$6.05 / $2.81–$4.40**. | **$14.10 / $14.74** | Sustained gains in realized price and fill would raise it. Falling direct sales or weaker yield at stable reach would lower it. | Kuaishou’s yield fell in Q3 at stable DAUs. Spotify’s automated impressions improved while its direct channel worsened. [Kuaishou Q3 2026, p. 4](https://www.hkexnews.hk/listedco/listconews/sehk/2026/1119/2026111900310.pdf#page=4), [Spotify Q3 2026, ad-supported revenue](https://www.sec.gov/Archives/edgar/data/1639920/000162828026066889/spot-20260930x6xk.htm) | **Lowered 6% by P10.** The evidence favors a modestly lower yield path while leaving scope for automated inventory and sponsorship. |

### Sensitivities

USD per ADS. The frozen-ratios runs hold EBIT margin, capex, D&A and operating working-capital ratios at P6 for A, P7 for B and P5 for C. The freeze starts the following period. The recovery paths have no borrowing or operating ratios to freeze.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $18.07 | $15.34 | $15.44 | $17.12 |
| B | $21.50 | $17.72 | $17.71 | $19.53 |
| C | $9.12 | $8.60 | $8.47 | $8.43 |
| D | $0.51 | $0.46 | $0.49 | $0.49 |
| E | $0.00 | $0.00 | $0.00 | $0.00 |
| **Probability-weighted** | **$15.64** | **$13.38** | **$13.40** | **$14.59** |

### Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Subscription Maturation | 0.50 | $16.54 |
| B | Artist Commerce | 0.20 | $19.37 |
| C | Discovery Migration | 0.25 | $8.83 |
| D | Contractual Control Loss | 0.04 | $0.49 |
| E | Financial Restructuring | 0.01 | $0.00 |
| | **Probability-weighted fair value** | **1.00** | **$14.37 per ADS** |