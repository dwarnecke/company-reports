`r = 0.0493 + 0.0441 = 0.0934` exactly. The inputs are the November 30, 2026 U.S. Treasury nominal 10-year par yield and Damodaran’s November 1, 2026 trailing-12-month implied U.S. equity risk premium with adjusted payout. Valuation date **November 30, 2026** | **173.1 million** diluted NYSE registered common shares | **$32.417 million** of excess assets in the going concerns | `L = 548.54136 / 1,211.255464 = 0.4528702304769063900483308939` | USD millions except USD per share, USD thousands per tonne and kilotonnes. Sources were retrieved November 30, 2026. [U.S. Treasury, November 2026 daily par yield curve, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Damodaran Online, Equity Risk Premiums](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Lithium Argentina, Q3 2026 MD&A, Current Share Data](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm)

## Outcome schedules and values

Period 1 ends November 30, 2027, and period 10 ends November 30, 2036. Cash occurs at each period end. Tonnes are at 100% project ownership, in the order **Stage 1 / Stage 2 / PPG**. Sales and operating results are on a look-through, attributable basis. Multiplying each project’s annual tonnes by the common realized-price path in the assumptions gives its gross sales. LAR recognizes the project economics through equity interests and financing claims in its filed accounts. [Lithium Argentina, Q3 2026 interim financial statements, notes 4 and 7–9](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm)

`NI` is normalized net income to LAR common, after SBC, taxes, external interest, net legacy shareholder-loan interest and any partner concession. `Other` is incremental reinvestment from the net shareholder-financing and JEMSE cash bridge, including above-ownership construction funding where applicable. `OCF` is **owner cash flow**, calculated as `NI + D&A − Capex − ΔWC − Other + Borrow`. Negative OCF is an owner contribution with the share count held fixed.

`LT` is closing operating long assets, `WC` is closing net operating working capital, and `Fin` is the closing net shareholder-financing and related receivable balance. Closing modeled capital equals `LT + WC + 48.440 − 78.648 + Fin`. It equals closing external debt plus model book equity. Opening values are `LT 1,097.979`, `WC 143.484`, `Fin −70.196`, external debt `289.791` and book equity `851.268`. Equity rolls by adding NI and deducting owner cash flow. The displayed schedules are rounded. The decimal model checks both sides of the balance sheet in every year under every sensitivity. [03-model-fcfe.ps1](C:/Users/Dylan/projects/company-reports/LAR/LAR-20261130T210916Z-aa6e/workings/03-model-fcfe.ps1)

### A · Stage One · $1.2326 per share

Stage 1 reaches design throughput in period 3. Price recovery and lower depreciation lift margin through period 5. Rising unit costs and parent overhead then absorb part of the recovery. The case includes limited Jujuy early works and carries both expansion options without commercial output. The legacy loan amortization and the higher parent refinancing coupon reduce late owner cash flow.

```text
 P   kt 1/2/PPG    Sales    EBIT   EBIT%     NI    D&A  Capex   ΔWC Other Borrow    OCF      LT    WC    Fin    Debt   Equity
 1   39.07/0/0     240.4    53.1   22.1%   10.6   27.6   15.5 -10.7   3.1  -10.3   20.0  1085.9 132.7  -67.1  279.5    841.8
 2   39.50/0/0     247.7    59.1   23.8%   14.7   25.8   16.0   3.5   2.8   -2.9   15.4  1076.0 136.2  -64.3  276.6    841.2
 3   40/0/0        263.4    73.6   28.0%   23.4   24.1   12.4   5.6   3.5   -2.8   23.2  1064.4 141.8  -60.7  273.8    841.4
 4   40/0/0        272.4    82.7   30.4%   30.0   22.3   12.9   3.9   6.9   -2.5   26.1  1055.0 145.7  -53.9  271.3    845.3
 5   40/0/0        276.9    86.4   31.2%   31.4   21.4   13.3   2.8   6.9   -2.4   27.4  1046.9 148.5  -46.9  268.9    849.3
 6   40/0/0        277.8    84.8   30.5%   30.5   20.5   13.8   2.0   9.5   -2.2   23.6  1040.2 150.5  -37.4  266.8    856.2
 7   40/0/0        277.8    81.7   29.4%   21.4   20.0   15.1   0.4  12.6   -2.1   11.3  1035.3 150.9  -24.9  264.7    866.3
 8   40/0/0        279.6    79.9   28.6%   18.4   19.6   16.5   0.9  10.3   -1.0    9.4  1032.1 151.7  -14.6  263.7    875.4
 9   40/0/0        285.1    82.3   28.9%   20.2   19.2   19.2   1.8  14.6    0.8    4.6  1032.1 153.5    0.0  264.5    890.9
10   40/0/0        290.8    83.9   28.9%   14.8   19.6   23.3   3.2   0.0    3.2   11.0  1035.9 156.7    0.0  267.7    894.7
```

