# Alphabet Inc. (NASDAQ: GOOGL) — Model Stage

**Constants — `r = 9.51% = 5.10%` U.S. Treasury nominal 10-year par yield observed November 12, 2026 + `4.41%` Damodaran implied U.S. ERP observed November 1, 2026 (TTM, adjusted payout); valuation date November 12, 2026; diluted shares 12,478.751 million; excess assets $370,328 million; `L = 29.1037733% = $126,118m debt / $433,339m invested capital`; schedules are USD millions except per-share values.** [SF/DA; U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 12 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve); [Damodaran, Equity Risk Premiums, November 1 update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm).

The probability-weighted scenario value is **$170.82 per GOOGL share**. This is a scenario value, not a statistical expectation or a market-price conclusion. No market quote, consensus estimate, analyst target, or reverse DCF entered the outcome assumptions.

- **SF** — sourced fact.
- **CG** — company guidance.
- **DA** — derived amount reproduced in the calculation script.
- **J** — model judgment.

All calculations were performed with decimal arithmetic in [03-model-dcf.ps1](/C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261113T000700Z-e10b/workings/03-model-dcf.ps1), SHA-256 `7886CC0E3B8EE2979B548311635E0056C9532C99AEEBD6376F58BFDF4D7BD8C1`. The script first verifies `2 + 3 = 5`, builds discount factors by repeated decimal multiplication, and asserts every owner-cash bridge, debt roll, invested-capital roll, financing share, and probability total.

## Model refinement of the weigh-stage paths

No outcome mechanism or probability changed. The weigh-stage owner-cash margins were coarse diagnostics using round borrowing percentages. Replacing those with the policy-mandated `L × net investment` calculation and annual capex, D&A, and working-capital schedules changes the resulting margins:

| ID | Weigh early owner-cash margin | Explicit period-1 margin | Weigh mature margin | Explicit terminal margin |
|---|---:|---:|---:|---:|
| O1 | 3.0% | 0.52% | 21.0% | 23.78% |
| O2 | (1.0)% | (3.49)% | 15.5% | 15.35% |
| O3 | (3.0)% | (6.59)% | 11.0% | 13.18% |
| O4 | (5.0)% | (7.31)% | 9.5% | 9.95% |
| O5 | (12.0)% | (17.46)% | 6.5% | 6.27% |

This is a calculation refinement, not evidence contradicting the outcomes.

## Rate, opening capital, and baseline

### Equity hurdle

\[
r=0.0510+0.0441=0.0951
\]

No beta, debt spread, company risk premium, or outcome adjustment is added to `r`.

### Opening operating balance sheet

| Reconciliation at September 30, 2026 | Amount | Classification |
|---|---:|---|
| Total assets | 1,003,312 | SF |
| Less separately valued excess assets | (370,328) | DA/J |
| Operating assets, including $30bn minimum operating cash | 632,984 | DA |
| Total liabilities | 325,763 | SF |
| Less funded debt | (126,118) | SF/DA |
| Operating liabilities | 199,645 | DA |
| **Filed invested capital** | **433,339** | **DA** |
| Debt / invested capital, `L` | **29.1037733%** | **DA** |
| Add October Waymo loan proceeds to operating assets | 5,000 | SF/timing treatment |
| Add matching Waymo debt | 5,000 | SF/timing treatment |
| **Valuation-date opening invested capital** | **438,339** | **DA** |
| **Valuation-date opening debt** | **131,118** | **DA** |
| Opening owner capital | 307,221 | DA |

Alphabet’s September balance sheet and debt note support these inputs. Funded debt is the $1,016 million current carrying amount plus $125,102 million long-term carrying amount. Finance-lease assets and liabilities remain in operating assets and liabilities rather than funded debt. In October, Waymo borrowed $5 billion, due in 2032 at Term SOFR plus 5.25%, without an Alphabet guarantee. The proceeds and debt are included at equal amounts, producing no entry-date value but increasing forecast interest. [Alphabet, Q3 2026 Form 10-Q, balance sheet and Notes 4 and 6](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm).

### Research baseline carried into the model

| Line | FY2025 | 9M 2026 | 9M 2025 | TTM |
|---|---:|---:|---:|---:|
| Revenue | 402,836 | 357,269 | 289,007 | **471,098** |
| Net income available to common | 132,170 | 200,855 | 97,715 | **235,310** |
| P&E depreciation | 21,136 | 21,955 | 15,096 | **27,995** |
| Capex | 91,447 | 131,953 | 63,596 | **159,804** |
| Working-capital investment | (3,844) | 35,132 | 797 | **30,491** |

Full TTM D&A is **$28,915 million plus undisclosed FY2025 fourth-quarter acquired-intangible amortization**. The model does not extrapolate the distorted $235,310 million TTM net income, which includes $129,584 million of equity-security gains. Instead, it forecasts segment operating income, removes income from separately valued assets, charges interest on opening debt, and applies the outcome tax rate.

## Period 1: timing, run rate, guidance, and contracts

Period 1 is November 13, 2026 through November 12, 2027. No receipt before the valuation date is counted. It contains 49 days of the fourth quarter of 2026 and 316 days of 2027:

| Outcome | Full Q4 2026 revenue trajectory J | Future 49/92 share | Annualized 2027 trajectory J | Future 316/365 share | Period-1 revenue |
|---|---:|---:|---:|---:|---:|
| O1 | 140,000 | 74,565 | 616,382 | 533,635 | **608,200** |
| O2 | 136,000 | 72,435 | 582,805 | 504,565 | **577,000** |
| O3 | 132,000 | 70,304 | 562,164 | 486,696 | **557,000** |
| O4 | 134,000 | 71,370 | 571,098 | 494,430 | **565,800** |
| O5 | 120,000 | 63,913 | 483,263 | 418,387 | **482,300** |

The latest-quarter annualized comparison is:

- Revenue: `4 × $127,577m = $510,308m`.
- Normalized operating margin: `($40,576m + $1,000m identified DMA fine) / $127,577m = 32.59%`.
- Capex: `4 × $51,400m = $205,600m`.
- D&A: `4 × [$21,955m 9M P&E depreciation − $13,586m 6M depreciation + $375m Q3 intangible amortization] = $34,976m`.
- Reported effective tax rate: `$5,887m / $32,355m = 18.20%`.

Management gave no numeric revenue, margin, D&A, or tax target. It maintained FY2026 capex guidance of $195–205 billion, expected a significant 2027 capex increase, warned of near-term Cloud margin pressure and higher depreciation, and expected TPU-system revenue to scale in Q4 and ramp materially in 2027. Cloud backlog was $561 billion, with just over 55% expected to be recognized within 24 months. [Alphabet Q3 earnings call, CFO remarks and outlook](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx).

