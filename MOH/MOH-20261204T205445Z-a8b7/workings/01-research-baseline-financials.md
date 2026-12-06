# Molina Healthcare, Inc. research

Valuation date December 4, 2026 (PowerShell returned 14:57:02 CST, UTC−06:00). Security is Molina Healthcare, Inc. Delaware common stock, $0.001 par value, ticker MOH, New York Stock Exchange. One share is one common share. Filed and valuation currency are USD. Latest financial statements are for September 30, 2026. Molina Form 10-Q, cover and p. 3, retrieved December 4, 2026. https://www.sec.gov/Archives/edgar/data/1179929/000117992926000045/moh-20260930.htm

## Financials

USD millions. Fiscal year ends December 31. FY figures sourced except working-capital investment. TTM is FY25 + 9M26 − 9M25. Positive working-capital investment denotes a use of cash.

| Line | Trailing twelve months to Sep. 30, 2026 | Latest fiscal year 2025 | Prior fiscal year 2024 | Two fiscal years ago 2023 |
|---|---:|---:|---:|---:|
| Revenue | 44,127 | 45,426 | 40,650 | 34,072 |
| Premium revenue | 41,588 | 43,052 | 38,627 | 32,529 |
| Of total revenue, premium tax reimbursements | 2,047 | 1,863 | 1,486 | 1,069 |
| Of total revenue, investment income | 399 | 420 | 452 | 394 |
| Operating income | 172 | 781 | 1,707 | 1,573 |
| Interest expense | 213 | 192 | 118 | 109 |
| Net income | −48 | 472 | 1,179 | 1,091 |
| D&A | 161 | 195 | 186 | 171 |
| Cash capex including capitalized software | 93 | 101 | 100 | 84 |
| Working-capital investment excluding income taxes | −123 | 1,088 | 880 | −316 |
| Share-based compensation | 105 | 47 | 116 | 115 |
| Net cash paid in business combinations | 0 | 245 | 344 | 3 |
| Operating cash flow | 331 | −535 | 644 | 1,662 |

Molina Form 10-K pp. 56, 59, Note 7 and Form 10-Q pp. 3, 6. Working-capital inputs are cash flow lines for receivables, prepaids, medical claims and benefits payable, amounts due government agencies, accounts payable and accruals and deferred revenue. Source data and arithmetic are preserved in 01-research-financials.ps1. FY2025 capex is the net reported full-year line, with $102m reported for the first nine months. Fourth-quarter difference is −$1m arithmetically, without inference about physical spending.

Purchased intangibles already included in acquisition allocations: $61m ConnectiCare (FY25 Form 10-K Note 4) and $141m Bright California Medicare (FY24 Form 10-K Note 4). Cash paid net of acquired cash omits balance-sheet resources required to sustain and grow acquired books. FY23 My Choice preliminary purchase consideration was $74m and a further $49m was paid in FY24. The $93m MAPD impairment is a discrete 2026 accounting charge. The product exit is an operating loss of scope. Favorable preceding-year claim development FY25/FY24/FY23 was $98m/$675m/$427m, and 9M26/9M25 was $352m/$124m. Use service-date cohorts and model normalized reserve practice. See FY25 Note 10 and 3Q26 Note 6.

## Segments

USD millions. Revenue from external customers and disclosed medical/service margin from Molina 2025 Form 10-K Note 17 pp. 84–86, retrieved December 4, 2026. https://www.sec.gov/Archives/edgar/data/1179929/000117992926000005/moh-20251231.htm

| Segment | What it sells and how it earns | Revenue, latest fiscal year | Revenue, prior fiscal year | Operating income, latest fiscal year |
|---|---|---:|---:|---:|
| Medicaid | State capitation for Medicaid/CHIP beneficiaries, including managed long-term services where contracted | 32,240 | 30,579 | Not allocated. Medical margin 2,652. |
| Medicare | CMS-funded Medicare Advantage and integrated plans, increasingly focused on dual-eligible patients | 6,235 | 5,542 | Not allocated. Medical margin 475. |
| Marketplace | ACA individual policies funded by member premiums and federal subsidies, net of risk adjustment | 4,487 | 2,506 | Not allocated. Medical margin 423. |
| Other | Wisconsin long-term care advisory services and residual ConnectiCare commercial insurance | 177 | 81 | Not allocated. Medical and service margin 23. |
| Unallocated costs and revenue | Premium tax, investment and certain other income, less G&A, taxes, D&A and other costs | 2,287 | 1,942 | −2,792 net (2,287 − 5,079). |
| Consolidated | Sum of external and unallocated revenue | 45,426 | 40,650 | 781 |