### B · Jujuy Buildout · $4.8532 per share

The first module begins shipping in period 2. The broader build carries owner funding needs through period 5. Operating leverage improves margins through period 6 as the expansion fills. Unit costs then rise as the plant ages and the early scale gains are absorbed. PPG remains in development.

```text
 P   kt 1/2/PPG    Sales    EBIT   EBIT%     NI    D&A  Capex   ΔWC Other Borrow    OCF      LT    WC    Fin    Debt   Equity
 1   39.07/0/0     240.4    51.7   21.5%   10.0   27.6   38.8 -10.7   4.7    0.2    5.0  1109.2 132.7  -65.5  290.0    856.2
 2   39.50/3/0     266.6    63.5   23.8%   19.3   26.9   80.9   8.0   6.9   28.1  -21.5  1163.2 140.7  -58.7  318.1    897.0
 3   40/9/0        322.7    97.0   30.1%   41.3   27.2   97.8  15.3   8.5   31.8  -21.4  1233.8 156.0  -50.1  349.8    959.6
 4   40/16/0       381.3   132.7   34.8%   66.0   28.0  131.7  15.8   2.9    0.0  -56.5  1337.5 171.8  -47.2  349.8   1082.1
 5   40/30/0       484.5   190.6   39.3%  109.0   32.3  140.8  26.5   9.1    0.0  -35.1  1445.9 198.3  -38.1  349.8   1226.2
 6   40/40/0       555.5   228.6   41.1%  137.4   35.3   70.4  18.8  26.3    0.0   57.2  1481.1 217.1  -11.8  349.8   1306.4
 7   40/44/0       583.3   238.1   40.8%  129.7   36.7   28.4   7.1  16.8   -0.5  113.5  1472.8 224.2    5.0  349.3   1322.5
 8   40/45/0       594.0   237.9   40.0%  128.3   37.0   30.4   3.0  10.5   -1.6  119.8  1466.2 227.2   15.5  347.6   1331.0
 9   40/45/0       605.9   243.5   40.2%  134.2   36.9   33.3   3.3  23.6   -0.1  110.7  1462.7 230.5   39.1  347.5   1354.5
10   40/45/0       618.0   248.4   40.2%  131.9   37.6   62.3   4.8   3.5    2.3  101.3  1487.3 235.3   42.6  349.8   1385.2
```

### C · Salta Development · $6.7028 per share

Jujuy follows B. Outside equity and project debt support the first PPG phase. It starts shipping in period 6 and approaches first-phase design in period 9. Early capital calls make this the most cash-intensive path. Plant utilization and shared infrastructure lift late margins. Later PPG phases are excluded from the middle case.

```text
 P   kt 1/2/PPG    Sales    EBIT   EBIT%     NI    D&A  Capex   ΔWC Other Borrow    OCF      LT    WC    Fin    Debt   Equity
 1   39.07/0/0     240.4    53.2   22.1%   11.5   27.6   40.1 -10.7   4.7    0.6    5.6  1110.5 132.7  -65.5  290.4    857.1
 2   39.50/3/0     266.6    65.0   24.4%   20.8   26.9  100.7   8.0   6.9   34.0  -33.8  1184.3 140.7  -58.7  324.4    911.7
 3   40/9/0        322.7    98.5   30.5%   42.3   27.2  163.8  15.3   8.5   51.6  -66.5  1320.9 156.0  -50.1  376.0   1020.6
 4   40/16/0       381.3   134.3   35.2%   65.5   28.0  230.7  18.5   2.9   30.5 -128.2  1523.6 174.5  -47.2  406.5   1214.2
 5   40/30/0       484.5   192.2   39.7%  106.1   32.3  220.0  30.5   9.1   24.9  -96.2  1711.3 204.9  -38.1  431.4   1416.6
 6   40/40/15      616.9   253.3   41.1%  151.5   38.4   97.3  26.9  26.3    5.5   44.9  1770.2 231.9  -11.8  436.9   1523.1
 7   40/44/34      722.4   304.6   42.2%  172.8   43.8   32.6  25.7  16.8   -0.5  140.9  1759.0 257.6    5.0  436.4   1555.0
 8   40/45/45      779.4   331.0   42.5%  190.1   46.5   36.0  14.1  10.5  -10.3  165.7  1748.4 271.7   15.5  426.1   1579.4
 9   40/45/49      811.8   346.8   42.7%  205.2   47.5   39.6   8.2  23.6   -8.0  173.3  1740.5 279.9   39.1  418.1   1611.2
10   40/45/49      828.0   353.7   42.7%  205.6   48.4   86.5   5.8   3.5   -4.8  153.5  1778.6 285.6   42.6  413.3   1663.3
```

