# Baseline and financials

Fair Isaac Corporation, Delaware, NYSE FICO, common stock with $0.01 par value, one listed share per common share. Valuation date December 4, 2026 from PowerShell `Get-Date -Format 'yyyy-MM-dd K'`, UTC−06:00. Financial statements in U.S. dollars under U.S. GAAP. Fiscal year ends September 30. TTM equals FY2026 through September 30, 2026. Source for the security, date of balances and accounting, Fair Isaac FY2026 Form 10-K, cover and Notes 1–2, https://www.sec.gov/Archives/edgar/data/814547/000081454726000042/fico-20260930.htm, retrieved December 4, 2026.

| Line, USD millions | TTM Sep 2026 | FY2026 | FY2025 | FY2024 |
|---|---:|---:|---:|---:|
| Revenue | 2,534.873 | 2,534.873 | 1,990.869 | 1,717.526 |
| Operating income | 1,265.694 | 1,265.694 | 924.850 | 733.629 |
| Net income | 834.967 | 834.967 | 651.946 | 512.811 |
| D&A | 16.718 | 16.718 | 14.952 | 13.827 |
| Purchases of property and equipment | 2.140 | 2.140 | 8.922 | 8.884 |
| Capitalized internal-use software | 35.550 | 35.550 | 30.485 | 16.667 |
| Total cash capex, derived | 37.690 | 37.690 | 39.407 | 25.551 |
| Working-capital investment, positive is use, derived | −51.216 | −51.216 | 18.547 | 20.485 |
| Working-capital investment ex settlement accrual, derived | 13.784 | 13.784 | 18.547 | 20.485 |
| Working-capital investment ex entire other liabilities line, derived | 21.680 | 21.680 | 50.113 | 27.701 |
| Share-based compensation | 185.457 | 185.457 | 156.667 | 149.439 |
| Expensed R&D | 209.307 | 209.307 | 188.347 | 171.940 |
| Implied additions to capitalized commissions before other movements, derived | 12.0 | 12.0 | 12.6 | 11.1 |
| Cash acquisitions and standalone purchased intangibles separately disclosed | None | None | None | None |
| Purchases of other investments | 12.810 | 12.810 | 0 | 0 |
| Cash from operations | 1,072.065 | 1,072.065 | 778.807 | 632.964 |
| Income before interest/tax plus restructuring and proposed settlement, derived | 1,357.987 | 1,357.987 | 935.772 | 733.629 |

Source Fair Isaac FY2026 Form 10-K pp. 58, 60 and Notes 2, 6, 9, 11 and 18. FY2024 and FY2025 Forms 10-K Note 9 for prior commission balances. The $65m proposed antitrust settlement is accrued and unpaid at year-end. The $47.927m gain on an equity investment is below EBIT, was receivable at year-end, and is removed from normalized earnings. FY26 and FY25 restructuring $27.293m and $10.922m. See 01-research-financials.ps1 for operating asset/liability bridge and calculations.

| Segment | Business | FY2026 revenue | FY2025 revenue | FY2026 operating income |
|---|---|---:|---:|---:|
| Scores | Consumer credit-risk scoring for mortgage, card, auto, personal, account management and consumer access. Bureaus, licensed resellers and myFICO. | 1,652.222 | 1,168.575 | 1,489.862 |
| Software | Decisioning, fraud, optimization, origination, customer management and collections software and services. Usage/recurrent subscriptions and licenses. | 882.651 | 822.294 | 249.621 |
| Unallocated costs | Corporate 261.039, SBC 185.457, restructuring 27.293. | — | — | −473.789 |
| Consolidated | GAAP | 2,534.873 | 1,990.869 | 1,265.694 |

Source Fair Isaac FY2026 10-K Item 1, MD&A, Note 15 (pp. 85–87).
