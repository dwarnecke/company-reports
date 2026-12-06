Constants — `r = 9.56% = 5.15%` U.S. Treasury nominal 10-year par yield on November 13, 2026 ([Treasury, Daily Treasury Par Yield Curve Rates, 11/13/26 row](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value=2026&type=daily_treasury_yield_curve)) `+ 4.41%` Damodaran implied U.S. ERP on November 1, 2026, trailing-12-month adjusted-payout basis ([NYU Stern, ERP update](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm)); valuation date November 15, 2026; diluted shares `406.316147 million`; excess assets `$531 million`; `L = 76.748868% = $9,150 million debt ÷ $11,922 million invested capital`, where invested capital is `$9,150 debt + $3,303 equity − $531 excess assets`; schedules are USD millions except per-share amounts and percentages.

# Zoetis Inc. — Model Stage

## Material findings carried into the model

The Research-stage TTM revenue and net income were wrong because they used the unrecast FY2025 filing. The corrected starting values remain:

- Revenue: `$9,353 + $7,121 − $7,094 = $9,380 million`.
- Net income attributable to Zoetis: `$2,583 + $1,883 − $2,049 = $2,417 million`.

Source: Zoetis, *Supplemental Financial Information—Quarterly 2025 and Full Year 2025 and 2024 Recast Financial Results*, pp. 2–5, retrieved November 15, 2026 at 09:57 CST ([PDF](https://s203.q4cdn.com/620628704/files/doc_financials/2025/sr/Zoetis-Supplemental-Financial-Information.pdf)).

No new primary evidence contradicts the four outcomes or their probabilities, so all are retained. Two model-policy adjustments are prominent:

- O1’s growth is faded from 6% to 5.5% and then 5% in periods 7–10, rather than holding 6% through period 10, so period-10 growth is within two percentage points of terminal `g = 3%`.
- The Weigh stage assumed no structural net borrowing. The Model-stage financing rule instead requires the filing-derived `L` unless lender evidence supports another share. Zoetis has an undrawn $1.25 billion revolver, a 3.5× net-leverage covenant, stable A3/BBB+ ratings and continuing debt-market access, so the same `L` is used in every outcome. Values with net borrowing set to zero are shown separately and better represent the Weigh-stage financing narratives.

Owner cash is:

\[
NI + D\&A - capex - WC\ investment - other\ reinvestment + net\ borrowing
\]

SBC remains expensed in net income and is never added back. Because this is an equity cash-flow model after interest and net borrowing, opening debt is not separately deducted from value. Excess assets are added once and their income is excluded.

## Valuation summary

| ID | Driver summary | Probability | Per-share value | Per share, net borrowing = 0 | Unfloored equity value | PV, periods 1–10 | PV, terminal | Year-5 ratios held sensitivity |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| O1 | Core share stabilizes and at least two new therapeutic categories become material | 22% | **$122.30** | $106.29 | $49,693.2 | $20,621.3 | $28,540.9 | $131.47 |
| O2 | Lifecycle products and portfolio contracting establish a lower-economics share floor | 46% | **$89.81** | $73.55 | $36,491.8 | $16,891.8 | $19,069.0 | $91.21 |
| O3 | Dermatology/parasiticide erosion and permanent promotion outweigh lifecycle launches | 26% | **$63.87** | $51.74 | $25,953.4 | $13,090.4 | $12,332.0 | $61.25 |
| O4 | Anti-NGF restrictions or broad prescribing abandonment impair OA and biologics trust | 6% | **$48.94** | $40.37 | $19,884.5 | $9,978.2 | $9,375.3 | $45.16 |
| **Probability-weighted scenario value** | Not a statistical expectation | **100%** | **$87.76** | **$73.09** | — | — | — | — |

The common-equity floor does not bind in any outcome.

## Timing and opening balance sheet

Period `t` ends exactly `t` years after the valuation date. Period 1 therefore ends November 15, 2027.

The September 30 operating balance sheet is rolled to November 15 before forecasting. The estimated October 1–November 15 past-period net investment is:

\[
53.5\ capex-59.5\ D\&A+20.0\ WC+10.75\ other
=\mathbf{24.75}
\]

This raises operating invested capital from `$11,922.0 million` to `$11,946.75 million`. Cash generated before November 15 is not a future receipt. Debt remains at the last disclosed `$9,150 million`, and the Research-stage `$531 million` excess-asset amount is retained as instructed. The October 30 share count already reflects repurchases disclosed through that date.

For period 1, the FY2026 revenue-guidance midpoint is `$9,270 million`. Subtracting nine-month revenue of `$7,121 million` produces Q4 guidance of `$2,149 million`; `46/92` of that quarter, or `$1,074.5 million`, remains after the valuation date. The rest of period 1 is the outcome-specific January 1–November 15, 2027 component.

# O1 — Category Expansion

Cytopoint Plus is licensed for 75-day relief and expected to launch in the first half of 2027; the model then requires material adoption in at least two new categories by 2030. The pending Neogen acquisition is assumed to close and its `$160 million` price is included in period-1 other reinvestment, not added separately to value. [Zoetis, Cytopoint Plus license announcement, “75 days” and launch sections](https://investor.zoetis.com/news/news-details/2026/Zoetis-Receives-USDA-License-for-Cytopoint-Plus-The-First-and-Only-Long-Acting-Monoclonal-Antibody-Providing-75-Days-of-Allergic-Itch-Relief-in-Dogs-with-Allergic-Dermatitis/default.aspx); [Neogen, November 4, 2026 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/711377/000119312526447166/neog-20261104.htm).

Value is **$122.30 per share**, or **$106.29 with net borrowing set to zero**.

### Revenue schedule

| T | End date | US | International | Other | Total | Total growth | US growth | International growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,741.2 | 4,624.6 | 108.0 | 9,473.8 | 1.00% | (2.00)% | 4.30% |
| 2 | 2028-11-15 | 4,836.1 | 4,907.6 | 109.1 | 9,852.8 | 4.00% | 2.00% | 6.12% |
| 3 | 2029-11-15 | 5,126.2 | 5,305.0 | 111.3 | 10,542.4 | 7.00% | 6.00% | 8.10% |
| 4 | 2030-11-15 | 5,536.3 | 5,736.0 | 113.5 | 11,385.8 | 8.00% | 8.00% | 8.13% |
| 5 | 2031-11-15 | 6,034.6 | 6,146.4 | 115.8 | 12,296.7 | 8.00% | 9.00% | 7.15% |
| 6 | 2032-11-15 | 6,457.0 | 6,459.4 | 118.1 | 13,034.5 | 6.00% | 7.00% | 5.09% |
| 7 | 2033-11-15 | 6,844.4 | 6,786.5 | 120.4 | 13,751.4 | 5.50% | 6.00% | 5.06% |
| 8 | 2034-11-15 | 7,186.7 | 7,129.5 | 122.8 | 14,439.0 | 5.00% | 5.00% | 5.05% |
| 9 | 2035-11-15 | 7,546.0 | 7,489.6 | 125.3 | 15,160.9 | 5.00% | 5.00% | 5.05% |
| 10 | 2036-11-15 | 7,923.3 | 7,867.9 | 127.8 | 15,919.0 | 5.00% | 5.00% | 5.05% |

### Income schedule

| T | Gross margin | COGS | Operating expense | EBIT | Operating margin | Interest | Tax | Net income | NI margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 71.00% | 2,747.4 | 3,281.9 | 3,444.5 | 36.36% | 247.1 | 639.5 | 2,557.9 | 27.00% |
| 2 | 71.50% | 2,808.0 | 3,348.1 | 3,696.6 | 37.52% | 309.8 | 677.4 | 2,709.5 | 27.50% |
| 3 | 72.00% | 2,951.9 | 3,537.0 | 4,053.6 | 38.45% | 363.7 | 738.0 | 2,951.9 | 28.00% |
| 4 | 72.50% | 3,131.1 | 3,776.9 | 4,477.8 | 39.33% | 421.6 | 811.2 | 3,245.0 | 28.50% |
| 5 | 73.00% | 3,320.1 | 4,046.3 | 4,930.3 | 40.09% | 472.8 | 891.5 | 3,566.0 | 29.00% |
| 6 | 73.20% | 3,493.2 | 4,272.5 | 5,268.8 | 40.42% | 527.5 | 948.3 | 3,793.0 | 29.10% |
| 7 | 73.40% | 3,657.9 | 4,500.3 | 5,593.2 | 40.67% | 573.9 | 1,003.9 | 4,015.4 | 29.20% |
| 8 | 73.60% | 3,811.9 | 4,715.6 | 5,911.4 | 40.94% | 623.2 | 1,057.7 | 4,230.6 | 29.30% |
| 9 | 73.80% | 3,972.2 | 4,941.9 | 6,246.8 | 41.20% | 675.2 | 1,114.3 | 4,457.3 | 29.40% |
| 10 | 74.00% | 4,138.9 | 5,206.9 | 6,573.1 | 41.29% | 703.0 | 1,174.0 | 4,696.1 | 29.50% |

### Owner-cash bridge

| T | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Owner cash, borrowing = 0 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,557.9 | 483.2 | (634.7) | (284.2) | (254.7) | 530.0 | 2,397.4 | 1,867.4 |
| 2 | 2,709.5 | 502.5 | (660.1) | (295.6) | (98.5) | 423.5 | 2,581.2 | 2,157.8 |
| 3 | 2,951.9 | 537.7 | (706.3) | (295.2) | (105.4) | 436.9 | 2,819.5 | 2,382.6 |
| 4 | 3,245.0 | 569.3 | (751.5) | (296.0) | (113.9) | 454.4 | 3,107.3 | 2,652.9 |
| 5 | 3,566.0 | 614.8 | (799.3) | (307.4) | (123.0) | 471.9 | 3,423.1 | 2,951.2 |
| 6 | 3,793.0 | 638.7 | (834.2) | (312.8) | (130.3) | 490.2 | 3,644.5 | 3,154.4 |
| 7 | 4,015.4 | 660.1 | (866.3) | (316.3) | (137.5) | 506.6 | 3,861.9 | 3,355.3 |
| 8 | 4,230.6 | 678.6 | (895.2) | (317.7) | (144.4) | 520.8 | 4,072.8 | 3,552.0 |
| 9 | 4,457.3 | 697.4 | (924.8) | (318.4) | (151.6) | 535.2 | 4,295.2 | 3,759.9 |
| 10 | 4,696.1 | 716.4 | (955.1) | (318.4) | (159.2) | 549.8 | 4,529.5 | 3,979.7 |

### Operating balance sheet

| T | NWC | Net PP&E | Productive assets | Other net operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,132.2 | 4,066.2 | 3,864.8 | 1,574.0 | 12,637.3 | 9,680.0 |
| 2 | 3,427.8 | 4,352.0 | 3,835.3 | 1,574.0 | 13,189.0 | 10,103.4 |
| 3 | 3,723.0 | 4,657.7 | 3,803.6 | 1,574.0 | 13,758.3 | 10,540.4 |
| 4 | 4,019.0 | 4,982.2 | 3,775.2 | 1,574.0 | 14,350.4 | 10,994.8 |
| 5 | 4,326.4 | 5,320.4 | 3,744.4 | 1,574.0 | 14,965.2 | 11,466.6 |
| 6 | 4,639.3 | 5,672.3 | 3,718.4 | 1,574.0 | 15,603.9 | 11,956.8 |
| 7 | 4,955.5 | 6,036.7 | 3,697.7 | 1,574.0 | 16,264.0 | 12,463.4 |
| 8 | 5,273.2 | 6,412.1 | 3,683.3 | 1,574.0 | 16,942.6 | 12,984.3 |
| 9 | 5,591.6 | 6,798.7 | 3,675.7 | 1,574.0 | 17,640.0 | 13,519.5 |
| 10 | 5,910.0 | 7,196.7 | 3,675.7 | 1,574.0 | 18,356.4 | 14,069.3 |

### Terminal and sensitivities

| Terminal revenue | `g` | EBIT margin | NI margin | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | TV | PV of TV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 16,396.5 | 3.00% | 41.34% | 29.50% | 737.8 | 983.8 | 327.9 | 164.0 | 737.8 | 566.3 | 4,665.4 | 71,119.3 | 28,540.9 |

Terminal reinvestment rate is 13.61%; `g ÷ reinvestment rate` gives a 22.05% return on new capital, while the change in NOPAT divided by the operating-balance-sheet investment gives 22.19%. Both exceed `r`. The justification is Research’s whole-company **efficient scale and entry deterrence** moat: an installed global regulatory, manufacturing and commercial network spread across approximately 300 product lines and more than 100 countries. This barrier was classified as structural against new entrants, though weak against established global rivals. The outcome additionally requires continuing product renewal; no time-boxed patent is assumed to support terminal excess returns by itself.

| `r` | Per-share value |
|---:|---:|
| 8.56% | $145.46 |
| **9.56%** | **$122.30** |
| 10.56% | $105.33 |

# O2 — Portfolio Defense

The model assumes promotions, portfolio contracts, Cytopoint Plus and other lifecycle products stop further major share erosion but do not restore prior franchise economics. US revenue falls in period 1 while International, livestock and diagnostics offset it. Q3 evidence showed US revenue down 6%, International up 4%, US companion animal down 10% year to date and International livestock up 11%. [Zoetis Q3 2026 Form 10-Q, Note 4 and MD&A pp. 30–33](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000050/zts-20260930.htm).

Value is **$89.81 per share**, or **$73.55 with net borrowing set to zero**.

### Revenue schedule

| T | End date | US | International | Other | Total | Total growth | US growth | International growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,692.9 | 4,579.1 | 108.0 | 9,380.0 | 0.00% | (3.00)% | 3.27% |
| 2 | 2028-11-15 | 4,692.9 | 4,765.7 | 109.1 | 9,567.6 | 2.00% | 0.00% | 4.07% |
| 3 | 2029-11-15 | 4,833.6 | 5,006.5 | 110.2 | 9,950.3 | 4.00% | 3.00% | 5.05% |
| 4 | 2030-11-15 | 5,027.0 | 5,210.1 | 111.3 | 10,348.3 | 4.00% | 4.00% | 4.07% |
| 5 | 2031-11-15 | 5,228.1 | 5,421.8 | 112.4 | 10,762.2 | 4.00% | 4.00% | 4.06% |
| 6 | 2032-11-15 | 5,384.9 | 5,640.5 | 113.5 | 11,138.9 | 3.50% | 3.00% | 4.03% |
| 7 | 2033-11-15 | 5,546.5 | 5,867.7 | 114.6 | 11,528.8 | 3.50% | 3.00% | 4.03% |
| 8 | 2034-11-15 | 5,712.9 | 6,103.7 | 115.8 | 11,932.3 | 3.50% | 3.00% | 4.02% |
| 9 | 2035-11-15 | 5,884.2 | 6,348.7 | 116.9 | 12,349.9 | 3.50% | 3.00% | 4.02% |
| 10 | 2036-11-15 | 6,060.8 | 6,603.3 | 118.1 | 12,782.2 | 3.50% | 3.00% | 4.01% |

### Income schedule

| T | Gross margin | COGS | Operating expense | EBIT | Operating margin | Interest | Tax | Net income | NI margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 70.50% | 2,767.1 | 3,317.4 | 3,295.6 | 35.13% | 247.1 | 609.7 | 2,438.8 | 26.00% |
| 2 | 70.50% | 2,822.4 | 3,325.4 | 3,419.8 | 35.74% | 310.3 | 621.9 | 2,487.6 | 26.00% |
| 3 | 70.80% | 2,905.5 | 3,384.1 | 3,660.7 | 36.79% | 364.7 | 659.2 | 2,636.8 | 26.50% |
| 4 | 71.00% | 3,001.0 | 3,457.4 | 3,889.9 | 37.59% | 423.3 | 693.3 | 2,773.3 | 26.80% |
| 5 | 71.00% | 3,121.1 | 3,533.4 | 4,107.7 | 38.17% | 475.5 | 726.5 | 2,905.8 | 27.00% |
| 6 | 71.10% | 3,219.2 | 3,628.9 | 4,290.8 | 38.52% | 531.5 | 751.9 | 3,007.5 | 27.00% |
| 7 | 71.20% | 3,320.3 | 3,738.3 | 4,470.2 | 38.77% | 579.2 | 778.2 | 3,112.8 | 27.00% |
| 8 | 71.30% | 3,424.6 | 3,850.7 | 4,657.0 | 39.03% | 629.9 | 805.4 | 3,221.7 | 27.00% |
| 9 | 71.40% | 3,532.1 | 3,966.1 | 4,851.7 | 39.29% | 683.6 | 833.6 | 3,334.5 | 27.00% |
| 10 | 71.50% | 3,642.9 | 4,112.1 | 5,027.2 | 39.33% | 713.2 | 862.8 | 3,451.2 | 27.00% |

### Owner-cash bridge

| T | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Owner cash, borrowing = 0 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,438.8 | 478.4 | (609.7) | (328.3) | (253.8) | 547.5 | 2,272.9 | 1,725.4 |
| 2 | 2,487.6 | 487.9 | (621.9) | (334.9) | (95.7) | 433.2 | 2,356.3 | 1,923.1 |
| 3 | 2,636.8 | 507.5 | (646.8) | (348.3) | (99.5) | 450.6 | 2,500.3 | 2,049.8 |
| 4 | 2,773.3 | 517.4 | (672.6) | (362.2) | (103.5) | 476.5 | 2,629.0 | 2,152.4 |
| 5 | 2,905.8 | 538.1 | (699.5) | (376.7) | (107.6) | 495.6 | 2,755.7 | 2,260.1 |
| 6 | 3,007.5 | 556.9 | (724.0) | (389.9) | (111.4) | 512.9 | 2,852.1 | 2,339.2 |
| 7 | 3,112.8 | 576.4 | (749.4) | (403.5) | (115.3) | 530.9 | 2,951.9 | 2,421.0 |
| 8 | 3,221.7 | 596.6 | (775.6) | (417.6) | (119.3) | 549.5 | 3,055.3 | 2,505.8 |
| 9 | 3,334.5 | 617.5 | (802.7) | (432.2) | (123.5) | 568.7 | 3,162.2 | 2,593.5 |
| 10 | 3,451.2 | 639.1 | (830.8) | (447.4) | (127.8) | 588.6 | 3,272.9 | 2,684.3 |

### Operating balance sheet

| T | NWC | Net PP&E | Productive assets | Other net operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,176.3 | 4,044.8 | 3,865.1 | 1,574.0 | 12,660.2 | 9,697.5 |
| 2 | 3,511.2 | 4,303.1 | 3,836.4 | 1,574.0 | 13,224.7 | 10,130.8 |
| 3 | 3,859.4 | 4,571.7 | 3,806.6 | 1,574.0 | 13,811.7 | 10,581.3 |
| 4 | 4,221.6 | 4,856.3 | 3,780.7 | 1,574.0 | 14,432.6 | 11,057.9 |
| 5 | 4,598.3 | 5,152.3 | 3,753.8 | 1,574.0 | 15,078.4 | 11,553.5 |
| 6 | 4,988.2 | 5,458.6 | 3,725.9 | 1,574.0 | 15,746.7 | 12,066.4 |
| 7 | 5,391.7 | 5,775.6 | 3,697.1 | 1,574.0 | 16,438.4 | 12,597.3 |
| 8 | 5,809.3 | 6,097.8 | 3,673.2 | 1,574.0 | 17,154.4 | 13,146.8 |
| 9 | 6,241.5 | 6,431.3 | 3,648.5 | 1,574.0 | 17,895.4 | 13,715.5 |
| 10 | 6,688.9 | 6,776.4 | 3,623.0 | 1,574.0 | 18,662.3 | 14,304.1 |

### Terminal and sensitivities

| Terminal revenue | `g` | EBIT margin | NI margin | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | TV | PV of TV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 13,101.7 | 2.50% | 39.43% | 27.00% | 655.1 | 851.6 | 458.6 | 131.0 | 786.1 | 603.3 | 3,354.7 | 47,516.8 | 19,069.0 |

Terminal reinvestment is 19.02% of NOPAT. Implied return on new capital is 13.14%, and the operating-balance-sheet calculation is 14.09%, both above `r`. The same structural efficient-scale moat supports the remaining excess return, but the return is substantially below O1 because promotions and lifecycle replacement consume more working capital and capex.

| `r` | Per-share value |
|---:|---:|
| 8.56% | $104.81 |
| **9.56%** | **$89.81** |
| 10.56% | $78.55 |

# O3 — Competitive Erosion

This path keeps the Weigh-stage evidence that rival clinic penetration is real and that gross-to-net promotion may become permanent. US revenue declines more sharply than consolidated revenue, while International, livestock and diagnostics prevent a company-wide collapse. The Q3 filing reported dermatology revenue down 16%, US companion animal down 10% year to date and International revenue up 9%. [Zoetis Q3 2026 Form 10-Q, Note 4 and MD&A](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000050/zts-20260930.htm).

Value is **$63.87 per share**, or **$51.74 with net borrowing set to zero**.

### Revenue schedule

| T | End date | US | International | Other | Total | Total growth | US growth | International growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,596.1 | 4,488.3 | 108.0 | 9,192.4 | (2.00)% | (5.00)% | 1.22% |
| 2 | 2028-11-15 | 4,458.2 | 4,534.3 | 108.0 | 9,100.5 | (1.00)% | (3.00)% | 1.02% |
| 3 | 2029-11-15 | 4,413.6 | 4,578.8 | 108.0 | 9,100.5 | 0.00% | (1.00)% | 0.98% |
| 4 | 2030-11-15 | 4,413.6 | 4,669.8 | 108.0 | 9,191.5 | 1.00% | 0.00% | 1.99% |
| 5 | 2031-11-15 | 4,435.7 | 4,739.7 | 108.0 | 9,283.4 | 1.00% | 0.50% | 1.50% |
| 6 | 2032-11-15 | 4,502.2 | 4,858.3 | 108.5 | 9,469.1 | 2.00% | 1.50% | 2.50% |
| 7 | 2033-11-15 | 4,569.8 | 4,979.6 | 109.1 | 9,658.4 | 2.00% | 1.50% | 2.50% |
| 8 | 2034-11-15 | 4,638.3 | 5,103.7 | 109.6 | 9,851.6 | 2.00% | 1.50% | 2.49% |
| 9 | 2035-11-15 | 4,707.9 | 5,230.6 | 110.2 | 10,048.6 | 2.00% | 1.50% | 2.49% |
| 10 | 2036-11-15 | 4,778.5 | 5,360.4 | 110.7 | 10,249.6 | 2.00% | 1.50% | 2.48% |

### Income schedule

| T | Gross margin | COGS | Operating expense | EBIT | Operating margin | Interest | Tax | Net income | NI margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 69.50% | 2,803.7 | 3,308.8 | 3,079.9 | 33.51% | 247.1 | 580.7 | 2,252.1 | 24.50% |
| 2 | 69.00% | 2,821.1 | 3,225.4 | 3,053.9 | 33.56% | 306.6 | 563.2 | 2,184.1 | 24.00% |
| 3 | 68.50% | 2,866.6 | 3,183.8 | 3,050.1 | 33.52% | 360.0 | 551.5 | 2,138.6 | 23.50% |
| 4 | 68.50% | 2,895.3 | 3,220.5 | 3,075.6 | 33.46% | 416.5 | 545.1 | 2,114.0 | 23.00% |
| 5 | 68.50% | 2,924.3 | 3,208.4 | 3,150.7 | 33.94% | 465.0 | 550.6 | 2,135.2 | 23.00% |
| 6 | 68.60% | 2,973.3 | 3,228.9 | 3,266.8 | 34.50% | 515.5 | 564.0 | 2,187.4 | 23.10% |
| 7 | 68.70% | 3,023.1 | 3,259.7 | 3,375.6 | 34.95% | 557.0 | 577.8 | 2,240.8 | 23.20% |
| 8 | 68.80% | 3,073.7 | 3,289.9 | 3,488.0 | 35.41% | 600.6 | 591.9 | 2,295.4 | 23.30% |
| 9 | 68.90% | 3,125.1 | 3,319.5 | 3,604.0 | 35.87% | 646.3 | 606.3 | 2,351.4 | 23.40% |
| 10 | 69.00% | 3,177.4 | 3,374.1 | 3,698.1 | 36.08% | 668.4 | 621.1 | 2,408.7 | 23.50% |

### Owner-cash bridge

| T | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Owner cash, borrowing = 0 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,252.1 | 468.8 | (569.9) | (321.7) | (137.9) | 430.4 | 2,121.8 | 1,691.4 |
| 2 | 2,184.1 | 464.1 | (564.2) | (309.4) | (136.5) | 419.1 | 2,057.2 | 1,638.1 |
| 3 | 2,138.6 | 455.0 | (555.1) | (300.3) | (136.5) | 412.1 | 2,013.8 | 1,601.7 |
| 4 | 2,114.0 | 459.6 | (551.5) | (294.1) | (137.9) | 402.1 | 1,992.2 | 1,590.1 |
| 5 | 2,135.2 | 464.2 | (557.0) | (278.5) | (139.3) | 391.9 | 2,016.5 | 1,624.6 |
| 6 | 2,187.4 | 464.0 | (558.7) | (284.1) | (142.0) | 399.7 | 2,066.3 | 1,666.6 |
| 7 | 2,240.8 | 463.6 | (560.2) | (289.8) | (144.9) | 407.7 | 2,117.2 | 1,709.5 |
| 8 | 2,295.4 | 463.0 | (561.5) | (295.5) | (147.8) | 415.9 | 2,169.4 | 1,753.6 |
| 9 | 2,351.4 | 462.2 | (562.7) | (301.5) | (150.7) | 424.2 | 2,222.9 | 1,798.7 |
| 10 | 2,408.7 | 461.2 | (563.7) | (307.5) | (153.7) | 432.7 | 2,277.6 | 1,844.9 |

### Operating balance sheet

| T | NWC | Net PP&E | Productive assets | Other net operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 3,169.7 | 4,012.1 | 3,751.6 | 1,574.0 | 12,507.5 | 9,580.4 |
| 2 | 3,479.2 | 4,230.5 | 3,769.8 | 1,574.0 | 13,053.5 | 9,999.4 |
| 3 | 3,779.5 | 4,448.9 | 3,788.0 | 1,574.0 | 13,590.4 | 10,411.5 |
| 4 | 4,073.6 | 4,655.7 | 3,811.0 | 1,574.0 | 14,114.4 | 10,813.6 |
| 5 | 4,352.1 | 4,864.6 | 3,834.2 | 1,574.0 | 14,624.9 | 11,205.5 |
| 6 | 4,636.2 | 5,072.9 | 3,862.6 | 1,574.0 | 15,145.7 | 11,605.2 |
| 7 | 4,925.9 | 5,280.6 | 3,896.4 | 1,574.0 | 15,677.0 | 12,012.9 |
| 8 | 5,221.5 | 5,487.5 | 3,935.8 | 1,574.0 | 16,218.8 | 12,428.7 |
| 9 | 5,522.9 | 5,693.5 | 3,981.1 | 1,574.0 | 16,771.5 | 12,852.9 |
| 10 | 5,830.4 | 5,898.5 | 4,032.3 | 1,574.0 | 17,335.2 | 13,285.6 |

### Terminal and sensitivities

| Terminal revenue | `g` | EBIT margin | NI margin | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | TV | PV of TV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10,454.6 | 2.00% | 36.17% | 23.50% | 470.5 | 575.0 | 313.6 | 156.8 | 575.0 | 441.3 | 2,323.1 | 30,729.3 | 12,332.0 |

Terminal reinvestment is 19.13% of NOPAT. Implied new-capital return is 10.46%, and the balance-sheet calculation is 11.49%. The return is only modestly above `r`; the efficient-scale moat, rather than brand or time-boxed IP, supports the residual spread. Further global-rival imitation would eliminate it.

| `r` | Per-share value |
|---:|---:|
| 8.56% | $73.33 |
| **9.56%** | **$63.87** |
| 10.56% | $56.63 |

# O4 — Safety Restriction

This path requires a material restriction, suspension or broad safety-driven abandonment of the anti-NGF portfolio, not merely the current warnings. FDA and European regulators have expanded safety information, but authorization remains in force; that contrary evidence keeps the probability at 6%. [FDA, Librela safety-related labeling changes, Librela entry](https://www.fda.gov/animal-veterinary/drug-labels/animal-drug-safety-related-labeling-changes); [UK VMD, *SPC update—Librela*, May 26, 2026](https://www.gov.uk/government/news/spc-update-librela-solution-for-injection-for-dogs).

Value is **$48.94 per share**, or **$40.37 with net borrowing set to zero**.

### Revenue schedule

| T | End date | US | International | Other | Total | Total growth | US growth | International growth |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2027-11-15 | 4,451.0 | 4,352.0 | 108.0 | 8,911.0 | (5.00)% | (8.00)% | (1.85)% |
| 2 | 2028-11-15 | 4,228.4 | 4,307.3 | 108.0 | 8,643.7 | (3.00)% | (5.00)% | (1.03)% |
| 3 | 2029-11-15 | 4,101.6 | 4,261.2 | 108.0 | 8,470.8 | (2.00)% | (3.00)% | (1.07)% |
| 4 | 2030-11-15 | 4,060.5 | 4,302.3 | 108.0 | 8,470.8 | 0.00% | (1.00)% | 0.96% |
| 5 | 2031-11-15 | 4,060.5 | 4,302.3 | 108.0 | 8,470.8 | 0.00% | 0.00% | 0.00% |
| 6 | 2032-11-15 | 4,080.8 | 4,366.7 | 108.0 | 8,555.5 | 1.00% | 0.50% | 1.50% |
| 7 | 2033-11-15 | 4,101.3 | 4,431.8 | 108.0 | 8,641.1 | 1.00% | 0.50% | 1.49% |
| 8 | 2034-11-15 | 4,121.8 | 4,497.7 | 108.0 | 8,727.5 | 1.00% | 0.50% | 1.49% |
| 9 | 2035-11-15 | 4,142.4 | 4,564.4 | 108.0 | 8,814.7 | 1.00% | 0.50% | 1.48% |
| 10 | 2036-11-15 | 4,163.1 | 4,631.8 | 108.0 | 8,902.9 | 1.00% | 0.50% | 1.48% |

### Income schedule

| T | Gross margin | COGS | Operating expense | EBIT | Operating margin | Interest | Tax | Net income | NI margin |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 68.00% | 2,851.5 | 3,782.1 | 2,277.4 | 25.56% | 247.1 | 426.4 | 1,604.0 | 18.00% |
| 2 | 67.00% | 2,852.4 | 3,629.7 | 2,161.6 | 25.01% | 301.6 | 390.6 | 1,469.4 | 17.00% |
| 3 | 67.00% | 2,795.4 | 3,396.6 | 2,278.9 | 26.90% | 348.8 | 405.3 | 1,524.7 | 18.00% |
| 4 | 67.50% | 2,753.0 | 3,282.5 | 2,435.2 | 28.75% | 398.0 | 427.8 | 1,609.5 | 19.00% |
| 5 | 68.00% | 2,710.7 | 3,176.6 | 2,583.5 | 30.50% | 439.0 | 450.3 | 1,694.2 | 20.00% |
| 6 | 68.20% | 2,720.7 | 3,144.0 | 2,690.8 | 31.45% | 481.6 | 463.9 | 1,745.3 | 20.40% |
| 7 | 68.40% | 2,730.6 | 3,119.6 | 2,790.9 | 32.30% | 515.8 | 477.8 | 1,797.3 | 20.80% |
| 8 | 68.60% | 2,740.4 | 3,093.2 | 2,893.9 | 33.16% | 551.8 | 491.8 | 1,850.2 | 21.20% |
| 9 | 68.80% | 2,750.2 | 3,064.5 | 3,000.0 | 34.03% | 589.9 | 506.1 | 1,904.0 | 21.60% |
| 10 | 69.00% | 2,759.9 | 3,056.9 | 3,086.1 | 34.66% | 606.8 | 520.7 | 1,958.6 | 22.00% |

### Owner-cash bridge

| T | Net income | D&A | Capex | WC investment | Other reinvestment | Net borrowing | Owner cash | Owner cash, borrowing = 0 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1,604.0 | 490.1 | (490.1) | (133.7) | (222.8) | 273.6 | 1,521.1 | 1,247.5 |
| 2 | 1,469.4 | 475.4 | (475.4) | (129.7) | (216.1) | 265.4 | 1,389.0 | 1,123.7 |
| 3 | 1,524.7 | 465.9 | (465.9) | (127.1) | (211.8) | 260.0 | 1,446.0 | 1,185.9 |
| 4 | 1,609.5 | 465.9 | (465.9) | (127.1) | (211.8) | 260.0 | 1,530.7 | 1,270.6 |
| 5 | 1,694.2 | 465.9 | (465.9) | (127.1) | (211.8) | 260.0 | 1,615.4 | 1,355.3 |
| 6 | 1,745.3 | 462.0 | (470.6) | (154.0) | (196.8) | 275.8 | 1,661.8 | 1,386.0 |
| 7 | 1,797.3 | 458.0 | (475.3) | (181.5) | (181.5) | 291.8 | 1,708.9 | 1,417.1 |
| 8 | 1,850.2 | 453.8 | (480.0) | (209.5) | (165.8) | 308.1 | 1,756.9 | 1,448.8 |
| 9 | 1,904.0 | 449.6 | (484.8) | (238.0) | (149.9) | 324.7 | 1,805.6 | 1,480.9 |
| 10 | 1,958.6 | 445.1 | (489.7) | (267.1) | (133.5) | 341.6 | 1,855.1 | 1,513.5 |

### Operating balance sheet

| T | NWC | Net PP&E | Productive assets | Other net operating assets | Invested capital | Debt |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 2,981.7 | 3,907.3 | 3,840.2 | 1,574.0 | 12,303.2 | 9,423.6 |
| 2 | 3,111.3 | 4,019.7 | 3,943.9 | 1,574.0 | 12,648.9 | 9,688.9 |
| 3 | 3,238.4 | 4,129.8 | 4,045.6 | 1,574.0 | 12,987.8 | 9,949.0 |
| 4 | 3,365.4 | 4,240.0 | 4,147.2 | 1,574.0 | 13,326.6 | 10,209.0 |
| 5 | 3,492.5 | 4,350.1 | 4,248.9 | 1,574.0 | 13,665.4 | 10,469.1 |
| 6 | 3,646.5 | 4,468.1 | 4,336.1 | 1,574.0 | 14,024.8 | 10,744.9 |
| 7 | 3,828.0 | 4,594.3 | 4,408.7 | 1,574.0 | 14,405.0 | 11,036.7 |
| 8 | 4,037.4 | 4,728.7 | 4,466.3 | 1,574.0 | 14,806.4 | 11,344.8 |
| 9 | 4,275.4 | 4,871.5 | 4,508.6 | 1,574.0 | 15,229.5 | 11,669.5 |
| 10 | 4,542.5 | 5,022.8 | 4,535.3 | 1,574.0 | 15,674.7 | 12,011.1 |

### Terminal and sensitivities

| Terminal revenue | `g` | EBIT margin | NI margin | D&A | Capex | WC | Other reinvestment | Net investment | Net borrowing | Owner cash | TV | PV of TV |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 9,036.4 | 1.50% | 34.76% | 22.00% | 451.8 | 497.0 | 271.1 | 135.5 | 451.8 | 346.8 | 1,883.0 | 23,361.8 | 9,375.3 |

Terminal reinvestment is 18.21% of NOPAT. Implied new-capital return is 8.24%, below `r`; the balance-sheet measure is 9.61%, approximately `r`. No moat-based excess terminal return is assumed.

| `r` | Per-share value |
|---:|---:|
| 8.56% | $55.90 |
| **9.56%** | **$48.94** |
| 10.56% | $43.53 |

# Period-1 comparisons and justifications

The Q3 annualized run rate excluding one-offs is:

- Revenue: `$2,391 × 4 = $9,564 million`.
- Normalized net income: `($591 reported + $103 after-tax significant items + $2 acquisition costs) × 4 = $2,784 million`, or 29.11% of revenue. Recurring purchase-accounting amortization remains expensed.
- Capex: `($334 nine months − $227 six months) × 4 = $428 million`.
- D&A: `($357 − $238) × 4 = $476 million`.
- Effective tax rate: `$138 ÷ $729 = 18.93%`.

Sources: Zoetis Q3 2026 Form 10-Q, statements of income and cash flows, pp. 1 and 6, and adjusted-income reconciliation; Zoetis Q2 2026 Form 10-Q, cash-flow statement. Retrieved November 15, 2026 at 09:57 CST. [Q3 filing](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000050/zts-20260930.htm); [Q2 filing](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000040/zts-20260630.htm).

### O1 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate excluding one-offs | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 9,473.8 | FY2026 midpoint 9,270.0 | 9,564.0 | Cytopoint Plus launch in H1 2027, no numerical target; Neogen seller FY2026 genomics revenue 102.2 and signed price 160 |
| NI margin | 27.00% | 25.03% reported / 28.26% adjusted | 29.11% | None |
| Capex | 634.7 / 6.70% | None | 428.0 / 4.48% | None |
| D&A | 483.2 / 5.10% | None | 476.0 / 4.98% | None |
| Tax | 20.00% | Approximately 20% | 18.93% | None |

O1 revenue is 2.20% above the FY2026 guidance midpoint. The periods differ: the forecast contains only 46 future days of FY2026 and approximately 10½ months of 2027. The additional revenue also incorporates the signed Neogen transaction and initial lifecycle launches. It remains 0.94% below the Q3 annualized run rate.

### O2 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate excluding one-offs | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 9,380.0 | 9,270.0 | 9,564.0 | Neogen transaction assumed to close; Cytopoint Plus launch, no numerical target |
| NI margin | 26.00% | 25.03% reported / 28.26% adjusted | 29.11% | None |
| Capex | 609.7 / 6.50% | None | 428.0 / 4.48% | None |
| D&A | 478.4 / 5.10% | None | 476.0 / 4.98% | None |
| Tax | 20.00% | Approximately 20% | 18.93% | None |

The 26% margin is 10.68% below the normalized Q3 run rate because the outcome assumes continued promotion, lower net price and only partial cost offsets.

### O3 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate excluding one-offs | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 9,192.4 | 9,270.0 | 9,564.0 | No Neogen close assumed; no quantified launch target |
| NI margin | 24.50% | 25.03% reported / 28.26% adjusted | 29.11% | None |
| Capex | 569.9 / 6.20% | None | 428.0 / 4.48% | None |
| D&A | 468.8 / 5.10% | None | 476.0 / 4.98% | None |
| Tax | 20.50% | Approximately 20% | 18.93% | None |

The margin is 15.83% below the normalized run rate because promotional spending becomes structural while lifecycle launches largely cannibalize existing products.

### O4 period 1

| Line | Outcome | Guidance | Latest-quarter annualized run rate excluding one-offs | Management target or signed contract |
|---|---:|---:|---:|---|
| Revenue | 8,911.0 | 9,270.0 | 9,564.0 | No numerical target; outcome requires a new regulatory or prescribing event |
| NI margin | 18.00% | 25.03% reported / 28.26% adjusted | 29.11% | None |
| Capex | 490.1 / 5.50% | None | 428.0 / 4.48% | None |
| D&A | 490.1 / 5.50% | None | 476.0 / 4.98% | None |
| Tax | 21.00% | Approximately 20% | 18.93% | None |

The margin is 38.16% below the normalized run rate because it includes lost OA contribution, trust spillover, remediation and legal spending. The 21% tax rate is 10.93% above Q3’s rate because the outcome loses favorable geographic/discrete-tax effects.

All outcomes’ capex exceeds the Q3 annualized run rate by 14.51%–48.30%. Q3 was below Zoetis’s full-cycle history: capex was 6.13%, 7.25%, 8.57%, 7.08% and 6.56% of revenue in FY2021–FY2025. The forecast ranges of 5.5%–6.7% therefore remain within or below the historical range.

# Assumption register

| ID | Definition and value | Outcomes | Evidence | Uncertainty |
|---|---|---|---|---|
| A1 | Corrected TTM revenue 9,380; corrected TTM NI 2,417 | All | Zoetis recast supplement pp. 2–5 and Q3 filing | Detailed recast D&A and WC components remain unavailable |
| A2 | Starting segment revenue: US 4,838; International 4,434; Other 108 | All | US: `5,097 + 3,602 − 3,861`; Other: `116 + 81 − 89`; the entire 114 recast reduction is assigned to International because the accounting change concerned International subsidiaries | Zoetis did not publish recast FY2025 segment revenue; the International assignment is a judgment |
| A3 | Gross margins: O1 71.0%→74.0%; O2 70.5%→71.5%; O3 69.5%→69.0%; O4 68.0%→69.0% | As stated | Filed FY2021–FY2025 gross margins were 69.63%–71.84%; Q3 2026 reported gross margin was 70.81% | Product mix and promotional gross-to-net spending are not separately disclosed |
| A4 | NI margins follow each schedule; tax is 20% O1/O2, 20.5% O3 and 21% O4 | As stated | Recast FY2025 NI margin 27.62%; Q3 normalized margin 29.11%; management guides to approximately 20% adjusted tax | Litigation, geographic mix and discrete tax items could move reported rates |
| A5 | D&A 4.5%–5.5% of revenue; capex 5.5%–6.7% | All | FY2021–FY2025 D&A was 5.14%–5.76%; capex 6.13%–8.57% | Capex is not separately guided and may be lumpy |
| A6 | WC investment: 2.0%–3.0% O1, 3.5% O2, 3.0%–3.5% O3, 1.5% rising to 3.0% O4 | As stated | Five-year history ranged from `(0.85)%` to 8.65%; TTM mixed-basis estimate 4.95% | Historical timing volatility is unusually high |
| A7 | Other reinvestment: 1% O1/O2 plus 160 Neogen purchase in period 1; 1.5% O3; 2.5% fading to 1.5% O4 | As stated | Neogen signed price and seller revenue; Zoetis acquisition and restructuring disclosures | Neogen remains subject to regulatory review; remediation/legal costs are unquantified |
| A8 | Net borrowing each period equals `76.748868% × net investment` | All | September 2026 debt, equity and excess-assets calculation; revolver covenant and stable ratings | Current capital structure reflects debt-funded repurchases and may overstate sustainable operating leverage; zero-borrowing values bound this concern |
| A9 | Interest on opening debt: 2.7%, 3.2%, 3.6%, 4.0%, 4.3%, 4.6%, 4.8%, 5.0%, 5.2%, 5.2%; terminal 5.2% | All | Q3 annualized net interest was approximately 2.7% of debt; scheduled low-coupon maturities through 2030 require refinancing; current Treasury yield is 5.15% | Actual coupons depend on maturity, credit spreads and hedging |
| A10 | SBC modeled at approximately 0.9% of revenue inside operating expenses and NI; no addback | All | 9M 2026 SBC 78, FY2025 0.88% of revenue, five-year range 0.70%–0.88% | Award mix and share price affect expense |
| A11 | Terminal `g`: O1 3.0%, O2 2.5%, O3 2.0%, O4 1.5% | As stated | FOMC’s 2% longer-run inflation objective provides the nominal anchor; real growth above or below that anchor is an outcome judgment ([Federal Reserve, July 2026 Monetary Policy Report, Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm)) | Global inflation and animal-health real growth may differ from US conditions |
| A12 | Shares held at 406.316147 million; no buyback accretion | All | Q3 filing cover, October 30, 2026 count | No valuation-date treasury-stock-method calculation is available |
| A13 | Excess assets 531 added once; no income on them in forecast | All | 1,333 cash + 200 investments − 2 restricted cash − 1,000 minimum operating cash | Repatriation taxes and geographic restrictions are undisclosed |
| A14 | Period-10 growth is within two points of terminal `g`; period-5 ratios-held values are reported | All | Model rule | Year 5 is selected as the pre-fade year; it is a sensitivity, not another outcome |

Five-year historical anchors were taken from Zoetis’s Consolidated Statements of Income and Cash Flows in its [2025](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000011/zts-20251231.htm), [2024](https://www.sec.gov/Archives/edgar/data/1555280/000155528025000102/zts-20241231.htm), [2023](https://www.sec.gov/Archives/edgar/data/1555280/000155528024000143/zts-20231231.htm), [2022](https://www.sec.gov/Archives/edgar/data/1555280/000155528023000074/zts-20221231.htm) and [2021](https://www.sec.gov/Archives/edgar/data/1555280/000155528022000078/zts-20211231.htm) Forms 10-K, Item 8, retrieved November 15, 2026 at 09:32 CST.

The latest guidance is from Zoetis, *Third Quarter 2026 Results*, Exhibit 99.1, pp. 10–15, retrieved November 15, 2026 at 09:57 CST: revenue `$9.220–$9.320 billion`, adjusted NI `$2.600–$2.640 billion`, reported NI `$2.300–$2.340 billion`, and approximately 20% tax ([SEC filing](https://www.sec.gov/Archives/edgar/data/1555280/000155528026000048/exhibit99q32026.htm)).

Unquantified IRS, securities-litigation and environmental amounts are not separately deducted. Recorded liabilities already enter the opening operating balance sheet. O4’s depressed margin and extra reinvestment cover a representative safety/remediation burden, but the filings do not support a separate dollar estimate.

The reproducible model is [03-model-dcf.ps1](</C:/Users/Dylan/projects/company-reports/ZTS/ZTS-20261115T151639Z-aa33/workings/03-model-dcf.ps1>), SHA-256 `FDBBCF53FD4FD4736ADED263F03E0A9121385EB42C95EF723B64D426A5220CE1`. Its decimal `2 + 3 = 5` test, segment-sum checks, owner-cash identities, debt roll-forwards, invested-capital roll-forwards and probability sum all passed.

## Change log

| Finding | ID | Probability before → after | Value before → after |
|---|---|---|---|
| M1 — First DCF valuation; O1 growth faded in periods 7–10 to satisfy terminal convergence | O1 | 22% → 22% | Not previously valued → **$122.30** |
| M2 — First DCF valuation using common filing-derived `L` | O2 | 46% → 46% | Not previously valued → **$89.81** |
| M3 — First DCF valuation using common filing-derived `L` | O3 | 26% → 26% | Not previously valued → **$63.87** |
| M4 — First DCF valuation using common filing-derived `L` | O4 | 6% → 6% | Not previously valued → **$48.94** |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| O1 | Category Expansion | 22% | **$122.30** |
| O2 | Portfolio Defense | 46% | **$89.81** |
| O3 | Competitive Erosion | 26% | **$63.87** |
| O4 | Safety Restriction | 6% | **$48.94** |
| **Total / probability-weighted scenario value** |  | **100%** | **$87.76** |