### D · Salar Impairment · $0.4507 per share

The pumping or water constraint reduces volumes from period 2. Remediation stabilizes production at a smaller footprint. Lower parent overhead and carbonate price recovery restore some margin. Higher unit costs and restricted cash available for legacy loan service leave late-period owner funding needs. This case carries an additional **−$4.003 million** present-value adjustment for the net share of legacy obligations left at period 10.

```text
 P   kt 1/2/PPG    Sales    EBIT   EBIT%     NI    D&A  Capex   ΔWC Other Borrow    OCF      LT    WC    Fin    Debt   Equity
 1   39.07/0/0     240.4    53.1   22.1%   10.5   27.6   11.9 -10.7   3.2  -12.0   21.8  1082.3 132.7  -67.0  277.8    840.0
 2   34/0/0        213.2    37.8   17.7%    1.5   22.3   18.2  -5.2   2.1   -4.2    4.5  1078.2 127.6  -64.9  273.6    837.0
 3   31/0/0        204.2    47.4   23.2%   11.4   18.7   19.1  -0.6   1.8   -0.1    9.8  1078.7 126.9  -63.2  273.6    838.7
 4   31/0/0        211.1    53.0   25.1%   16.1   17.3   18.2   3.4   5.9    0.0    5.9  1079.6 130.4  -57.2  273.6    848.9
 5   32/0/0        221.5    60.1   27.1%   20.2   17.2   17.3   4.3   7.3    0.0    8.4  1079.7 134.7  -49.9  273.6    860.7
 6   32/0/0        222.2    59.5   26.8%   19.2   16.5   16.5   1.9   8.3    0.0    9.0  1079.7 136.6  -41.6  273.6    870.9
 7   32/0/0        222.2    57.9   26.1%   10.4   16.1   17.8   0.7   7.8    0.0    0.2  1081.4 137.3  -33.9  273.6    881.1
 8   32/0/0        223.6    56.5   25.3%    8.8   15.8   18.7   1.0   7.8    0.0   -3.0  1084.4 138.3  -26.1  273.6    892.9
 9   32/0/0        228.1    58.3   25.6%    9.3   15.4   21.4   1.8   7.8    0.0   -6.3  1090.4 140.1  -18.3  273.6    908.4
10   32/0/0        232.7    59.5   25.6%    9.4   15.7   18.5   3.0   9.0    0.0   -5.3  1093.2 143.1   -9.4  273.6    923.1
```

### E · Partner Reset · $0.5293 per share

Mine output and unit costs follow A. A contractual transfer of part of LAR’s earnings starts in period 3 and reduces NI below EBIT. The reported operating-margin proxy consequently resembles A, while common cash economics deteriorate. LAR remains current on its existing debt and scales back parent spending.

