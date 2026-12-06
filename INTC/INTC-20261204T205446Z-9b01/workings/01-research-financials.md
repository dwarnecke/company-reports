## Baseline and financials

Intel Corporation, common stock ($0.001 par), Nasdaq Global Select Market, INTC. Valuation date 2026-12-04 from PowerShell. US GAAP and USD. One common share per quoted unit. Latest filings used are FY2025 Form 10-K (2026-01-23) and Q3 2026 Form 10-Q (2026-10-30), retrieved 2026-12-04. https://www.sec.gov/Archives/edgar/data/50863/000005086326000011/intc-20251227.htm and https://www.sec.gov/Archives/edgar/data/50863/000005086326000191/intc-20260926.htm

USD millions. TTM = FY25 + 9M26 − 9M25. Annual face items sourced. D&A, total capex and operating working capital derived. Positive working capital denotes cash invested. Identified acquisition cash omits any amounts included only in other investing.

| Line | TTM 2026-09-26 | FY25 2025-12-27 | FY24 2024-12-28 | FY23 2023-12-30 |
|---|---:|---:|---:|---:|
| Revenue | 59,892 | 52,853 | 53,101 | 54,228 |
| Operating income | 1,762 | (2,214) | (11,678) | 93 |
| Consolidated net income | (11,942) | 26 | (19,233) | 1,675 |
| Net income attributable to Intel | (12,032) | (267) | (18,756) | 1,689 |
| D&A | 12,619 | 11,706 | 11,379 | 9,602 |
| Investing cash capex | 13,704 | 14,646 | 23,944 | 25,750 |
| Vendor-financed capex paid | 2,151 | 3,026 | 1,178 | 0 |
| Total cash capex | 15,855 | 17,672 | 25,122 | 25,750 |
| Operating working-capital investment | 1,032 | (498) | 764 | (1,413) |
| SBC | 2,432 | 2,434 | 3,410 | 3,229 |
| Identified acquisition cash outflow | 596 | — | — | — |
| Other investing, signed cash flow | (732) | 352 | (818) | 563 |
| R&D expense | 13,452 | 13,774 | 16,546 | 16,046 |
| Operating cash flow | 17,472 | 9,697 | 8,288 | 11,471 |
| Cash capital incentives received | 774 | 1,577 | 1,936 | 1,011 |
| Finance lease principal paid | 953 | 105 | 1 | 96 |

Sources and inputs in 01-research-financials.ps1. Intel annual statements pp. 60, 63 and quarterly statements pp. 3, 5–7. Working capital is negative of changes in receivables, inventory, payables and accrued compensation. Keep mixed other assets and liabilities outside that proxy and examine if material. Separately disclosed capitalized software or R&D spending was unavailable. Mentee's $128m acquired intangible allocation is inside its acquisition price. FY25 Altera and NAND disposals and 2026 Ireland SCIP minority buyout require separate treatment.

| Segment | What it sells and how it earns | FY25 revenue | FY24 revenue | FY25 operating income |
|---|---|---:|---:|---:|
| CCG, now CCPG | PC processors/platforms, edge and physical AI computing and graphics | 32,228 | 33,346 | 9,317 |
| DCAI | Xeon and other data-center CPUs, networking and accelerators | 16,919 | 16,125 | 3,422 |
| Intel Foundry | Fabrication, assembly, test and packaging to Intel Products and third parties | 17,826 | 17,317 | (10,318) |
| All Other | Mobileye, IMS, startups and Altera through divestiture | 3,563 | 3,601 | 264 |
| Corporate unallocated | Mainly SBC, restructuring and acquisition-related expense | — | — | (5,518) |
| Intersegment eliminations | Internal sales and associated timing and profit | (17,683) | (17,288) | 619 |
| Consolidated | External Intel sales | 52,853 | 53,101 | (2,214) |

Intel FY25 Form 10-K Note 3, pp. 73–75. External Foundry revenue $307m, $159m and $547m in FY25, FY24 and FY23. Q3 FY26 Form 10-Q Foundry MD&A for current mix.
