**Constants** · Valuation date November 30, 2026 · `r = 0.0493 + 0.0441 = 0.0934` without rounding · 270.6 million diluted NYSE common shares, the FY2026 Q4 proxy · $2,321.248 million excess assets · `L = 55,714 / 81,136 = 0.6866742259909288108854269375` · USD millions except per-share values, share counts and rates. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30, 2026, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve), [Aswath Damodaran, implied U.S. ERP, November 1, 2026, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm?trk=public_post_reshare-text), [Deere, FY2026 earnings release, consolidated income statement and balance sheet](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm)

## Outcome schedules

**The probability-weighted value is $298.10 per share**, using the weigh-stage probabilities and unrounded outcome values. The November 1 equity premium is the latest monthly observation dated on or before the valuation date. Damodaran’s December 1 observation is dated after the cutoff. All sources were retrieved November 30, 2026, Central time. The [PowerShell model](C:/Users/Dylan/projects/company-reports/DE/DE-20261201T022936Z-0e17/workings/03-model-dcf.ps1) contains the annual input vectors and full schedules. It passed the decimal discount check and reconciled invested capital, debt and equity for every forecast year in the base and sensitivity runs.

### Period 1 and the opening balance sheet

Period 1 ends **November 30, 2027**. It takes FY2027 less the estimated November 2026 stub and adds the estimated November 2027 stub from FY2028. For equipment sales, the stub uses the latest historical first-quarter mix and applies 29/91 of the quarterly share to the FY2027 subtraction and 30/91 to the FY2028 addition. The sourced FY2026 first-quarter sales were $3,163 PPA, $2,168 SAT and $2,670 C&F, against full-year sales of $15,682, $11,739 and $13,871. The November gross-margin adjustment uses the corresponding first-quarter cost of sales of $2,476, $1,633 and $2,182. Equipment R&D, overhead and D&A use the equipment-wide seasonal weight. Capex uses the first-quarter share of $256 divided by FY2026 capex of $1,144. Finance book growth uses an 8% next-fiscal-year weight and finance income uses the average modeled loan and lease book. Later annual periods use the same seasonal method with a symmetric November stub. Monthly actuals are unavailable. [Deere, February 1, 2026 Form 10-Q, cash flow statement and segment note](https://www.sec.gov/Archives/edgar/data/315189/000110465926020158/de-20260201x10q.htm), [Deere, FY2026 earnings release, financial statements](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm)

The **FY2027 fiscal sales build** before stubbing is $17,225/$11,734/$14,544 for PPA/SAT/C&F in A and E, $17,259/$11,734/$14,544 in B, $16,664/$11,592/$14,544 in C and $17,225/$11,734/$14,759 in D. These reflect Deere’s stated expectation of a large-ag recovery, flat small ag and turf, and stronger construction, with weaker aftermarket retention in C and additional roadbuilding attachment in D. Period-1 equipment margins are 12.85–13.51% for PPA, 12.18–12.65% for SAT and 9.91–10.22% for C&F. The preceding FY2026 Q4 margins were 10.10%, 8.62% and 8.94%, respectively. Fiscal seasonality, PPA mix and assembly utilization explain most of the difference. B and D carry extra up-front investment and support expense. [Deere, FY2026 earnings presentation, slides 5–14 and 16–17](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d2.htm), [Deere, FY2025 Form 10-K, Item 1, seasonality](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm)

Deere’s FY2027 attributable income guidance is **$4,500–$5,250**, with a **$250–$400 noncash pension settlement charge** included. The model’s calendar-period normalized common income of $4,213–$4,491 is more conservative. It excludes the charge, recurring non-service pension accounting income and income attributable to excess cash. It also applies interest on all opening general debt using a 4.75% blended rate. As a guide to the size of the presentation difference, Deere disclosed $422 of non-service pension and postretirement benefit income in FY2025. The model retains ordinary pension service costs and separately allows for incremental cash funding. The guidance comparison is approximate because the periods and earnings definitions differ. [Deere, FY2026 earnings presentation, slides 13–14](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d2.htm), [Deere, FY2025 Form 10-K, Note 28, net-income reconciliation](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm)

The November 1 balance sheet is rolled to the valuation date for the **November 9 dividend** and the **November Orchard AI acquisition**. The dividend estimate is $1.62 × 269.6 million basic shares, or $436.752. Deere did not disclose the Orchard price in the acquisition announcement. The model deducts a **$75 cash estimate**, informed by the size of Deere’s other small technology acquisitions, and includes the same amount in opening operating assets. The other November operating and funding movements are unavailable, so the model carries forward those November 1 balances and excludes estimated November earnings from period 1. Excess assets are equipment cash $5,180 plus equipment marketable securities $153, less $2,500 of minimum equipment liquidity and the two November cash uses. Financial Services’ $2,031 cash and $1,171 securities remain in operating liquidity. Restricted cash was $220, derived from $7,431 of cash including restrictions less $7,211 of balance-sheet cash, and stays in operating other assets. [Deere, FY2026 earnings release, supplemental balance sheet, cash flow statement and Note 1](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, August 2026 Form 10-Q, Note 22, subsequent dividend](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm), [Deere, November 19, 2026 Orchard AI acquisition announcement](https://www.deere.com/en-us/john-deere-news/john-deere-acquires-orchard-ai)

The operating balance sheet nets **$5,503 of asset-backed borrowing** against $49,241 of financing receivables, including $5,668 of securitized receivables. Operating leases as lessor and associated depreciation are operating. Lessee operating lease assets and liabilities remain operating, with rent reflected in operating costs. The $314 prior-year operating lease payable is used as a classification proxy to move that amount from working payables to other operating liabilities. Finance leases as lessee stay in reported general short- and long-term borrowing. Pensions, deferred taxes, ordinary supplier and warranty accruals, customer advances, and residual operating assets and liabilities are operating. The November dividend payable is cleared with the cash payment. General borrowings are $15,102 short-term plus $40,612 long-term. No separately quantified November 1 deposit balance was available for an additional asset-backed deduction. [Deere, FY2026 earnings release, consolidated balance sheet](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, FY2025 Form 10-K, Notes 17–19 and 24](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm), [Deere, August 2026 Form 10-Q, Note 10 and liquidity discussion](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm)

### Revenue and normalized income

Years 1–10 end on November 30 of 2027–2036. PPA is Production & Precision Agriculture, SAT is Small Agriculture & Turf, CF is Construction & Forestry, and FS is external Financial Services revenue. EBIT includes asset-backed funding cost in FS. Interest below EBIT is on opening general debt. Net income is normalized income to common after SBC and tax. Amounts are derived and rounded for display.

| ID | Year | PPA | SAT | CF | FS | Other | Revenue | EBIT | Margin | Interest | Tax | Net income |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 17,367 | 11,796 | 14,631 | 5,399 | 854 | 50,048 | 8,595 | 17.17% | 2,646 | 1,457 | 4,491 |
| A | 2 | 18,890 | 12,404 | 15,488 | 5,499 | 912 | 53,194 | 9,438 | 17.74% | 2,667 | 1,659 | 5,112 |
| A | 3 | 20,244 | 13,047 | 16,419 | 5,706 | 969 | 56,386 | 10,373 | 18.40% | 2,689 | 1,883 | 5,802 |
| A | 4 | 21,294 | 13,566 | 17,239 | 5,935 | 1,016 | 59,049 | 11,188 | 18.95% | 2,749 | 2,068 | 6,372 |
| A | 5 | 22,167 | 13,976 | 17,930 | 6,158 | 1,054 | 61,285 | 11,894 | 19.41% | 2,804 | 2,227 | 6,863 |
| A | 6 | 22,941 | 14,398 | 18,560 | 6,376 | 1,090 | 63,366 | 12,343 | 19.48% | 2,885 | 2,317 | 7,141 |
| A | 7 | 23,634 | 14,832 | 19,174 | 6,593 | 1,124 | 65,357 | 12,683 | 19.41% | 2,967 | 2,380 | 7,336 |
| A | 8 | 24,346 | 15,264 | 19,750 | 6,807 | 1,158 | 67,326 | 12,943 | 19.22% | 3,048 | 2,424 | 7,471 |
| A | 9 | 25,055 | 15,694 | 20,307 | 7,016 | 1,191 | 69,263 | 13,262 | 19.15% | 3,127 | 2,483 | 7,652 |
| A | 10 | 25,761 | 16,136 | 20,879 | 7,218 | 1,224 | 71,219 | 13,575 | 19.06% | 3,203 | 2,541 | 7,831 |
| B | 1 | 17,410 | 11,796 | 14,631 | 5,419 | 855 | 50,111 | 8,491 | 16.94% | 2,646 | 1,432 | 4,412 |
| B | 2 | 19,061 | 12,404 | 15,488 | 5,553 | 916 | 53,422 | 9,319 | 17.44% | 2,682 | 1,626 | 5,011 |
| B | 3 | 20,737 | 13,047 | 16,419 | 5,797 | 979 | 56,980 | 10,280 | 18.04% | 2,715 | 1,853 | 5,712 |
| B | 4 | 22,286 | 13,566 | 17,239 | 6,069 | 1,035 | 60,195 | 11,215 | 18.63% | 2,795 | 2,063 | 6,357 |
| B | 5 | 23,717 | 13,976 | 17,930 | 6,331 | 1,085 | 63,038 | 12,104 | 19.20% | 2,870 | 2,262 | 6,971 |
| B | 6 | 25,013 | 14,398 | 18,560 | 6,582 | 1,130 | 65,683 | 12,761 | 19.43% | 2,967 | 2,400 | 7,395 |
| B | 7 | 26,090 | 14,832 | 19,174 | 6,826 | 1,172 | 68,094 | 13,290 | 19.52% | 3,061 | 2,506 | 7,723 |
| B | 8 | 27,128 | 15,264 | 19,750 | 7,064 | 1,212 | 70,418 | 13,688 | 19.44% | 3,152 | 2,581 | 7,954 |
| B | 9 | 28,046 | 15,694 | 20,307 | 7,290 | 1,249 | 72,586 | 14,080 | 19.40% | 3,238 | 2,656 | 8,185 |
| B | 10 | 28,865 | 16,138 | 20,882 | 7,512 | 1,285 | 74,681 | 14,441 | 19.34% | 3,321 | 2,725 | 8,396 |
| C | 1 | 16,748 | 11,641 | 14,631 | 5,366 | 839 | 49,224 | 8,226 | 16.71% | 2,646 | 1,367 | 4,213 |
| C | 2 | 17,407 | 12,036 | 15,488 | 5,308 | 876 | 51,114 | 8,562 | 16.75% | 2,656 | 1,447 | 4,459 |
| C | 3 | 17,956 | 12,500 | 16,419 | 5,282 | 914 | 53,071 | 8,883 | 16.74% | 2,600 | 1,539 | 4,744 |
| C | 4 | 18,348 | 12,834 | 17,239 | 5,316 | 944 | 54,681 | 9,174 | 16.78% | 2,594 | 1,612 | 4,967 |
| C | 5 | 18,670 | 13,087 | 17,930 | 5,387 | 969 | 56,044 | 9,522 | 16.99% | 2,596 | 1,697 | 5,229 |
| C | 6 | 19,005 | 13,384 | 18,560 | 5,480 | 994 | 57,423 | 9,738 | 16.96% | 2,630 | 1,741 | 5,366 |
| C | 7 | 19,313 | 13,700 | 19,174 | 5,590 | 1,018 | 58,795 | 9,944 | 16.91% | 2,669 | 1,782 | 5,493 |
| C | 8 | 19,673 | 14,030 | 19,750 | 5,712 | 1,042 | 60,207 | 10,096 | 16.77% | 2,713 | 1,809 | 5,574 |
| C | 9 | 20,059 | 14,354 | 20,307 | 5,841 | 1,067 | 61,629 | 10,301 | 16.71% | 2,758 | 1,848 | 5,694 |
| C | 10 | 20,475 | 14,693 | 20,872 | 5,975 | 1,093 | 63,109 | 10,488 | 16.62% | 2,808 | 1,882 | 5,798 |
| D | 1 | 17,367 | 11,796 | 14,876 | 5,421 | 859 | 50,319 | 8,575 | 17.04% | 2,646 | 1,452 | 4,476 |
| D | 2 | 18,890 | 12,404 | 16,214 | 5,561 | 926 | 53,995 | 9,515 | 17.62% | 2,686 | 1,673 | 5,156 |
| D | 3 | 20,244 | 13,047 | 17,826 | 5,812 | 997 | 57,925 | 10,603 | 18.30% | 2,725 | 1,930 | 5,947 |
| D | 4 | 21,294 | 13,566 | 19,342 | 6,092 | 1,057 | 61,351 | 11,596 | 18.90% | 2,809 | 2,153 | 6,635 |
| D | 5 | 22,167 | 13,976 | 20,678 | 6,366 | 1,108 | 64,294 | 12,490 | 19.43% | 2,886 | 2,353 | 7,251 |
| D | 6 | 22,941 | 14,398 | 21,825 | 6,628 | 1,154 | 66,947 | 13,066 | 19.52% | 2,986 | 2,470 | 7,611 |
| D | 7 | 23,634 | 14,832 | 22,848 | 6,884 | 1,196 | 69,393 | 13,515 | 19.48% | 3,084 | 2,556 | 7,876 |
| D | 8 | 24,346 | 15,264 | 23,736 | 7,132 | 1,235 | 71,714 | 13,855 | 19.32% | 3,178 | 2,616 | 8,061 |
| D | 9 | 25,055 | 15,694 | 24,518 | 7,369 | 1,273 | 73,909 | 14,232 | 19.26% | 3,267 | 2,686 | 8,278 |
| D | 10 | 25,763 | 16,137 | 25,234 | 7,593 | 1,309 | 76,035 | 14,579 | 19.17% | 3,353 | 2,750 | 8,475 |
| E | 1 | 17,367 | 11,796 | 14,631 | 5,386 | 854 | 50,035 | 8,583 | 17.15% | 2,646 | 1,454 | 4,482 |
| E | 2 | 18,890 | 12,404 | 15,488 | 5,286 | 912 | 52,981 | 9,249 | 17.46% | 2,658 | 1,615 | 4,976 |
| E | 3 | 20,244 | 13,047 | 16,419 | 4,874 | 1,009 | 55,593 | 9,669 | 17.39% | 2,561 | 1,742 | 5,367 |
| E | 4 | 21,294 | 13,566 | 17,239 | 4,267 | 1,091 | 57,456 | 9,896 | 17.22% | 2,351 | 1,849 | 5,697 |
| E | 5 | 22,167 | 13,976 | 17,930 | 3,846 | 1,154 | 59,073 | 10,231 | 17.32% | 2,159 | 1,978 | 6,094 |
| E | 6 | 22,941 | 14,398 | 18,560 | 3,723 | 1,200 | 60,822 | 10,505 | 17.27% | 2,088 | 2,062 | 6,354 |
| E | 7 | 23,634 | 14,832 | 19,174 | 3,776 | 1,239 | 62,654 | 10,767 | 17.18% | 2,106 | 2,122 | 6,539 |
| E | 8 | 24,346 | 15,264 | 19,750 | 3,868 | 1,278 | 64,506 | 10,955 | 16.98% | 2,145 | 2,158 | 6,651 |
| E | 9 | 25,055 | 15,694 | 20,307 | 3,967 | 1,316 | 66,339 | 11,210 | 16.90% | 2,186 | 2,211 | 6,813 |
| E | 10 | 25,759 | 16,135 | 20,878 | 4,072 | 1,354 | 68,198 | 11,461 | 16.80% | 2,230 | 2,262 | 6,969 |

### Owner cash flow

Owner cash flow is normalized common income plus D&A, less capex, working-capital investment and other reinvestment, plus net borrowing. SBC remains expensed. Working-capital investment includes the change in required operating liquidity. Other reinvestment includes the change in net funded financing receivables, leased-equipment purchases less disposal proceeds, and incremental pension funding. Consequently, total D&A includes lease depreciation, and that depreciation is also included in the gross lease replacement requirement. Negative net borrowing is a repayment. The shares stay fixed, and period-end cash is discounted by repeated multiplication of `1 + r`.

| ID | Year | D&A | Capex | Working capital | Other reinvestment | Net investment | Net borrowing | Owner CF | PV |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 1 | 2,401 | 1,515 | 255 | 1,262 | 631 | 433 | 4,293 | 3,927 |
| A | 2 | 2,498 | 1,661 | 440 | 2,831 | 2,434 | 1,671 | 4,350 | 3,638 |
| A | 3 | 2,608 | 1,750 | 439 | 3,248 | 2,830 | 1,943 | 4,915 | 3,760 |
| A | 4 | 2,710 | 1,823 | 393 | 3,224 | 2,730 | 1,875 | 5,516 | 3,859 |
| A | 5 | 2,804 | 1,881 | 317 | 3,186 | 2,580 | 1,772 | 6,054 | 3,874 |
| A | 6 | 2,898 | 1,928 | 398 | 3,191 | 2,619 | 1,799 | 6,320 | 3,699 |
| A | 7 | 2,989 | 1,971 | 386 | 3,233 | 2,600 | 1,786 | 6,521 | 3,490 |
| A | 8 | 3,079 | 2,019 | 350 | 3,219 | 2,509 | 1,723 | 6,685 | 3,272 |
| A | 9 | 3,169 | 2,076 | 341 | 3,197 | 2,446 | 1,679 | 6,886 | 3,083 |
| A | 10 | 3,259 | 2,135 | 370 | 3,175 | 2,422 | 1,663 | 7,072 | 2,896 |
| B | 1 | 2,422 | 1,559 | 329 | 1,638 | 1,104 | 758 | 4,066 | 3,719 |
| B | 2 | 2,558 | 1,775 | 480 | 3,104 | 2,801 | 1,923 | 4,133 | 3,457 |
| B | 3 | 2,718 | 1,947 | 543 | 3,678 | 3,450 | 2,369 | 4,631 | 3,543 |
| B | 4 | 2,872 | 2,097 | 496 | 3,640 | 3,361 | 2,308 | 5,304 | 3,711 |
| B | 5 | 3,020 | 2,176 | 422 | 3,530 | 3,108 | 2,134 | 5,998 | 3,838 |
| B | 6 | 3,139 | 2,199 | 468 | 3,497 | 3,025 | 2,077 | 6,447 | 3,773 |
| B | 7 | 3,233 | 2,221 | 429 | 3,495 | 2,912 | 2,000 | 6,810 | 3,645 |
| B | 8 | 3,316 | 2,248 | 379 | 3,437 | 2,748 | 1,887 | 7,093 | 3,472 |
| B | 9 | 3,399 | 2,294 | 379 | 3,373 | 2,647 | 1,818 | 7,356 | 3,293 |
| B | 10 | 3,486 | 2,359 | 401 | 3,421 | 2,695 | 1,851 | 7,551 | 3,092 |
| C | 1 | 2,376 | 1,486 | 566 | 628 | 303 | 208 | 4,118 | 3,766 |
| C | 2 | 2,431 | 1,528 | 419 | 478 | −6 | −4 | 4,461 | 3,731 |
| C | 3 | 2,485 | 1,595 | 434 | 1,157 | 701 | 481 | 4,524 | 3,461 |
| C | 4 | 2,535 | 1,657 | 254 | 1,565 | 941 | 646 | 4,672 | 3,269 |
| C | 5 | 2,586 | 1,709 | 169 | 1,819 | 1,111 | 763 | 4,881 | 3,124 |
| C | 6 | 2,644 | 1,737 | 123 | 2,011 | 1,226 | 842 | 4,982 | 2,916 |
| C | 7 | 2,706 | 1,764 | 173 | 2,187 | 1,417 | 973 | 5,049 | 2,702 |
| C | 8 | 2,771 | 1,796 | 150 | 2,281 | 1,457 | 1,001 | 5,118 | 2,505 |
| C | 9 | 2,835 | 1,839 | 203 | 2,375 | 1,582 | 1,086 | 5,199 | 2,327 |
| C | 10 | 2,903 | 1,883 | 238 | 2,430 | 1,648 | 1,132 | 5,282 | 2,163 |
| D | 1 | 2,419 | 1,552 | 407 | 1,679 | 1,219 | 837 | 4,094 | 3,744 |
| D | 2 | 2,561 | 1,775 | 590 | 3,189 | 2,993 | 2,055 | 4,218 | 3,528 |
| D | 3 | 2,728 | 1,927 | 632 | 3,745 | 3,576 | 2,456 | 4,827 | 3,693 |
| D | 4 | 2,882 | 2,032 | 538 | 3,763 | 3,452 | 2,370 | 5,553 | 3,885 |
| D | 5 | 3,022 | 2,112 | 419 | 3,681 | 3,189 | 2,190 | 6,252 | 4,000 |
| D | 6 | 3,140 | 2,156 | 477 | 3,636 | 3,129 | 2,149 | 6,630 | 3,880 |
| D | 7 | 3,244 | 2,182 | 443 | 3,641 | 3,022 | 2,075 | 6,929 | 3,709 |
| D | 8 | 3,343 | 2,229 | 386 | 3,585 | 2,858 | 1,962 | 7,166 | 3,508 |
| D | 9 | 3,443 | 2,285 | 391 | 3,511 | 2,744 | 1,884 | 7,419 | 3,321 |
| D | 10 | 3,545 | 2,350 | 406 | 3,426 | 2,637 | 1,811 | 7,649 | 3,132 |
| E | 1 | 2,401 | 1,515 | 239 | 1,014 | 367 | 252 | 4,367 | 3,994 |
| E | 2 | 2,495 | 1,661 | 219 | −695 | −1,311 | −900 | 5,386 | 4,506 |
| E | 3 | 2,564 | 1,750 | 25 | −4,980 | −5,770 | −3,962 | 7,175 | 5,489 |
| E | 4 | 2,560 | 1,823 | −28 | −4,541 | −5,306 | −3,644 | 7,359 | 5,149 |
| E | 5 | 2,548 | 1,881 | 36 | −1,642 | −2,274 | −1,561 | 6,806 | 4,355 |
| E | 6 | 2,584 | 1,928 | 230 | 1,003 | 577 | 396 | 6,174 | 3,613 |
| E | 7 | 2,655 | 1,971 | 255 | 1,676 | 1,247 | 856 | 6,148 | 3,291 |
| E | 8 | 2,731 | 2,019 | 224 | 1,781 | 1,292 | 888 | 6,246 | 3,058 |
| E | 9 | 2,807 | 2,076 | 279 | 1,857 | 1,407 | 966 | 6,372 | 2,853 |
| E | 10 | 2,884 | 2,135 | 316 | 1,941 | 1,508 | 1,036 | 6,497 | 2,660 |

### Operating balance sheets

Invested capital is required liquidity plus noncash working capital, net funded loans, leased equipment, PP&E and software, and other net operating assets. Closing book equity is opening book equity plus common income less owner cash flow. General debt increases by net borrowing. Open figures are shown to three decimals. Forecast figures are rounded to whole millions, so displayed components can differ from totals by rounding.

| ID | Year | Required liquidity | Noncash WC | Net funded loans | Leased equipment | PP&E and software | Other net operating | Invested capital | General debt | Equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| All | Open | 5,702.000 | 4,153.752 | 43,738.000 | 7,517.000 | 8,632.000 | 11,905.000 | 81,647.752 | 55,714.000 | 25,933.752 |
| A | 1 | 5,862 | 4,248 | 43,860 | 7,532 | 8,746 | 12,030 | 82,278 | 56,147 | 26,131 |
| A | 2 | 6,153 | 4,398 | 45,420 | 7,726 | 8,910 | 12,105 | 84,712 | 57,818 | 26,894 |
| A | 3 | 6,466 | 4,524 | 47,321 | 7,997 | 9,080 | 12,155 | 87,542 | 59,761 | 27,781 |
| A | 4 | 6,746 | 4,637 | 49,202 | 8,275 | 9,257 | 12,155 | 90,272 | 61,636 | 28,636 |
| A | 5 | 6,996 | 4,704 | 51,015 | 8,548 | 9,435 | 12,155 | 92,853 | 63,408 | 29,445 |
| A | 6 | 7,235 | 4,863 | 52,796 | 8,821 | 9,602 | 12,155 | 95,472 | 65,207 | 30,265 |
| A | 7 | 7,469 | 5,015 | 54,583 | 9,093 | 9,757 | 12,155 | 98,072 | 66,992 | 31,080 |
| A | 8 | 7,699 | 5,135 | 56,321 | 9,365 | 9,906 | 12,155 | 100,581 | 68,715 | 31,866 |
| A | 9 | 7,924 | 5,251 | 58,001 | 9,636 | 10,059 | 12,155 | 103,027 | 70,394 | 32,632 |
| A | 10 | 8,147 | 5,399 | 59,625 | 9,906 | 10,217 | 12,155 | 105,449 | 72,057 | 33,391 |
| B | 1 | 5,888 | 4,296 | 44,200 | 7,568 | 8,769 | 12,030 | 82,752 | 56,472 | 26,280 |
| B | 2 | 6,204 | 4,461 | 46,003 | 7,787 | 8,993 | 12,105 | 85,553 | 58,396 | 27,157 |
| B | 3 | 6,563 | 4,644 | 48,292 | 8,091 | 9,258 | 12,155 | 89,003 | 60,764 | 28,238 |
| B | 4 | 6,899 | 4,805 | 50,543 | 8,404 | 9,559 | 12,155 | 92,364 | 63,073 | 29,291 |
| B | 5 | 7,203 | 4,923 | 52,653 | 8,705 | 9,832 | 12,155 | 95,472 | 65,207 | 30,265 |
| B | 6 | 7,492 | 5,101 | 54,698 | 9,000 | 10,050 | 12,155 | 98,497 | 67,284 | 31,213 |
| B | 7 | 7,764 | 5,258 | 56,709 | 9,287 | 10,235 | 12,155 | 101,409 | 69,284 | 32,126 |
| B | 8 | 8,026 | 5,375 | 58,624 | 9,575 | 10,403 | 12,155 | 104,158 | 71,171 | 32,987 |
| B | 9 | 8,273 | 5,508 | 60,436 | 9,862 | 10,571 | 12,155 | 106,805 | 72,989 | 33,816 |
| B | 10 | 8,516 | 5,666 | 62,249 | 10,158 | 10,756 | 12,155 | 109,500 | 74,839 | 34,661 |
| C | 1 | 5,775 | 4,646 | 43,283 | 7,476 | 8,741 | 12,030 | 81,951 | 55,922 | 26,029 |
| C | 2 | 5,853 | 4,987 | 42,686 | 7,481 | 8,832 | 12,105 | 81,945 | 55,918 | 26,027 |
| C | 3 | 5,978 | 5,297 | 42,720 | 7,559 | 8,937 | 12,155 | 82,646 | 56,399 | 26,247 |
| C | 4 | 6,106 | 5,423 | 43,164 | 7,674 | 9,064 | 12,155 | 83,587 | 57,046 | 26,541 |
| C | 5 | 6,232 | 5,466 | 43,822 | 7,815 | 9,208 | 12,155 | 84,698 | 57,809 | 26,889 |
| C | 6 | 6,369 | 5,452 | 44,621 | 7,988 | 9,340 | 12,155 | 85,924 | 58,651 | 27,274 |
| C | 7 | 6,514 | 5,480 | 45,562 | 8,171 | 9,459 | 12,155 | 87,342 | 59,624 | 27,718 |
| C | 8 | 6,666 | 5,479 | 46,568 | 8,359 | 9,572 | 12,155 | 88,799 | 60,624 | 28,174 |
| C | 9 | 6,821 | 5,527 | 47,639 | 8,552 | 9,687 | 12,155 | 90,381 | 61,711 | 28,670 |
| C | 10 | 6,982 | 5,604 | 48,735 | 8,748 | 9,805 | 12,155 | 92,029 | 62,843 | 29,187 |
| D | 1 | 5,903 | 4,360 | 44,203 | 7,606 | 8,764 | 12,030 | 82,867 | 56,551 | 26,316 |
| D | 2 | 6,245 | 4,608 | 46,048 | 7,864 | 8,989 | 12,105 | 85,859 | 58,606 | 27,253 |
| D | 3 | 6,629 | 4,856 | 48,343 | 8,218 | 9,235 | 12,155 | 89,435 | 61,062 | 28,374 |
| D | 4 | 6,983 | 5,041 | 50,646 | 8,585 | 9,478 | 12,155 | 92,887 | 63,432 | 29,455 |
| D | 5 | 7,300 | 5,142 | 52,834 | 8,936 | 9,709 | 12,155 | 96,077 | 65,622 | 30,455 |
| D | 6 | 7,595 | 5,325 | 54,939 | 9,278 | 9,914 | 12,155 | 99,206 | 67,771 | 31,435 |
| D | 7 | 7,876 | 5,488 | 57,014 | 9,610 | 10,085 | 12,155 | 102,228 | 69,846 | 32,382 |
| D | 8 | 8,143 | 5,606 | 58,996 | 9,936 | 10,250 | 12,155 | 105,085 | 71,808 | 33,277 |
| D | 9 | 8,396 | 5,744 | 60,869 | 10,251 | 10,414 | 12,155 | 107,829 | 73,692 | 34,137 |
| D | 10 | 8,638 | 5,908 | 62,635 | 10,548 | 10,582 | 12,155 | 110,466 | 75,503 | 34,963 |
| E | 1 | 5,847 | 4,248 | 43,633 | 7,511 | 8,746 | 12,030 | 82,014 | 55,966 | 26,049 |
| E | 2 | 5,916 | 4,398 | 41,975 | 7,400 | 8,910 | 12,105 | 80,703 | 55,065 | 25,638 |
| E | 3 | 5,715 | 4,623 | 36,485 | 6,876 | 9,080 | 12,155 | 74,933 | 51,103 | 23,830 |
| E | 4 | 5,517 | 4,793 | 31,552 | 6,353 | 9,257 | 12,155 | 69,627 | 47,460 | 22,167 |
| E | 5 | 5,479 | 4,866 | 29,230 | 6,188 | 9,435 | 12,155 | 67,354 | 45,899 | 21,455 |
| E | 6 | 5,601 | 4,975 | 29,283 | 6,314 | 9,602 | 12,155 | 67,930 | 46,295 | 21,636 |
| E | 7 | 5,758 | 5,072 | 29,962 | 6,473 | 9,757 | 12,155 | 69,177 | 47,151 | 22,026 |
| E | 8 | 5,919 | 5,135 | 30,713 | 6,641 | 9,906 | 12,155 | 70,469 | 48,038 | 22,431 |
| E | 9 | 6,083 | 5,251 | 31,514 | 6,814 | 10,059 | 12,155 | 71,876 | 49,004 | 22,872 |
| E | 10 | 6,251 | 5,398 | 32,365 | 6,998 | 10,217 | 12,155 | 73,385 | 50,040 | 23,345 |

### Terminal cash flow and value by outcome

Historical consolidated ROIC on this classification was **12.29% FY2024, 9.14% FY2025 and 8.26% FY2026**. The derived NOPAT inputs are $9,304.3, $7,116.9 and $6,626.0, divided by average invested capital of $75,712.5, $77,868.5 and $80,213.0. Historical invested capital uses general debt plus book equity including minority claims, less equipment liquidity above $2,500. Historical NOPAT starts with pretax income plus filed interest expense, less estimated interest on average secured funding at 4.7% and income on average excess liquidity at 4.5%, taxed at each year’s reported rate. This historical series retains reported one-offs, including FY2026’s tariff recovery. It provides a cycle reference for the marginal return judgments. [Deere, FY2026 earnings release, consolidated statements](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, FY2025 Form 10-K, Selected Financial Data and consolidated statements](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm), [Deere, FY2024 Form 10-K, consolidating and consolidated balance sheets](https://www.sec.gov/Archives/edgar/data/315189/000155837024016169/de-20241027x10k.htm)

Period 11 grows period-10 sales and EBIT at `g`, charges interest on period-10 closing general debt and applies the same operating tax rate. Sustaining investment is `(g/R) × NOPAT`. The terminal formula capitalizes that owner cash flow at `r − g`. Year-10 revenue growth in A–E is respectively **2.82%, 2.89%, 2.40%, 2.88% and 2.80%**, all close to their terminal rates.

| ID | r | g | R | P11 NOPAT reinvested | P11 sales | EBIT | NOPAT | Interest | Net income | Net investment | Net borrowing | Owner CF | Terminal value |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 9.34% | 2.80% | 11.00% | 25.45% | 73,212.9 | 13,955.3 | 10,536.2 | 3,278.6 | 8,060.9 | 2,682.0 | 1,841.6 | 7,220.6 | 110,406.2 |
| B | 9.34% | 3.00% | 12.50% | 24.00% | 76,921.5 | 14,874.7 | 11,230.4 | 3,405.2 | 8,659.5 | 2,695.3 | 1,850.8 | 7,815.0 | 123,264.6 |
| C | 9.34% | 2.30% | 9.34% | 24.63% | 64,560.3 | 10,728.9 | 8,100.3 | 2,859.3 | 5,941.5 | 1,994.7 | 1,369.7 | 5,316.5 | 75,518.8 |
| D | 9.34% | 2.90% | 11.25% | 25.78% | 78,240.4 | 15,001.3 | 11,326.0 | 3,435.4 | 8,732.3 | 2,919.6 | 2,004.8 | 7,817.5 | 121,389.6 |
| E | 9.34% | 2.70% | 11.00% | 24.55% | 70,039.7 | 11,770.0 | 8,886.3 | 2,276.8 | 7,167.3 | 2,181.2 | 1,497.8 | 6,483.9 | 97,649.1 |

| ID | PV of years 1–10 | PV of terminal | Excess assets | Unfloored equity | Unfloored per share | Floored per share |
|---|---:|---:|---:|---:|---:|---:|
| A | 35,497.64 | 45,206.68 | 2,321.248 | 83,025.57 | $306.82 | $306.82 |
| B | 35,543.06 | 50,471.65 | 2,321.248 | 88,335.96 | $326.44 | $326.44 |
| C | 29,963.77 | 30,921.76 | 2,321.248 | 63,206.78 | $233.58 | $233.58 |
| D | 36,400.34 | 49,703.95 | 2,321.248 | 88,425.54 | $326.78 | $326.78 |
| E | 38,966.69 | 39,983.18 | 2,321.248 | 81,271.12 | $300.34 | $300.34 |
| F | Recovery basis | Recovery basis | Included in recovery | −14,246.16 | −$52.65 | $0.00 |

- **A** earns higher margins as factories regain utilization and overhead grows more slowly than sales. Competitive pricing gives back part of that gain after year 6.
- **B** incurs precision development, integration and dealer-support costs ahead of earned fees. In the middle case the paid cohorts lift late-period earnings enough to offset the weaker initial cash flows.
- **C** keeps the business solvent but loses high-contribution parts demand and some repeat equipment sales. Dealer support and credit losses remain higher. Scoped local and specialist advantages bring insufficient company-wide incremental return to justify an `R` premium.
- **D** earns more from roadbuilding fleets and service attachment. The value gain requires recurring procurement and parts revenue across a cycle. General construction volume alone would leave the business closer to A.
- **E** releases loan capital and repays debt during the transition. That raises explicit-period cash flow, while partner economics reduce terminal earnings. Estimated fees and runoff are reflected in the schedules.
- **F** uses an immediate stress recovery on the latest balance sheet adjusted for November. Asset recoveries total $63,387.09 against $77,633.25 of modeled claims and administration. Even with a reduction in the assumed secured deficiency against the rest of the group, the residual remains negative. Common recovery is **$0.00**. [Deere, FY2026 earnings release, balance sheet](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, August 2026 Form 10-Q, Note 10, restricted securitization assets](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm)

## Material assumptions and evidence

**Equipment revenue, A as the shared starting path.** Each segment’s core sales grow by `(1 + volume) × (1 + effective price/mix/FX)`. The annual fiscal input vectors below are judgments in percent, applied before seasonal stubs. PPA’s first recovery years reflect Deere’s and CNH’s order evidence with AEM retail still weak. SAT’s first year reflects a muted small-machine market and its later path reflects replacement. C&F initially benefits from nonresidential work and fleet renewal. All three settle toward modest units and pricing as the initial replacement lift fades. [Deere, FY2026 presentation, slides 7–12 and 16–17](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d2.htm), [CNH, Q3 2026 results presentation, p. 19](https://s205.q4cdn.com/962820841/files/doc_presentations/CNH_2026_Q3_Results.pdf#page=19), [AEM, October 2026 U.S. tractor and combine report](https://www.aem.org/getattachment/261c39e3-982c-4da8-af96-5a7e90e2b952/October-2026-Farm_Flash_Trade_Press_With_Chart_PreRelease-Unitied-States.pdf), [U.S. Census Bureau, September 2026 Construction Spending](https://www.census.gov/construction/c30/current/index.html?trk=article-ssr-frontend-pulse_little-text-block)

| Base fiscal input | Years 1–10, percent |
|---|---|
| PPA volume | 8 / 7 / 5 / 3 / 2 / 1.5 / 1 / 1 / 1 / 1 |
| PPA effective price and mix | 1.7 / 2 / 2.2 / 2.2 / 2.1 / 2 / 2 / 2 / 1.9 / 1.8 |
| SAT volume | −2 / 3 / 3 / 2 / 1 / 1 / 1 / 1 / 1 / 1 |
| SAT effective price and mix | 2 / 2.3 / 2.2 / 2 / 2 / 2 / 2 / 1.9 / 1.8 / 1.8 |
| C&F volume | 3 / 4 / 4 / 3 / 2 / 1.5 / 1.3 / 1.1 / 1 / 1 |
| C&F effective price and mix | 1.8 / 2 / 2 / 2 / 2 / 2 / 2 / 1.9 / 1.8 / 1.8 |

**Equipment margin, A–E.** The forecast calculates equipment EBIT from segment gross profit less equipment R&D, non-SBC overhead and SBC. FY2025 reported equipment segment profits were $2,671/$1,207/$1,028 on net sales of $17,311/$10,224/$11,382, with reported cost of sales of $11,919/$7,422/$8,849. FY2024 costs were $13,621/$7,753/$9,429 on sales of $20,834/$10,969/$12,956. These imply gross-margin anchors of 31.1%/27.4%/22.3% and 34.6%/29.3%/27.2%, respectively, on the net-sales denominator. The core margins below start near the guide-implied equipment economics, improve with utilization, manufacturing efficiencies and absorption through years 4–6, and then fade with incentives, ongoing tariff and labor expense, and competition. They exclude a repeat of FY2026’s $383 tariff recovery. R&D remains above five percent of equipment sales and SBC is an additional 0.4% of equipment sales. The shared overhead path reaches its low in year 7, then settles as wage, support and selling expenses persist. These are year-by-year judgments, grounded in Deere’s mix, warranty and cost bridges. [Deere, FY2025 Form 10-K, Note 28, segment tables and MD&A](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm), [Deere, FY2026 release and deck, segment operating profit bridges](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d2.htm), [UAW, August 23 extension vote](https://uaw-newsroom.prgloo.com/press-release/uaw-deere-members-reject-contract-extension-offer)

| Base fiscal input | Years 1–10, percent |
|---|---|
| PPA core gross margin | 28.3 / 29.3 / 30.2 / 31.0 / 31.7 / 31.9 / 31.7 / 31.5 / 31.4 / 31.3 |
| SAT core gross margin | 27.4 / 27.5 / 27.7 / 28.0 / 28.2 / 28.2 / 28.1 / 28.0 / 27.9 / 27.8 |
| C&F core gross margin | 25.0 / 25.5 / 26.0 / 26.1 / 26.2 / 26.0 / 25.9 / 25.7 / 25.6 / 25.5 |
| Equipment R&D / equipment sales | 5.50 / 5.45 / 5.40 / 5.35 / 5.30 / 5.30 / 5.30 / 5.30 / 5.30 / 5.30 |
| Equipment overhead before SBC / equipment sales | 8.85 / 8.70 / 8.55 / 8.40 / 8.30 / 8.25 / 8.20 / 8.25 / 8.25 / 8.25 |

**Reinvestment and funding, A–E.**

- **Property, software and noncash working capital.** Base capex starts at $1,500 on the fiscal basis and transitions to **3.55/3.52/3.50/3.48/3.45/3.42/3.40/3.40/3.40%** of equipment sales in years 2–10. Base equipment D&A runs **3.20/3.20/3.18/3.16/3.15/3.15/3.15/3.15/3.15/3.15%**. The opening assets reclassify $470 of software from other operating assets using the latest audited proxy. Combined capital spending includes modeled software additions, which avoids counting them twice. Base noncash working capital falls from **9.7%** of equipment sales in year 1 to **8.6%** by year 9 as dealer balances normalize. The opening funding reserve scales with equipment sales and the FS reserve scales with the loan and lease book. Sources include FY2024–FY2026 reported capex of $1,640/$1,360/$1,144, FY2026 consolidated D&A of $2,361, and FY2026 versus FY2025 consolidated working-capital investment of $666 versus a $558 release on the research definition. The model includes ordinary reinvestment in existing operations and the stated Orchard cash estimate. Further acquisitions would change the cash schedules. [Deere, FY2026 earnings release, cash flows and consolidating data](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, FY2025 Form 10-K, consolidated cash flows, Other Assets and Note 28](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm)
- **Finance income and cost.** FS revenue is **9.5% of average retained gross loan and lease assets**. FY2026 external FS revenue of $5,502 against average gross loan and lease assets of $57,882 implies 9.51%. Operating cash expense is **1.15%** of that average book and credit cost **0.50% fading to 0.44%**, except C. The FY2026 consolidated provision was $260. Lease D&A is **13.3% of opening net leased equipment**, and gross lease disposal receipts are **26%** of opening net leased equipment, anchored to FY2026 sale proceeds of $1,977 on $7,600 of opening leased assets. The model grows lease assets separately from loans. Asset-backed funding remains at the opening **$5,503/$49,241** share of loans with **4.70%** interest on opening secured debt. Other consolidated revenue and corporate operating cost are **1.95%** and **1.82%** of equipment revenue, respectively, outside partner fees. This residual revenue allowance is anchored to reported other revenue of $910 after removing excess-asset interest in the calibration. [Deere, FY2026 earnings release, FS revenues, balance sheet and supplemental cash flows](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, August 2026 Form 10-Q, Note 10](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm)
- **Finance book volume and general debt.** Base fiscal loan growth is **0/3.5/4.2/4.0/3.7/3.5/3.4/3.2/3.0/2.8%**, and lease growth is **0/2.5/3.5/3.5/3.3/3.2/3.1/3.0/2.9/2.8%**. Dealers replenish as replacement recovers, then originations settle toward the long run. General debt is refinanced and charged on the opening balance at **4.75%** in years 1–2, **4.65%** in year 3, **4.60%** in year 4 and **4.55%** thereafter. The opening rate is judgment based on reported FY2026 interest and debt and the September Capital Corporation senior pricing of 5.05%. Net new debt is `L × net investment`. Peak annual modeled new borrowing ranges from **$1,036 to $2,456** across outcomes. Deere issued $7,437 and repaid $10,834 in debt originally maturing beyond three months in FY2026 and disclosed $5,201 unused bank capacity in August. Those amounts support the scale of modeled growth borrowing, subject to continued refinancing access. The year-end unused capacity and warehouse renewal remain unverified. E uses the same leverage formula to repay debt as the book runs off. [Deere, FY2026 earnings release, financing cash flows](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, August 2026 Form 10-Q, liquidity](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm), [Capital Corporation, September 8, 2026 senior-note pricing supplement](https://www.sec.gov/Archives/edgar/data/27673/000110465926106399/tm2625053d8_424b2.htm)
- **Taxes and pension.** All going-concern outcomes use **24.5%** on pretax income. Reported effective rates were **22.75%, 20.12% and 24.76%** for FY2024–FY2026, versus FY2024 and FY2025 cash tax rates of **27.35% and 26.32%**. The U.S. statutory rate is **21%**. State, foreign and recurring research credits enter through the blended rate. Deere disclosed $1,700 of FY2025 gross tax-loss and credit carryforwards, with $1,164 expiring through 2045 and $536 indefinite, alongside a $1,638 aggregate deferred-tax valuation allowance. The model takes **zero separate carryforward benefit** because the year-end jurisdictional balances, eligible profits and realized usage were unavailable. Incremental pension funding above service expense is **$125/$75/$50** in years 1–3 and zero thereafter, with funds added to operating pension assets. The noncash settlement is excluded from normalized income and shareholder cash flow. Normalized income allocated to outside shareholders is zero, against a disclosed $7 book noncontrolling balance. [Deere, FY2025 Form 10-K, Notes 7–8 and Supplemental Cash Flow Information](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm), [Deere, FY2026 release, consolidated and supplemental statements](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, FY2026 presentation, slide 14](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d2.htm)

**Outcome-specific changes from A.** Values below are judgments. The model script specifies intermediate annual inputs and prints R&D, overhead, SBC, each equipment segment’s gross profit, secured interest, credit costs, lease purchases and disposals for every year.

| Outcome | Material change and basis |
|---|---|
| B | Incremental paid precision revenue as a share of core PPA sales is **0.2/0.8/1.8/3.2/4.5/5.5/6.0/6.5/6.7/6.8%** over the ten fiscal input years, at **60%** incremental gross margin. PPA unit retention adds up to **1 point** to yearly volume growth and fades to zero in year 10. R&D adds up to **0.60 points** of equipment sales and ends at **+0.46**, overhead adds up to **0.25 points** and ends at **+0.15**, and capex adds up to **0.45 points** and ends at **+0.18**. Added D&A reaches **0.27 points** and ends at **+0.15**. Working capital rises by up to **0.15 points**, then returns to A’s ratio. Loan growth is **0.1–0.8 points** above A and lease growth **0.1–0.5 points** above it as equipment and retrofits attach. Crop savings, disclosed commercial use and the delayed recurring-revenue target support a gradual paid ramp. AGCO PTx supports the competitive limit and dealer support costs. [Deere, Investor Day transcript, pp. 9 and 31–32](https://s22.q4cdn.com/253594569/files/doc_downloads/2025/12/09/John-Deere-NYSE-Investor-Day-Transcript.pdf), [Avent et al., See & Spray trial and economic analysis](https://acsess.onlinelibrary.wiley.com/doi/10.1002/agg2.70324), [AGCO, Q3 2026 results, PTx discussion](https://www.sec.gov/Archives/edgar/data/880266/000088026626000075/a2026earningsreleaseq3.htm) |
| C | Relative to A, PPA volume growth falls **3–4 points early**, fading to **0.4 points** below by year 10. The effective price penalty peaks at **1 point** and fades to **0.35**. The PPA gross-margin penalty rises from **0.5 to 3.2 points** and ends at **3.0**. SAT’s terminal volume, price and gross-margin penalties are **0.25**, **0.20** and **1.40 points**. Selling overhead adds **0.45 points** by year 10, working capital rises to **10%** of equipment revenue in year 10, and capex settles only **0.04 points** below A. The retained loan book initially contracts, and credit costs rise up to **0.20 points** above A before ending **0.10 points** higher. These reflect lost service capture, incentives and less favorable dealer turns. The order’s economics depend on independent service adoption and Deere’s response. The signed government order date and realized dealer losses remain unverified. [FTC, proposed repair order, §§II–VI](https://www.ftc.gov/system/files/ftc_gov/pdf/Deere-JointMotion-StipOrd.pdf), [Deere, FY2025 Form 10-K, Distribution and Sales Incentives](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm), [Capital Corporation, August 2026 Form 10-Q, credit quality](https://www.sec.gov/Archives/edgar/data/27673/000110465926102214/jdcc-20260802x10q.htm) |
| D | Incremental fleet and service sales as a share of core C&F sales are **0.4/1.6/3.0/4.2/5.3/6.0/6.4/6.6/6.7/6.7%**, at **45%** incremental gross margin. Relative to A, C&F volume gains peak at **2 points** by year 3 and fade to **0.1**. The effective price uplift peaks at **0.45 points** and fades to zero, while the core gross advantage settles at **0.80 points**. Terminal increases in R&D/overhead/capex/D&A/working-capital ratios are **0.18/0.14/0.10/0.10/0.20 points**. Loan and lease growth gains fall to **0.10 points** each after the fleet ramp. Wirtgen’s integrated milling, paving and service capabilities support the mechanism. Trimble’s competing tools and Deere’s own recent margin volatility limit the premium. [Wirtgen, Operations Center, fleet and jobsite functions](https://www.wirtgen-group.com/en-ie/parts-and-service/connected-support/operations-center/), [Trimble, Roadworks platform overview](https://help.fieldsystems.trimble.com/rw/help/en/home.htm), [Deere, FY2026 release, C&F results](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm) |
| E | Loan growth is **0/−3/−13/−14/−8/0/2.3/2.5/2.6/2.7%** and lease growth **0/−1/−7/−8/−3/2.0/2.5/2.6/2.6/2.7%** before the calendar stubs. The transfer occurs at modeled carrying value, with zero separate sale gain or proceeds beyond asset runoff. Fees and retained income are **$0/$0/$40/$75/$100/$110/$115/$120/$125/$130** at a **60%** contribution margin. PPA and SAT core gross margins end **0.25 points** below A for partner and dealer support costs, with temporary corporate overhead and working-capital increases. The book release and debt repayment account for the higher owner cash flow during transition. Deere’s Bradesco agreement and AGCO’s sale are direct precedents. Pricing, guarantees and retained ownership are unresolved for a future Deere transaction. [Deere, August 2026 Form 10-Q, Note 21](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm), [AGCO, Q2 2026 results, finance joint-venture sale](https://investors.agcocorp.com/news-releases/news-release-details/agco-reports-second-quarter-results-18) |
| F | Liquidation judgments are **100%** recovery on cash and marketable securities after the November adjustments, **70%** on trade and other receivables, **68%** on other financing receivables, **80%** on pledged receivables, **65%** on leased equipment, **55%** on inventory, **45%** on PP&E, **5%** on goodwill and intangibles including the Orchard estimate, **35%** on other assets and **0%** on pension and deferred tax assets. Administration is **$750**. The basis uses $77,313 reported liabilities less the paid dividend and includes the $7 minority book claim in the residual stress bridge. The model retains full disclosed obligations against the asset pool. There is insufficient information for a legal-entity recovery waterfall. [Deere, FY2026 release, consolidated balance sheet](https://www.sec.gov/Archives/edgar/data/315189/000110465926131741/de-ex99d1.htm), [Deere, August 2026 Form 10-Q, Notes 10 and 17](https://www.sec.gov/Archives/edgar/data/315189/000110465926102213/de-20260802x10q.htm) |

**Long-run assumptions.** Terminal nominal growth is **2.80% A, 3.00% B, 2.30% C, 2.90% D and 2.70% E**. These are below the September FOMC longer-run medians of 2.0% real GDP growth and 2.0% PCE inflation taken together. Equipment replacement, a maturing installed base and competitive pricing constrain the real increment. Year-10 equipment capex is about **3.4–3.6% of equipment revenue**, in the range of Deere’s observed cycle spending. A, B, D and E earn a marginal `R` premium because the surviving moat affects a substantial share of activity. The benchmark is Damodaran’s **24.41% lease- and R&D-adjusted after-tax U.S. Machinery ROIC**. That is an industrial cross-section, and Deere’s own consolidated cycle ROIC includes a substantial lending book. The modeled 11.00–12.50% returns therefore allow materially less persistence than the machinery benchmark. [Federal Reserve, September 16, 2026 Summary of Economic Projections, Figure 1](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm), [Damodaran, January 2026 Return on Capital by Sector, Machinery row](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html), [Deere, FY2025 Form 10-K, cash flows and segment data](https://www.sec.gov/Archives/edgar/data/315189/000110465925122321/de-20251102x10k.htm)

## Persistence

Operating margin here is consolidated EBIT divided by consolidated revenue under the model’s funding classification. It includes asset-backed funding cost within FS and excludes general debt interest.

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 (or none) | Return on new capital R (r without a moat) | Benchmark or peer for R (none at r) |
|---|---:|---|---|---:|---|
| A | 19.06% | PPA/SAT/C&F operating margins of 17.33%/13.84%/11.54%, normalized utilization, stable R&D and continued dealer support. | Local field service, parts and trade-in scale across both ag segments. | 11.00% | Damodaran U.S. Machinery adjusted ROIC of 24.41%, tempered by Deere’s 8.26–12.29% consolidated history. |
| B | 19.34% | PPA reaches 18.54% with paid workflow margin partly reinvested in support. SAT and C&F carry their share of the additional platform expense. | Integrated farm workflows and installed equipment raise switching costs across Deere’s largest equipment segment. | 12.50% | Same Machinery benchmark and Deere cycle history. The larger premium reflects lower incremental physical capital on paid attachment. |
| C | 16.62% | PPA/SAT margins of 13.89%/12.00% reflect weaker parts and dealer economics. C&F and captive earnings provide a partial offset. | None at company scale. | 9.34% | None. |
| D | 19.17% | C&F reaches 13.19% with repeat roadbuilding fleet sales, service attachment and specialist support. C&F contributes roughly one-third of group revenue. | Wirtgen’s roadbuilding application know-how and field service across several job stages. | 11.25% | Same Machinery return benchmark. Caterpillar’s disclosed construction margins provide a separate operating check. [Caterpillar, FY2025 Form 10-K, Construction Industries MD&A](https://www.sec.gov/Archives/edgar/data/18230/000001823026000008/cat-20251231.htm) |
| E | 16.80% | Equipment retains dealer economics. A smaller consolidated loan book and partial partner fees reduce consolidated EBIT margin. | Equipment dealer service, parts and trade-ins. A material share of lending economics passes to the partner. | 11.00% | Same Machinery benchmark and Deere cycle history, with the premium attributable to Equipment Operations. |

## Sensitivities

All figures are floored USD per share. The rate cases apply **8.34%** and **10.34%** through the forecast and terminal. C’s `R` tracks its tested `r`, and the moat-supported returns remain fixed. The borrowing case preserves refinancing and repayments on negative investment. The pre-fade case holds year-5 consolidated margin, capex and D&A ratios, and noncash working capital relative to equipment sales, from year 6 onward and uses the resulting year-10 economics in the terminal. F is a stress recovery, so each variant leaves common recovery at zero.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $362.50 | $265.96 | $244.73 | $311.22 |
| B | $389.41 | $280.76 | $259.58 | $322.68 |
| C | $268.49 | $206.82 | $196.21 | $237.08 |
| D | $388.33 | $281.86 | $255.82 | $329.64 |
| E | $350.04 | $263.51 | $262.04 | $306.75 |
| F | $0.00 | $0.00 | $0.00 | $0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Dealer Continuity | 0.45 | $306.82 |
| B | Precision Platform | 0.20 | $326.44 |
| C | Aftermarket Competition | 0.15 | $233.58 |
| D | Roadbuilding Integration | 0.10 | $326.78 |
| E | Finance Partnership | 0.09 | $300.34 |
| F | Creditor Restructuring | 0.01 | $0.00 |
| | **Probability-weighted value** | **1.00** | **$298.10** |