```text
 P   kt 1/2/PPG    Sales    EBIT   EBIT%     NI    D&A  Capex   ΔWC Other Borrow    OCF      LT    WC    Fin    Debt   Equity
 1   39.07/0/0     240.4    53.1   22.1%   10.6   27.6   15.5 -10.7   3.1  -10.3   20.0  1085.9 132.7  -67.1  279.5    841.8
 2   39.50/0/0     247.7    59.1   23.8%   14.7   25.8   16.0   3.5   2.8   -2.9   15.4  1076.0 136.2  -64.3  276.6    841.2
 3   40/0/0        263.4    76.8   29.1%   12.2   24.1   12.4   5.6   3.5   -2.8   12.0  1064.4 141.8  -60.7  273.8    841.4
 4   40/0/0        272.4    85.9   31.5%   17.8   22.3   12.9   3.9   8.4   -2.5   12.4  1055.0 145.7  -52.4  271.3    846.8
 5   40/0/0        276.9    89.6   32.4%   18.9   21.4   13.3   2.8   8.4   -2.4   13.4  1046.9 148.5  -43.9  268.9    852.3
 6   40/0/0        277.8    88.1   31.7%   18.3   20.5   13.8   2.0  11.0   -2.2   10.0  1040.2 150.5  -32.9  266.8    860.7
 7   40/0/0        277.8    85.1   30.6%    9.8   20.0   15.1   0.4  13.3   -2.1   -1.0  1035.3 150.9  -19.6  264.7    871.6
 8   40/0/0        279.6    83.3   29.8%    7.4   19.6   16.5   0.9  11.0   -1.0   -2.4  1032.1 151.7   -8.6  263.7    881.4
 9   40/0/0        285.1    85.8   30.1%    9.1   19.2   19.2   1.8  15.0    0.0   -7.6  1032.1 153.5    6.4  263.7    898.1
10   40/0/0        290.8    87.5   30.1%    4.2   19.6   24.0   3.2  -0.8    0.0   -2.7  1036.5 156.7    5.7  263.7    905.0
```

### F · Creditor Restructuring · $0.0000 per share

The modeled resolution occurs at the end of period 1. Recoverable assets are **$182.689 million** against **$305.750 million** of claims and costs. That gives an unfloored residual of **−$123.061 million** at resolution, or **−$0.6502 per share** at the valuation date. The existing common shares recover zero.

### Terminal and equity bridge

All five going concerns reach **2.00% sales growth in period 10**. Period-11 NOPAT grows at `g` with period-10 operating margins. The model reinvests `(g / R) × NOPAT`, adds `L × net investment` in terminal borrowing, and capitalizes resulting owner cash flow at `r − g`. The separate D adjustment settles the remaining finite legacy loan exposure. The prescribed perpetuity assumes continued replacement of economic reserves and productive capacity. Published mine plans have finite lives, which makes terminal value particularly consequential in B and C. [Cauchari-Olaroz 2026 S-K 1300 technical report, reserve schedule and Tables 1.2 and 1.12](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm) · [LAR Q3 2026 MD&A, PPG Scoping Study](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm)

| ID | NI 11 | NOPAT 11 | Net investment 11 | Share of NOPAT | Owner cash 11 | Terminal value | PV years 1–10 | PV terminal | PV residual legacy | Excess assets | Unfloored equity | Unfloored / floored per share |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| A | 15.590 | 39.232 | 7.133 | 18.18% | 11.687 | 159.226 | 115.750 | 65.196 | 0 | 32.417 | 213.363 | $1.2326 / $1.2326 |
| B | 133.910 | 165.004 | 30.001 | 18.18% | 117.496 | 1,600.765 | 152.229 | 655.446 | 0 | 32.417 | 840.092 | $4.8532 / $4.8532 |
| C | 209.096 | 246.068 | 44.740 | 18.18% | 184.618 | 2,515.228 | 97.954 | 1,029.880 | 0 | 32.417 | 1,160.251 | $6.7028 / $6.7028 |
| D | 4.977 | 27.267 | 5.839 | 21.41% | 1.782 | 24.278 | 39.655 | 9.941 | −4.003 | 32.417 | 78.010 | $0.4507 / $0.4507 |
| E | 4.638 | 42.889 | 7.798 | 18.18% | 0.371 | 5.055 | 57.141 | 2.070 | 0 | 32.417 | 91.627 | $0.5293 / $0.5293 |

## Material assumptions and evidence