The Anthropic commitment, Oracle’s planned 2027 TPU deployment, and the Apple/Gemini agreement are real contract or distribution evidence, but none discloses enough annual allocation or margin information to become a mechanical period-1 revenue target. [Anthropic prospectus, pp. 178–179](https://ipo.anthropic.com/documents/us/prospectus.pdf); [Google Cloud/Oracle TPU announcement](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure); [Google/Apple joint statement](https://blog.google/company-news/inside-google/company-announcements/joint-statement-google-apple/).

### O1 period-1 comparison

| Line | O1 outcome | Management guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---|---:|---|
| Revenue | 608,200 | No numeric target; Q4 Services comparison pressure and 2027 TPU ramp | 510,308 | Cloud backlog/Anthropic/Oracle support ramp; annual allocation undisclosed |
| Operating margin | 30.17% | Cloud capacity and depreciation headwinds; no numeric target | 32.59% normalized | None numeric |
| Capex | 225,034 | FY2026 $195–205bn; significant 2027 increase | 205,600 | None numeric |
| D&A | 45,615 | Expected to rise; no numeric target | 34,976 | None |
| Tax rate | 19.0% | None | 18.20% reported | None |

### O2 period-1 comparison

| Line | O2 outcome | Management guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---|---:|---|
| Revenue | 577,000 | Qualitative guidance only | 510,308 | Contract evidence supports Cloud ramp, but not annual amount |
| Operating margin | 27.47% | Near-term Cloud and depreciation headwinds | 32.59% normalized | None numeric |
| Capex | 225,030 | FY2026 $195–205bn; significant 2027 increase | 205,600 | None numeric |
| D&A | 43,275 | Expected to rise | 34,976 | None |
| Tax rate | 19.0% | None | 18.20% reported | None |

### O3 period-1 comparison

| Line | O3 outcome | Management guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---|---:|---|
| Revenue | 557,000 | Qualitative guidance only | 510,308 | Cloud contracts offset part of Search decline |
| Operating margin | 22.80% | Near-term Cloud and depreciation headwinds | 32.59% normalized | None numeric |
| Capex | 211,660 | FY2026 $195–205bn; significant 2027 increase | 205,600 | None numeric |
| D&A | 44,560 | Expected to rise | 34,976 | None |
| Tax rate | 19.0% | None | 18.20% reported | None |

### O4 period-1 comparison

| Line | O4 outcome | Management guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---|---:|---|
| Revenue | 565,800 | Qualitative guidance only | 510,308 | Backlog converts, but at poor economics |
| Operating margin | 26.27% | Cloud capacity and depreciation headwinds | 32.59% normalized | None numeric |
| Capex | 237,636 | FY2026 $195–205bn; significant 2027 increase | 205,600 | None numeric |
| D&A | 45,264 | Expected to rise | 34,976 | None |
| Tax rate | 19.0% | None | 18.20% reported | None |

### O5 period-1 comparison

| Line | O5 outcome | Management guidance | Latest-quarter annualized run rate | Target or signed contract |
|---|---:|---|---:|---|
| Revenue | 482,300 | Qualitative guidance only | 510,308 | Contract stress offsets signed demand |
| Operating margin | 12.62% | Near-term Cloud and depreciation headwinds | 32.59% normalized | None numeric |
| Capex | 192,920 | FY2026 $195–205bn; significant 2027 increase | 205,600 | None numeric |
| D&A | 40,996 | Expected to rise | 34,976 | None |
| Tax rate | 19.0% | None | 18.20% reported | None |

### Required deviation explanations

- O1, O2, and O4 revenue are respectively 19.2%, 13.1%, and 10.9% above the latest-quarter annualized rate. Their Cloud period-1 revenue is $180.0 billion, $165.0 billion, and $150.0 billion versus a $122.8 billion Q3 annualized rate, reflecting the evidenced TPU ramp and backlog conversion. O1 adds the strongest AI-Search and subscription response; O4 retains Search but converts Cloud at poor margins.
- O2, O3, O4, and O5 operating margins are more than 10% below the normalized run rate. The causes are, respectively, incomplete AI monetization; Search mix erosion; low-return TPU/capacity economics; and simultaneous Services and Cloud impairment.
- O4 capex is 15.6% above the quarterly annualized rate because infrastructure overbuild is the defining mechanism.
- Every outcome’s D&A is more than 10% above the run rate. At September 30, Alphabet had $145.3 billion of assets not yet in service, while management expressly expected depreciation to rise as the infrastructure build enters service.
- The FY2026 capex midpoint is not a comparable twelve-month period-1 midpoint: only 49 days of that guidance period remain, and management supplied no numeric 2027 amount.

## O1 — Platform Flywheel

AI Search monetization, YouTube and subscription growth, and high-utilization Cloud/TPU infrastructure reinforce one another. Period-10 revenue reaches $1.438 trillion and operating margin 37.81%. Value is **$304.85 per share**, or **$280.80 with all forecast net borrowing set to zero**.

| Valuation component | Amount |
|---|---:|
| PV of periods 1–10 owner cash | 1,059,643 |
| PV of terminal value | 2,374,217 |
| Excess assets | 370,328 |
| Equity value, unfloored and reported | 3,804,188 |
| **Per-share value** | **$304.85** |
| Net borrowing set to zero | $280.80 |
| Period-6 ratios held through period 10 and terminal | $318.23 |
| `r − 100 bp` | $370.18 |
| `r + 100 bp` | $258.52 |

### Income schedule

| P | End | Search | YouTube | Network | Subs | Services | Cloud | Bets | Revenue | Op margin | Op income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 280,000 | 50,000 | 30,000 | 66,000 | 426,000 | 180,000 | 2,200 | 608,200 | 30.17% | 183,469 | 6,556 | 33,613 | 143,300 |
| 2 | 2028-11-12 | 310,800 | 56,000 | 30,000 | 75,240 | 472,040 | 237,600 | 2,970 | 712,610 | 32.31% | 230,267 | 9,621 | 41,923 | 178,723 |
| 3 | 2029-11-12 | 341,880 | 62,160 | 30,000 | 85,021 | 519,061 | 297,000 | 3,861 | 819,922 | 34.49% | 282,780 | 12,829 | 51,291 | 218,660 |
| 4 | 2030-11-12 | 372,649 | 68,376 | 30,000 | 95,224 | 566,249 | 356,400 | 4,826 | 927,475 | 36.51% | 338,587 | 15,922 | 62,920 | 259,746 |
| 5 | 2031-11-12 | 402,461 | 74,530 | 30,300 | 105,698 | 612,989 | 413,424 | 5,792 | 1,032,205 | 38.25% | 394,823 | 18,787 | 73,327 | 302,709 |
| 6 | 2032-11-12 | 430,633 | 80,492 | 30,603 | 116,268 | 657,997 | 467,169 | 6,834 | 1,132,000 | 39.30% | 444,926 | 21,415 | 84,702 | 338,809 |
| 7 | 2033-11-12 | 456,471 | 86,127 | 31,215 | 126,732 | 700,545 | 513,886 | 7,859 | 1,222,291 | 39.41% | 481,679 | 23,548 | 91,626 | 366,504 |
| 8 | 2034-11-12 | 479,295 | 91,294 | 31,839 | 136,871 | 739,300 | 554,997 | 8,802 | 1,303,099 | 39.04% | 508,770 | 25,553 | 96,643 | 386,573 |
| 9 | 2035-11-12 | 500,863 | 95,859 | 32,635 | 146,452 | 775,809 | 588,297 | 9,682 | 1,373,789 | 38.43% | 527,927 | 27,337 | 100,118 | 400,472 |
| 10 | 2036-11-12 | 520,898 | 100,173 | 33,614 | 155,239 | 809,924 | 617,712 | 10,457 | 1,438,092 | 37.81% | 543,769 | 29,084 | 102,937 | 411,748 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 143,300 | 45,615 | 225,034 | 18,246 | 0 | 57,528 | 3,163 | 0.913159 | 2,888 |
| 2 | 178,723 | 60,572 | 242,287 | 17,815 | 0 | 58,071 | 37,263 | 0.833859 | 31,072 |
| 3 | 218,660 | 77,893 | 245,977 | 16,398 | 0 | 53,691 | 87,869 | 0.761445 | 66,907 |
| 4 | 259,746 | 92,748 | 241,144 | 14,840 | 0 | 47,508 | 144,018 | 0.695320 | 100,139 |
| 5 | 302,709 | 108,382 | 237,407 | 13,419 | 0 | 41,457 | 201,721 | 0.634938 | 128,081 |
| 6 | 338,809 | 118,860 | 226,400 | 12,452 | 0 | 34,922 | 253,739 | 0.579799 | 147,117 |
| 7 | 366,504 | 122,229 | 220,012 | 12,223 | 0 | 32,016 | 288,514 | 0.529448 | 152,753 |
| 8 | 386,573 | 123,794 | 221,527 | 11,728 | 0 | 31,857 | 308,970 | 0.483470 | 149,378 |
| 9 | 400,472 | 123,641 | 219,806 | 10,990 | 0 | 31,186 | 324,503 | 0.441485 | 143,263 |
| 10 | 411,748 | 129,428 | 215,714 | 11,505 | 0 | 28,461 | 342,418 | 0.403146 | 138,045 |

### Operating balance sheet

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 438,339 | 197,665 | 636,004 | 131,118 | 57,528 | 188,646 | 447,358 |
| 2 | 636,004 | 199,531 | 835,535 | 188,646 | 58,071 | 246,717 | 588,818 |
| 3 | 835,535 | 184,482 | 1,020,017 | 246,717 | 53,691 | 300,408 | 719,609 |
| 4 | 1,020,017 | 163,236 | 1,183,253 | 300,408 | 47,508 | 347,916 | 835,337 |
| 5 | 1,183,253 | 142,444 | 1,325,697 | 347,916 | 41,457 | 389,373 | 936,324 |
| 6 | 1,325,697 | 119,992 | 1,445,689 | 389,373 | 34,922 | 424,295 | 1,021,394 |
| 7 | 1,445,689 | 110,006 | 1,555,695 | 424,295 | 32,016 | 456,311 | 1,099,384 |
| 8 | 1,555,695 | 109,460 | 1,665,156 | 456,311 | 31,857 | 488,168 | 1,176,988 |
| 9 | 1,665,156 | 107,156 | 1,772,311 | 488,168 | 31,186 | 519,354 | 1,252,957 |
| 10 | 1,772,311 | 97,790 | 1,870,101 | 519,354 | 28,461 | 547,815 | 1,322,287 |

## O2 — Managed Migration

Search remains a major interface but AI monetization remains below traditional economics. Cloud contracts convert without O1’s returns. Period-10 revenue is $1.165 trillion and operating margin 29.24%. Value is **$161.85**, or **$138.32 without net borrowing**.

| Valuation component | Amount |
|---|---:|
| PV of periods 1–10 owner cash | 508,211 |
| PV of terminal value | 1,141,171 |
| Excess assets | 370,328 |
| Equity value, unfloored and reported | 2,019,710 |
| **Per-share value** | **$161.85** |
| Net borrowing set to zero | $138.32 |
| Period-6 ratios held through period 10 and terminal | $152.89 |
| `r − 100 bp` | $191.59 |
| `r + 100 bp` | $140.24 |

### Income schedule

| P | End | Search | YouTube | Network | Subs | Services | Cloud | Bets | Revenue | Op margin | Op income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 270,000 | 48,000 | 29,000 | 63,000 | 410,000 | 165,000 | 2,000 | 577,000 | 27.47% | 158,480 | 6,556 | 28,866 | 123,059 |
| 2 | 2028-11-12 | 286,200 | 51,840 | 28,130 | 69,930 | 436,100 | 209,550 | 2,400 | 648,050 | 28.57% | 185,154 | 9,685 | 33,339 | 142,130 |
| 3 | 2029-11-12 | 303,372 | 55,987 | 27,567 | 76,923 | 463,850 | 255,651 | 2,832 | 722,333 | 29.65% | 214,198 | 12,817 | 38,262 | 163,119 |
| 4 | 2030-11-12 | 320,057 | 60,186 | 27,292 | 83,846 | 491,381 | 301,668 | 3,257 | 796,306 | 30.35% | 241,678 | 15,737 | 44,058 | 181,882 |
| 5 | 2031-11-12 | 336,060 | 64,399 | 27,292 | 90,554 | 518,305 | 346,918 | 3,648 | 868,871 | 30.68% | 266,561 | 18,475 | 48,377 | 199,709 |
| 6 | 2032-11-12 | 352,191 | 68,585 | 27,565 | 96,893 | 545,234 | 388,549 | 4,012 | 937,795 | 30.68% | 287,669 | 21,000 | 53,334 | 213,335 |
| 7 | 2033-11-12 | 368,040 | 72,700 | 27,840 | 102,706 | 571,287 | 427,403 | 4,333 | 1,003,023 | 30.38% | 304,759 | 23,160 | 56,320 | 225,279 |
| 8 | 2034-11-12 | 383,498 | 76,699 | 28,258 | 108,355 | 596,809 | 461,596 | 4,593 | 1,062,998 | 30.11% | 320,114 | 25,216 | 58,980 | 235,918 |
| 9 | 2035-11-12 | 398,837 | 80,534 | 28,823 | 113,773 | 621,967 | 489,292 | 4,823 | 1,116,081 | 29.67% | 331,152 | 26,897 | 60,851 | 243,404 |
| 10 | 2036-11-12 | 413,993 | 84,158 | 29,544 | 118,892 | 646,587 | 513,756 | 5,016 | 1,165,359 | 29.24% | 340,707 | 28,552 | 62,431 | 249,724 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 123,059 | 43,275 | 225,030 | 20,195 | 0 | 58,775 | (20,116) | 0.913159 | (18,369) |
| 2 | 142,130 | 58,325 | 233,298 | 19,442 | 0 | 56,582 | 4,297 | 0.833859 | 3,583 |
| 3 | 163,119 | 75,845 | 231,146 | 18,058 | 0 | 50,454 | 40,213 | 0.761445 | 30,620 |
| 4 | 181,882 | 91,575 | 230,929 | 15,926 | 0 | 45,192 | 71,795 | 0.695320 | 49,920 |
| 5 | 199,709 | 104,265 | 225,906 | 14,771 | 0 | 39,701 | 102,998 | 0.634938 | 65,397 |
| 6 | 213,335 | 107,846 | 215,693 | 14,067 | 0 | 35,481 | 126,903 | 0.579799 | 73,578 |
| 7 | 225,279 | 110,333 | 210,635 | 13,039 | 0 | 32,987 | 144,924 | 0.529448 | 76,730 |
| 8 | 235,918 | 111,615 | 201,970 | 12,756 | 0 | 30,009 | 162,817 | 0.483470 | 78,717 |
| 9 | 243,404 | 111,608 | 200,895 | 12,277 | 0 | 29,559 | 171,400 | 0.441485 | 75,670 |
| 10 | 249,724 | 110,709 | 198,111 | 11,654 | 0 | 28,829 | 179,498 | 0.403146 | 72,364 |

### Operating balance sheet

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 438,339 | 201,950 | 640,289 | 131,118 | 58,775 | 189,893 | 450,396 |
| 2 | 640,289 | 194,415 | 834,704 | 189,893 | 56,582 | 246,475 | 588,229 |
| 3 | 834,704 | 173,360 | 1,008,064 | 246,475 | 50,454 | 296,929 | 711,134 |
| 4 | 1,008,064 | 155,280 | 1,163,344 | 296,929 | 45,192 | 342,122 | 821,222 |
| 5 | 1,163,344 | 136,413 | 1,299,756 | 342,122 | 39,701 | 381,823 | 917,933 |
| 6 | 1,299,756 | 121,913 | 1,421,670 | 381,823 | 35,481 | 417,304 | 1,004,365 |
| 7 | 1,421,670 | 113,342 | 1,535,011 | 417,304 | 32,987 | 450,291 | 1,084,720 |
| 8 | 1,535,011 | 103,111 | 1,638,122 | 450,291 | 30,009 | 480,300 | 1,157,822 |
| 9 | 1,638,122 | 101,563 | 1,739,686 | 480,300 | 29,559 | 509,859 | 1,229,827 |
| 10 | 1,739,686 | 99,056 | 1,838,741 | 509,859 | 28,829 | 538,688 | 1,300,053 |

## O3 — Cloud Offset

Search and Network economics weaken while Cloud, security, Workspace, Gemini, and TPU distribution become the incremental profit engine. Period-10 revenue is $1.077 trillion and operating margin 27.61%. Value is **$128.98**, or **$105.62 without net borrowing**.

| Valuation component | Amount |
|---|---:|
| PV of periods 1–10 owner cash | 334,142 |
| PV of terminal value | 905,051 |
| Excess assets | 370,328 |
| Equity value, unfloored and reported | 1,609,521 |
| **Per-share value** | **$128.98** |
| Net borrowing set to zero | $105.62 |
| Period-6 ratios held through period 10 and terminal | $132.31 |
| `r − 100 bp` | $152.43 |
| `r + 100 bp` | $111.96 |

### Income schedule

| P | End | Search | YouTube | Network | Subs | Services | Cloud | Bets | Revenue | Op margin | Op income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 245,000 | 47,000 | 26,000 | 62,000 | 380,000 | 175,000 | 2,000 | 557,000 | 22.80% | 126,995 | 6,556 | 22,883 | 97,556 |
| 2 | 2028-11-12 | 235,200 | 49,350 | 23,400 | 66,960 | 374,910 | 227,500 | 2,400 | 604,810 | 23.83% | 144,132 | 9,498 | 25,580 | 109,053 |
| 3 | 2029-11-12 | 228,144 | 51,818 | 21,528 | 72,317 | 373,806 | 284,375 | 2,880 | 661,061 | 25.02% | 165,416 | 12,339 | 29,850 | 123,227 |
| 4 | 2030-11-12 | 223,581 | 54,408 | 20,236 | 77,379 | 375,605 | 344,094 | 3,398 | 723,097 | 26.11% | 188,834 | 15,023 | 33,893 | 139,917 |
| 5 | 2031-11-12 | 221,345 | 57,129 | 19,427 | 82,022 | 379,923 | 406,031 | 3,908 | 789,861 | 26.80% | 211,694 | 17,523 | 38,834 | 155,337 |
| 6 | 2032-11-12 | 221,345 | 59,985 | 19,038 | 86,533 | 386,902 | 466,935 | 4,377 | 858,214 | 27.69% | 237,660 | 19,807 | 43,571 | 174,283 |
| 7 | 2033-11-12 | 223,559 | 62,984 | 19,038 | 90,860 | 396,441 | 522,967 | 4,815 | 924,223 | 28.03% | 259,038 | 21,692 | 47,469 | 189,876 |
| 8 | 2034-11-12 | 226,912 | 65,819 | 19,229 | 94,948 | 406,908 | 570,035 | 5,200 | 982,142 | 27.93% | 274,309 | 23,484 | 51,419 | 199,406 |
| 9 | 2035-11-12 | 231,450 | 68,452 | 19,613 | 98,746 | 418,261 | 609,937 | 5,512 | 1,033,710 | 27.69% | 286,244 | 25,085 | 53,538 | 207,622 |
| 10 | 2036-11-12 | 237,237 | 70,847 | 20,104 | 102,202 | 430,390 | 640,434 | 5,788 | 1,076,611 | 27.61% | 297,296 | 26,770 | 55,458 | 215,069 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 97,556 | 44,560 | 211,660 | 22,280 | 0 | 55,117 | (36,708) | 0.913159 | (33,520) |
| 2 | 109,053 | 57,457 | 211,684 | 21,168 | 0 | 51,047 | (15,295) | 0.833859 | (12,754) |
| 3 | 123,227 | 72,717 | 211,540 | 19,832 | 0 | 46,175 | 10,747 | 0.761445 | 8,183 |
| 4 | 139,917 | 86,772 | 209,698 | 18,077 | 0 | 41,037 | 39,951 | 0.695320 | 27,779 |
| 5 | 155,337 | 98,733 | 205,364 | 15,797 | 0 | 35,631 | 68,540 | 0.634938 | 43,518 |
| 6 | 174,283 | 107,277 | 197,389 | 15,448 | 0 | 30,722 | 99,444 | 0.579799 | 57,658 |
| 7 | 189,876 | 110,907 | 194,087 | 14,788 | 0 | 28,512 | 120,421 | 0.529448 | 63,757 |
| 8 | 199,406 | 112,946 | 196,428 | 14,732 | 0 | 28,584 | 129,776 | 0.483470 | 62,743 |
| 9 | 207,622 | 108,540 | 196,405 | 15,506 | 0 | 30,085 | 134,336 | 0.441485 | 59,307 |
| 10 | 215,069 | 107,661 | 193,790 | 16,149 | 0 | 29,767 | 142,558 | 0.403146 | 57,472 |

### Operating balance sheet

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 438,339 | 189,380 | 627,719 | 131,118 | 55,117 | 186,235 | 441,484 |
| 2 | 627,719 | 175,395 | 803,114 | 186,235 | 51,047 | 237,281 | 565,833 |
| 3 | 803,114 | 158,655 | 961,769 | 237,281 | 46,175 | 283,456 | 678,313 |
| 4 | 961,769 | 141,004 | 1,102,773 | 283,456 | 41,037 | 324,493 | 778,279 |
| 5 | 1,102,773 | 122,429 | 1,225,201 | 324,493 | 35,631 | 360,125 | 865,076 |
| 6 | 1,225,201 | 105,560 | 1,330,761 | 360,125 | 30,722 | 390,847 | 939,915 |
| 7 | 1,330,761 | 97,968 | 1,428,729 | 390,847 | 28,512 | 419,359 | 1,009,370 |
| 8 | 1,428,729 | 98,214 | 1,526,943 | 419,359 | 28,584 | 447,943 | 1,079,000 |
| 9 | 1,526,943 | 103,371 | 1,630,314 | 447,943 | 30,085 | 478,028 | 1,152,287 |
| 10 | 1,630,314 | 102,278 | 1,732,592 | 478,028 | 29,767 | 507,795 | 1,224,798 |

## O4 — Search Subsidy

Search remains resilient, but Cloud/TPU hardware, third-party capacity, inventory, and depreciation earn poor returns. Period-10 revenue is $971.2 billion and operating margin 27.46%. Value is **$90.57**, or **$62.39 without net borrowing**.

| Valuation component | Amount |
|---|---:|
| PV of periods 1–10 owner cash | 190,113 |
| PV of terminal value | 569,780 |
| Excess assets | 370,328 |
| Equity value, unfloored and reported | 1,130,222 |
| **Per-share value** | **$90.57** |
| Net borrowing set to zero | $62.39 |
| Period-6 ratios held through period 10 and terminal | $78.68 |
| `r − 100 bp` | $104.65 |
| `r + 100 bp` | $80.14 |

### Income schedule

| P | End | Search | YouTube | Network | Subs | Services | Cloud | Bets | Revenue | Op margin | Op income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 275,000 | 49,000 | 29,000 | 61,000 | 414,000 | 150,000 | 1,800 | 565,800 | 26.27% | 148,621 | 6,556 | 26,992 | 115,073 |
| 2 | 2028-11-12 | 297,000 | 53,410 | 28,130 | 66,490 | 445,030 | 177,000 | 1,980 | 624,010 | 26.61% | 166,024 | 9,962 | 29,652 | 126,410 |
| 3 | 2029-11-12 | 317,790 | 57,683 | 27,567 | 71,809 | 474,849 | 203,550 | 2,178 | 680,577 | 26.56% | 180,782 | 13,416 | 31,800 | 135,567 |
| 4 | 2030-11-12 | 336,857 | 61,721 | 27,292 | 76,836 | 502,706 | 227,976 | 2,352 | 733,034 | 26.71% | 195,826 | 16,718 | 34,926 | 144,182 |
| 5 | 2031-11-12 | 353,700 | 65,424 | 27,292 | 81,446 | 527,862 | 250,774 | 2,517 | 781,152 | 26.82% | 209,477 | 19,798 | 36,987 | 152,692 |
| 6 | 2032-11-12 | 369,617 | 69,022 | 27,565 | 85,518 | 551,722 | 270,835 | 2,668 | 825,225 | 26.99% | 222,729 | 22,603 | 40,025 | 160,100 |
| 7 | 2033-11-12 | 384,401 | 72,473 | 27,840 | 89,367 | 574,082 | 289,794 | 2,801 | 866,677 | 27.19% | 235,651 | 24,875 | 42,155 | 168,621 |
| 8 | 2034-11-12 | 397,856 | 75,735 | 28,119 | 92,941 | 594,650 | 307,182 | 2,913 | 904,745 | 27.32% | 247,142 | 27,077 | 44,013 | 176,052 |
| 9 | 2035-11-12 | 410,587 | 78,764 | 28,540 | 96,194 | 614,086 | 322,541 | 3,001 | 939,627 | 27.37% | 257,205 | 28,964 | 45,648 | 182,593 |
| 10 | 2036-11-12 | 422,904 | 81,521 | 29,111 | 99,080 | 632,616 | 335,442 | 3,091 | 971,150 | 27.46% | 266,665 | 30,955 | 47,142 | 188,568 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 115,073 | 45,264 | 237,636 | 28,290 | 0 | 64,221 | (41,368) | 0.913159 | (37,776) |
| 2 | 126,410 | 62,401 | 249,604 | 28,080 | 0 | 62,656 | (26,218) | 0.833859 | (21,862) |
| 3 | 135,567 | 81,669 | 251,814 | 27,223 | 0 | 57,441 | (4,359) | 0.761445 | (3,319) |
| 4 | 144,182 | 98,960 | 249,231 | 25,656 | 0 | 51,202 | 19,455 | 0.695320 | 13,528 |
| 5 | 152,692 | 113,267 | 242,157 | 23,435 | 0 | 44,332 | 44,699 | 0.634938 | 28,381 |
| 6 | 160,100 | 123,784 | 231,063 | 20,631 | 0 | 37,227 | 69,417 | 0.579799 | 40,248 |
| 7 | 168,621 | 121,335 | 225,336 | 17,334 | 0 | 35,313 | 82,599 | 0.529448 | 43,732 |
| 8 | 176,052 | 117,617 | 217,139 | 16,285 | 0 | 33,704 | 93,949 | 0.483470 | 45,422 |
| 9 | 182,593 | 108,057 | 216,114 | 14,094 | 0 | 35,551 | 95,992 | 0.441485 | 42,379 |
| 10 | 188,568 | 97,115 | 213,653 | 11,654 | 0 | 37,309 | 97,685 | 0.403146 | 39,381 |

### Operating balance sheet

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 438,339 | 220,662 | 659,001 | 131,118 | 64,221 | 195,339 | 463,662 |
| 2 | 659,001 | 215,283 | 874,284 | 195,339 | 62,656 | 257,995 | 616,290 |
| 3 | 874,284 | 197,367 | 1,071,652 | 257,995 | 57,441 | 315,436 | 756,216 |
| 4 | 1,071,652 | 175,928 | 1,247,580 | 315,436 | 51,202 | 366,638 | 880,942 |
| 5 | 1,247,580 | 152,325 | 1,399,905 | 366,638 | 44,332 | 410,970 | 988,935 |
| 6 | 1,399,905 | 127,910 | 1,527,815 | 410,970 | 37,227 | 448,197 | 1,079,618 |
| 7 | 1,527,815 | 121,335 | 1,649,149 | 448,197 | 35,313 | 483,510 | 1,165,640 |
| 8 | 1,649,149 | 115,807 | 1,764,957 | 483,510 | 33,704 | 517,214 | 1,247,743 |
| 9 | 1,764,957 | 122,152 | 1,887,108 | 517,214 | 35,551 | 552,765 | 1,334,344 |
| 10 | 1,887,108 | 128,192 | 2,015,300 | 552,765 | 37,309 | 590,073 | 1,425,227 |

## O5 — Dual Erosion

Search distribution and advertising economics weaken while Cloud utilization and margins disappoint. Revenue contracts through period 4 and then recovers slowly. Value is **$30.58**, or **$18.75 without net borrowing**.

| Valuation component | Amount |
|---|---:|
| PV of periods 1–10 owner cash | (158,846) |
| PV of terminal value | 170,138 |
| Excess assets | 370,328 |
| Equity value, unfloored and reported | 381,621 |
| **Per-share value** | **$30.58** |
| Net borrowing set to zero | $18.75 |
| Period-6 ratios held through period 10 and terminal | $14.96 |
| `r − 100 bp` | $34.19 |
| `r + 100 bp` | $27.95 |

### Income schedule

| P | End | Search | YouTube | Network | Subs | Services | Cloud | Bets | Revenue | Op margin | Op income | Interest | Tax | Net income |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-12 | 225,000 | 43,000 | 23,000 | 55,000 | 346,000 | 135,000 | 1,300 | 482,300 | 12.62% | 60,869 | 6,556 | 10,319 | 43,994 |
| 2 | 2028-11-12 | 198,000 | 40,850 | 19,550 | 53,350 | 311,750 | 128,250 | 1,040 | 441,040 | 6.99% | 30,830 | 9,372 | 4,077 | 17,381 |
| 3 | 2029-11-12 | 182,160 | 39,625 | 17,595 | 52,283 | 291,663 | 128,250 | 936 | 420,849 | 7.22% | 30,376 | 11,591 | 3,569 | 15,215 |
| 4 | 2030-11-12 | 173,052 | 39,228 | 16,363 | 52,283 | 280,927 | 134,663 | 936 | 416,525 | 9.21% | 38,355 | 13,340 | 4,878 | 20,137 |
| 5 | 2031-11-12 | 169,591 | 39,621 | 15,545 | 53,329 | 278,085 | 145,436 | 983 | 424,504 | 11.97% | 50,808 | 14,704 | 7,040 | 29,064 |
| 6 | 2032-11-12 | 169,591 | 40,413 | 15,079 | 54,929 | 280,011 | 157,070 | 1,042 | 438,123 | 14.47% | 63,404 | 15,826 | 9,516 | 38,063 |
| 7 | 2033-11-12 | 171,287 | 41,625 | 14,928 | 56,576 | 284,417 | 168,065 | 1,094 | 453,576 | 16.20% | 73,486 | 16,677 | 11,362 | 45,447 |
| 8 | 2034-11-12 | 173,856 | 42,874 | 14,928 | 58,274 | 289,932 | 178,149 | 1,138 | 469,219 | 17.88% | 83,906 | 17,478 | 13,286 | 53,143 |
| 9 | 2035-11-12 | 177,333 | 44,160 | 15,077 | 60,022 | 296,593 | 185,275 | 1,172 | 483,040 | 19.25% | 92,998 | 18,136 | 14,973 | 59,890 |
| 10 | 2036-11-12 | 180,880 | 45,485 | 15,228 | 61,823 | 303,416 | 190,833 | 1,195 | 495,444 | 20.13% | 99,740 | 18,805 | 16,187 | 64,748 |

### Owner-cash bridge

| P | Net income | +D&A | −Capex | −WC | −Other | +Net borrowing | Owner cash | Discount factor | PV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 43,994 | 40,996 | 192,920 | 28,938 | 0 | 52,638 | (84,231) | 0.913159 | (76,916) |
| 2 | 17,381 | 46,309 | 158,774 | 22,052 | 0 | 39,150 | (77,987) | 0.833859 | (65,030) |
| 3 | 15,215 | 52,606 | 134,672 | 16,834 | 0 | 28,783 | (54,900) | 0.761445 | (41,804) |
| 4 | 20,137 | 58,314 | 116,627 | 12,496 | 0 | 20,608 | (30,064) | 0.695320 | (20,904) |
| 5 | 29,064 | 63,676 | 106,126 | 10,613 | 0 | 15,443 | (8,556) | 0.634938 | (5,432) |
| 6 | 38,063 | 65,719 | 100,768 | 8,762 | 0 | 12,751 | 7,001 | 0.579799 | 4,059 |
| 7 | 45,447 | 63,501 | 95,251 | 8,164 | 0 | 11,617 | 17,149 | 0.529448 | 9,080 |
| 8 | 53,143 | 60,998 | 93,844 | 7,508 | 0 | 11,744 | 24,534 | 0.483470 | 11,861 |
| 9 | 59,890 | 57,965 | 91,778 | 7,246 | 0 | 11,950 | 30,781 | 0.441485 | 13,589 |
| 10 | 64,748 | 54,499 | 94,134 | 7,432 | 0 | 13,698 | 31,379 | 0.403146 | 12,650 |

### Operating balance sheet

| P | Opening IC | Net investment | Closing IC | Opening debt | Net borrowing | Closing debt | Owner capital |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 438,339 | 180,863 | 619,202 | 131,118 | 52,638 | 183,756 | 435,446 |
| 2 | 619,202 | 134,517 | 753,719 | 183,756 | 39,150 | 222,905 | 530,813 |
| 3 | 753,719 | 98,899 | 852,618 | 222,905 | 28,783 | 251,689 | 600,929 |
| 4 | 852,618 | 70,809 | 923,427 | 251,689 | 20,608 | 272,297 | 651,130 |
| 5 | 923,427 | 53,063 | 976,490 | 272,297 | 15,443 | 287,740 | 688,750 |
| 6 | 976,490 | 43,812 | 1,020,303 | 287,740 | 12,751 | 300,491 | 719,811 |
| 7 | 1,020,303 | 39,915 | 1,060,217 | 300,491 | 11,617 | 312,108 | 748,109 |
| 8 | 1,060,217 | 40,353 | 1,100,570 | 312,108 | 11,744 | 323,852 | 776,718 |
| 9 | 1,100,570 | 41,058 | 1,141,629 | 323,852 | 11,950 | 335,802 | 805,827 |
| 10 | 1,141,629 | 47,067 | 1,188,696 | 335,802 | 13,698 | 349,500 | 839,196 |

## Terminal economics

The terminal owner cash is period-11 owner cash and terminal value is `OCF11 / (r − g)`, discounted from period 10. “Reinvestment rate” is terminal net investment divided by terminal NOPAT; implied return on new capital is `g / reinvestment rate`; balance-sheet ROIC is terminal NOPAT divided by period-10 closing invested capital.

| ID | P10 revenue growth | `g` | Terminal revenue | Op margin | D&A | Capex | WC investment | Net investment | Net borrowing | Terminal owner cash | Reinvestment rate | Implied RONIC | BS ROIC |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| O1 | 4.68% | 3.5% | 1,488,426 | 37.81% | 133,958 | 223,264 | 11,907 | 101,213 | 29,457 | 353,942 | 22.48% | **15.57%** | **24.08%** |
| O2 | 4.42% | 3.0% | 1,200,320 | 29.24% | 114,030 | 204,054 | 12,003 | 102,027 | 29,694 | 184,276 | 36.34% | 8.25% | 15.27% |
| O3 | 4.15% | 3.0% | 1,108,910 | 27.61% | 110,891 | 199,604 | 16,634 | 105,346 | 30,660 | 146,148 | 43.27% | 6.93% | 14.05% |
| O4 | 3.35% | 2.5% | 995,428 | 27.46% | 99,543 | 218,994 | 11,945 | 131,397 | 38,241 | 99,075 | 60.09% | 4.16% | 10.85% |
| O5 | 2.57% | 2.0% | 505,353 | 20.13% | 55,589 | 96,017 | 7,580 | 48,009 | 13,972 | 31,694 | 58.99% | 3.39% | 6.85% |

Every period-10 growth rate is within two percentage points of terminal growth. The terminal growth rates are at or below the CBO’s long-run combination of approximately 1.8% real potential growth and 2.0% inflation; the lower O4 and O5 rates reflect company-specific erosion. [Congressional Budget Office, *Budget and Economic Outlook: 2026 to 2036*, Chapter 2 and Appendix D](https://www.cbo.gov/publication/62105).

Only O1’s implied marginal return exceeds `r`. It is supported by the research-stage **YouTube creator-viewer network**, **Cloud workload switching costs**, and **hyperscale infrastructure efficient-scale barrier**, all classified as structural beyond period 10. Search data and owned distribution also persist by the definition of O1 but remain outcome-dependent barriers.

O2 and O3 retain above-hurdle balance-sheet returns because legacy Services and contracted Cloud workloads continue to earn on previously installed capital, but their implied returns on new capital are below `r`. O4’s marginal return of 4.16% expressly represents Search subsidizing value-destructive infrastructure. O5 is below `r` on both measures.

An unadjusted historical reference is TTM operating income of $156,976 million after a 19% tax rate divided by current invested capital, or approximately 29.3%. It is not a clean historical ROIC because current invested capital rose sharply during the period and the operating income includes legal items. Alphabet does not disclose segment assets, so segment ROIC cannot be established. Terminal balance-sheet returns are therefore compared cautiously with this point estimate and with the observed rise in capex/revenue from roughly 10% in 2021–2023 to 22.7% in 2025 and 33.9% TTM.

## Assumption register

| Assumption | Definition and units | Period/value | Outcomes | Evidence and uncertainty |
|---|---|---|---|---|
| Equity hurdle | Treasury 10-year + Damodaran ERP | 9.51% throughout | All | Newest published inputs; no outcome adjustment |
| Segment revenue | Search, YouTube ads, Network, subscriptions/platforms/devices, Cloud, Other Bets | Full schedules above | Outcome-specific | Q3 segment run rates, Search monetization metrics, Cloud contracts and each outcome mechanism; future mix remains J |
| Services margin | Segment operating income / Services revenue | P1→P10: O1 42.0→42.0%; O2 41.0→37.5%; O3 34.0→28.0%; O4 41.0→37.0%; O5 28.0→30.0% after trough | Outcome-specific | Q3 Services margin was 40.66%; remedies and AI monetization drive divergence |
| Cloud margin | Cloud operating income / Cloud revenue | O1 25→37%; O2 20→28%; O3 24→33.5%; O4 12→21%; O5 5→16% | Outcome-specific | Q3 margin 36.2%, but third-party capacity, TPU hardware mix, and depreciation were not fully reflected |
| Alphabet-level costs | Shared AI R&D and other unallocated costs / revenue | P1 5.5–7.0%, fading to 2.5–4.0% | Outcome-specific | Q3 loss $7.655bn; future efficiency is J |
| Other Bets | Absolute operating income/loss | P1 losses $7–9bn; path varies | Outcome-specific | Q3 loss $2.047bn; no sourced ride-level economics |
| Capex | Purchases of P&E / revenue | P1→terminal: O1 37→15%; O2 39→17%; O3 38→18%; O4 42→22%; O5 40→19% | Outcome-specific | Five-year ratios 9.6–22.7%, TTM 33.9%, Q3 annualized 40.3%, management expects significant 2027 increase |
| D&A | P&E depreciation plus intangible amortization / revenue | P1→terminal: O1 7.5→9%; O2 7.5→9.5%; O3 8→10%; O4 8→10%; O5 8.5→11% | Outcome-specific | Q3 annualized 6.85%; $145.3bn assets not yet in service and six-year server/network lives support the rise |
| Working-capital investment | AR + inventory + other operating current assets − operating liabilities | P1→terminal: O1 3→0.8%; O2 3.5→1%; O3 4→1.5%; O4 5→1.2%; O5 6→1.5% | Outcome-specific | TTM was 6.47% because of TPU inventory and other expansion; five-year history ranged from (0.95)% to 1.71% |
| Other reinvestment | Identified reinvestment outside capex and WC | 0 | All | Forecast acquisitions are prohibited as separate items; supply, energy, inventory and lease economics enter capex, WC, or operating margin |
| Net borrowing | `L × (capex − D&A + WC + other)` | 29.1037733% of net investment | All | Policy formula; no evidence supports a different outcome-specific lender share |
| Interest rate | Rate on opening debt | 5.0% P1, rising to 5.6% by P8 | All | Recent U.S. and Australian issuance carried 5.55% and 5.82% weighted coupons; older notes are cheaper; current Treasury is 5.10% |
| Tax | Effective tax on positive pre-tax operating earnings | 19% early; 20% terminal, 20.5% O3 | All | Q3 18.2%, 9M 2026 19.0%; cross-border and minimum-tax uncertainty support modest fade upward |
| SBC | Compensation expense | Included in operating margins; no addback | All | TTM SBC $33.1bn; policy requires no addback |
| Shares | Fully diluted economic shares | 12,478.751m constant | All | Cover-page shares plus RSUs and maximum mandatory-convertible dilution; no buyback accretion |
| Preferred treatment | Mandatory preferred treated as converted | No preferred dividend subtraction | All | Full conversion dilution is already in shares; subtracting dividends as well would double-count |
| Excess assets | Cash/investments above operating minimum | $370,328m added once | All | Research-stage amount; all related interest and security gains excluded from operating income |
| Terminal growth | Nominal perpetual growth | O1 3.5%; O2/O3 3%; O4 2.5%; O5 2% | Outcome-specific | CBO long-run real growth and inflation; outcome-specific erosion |
| Pre-fade sensitivity | Hold period-6 growth and operating/reinvestment ratios through P10 and terminal | Values shown per outcome | All | Shows reliance on the modeled fade rather than changing `g` |
| Equity floor | Common equity cannot be negative | None bind | All | Unfloored equity values are positive |

## Financing, cash timing, and limitations

- Alphabet issued $80.8 billion of notes during the first nine months of 2026 across several currencies, but only $10 billion of revolving facilities was committed at September 30. The model follows the required current `L`; the zero-net-borrowing sensitivity shows the value if owners fund all future investment instead.
- Negative owner cash is treated as an owner-funded shortfall at `r`, with no share-count change. It is discounted like any other cash flow.
- Existing principal is assumed to refinance sustainably. Interest is charged on each period’s opening debt.
- The October Waymo loan is the only specifically disclosed post-balance-sheet financing included. Other cash generated or spent between September 30 and November 12 was not reported and is not invented. Period 1 counts only cash after November 12.
- Dividends and acquisitions are not separate forecast items. Repurchases provide no accretion.
- Supply commitments, inventory needs, third-party capacity, leases, and energy agreements are represented through capex, WC, and operating margins. Contract-level minimum payments are not disclosed sufficiently to create a separate forecast line.
- The excess-asset amount is gross, as required by the research-stage finding. The filings do not provide tax basis, sale discounts, or a separately quantified trapped-cash amount.
- Rounded table values may not add exactly; valuations use unrounded decimal results.

## Source register

Sources were retrieved November 12, 2026, approximately 18:37–18:46 CST.

- **M1 — U.S. Department of the Treasury**, [Daily Treasury Par Yield Curve Rates](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve). Locator: November 12, 2026 row, nominal 10-year column: 5.10%.
- **M2 — Aswath Damodaran/NYU Stern**, [Damodaran Online — Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm). Locator: November 1, 2026 implied ERP, trailing 12 months with adjusted payout: 4.41%.
- **M3 — SEC/Alphabet**, [Q3 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm). Locators: statements pp. 4–9; revenue and RPO Note 2; debt Note 6 pp. 26–27; P&E Note 7; intangibles Note 9; commitments Note 10; segments Note 15; MD&A pp. 44–57.
- **M4 — SEC/Alphabet**, [Q2 2026 Form 10-Q](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000071/goog-20260630.htm). Locators: cash-flow statement, six-month P&E depreciation; Note 9 intangible amortization.
- **M5 — Alphabet Investor Relations**, [Q3 2026 earnings call](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/default.aspx), October 28, 2026. Locators: CFO Q3 results, Cloud backlog, capex, depreciation, Cloud margin and outlook remarks.
- **M6 — SEC/Alphabet**, [2025 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm). Locators: MD&A pp. 29–43; statements pp. 48–52; Notes 2, 3, 6, 10, 12, 13 and 15.
- **M7 — SEC/Alphabet**, [2024 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204425000014/goog-20241231.htm); [2023 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204424000022/goog-20231231.htm); [2022 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204423000016/goog-20221231.htm); [2021 Form 10-K](https://www.sec.gov/Archives/edgar/data/1652044/000165204422000019/goog-20211231.htm). Locators: consolidated statements, cash-flow statements, P&E/depreciation, SBC, debt and segment notes.
- **M8 — Congressional Budget Office**, [The Budget and Economic Outlook: 2026 to 2036](https://www.cbo.gov/publication/62105). Locators: Chapter 2 real potential GDP, inflation and interest-rate outlook; Appendix D.
- **M9 — Anthropic**, [U.S. prospectus](https://ipo.anthropic.com/documents/us/prospectus.pdf), November 2026. Locators: infrastructure service arrangements, pp. 178–179.
- **M10 — Google Cloud**, [Bringing Google TPUs to Oracle Cloud Infrastructure](https://cloud.google.com/blog/products/infrastructure/bringing-google-tpus-to-oracle-cloud-infrastructure), October 27, 2026. Locator: 2027 deployment and distribution terms.
- **M11 — Google and Apple**, [Joint statement from Google and Apple](https://blog.google/company-news/inside-google/company-announcements/joint-statement-google-apple/), January 12, 2026. Locator: multi-year Gemini/Foundation Models collaboration.

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Platform Flywheel | 0.25 | **$304.85** |
| O2 | Managed Migration | 0.35 | **$161.85** |
| O3 | Cloud Offset | 0.17 | **$128.98** |
| O4 | Search Subsidy | 0.15 | **$90.57** |
| O5 | Dual Erosion | 0.08 | **$30.58** |
| **Weighted** | **Probability-weighted scenario value** | **1.00** | **$170.82** |