| Assumption | Value and covered outcomes | Evidence and treatment |
|---|---|---|
| Opening cash and January settlement | **A–E.** $312.332 reported September cash, less $198.400 repurchase cash and $0.943 accrued interest, plus $13.692 collected from Exar Capital, gives $126.681. Reserve $58.750 principal, the $0.514 semiannual coupon and $35.000 minimum parent cash. Excess is $32.417. | The face amount and the announced cash settlement govern the reserve. The old notes and reserved payment are removed from opening forecast debt and distributable cash. The model uses the documented subsequent movements. Other October–November movements and their exact cutoff were unavailable. Exar operating cash supports the project and brings no separate upfront value. Excess investment income is excluded from forecasts. [LAR Q3 interim financial statements, notes 5, 13 and 23](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) · [LAR, October 26, 2026 repurchase announcement](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005565/exhibit99-1.htm) |
| Operating perimeter and leverage | **A–E.** September principal debt is $438.750 at the parent plus 44.8% of $245.070 financing debt at Exar. Operating capital is $1,211.255, including $480.117 as the latest reported attributable proxy for contributed PPG capital. Exar minimum cash is $30.000. | The PPG proxy is assets held for sale of $532.049 less $0.944 liabilities and $50.988 reported noncontrolling interest. Post-close investment basis remains unverified. The $112.5 asset-backed borrowing and $111.6 pledged investments are paired in operating working capital. Trade balances, tax balances, provisions, reclamation and occupancy leases are operating. No separate material pension financing balance was identified. Convertible principal, regular bank debt and bonds are financing. Illustrative balance sheets carry inactive development book capital without assigning it separate cash value. [LAR Q3 interim financial statements, balance sheet and notes 4, 7 and 11–13](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) · [Minera Exar FY2025 audited statements, notes 12 and 19–21](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-ex99_1.htm) |
| Period 1 shipments and prices | **A–E.** FY2026 judgment is 28.49 kt filed through September plus 9.50 kt in Q4, or 37.99 kt within the 35–40 kt guide. December contributes 3.167 kt at $13.000k/t and $6.850k/t C2. January–November contributes 35.900 kt at $13.800k/t and $6.950k/t C2. P1 totals **39.067 kt**, **$13.735k/t** and **$6.942k/t**. | Production approximates shipments over the full period. Recent shipments varied with inventory timing. The price assumption falls below Q3’s $17.580k/t as the market weakened. SMM’s primary November South Korea CIF assessment averaged $12.34k/t versus $14.44k/t in October. This comparable differs in delivery and grade terms. It anchors the direction and order of magnitude. The January–November judgment allows a partial recovery from the recent trough. [LAR Q3 MD&A, Stage 1 Operations, Exar shipments and price reconciliation](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) · [SMM, November 30, 2026, South Korea lithium price assessment](https://news.metal.com/newscontent/JJ2FETMJGK6MDATDTXLJLMOLLGZIAWH7YPIXDNI-smm-analysis-south-korea-lithium-prices-fall-in-november-as-year-end-buying-hinges-on-cathode-production) |
| Price, Stage 1 costs and parent expense | **A–E.** P2–P10 prices in $k/t are `14.000, 14.700, 15.200, 15.450, 15.500, 15.500, 15.600, 15.912, 16.23024`. Base Stage 1 C2 is `7.000, 7.030, 7.080, 7.130, 7.270, 7.420, 7.600, 7.752, 7.90704` over those periods. P1 parent expense is $22.7 cash overhead, $0.3 depreciation and $14.0 SBC, plus $1.5 of PPG holding and study expense outside C. These grow 2% annually before scenario-specific cuts. | The price path is a judgment between the recent weak market, Exar’s 2026 realizations and the technical study’s $16–20k/t battery-grade range before product deductions. Exar’s Q3 C2 was $6.734k/t. C2 captures cash operating and selling costs, duties and royalties. Unit costs rise as early efficiencies are absorbed and energy, maintenance and competition constrain margins. Parent expenses start from the $39.466 million trailing direct cost base. Related-party marks, transaction items and treasury interest are removed. SBC remains in EBIT and NI. [LAR Q3 MD&A, Exar C1/C2 and results of operations](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) · [Cauchari-Olaroz technical report, §16.4 and Table 16.1](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm) |
| Stage 1 capital and inventories | **A–E.** Whole-project base D&A is `61, 57, 53, 49, 47, 45, 44, 43, 42, 42.84`. Base cash capex in P1–P9 is `26, 28, 27, 28, 29, 30, 33, 36, 42`. A and E add $8 and $7 in P1 and P2 for limited works. Exar working capital starts at $338.109. The target is $180 of fixed working capital growing 2% plus 25% of Stage 1 sales, falling to 23.5% by P9. Incremental Stage 2 and PPG working capital are 24% of sales. PPG adds temporary $10 and $25 preproduction inventory in P4 and P5. | Working-capital targets are judgments anchored to filed current assets and operating liabilities, historical inventory build and the difference between the 2025 and 2026 cash cycles. Standalone interim working-capital movements remain unverified. Capex rises from levels informed by the technical report’s roughly $23.7 million annual early-decade sustaining estimate toward replacement of mature D&A plus modeled growth investment. P10 capex aligns operating net investment with terminal capital productivity. [Minera Exar FY2025 audited cash flows and note 11](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-ex99_1.htm) · [LAR Q3 interim statements, note 7](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) · [Cauchari-Olaroz technical report, §§1.12.4–1.12.5](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm) |
| Expansion construction and unit economics | **B, C.** Stage 2 gross build capex is `60, 150, 185, 255, 265, 100` in P1–P6. Early operating and engineering expense is `3, 4, 3, 2, 1` in P1–P5. C2 starts at $8.60k/t in P2, reaches $6.65k/t at scale in P6 and rises to $7.179k/t by P10. Base D&A and sustaining capex start at $0.75k/t and $0.60k/t, escalated 2% annually. **C.** PPG build capex is `5, 75, 250, 375, 300, 95` in P1–P6. C2 is `8.90, 7.50, 7.10, 7.242, 7.38684` in P6–P10, with starting D&A and sustaining at $0.70k/t and $0.41k/t, escalated 2%. | The $1,015 million Jujuy schedule approximates the $1,014 million scoping total. The phasing is a judgment because the original study excludes the accelerated module schedule. PPG’s $1,100 million follows the first-phase scoping total. Modeled unit costs include ramp inefficiency, overhead and selling costs. They exceed study operating costs with a narrower scope. Eramet’s Salta ramp supports the feasibility of regional DLE commissioning and gives limited evidence on LAR’s brine-specific recovery. [LAR Q3 MD&A, Stage 2 and PPG study summaries](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) · [Eramet Eramine, November 2026 Centenario-Ratones ramp milestone](https://eramine.eramet.com/en/media/we-have-reached-our-nominal-production-capacity-of-2000-tonnes-of-lithium-carbonate-per-month/) |
| Attribution and exceptional outcomes | **A–E.** LAR receives 44.8% of Exar equity economics. **B, C.** LAR funds 49% of the Stage 2 construction program, producing an extra 4.2% cash commitment. Its running balance is recorded in `Fin`, with no recovery value assigned because the future terms and collections are unverified. **C.** A strategic investor takes 20% of PPG, leaving LAR with 26.4% effective economics. **D.** Output stabilizes at 32 kt, C2 carries a mature $0.73k/t penalty, remediation capex peaks at $15 million, and annualized parent overhead falls $10 million from P3 before escalation. **E.** The partner concession is 18% of LAR’s share of positive Exar earnings after operating tax and external interest from P3. Parent overhead falls $3 million before escalation. | The filed 44.8% and 49% percentages are sourced. PPG dilution, impairment severity, remediation, overhead response and the concession are middle-case judgments. Exar’s hydraulic study identifies the need for replacement wells and increased pumping. The partner agreement and cash waterfall permit a separation between mine economics and LAR’s receipts. No material new evidence changes the six weigh-stage outcomes. [LAR Q3 interim financial statements, notes 7–9](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) · [LAR and Ganfeng, PPG JV Key Terms](https://www.sec.gov/Archives/edgar/data/1440972/000106299326004563/exhibit99-1.htm) · [Cauchari-Olaroz technical report, §§12–13](https://www.sec.gov/Archives/edgar/data/1440972/000106299326005797/exhibit99-1.htm) |
| Cash taxes | **A–E.** 35% for Stage 1 and 25% for qualifying expansion operations in B and C, including PPG conditional on admission. Positive taxable income bears tax after modeled project interest shields. Dividend withholding is 7%, stepping to 3.5% for eligible expansion cash from P8 in Jujuy and P9 in Salta. The model uses revenue mix for the Jujuy withholding split. Parent residual taxes are zero given modeled headquarters costs and the lack of a verified alternative tax base. | Exar FY2025 reported zero current income tax and $14.614 million deferred recovery. Its 9M 2026 effective tax expense was 42.40%, all presented as deferred, including currency and tax-base effects. The FY2025 $12.090 million deferred asset for results and losses gives evidence of historical relief, with no verified unused balance at the November cutoff. The model credits no historical or preproduction tax losses. LAR’s Canadian tax attributes ceased to offset corporate income after the Swiss continuation. Treaty leakage on the legacy interest flows could differ from the simplified bridge. [Minera Exar FY2025 audited statements, note 21](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-ex99_1.htm) · [LAR Q3 interim financial statements, notes 7 and 21](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) · [Argentina, Law 27,742, arts. 183–185](https://www.argentina.gob.ar/normativa/nacional/401266/texto) · [Argentina, Decree 105/2026, art. 12](https://www.argentina.gob.ar/normativa/nacional/decreto-105-2026-423212/texto) |
| External borrowing and legacy shareholder loans | **A–E.** Opening Exar finance debt is $245.070 gross at 7% and the parent carries $180 at 4%, refinancing at 8% from P7 with fixed shares. Exar borrows `L ×` eligible operating net investment, capped at the $134 million of reported undrawn syndicated capacity. D and E receive no positive incremental draw in the explicit periods. **C.** PPG borrows 30% of eligible net construction investment, capped at $330 million gross, at 8%, with 10% of opening PPG debt amortizing annually from P8. | Exar disclosed the $170 million syndicated facility with $36 million drawn, floating-rate bank facilities and 8% bonds. Availability for the modeled spending and rollover at maturity are judgments. PPG has no verified committed facility. The assumed 30% debt share is conditional on the funded outcome and leaves the majority of construction funding with owners. Rio Tinto’s Argentine lithium investment and Lithium Americas’ Thacker Pass funding update show the need for sponsor capital alongside project funding. [LAR Q3 MD&A, Third-Party Debt and Financing Activities](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xexx992mda.htm) · [Rio Tinto H1 2026 results, Lithium cash flow and investment](https://www.sec.gov/Archives/edgar/data/863064/000162828026050377/rio-20260630_d2.htm) · [Lithium Americas Corp., November 10, 2026 Thacker Pass funding update](https://www.sec.gov/Archives/edgar/data/1966983/000119312526461851/d109046dex991.htm) |
| Shareholder cash waterfall | **A–E.** Post-collection LAR loan claim is $282.303. The matching modeled project balance is $806.190, using the September claim ratio of $295.995 to $845.291 and a proportional post-quarter reduction. Interest is 8.6%. Filed 2029–35 maturities guide principal service, with early repayment of up to 30% of available cash after interest and scheduled service capped by available project cash. JEMSE collections start at $1.5 annually in P4, or $0.75 from P7 in D and E. D’s remaining net legacy exposure is settled at 65% of face in the valuation bridge. | The loan claim ratio differs from the equity ownership share. The model adds the difference between receipts as creditor and outflows as project equity owner. That avoids counting the entire receivable as an excess asset on top of Exar cash flow. The modeled sweep, interest capitalization when cash is insufficient, and exact maturity placement are judgments. Undisclosed Exar Capital residual economics and uncollected JEMSE balances receive no separate terminal credit. [LAR Q3 interim financial statements, notes 7, 8 and 23](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) |
| Distress recovery | **F.** $75.000 cash after stress, 15% recovery on $282.303 of Exar Capital loan claims, 12% on $144.428 of Exar and Exar Capital equity carrying value, and 10% on the $480.117 PPG book proxy. Claims are $238.750 parent principal, $55.000 of guarantees and $12.000 of resolution costs. | These are forced-sale and collection judgments, including priority of operating-entity lenders. Guarantees assumed called are below the approximately $91 million disclosed. The Nemaska creditor process provides a precedent for an asset surviving while original common shareholders receive little or nothing. Differences in legal structure, maturity and project status limit comparability. [LAR Q3 interim financial statements, notes 4, 7, 8, 13 and 23](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) · [Ontario Securities Commission, Nemaska decision, CCAA proceedings and reorganization](https://www.osc.ca/sites/default/files/2020-12/20201224_oscb_4352_toc.pdf#page=61) |
| Growth and return on new capital | **A–E.** `g = 2.00%`, with flat terminal physical volumes and nominal growth. `R = 11.00%` in A, B, C and E. `R = r = 9.34%` in D. | The Fed’s long-run 2% inflation objective anchors nominal growth. Derived Exar ROIC was **−0.08% FY2024**, **0.06% FY2025** and **12.26% trailing September 2026**. Those use EBIT of −2.055, 1.532 and 296.025 at 35% tax and project operating capital of 1,619.312, 1,601.608 and 1,538.543. FY2024 uses closing capital. FY2025 and trailing use the corresponding average of available endpoints. LAR’s attributable trailing proxy is **3.86%** after $39.466 of parent cost, on the $1,211.255 closing capital base. SQM’s FY2025 peer proxy is **8.87%**, using $1,063.060 EBIT, a 27% statutory rate and average equity plus net financial debt. The 11% judgment sits below Exar’s strong trailing observation and above SQM’s weaker-cycle, diversified result. The lower historical readings are evidence of limited cycle visibility. [Federal Reserve, July 2026 Monetary Policy Report, Statement on Longer-Run Goals](https://www.federalreserve.gov/monetarypolicy/2026-07-mpr-statement.htm) · [LAR FY2025 Form 20-F, note 7](https://www.sec.gov/Archives/edgar/data/1440972/000119312526118478/lar-20251231.htm) · [LAR Q3 interim financial statements, note 7](https://www.sec.gov/Archives/edgar/data/1440972/000162828026072491/lar-20260930xex991fs.htm) · [SQM FY2025 Form 20-F, consolidated statements and net financial debt reconciliation](https://www.sec.gov/Archives/edgar/data/909037/000090903726000023/sqm-20251231.htm) |

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 28.9% | Stage 1 at 40 kt, $16.230k/t realization, $7.907k/t C2, ongoing sustaining capital and parent costs. | Producing salar access, installed wellfield and infrastructure, and LAR consent rights. | 11.00% | Exar trailing 12.26% and SQM FY2025 8.87% proxy. |
| B | 40.2% | Stage 1 plus 45 kt of Stage 2 at $7.179k/t C2. Installed infrastructure spreads overhead. | Jujuy resource and operating advantages, consent rights and qualifying Stage 2 RIGI protections. | 11.00% | Exar and SQM ROIC proxies above. The brownfield operation supplies the persistent advantage. |
| C | 42.7% | Jujuy scale plus a first-phase PPG plant shipping 49 kt gross at $7.387k/t C2. | Jujuy remains the largest attributable revenue source and carries the moat. PPG has no separate premium. | 11.00% | Exar and SQM ROIC proxies above, applied to the combined business because of Jujuy’s weight. |
| D | 25.6% | 32 kt, a lasting cost penalty and reduced headquarters expense support the smaller operating plan. | None sufficient to earn a premium on new capital. | 9.34% | None at `r`. |
| E | 30.1% | Stage 1 throughput and reduced parent expense. The contractual concession reduces net income below EBIT. | Physical resource and installed infrastructure remain. LAR loses material consent protection. | 11.00% | Exar and SQM ROIC proxies above. The concession is deducted separately from owner earnings. |

## Sensitivities

Values are floored USD per share. Rate tests use **8.34%** and **10.34%**. D’s `R` moves with `r`. The no-new-borrowing test rolls incumbent financing and sets incremental net borrowing to zero, including in the terminal year. The pre-fade test uses period 8, preserving its blended operating margin and capex, D&A and project working-capital ratios from period 9 onward. Its terminal reinvestment follows those frozen ratios.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year |
|---|---:|---:|---:|---:|
| A | $1.3603 | $1.1338 | $1.1693 | $1.3392 |
| B | $5.9612 | $4.0282 | $4.3329 | $5.4215 |
| C | $8.4038 | $5.4439 | $5.8866 | $7.5546 |
| D | $0.4521 | $0.4459 | $0.3975 | $0.4335 |
| E | $0.5394 | $0.5203 | $0.4716 | $0.6548 |
| F | $0.0000 | $0.0000 | $0.0000 | $0.0000 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Stage One | 0.35 | $1.2326 |
| B | Jujuy Buildout | 0.35 | $4.8532 |
| C | Salta Development | 0.15 | $6.7028 |
| D | Salar Impairment | 0.05 | $0.4507 |
| E | Partner Reset | 0.05 | $0.5293 |
| F | Creditor Restructuring | 0.05 | $0.0000 |
|  | **Probability-weighted value** | **1.00** | **$3.18445** |