**Constants** · Valuation date **November 30, 2026**, from the PowerShell clock · **r = 0.0493 + 0.0441 = 0.0934** exactly · Treasury nominal 10-year par yield dated November 30 and Damodaran trailing-12-month adjusted-payout U.S. implied premium dated November 1 · **2,124,519,594 Class B-equivalent shares** · **$117.630 billion** of excess assets · **L = $130.783 billion / $776.536 billion = 16.841846%** · USD billions except shares, percentages and USD per Class B share. [U.S. Treasury, Daily Treasury Par Yield Curve Rates, November 30 row, 10 Yr column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?type=daily_treasury_yield_curve&field_tdr_date_value_month=202611) · [Aswath Damodaran, NYU Stern, Equity Risk Premiums, November 1 entry](https://pages.stern.nyu.edu/~adamodar/New_Home_Page/home.htm) · [Berkshire Hathaway, September 2026 Form 10-Q, cover, pp. 2–3 and 21–22](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf)

## 1. Forecasts and values

The unchanged weigh-stage probabilities produce a **probability-weighted value of $312.18 per Class B share**. Selective Continuity is worth **$319.15**. The Acquisition Program and Contracted Power Buildout generate more earnings and absorb more capital, lifting their values to **$323.50** and **$323.41**, respectively. Reinsurance Capacity Loss is the lowest going-concern case at **$297.35**. Parent Financial Distress yields **$0** after the common-equity floor.

All source retrieval dates are November 30, 2026. Forecast inputs are judgments unless identified as filed or derived. `03-model-valuation.ps1` holds the inputs and prints the values. It also exports the period-one bridge, annual statements, segment schedules and valuation calculations to the workings folder. The decimal check returned $100 for $121 discounted at 10% for two years. All 80 base-case annual balance sheets reconciled, with a maximum computational residual of $1.3 × 10⁻²⁵ billion before display rounding.

### Period one

Period one ends **November 30, 2027**. It contains one-third of estimated Q4 2026 plus eleven-twelfths of estimated FY 2027. The FY 2027 volumes and prices apply to an FY 2026 base built from the filed nine months and an estimated fourth quarter. Later periods end each November 30, through **November 30, 2036**. The period-one segment bridge below is for A. The changed segment rows in the next schedule give the corresponding period-one values for the other cases. [Berkshire Hathaway, September 2026 Form 10-Q, Note 24, pp. 28–32](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf)

| Segment | 9M 2026 filed | Q3 2026 filed | Q4 2026 estimate | FY 2026 bridge | FY 2027 estimate | Period 1 |
|---|---:|---:|---:|---:|---:|---:|
| GEICO | 33.882 | 11.405 | 11.600 | 45.482 | 46.603 | 46.586 |
| BH Primary | 13.886 | 4.622 | 4.820 | 18.706 | 18.988 | 19.012 |
| BHRG | 19.147 | 6.408 | 6.540 | 25.687 | 26.279 | 26.269 |
| BNSF | 19.512 | 6.917 | 6.700 | 26.212 | 26.574 | 26.593 |
| BHE | 21.166 | 7.770 | 6.700 | 27.866 | 29.200 | 29.000 |
| Manufacturing | 67.241 | 24.001 | 25.400 | 92.641 | 99.219 | 99.417 |
| Service and retailing | 34.852 | 11.979 | 11.700 | 46.552 | 49.289 | 49.082 |
| McLane | 36.381 | 12.327 | 12.200 | 48.581 | 49.153 | 49.124 |
| Pilot | 42.322 | 16.145 | 14.700 | 57.022 | 52.593 | 53.110 |

Q4 BHE revenue steps down from the summer quarter. Manufacturing includes a full quarter of Taylor Morrison and continued OxyChem consolidation. BNSF gives back some fuel-surcharge revenue and Pilot gives back some fuel-price revenue across the FY 2027 bridge. The EIA’s November outlook projected lower annual gasoline and diesel prices in 2027 with continued supply constraints. Pilot’s Q4 estimate makes a smaller step down than the full-year change. GEICO’s starting recovery reflects underwriting and acquisition-cost improvement after a weak quarter. The forecast keeps its margin materially below FY 2025. Q4 rail and energy capex is **$4.700 billion**, matching Berkshire’s guidance, with **$1.150 billion** assigned to BNSF and **$3.550 billion** to BHE. Estimated Q4 group capex is **$6.900 billion**, D&A **$3.750 billion**, working-capital investment **$0.700 billion** and other reinvestment **$0.150 billion**. [Berkshire Hathaway, September 2026 Form 10-Q, pp. 34–35, 39–41, 43–49](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [EIA, November 2026 Short-Term Energy Outlook, U.S. petroleum prices and Table 2](https://www.eia.gov/outlooks/steo/archives/Nov26.pdf)

### Segment revenue by outcome

All periods run left to right from P1 to P10. B–H replace the named segment row or add the acquisition row shown. They inherit A’s other operating-segment revenue rows. Consolidated revenue also includes ongoing portfolio income and corporate eliminations, which can vary by case. The annual schedules below include both.

```text
ID  Segment             P1    P2    P3    P4    P5    P6    P7    P8    P9   P10
A   GEICO              46.6  48.2  50.3  52.5  54.6  56.7  58.8  60.8  62.7  64.6
A   BH Primary         19.0  19.5  20.3  21.0  21.8  22.5  23.2  24.0  24.7  25.4
A   BHRG               26.3  27.1  28.2  29.2  30.3  31.3  32.4  33.4  34.4  35.3
A   BNSF               26.6  27.4  28.5  29.7  30.9  32.0  33.1  34.2  35.2  36.2
A   BHE                29.0  30.3  32.0  33.6  35.3  36.8  38.4  39.9  41.3  42.6
A   Manufacturing      99.4 105.3 110.3 115.3 120.2 125.0 129.7 134.3 138.7 142.9
A   Service/retail     49.1  51.7  54.1  56.6  59.0  61.4  63.7  65.9  68.1  70.1
A   McLane             49.1  50.1  51.4  52.8  54.2  55.6  57.1  58.6  60.0  61.6
A   Pilot              53.1  51.9  53.7  55.4  57.1  58.7  60.4  62.0  63.6  65.1
B   New acquisitions    0.0   2.1   7.0  13.3  20.8  28.1  34.9  40.6  44.9  47.5
C   BHE                29.1  30.9  33.7  36.8  40.1  43.2  46.0  48.5  50.5  52.3
D   GEICO              46.0  46.2  46.6  47.3  48.3  49.6  51.0  52.5  54.0  55.5
E   BH Primary         18.9  18.6  18.5  18.8  19.3  19.9  20.5  21.2  21.8  22.4
E   BHRG               25.7  22.3  19.3  18.7  18.7  19.1  19.6  20.2  20.8  21.4
F   BNSF               26.6  27.1  27.1  26.7  26.6  26.7  27.0  27.5  28.2  28.9
G   BHE                28.9  29.5  30.3  31.2  32.2  33.3  34.4  35.6  36.7  37.9
H   Manufacturing      99.4 105.2 109.7 113.5 116.9 120.4 124.1 128.0 131.8 135.5
```

### Annual income, owner cash flow and operating balance sheets

`I` is interest on opening debt, `Tax` is normalized tax expense, `NI` is net income to common, `CX` is capex, `WC` is working-capital investment, `Other` is other net reinvestment, `NB` is net borrowing and `CF` is owner cash flow. `OA`, `OL`, `Debt` and `Eq` are closing operating assets, operating liabilities excluding financing debt, financing debt and operating book equity including noncontrolling interests. The operating margin in any row is EBIT divided by revenue. Retained equity-method earnings and noncontrolling earnings are included in NI using the schedules specified below. SBC is expensed in EBIT. The sale proceeds and finite tax-asset releases enter `Other`. Display rounding can obscure the balance-sheet and cash-flow identities.

```text
P    Rev   EBIT    I   Tax    NI   D&A    CX   WC  Other    NB    CF      OA     OL   Debt     Eq
A  Selective Continuity
1  412.4   61.1  5.4  10.5  45.9  14.5  23.6  1.8  -1.1   1.6  37.8  1201.6  412.0  132.4  657.2
2  425.7   64.9  5.5  11.4  48.6  15.2  23.9  1.8   0.9   1.9  39.2  1218.1  417.0  134.3  666.7
3  443.2   69.0  5.7  12.4  51.5  15.9  24.8  1.8   1.2   2.0  41.7  1236.7  423.9  136.3  676.5
4  460.8   71.3  5.9  13.0  53.0  16.7  25.6  1.8   1.2   2.0  43.1  1255.5  430.7  138.3  686.5
5  478.1   73.5  6.1  13.6  54.5  17.4  26.5  1.8   1.2   2.0  44.5  1274.3  437.4  140.4  696.5
6  495.2   75.6  6.2  14.2  55.9  18.2  27.3  1.7   1.3   2.0  45.8  1293.1  444.1  142.4  706.6
7  512.0   77.7  6.4  14.8  57.2  18.9  28.7  1.7   1.9   2.2  46.1  1313.0  450.7  144.7  717.7
8  528.3   79.7  6.6  15.3  58.4  19.6  30.1  1.6   2.6   2.5  46.1  1334.3  457.1  147.2  730.0
9  544.2   81.5  6.9  15.9  59.5  20.3  31.6  1.6   3.5   2.8  45.9  1357.0  463.4  149.9  743.6
10 559.5   83.2  7.1  16.4  60.6  21.0  33.2  1.5   4.5   3.1  45.4  1381.4  469.6  153.0  758.8

B  Acquisition Program
1  412.4   61.1  5.4  10.5  45.9  14.5  23.6  1.8  -1.1   1.6  37.8  1201.6  412.0  132.4  657.2
2  427.9   65.2  5.5  11.5  48.9  15.2  24.0  2.1   5.9   2.8  34.9  1223.4  417.0  135.2  671.1
3  450.2   69.9  5.7  12.6  52.2  16.2  25.0  2.6   7.2   3.1  36.7  1248.9  423.9  138.4  686.6
4  474.0   73.1  6.0  13.4  54.4  17.1  26.2  2.8   9.2   3.6  36.8  1276.8  430.7  141.9  704.2
5  498.8   76.4  6.2  14.2  56.6  18.1  27.3  2.9   9.2   3.6  38.8  1305.0  437.4  145.5  722.0
6  523.3   79.5  6.5  15.1  58.7  19.1  28.4  2.9   8.3   3.5  41.6  1332.2  444.1  149.0  739.0
7  546.8   82.5  6.7  15.9  60.7  20.1  29.5  2.8   7.3   3.3  44.4  1358.3  450.7  152.3  755.3
8  568.9   85.3  7.0  16.6  62.5  21.0  31.2  2.6   6.1   3.2  46.8  1383.6  457.1  155.5  771.0
9  589.1   87.7  7.2  17.2  64.0  21.8  33.5  2.3   5.5   3.3  47.8  1409.4  463.4  158.7  787.2
10 607.1   89.8  7.5  17.8  65.3  22.5  36.3  2.0   5.7   3.6  47.4  1436.9  469.5  162.4  805.0

C  Contracted Power Buildout
1  412.5   61.2  5.4  10.5  45.9  14.5  24.8  1.3  -1.1   1.7  37.3  1202.8  412.5  132.5  657.8
2  426.3   65.2  5.5  11.4  48.8  15.3  26.1  0.9   0.9   2.1  38.3  1221.4  418.5  134.7  668.3
3  444.9   69.5  5.7  12.5  51.9  16.2  28.0  0.6   1.2   2.3  40.5  1243.1  426.5  137.0  679.6
4  463.9   72.2  5.9  13.2  53.8  17.2  29.6  0.6   1.2   2.4  42.0  1265.4  434.6  139.4  691.4
5  482.9   75.0  6.1  13.8  55.7  18.2  30.6  0.7   1.2   2.4  43.8  1287.6  442.5  141.8  703.4
6  501.5   77.5  6.3  14.5  57.4  19.2  31.2  1.0   1.3   2.4  45.6  1309.4  450.0  144.2  715.2
7  519.6   79.9  6.5  15.1  58.9  20.1  32.3  1.2   1.9   2.6  46.2  1331.9  457.1  146.8  728.0
8  536.9   82.0  6.7  15.7  60.3  21.0  33.7  1.3   2.7   2.8  46.3  1355.4  464.0  149.6  741.9
9  553.4   83.9  7.0  16.3  61.4  21.8  35.1  1.4   3.7   3.1  46.1  1380.4  470.5  152.7  757.3
10 569.2   85.7  7.2  16.8  62.5  22.5  36.7  1.4   4.9   3.5  45.4  1407.2  476.7  156.1  774.3

D  Auto Cost Disadvantage
1  411.8   60.6  5.4  10.4  45.5  14.5  23.7  1.8  -1.3   1.6  37.4  1200.6  411.0  132.4  657.2
2  423.7   63.3  5.5  11.0  47.4  15.2  24.1  1.8   0.5   1.9  38.1  1214.3  413.5  134.3  666.5
3  439.3   66.2  5.7  11.8  49.4  15.9  24.9  1.8   0.7   1.9  39.9  1229.5  417.3  136.2  676.0
4  455.2   68.0  5.9  12.2  50.5  16.7  25.7  1.8   0.8   2.0  40.8  1245.4  421.6  138.2  685.7
5  471.4   69.9  6.1  12.8  51.7  17.4  26.6  1.8   0.9   2.0  41.9  1262.2  426.4  140.2  695.5
6  487.6   71.8  6.2  13.3  53.0  18.1  27.3  1.7   1.0   2.0  43.0  1279.3  431.7  142.2  705.5
7  503.6   73.7  6.4  13.8  54.1  18.9  28.6  1.7   1.6   2.2  43.3  1297.8  437.1  144.4  716.3
8  519.4   75.5  6.6  14.4  55.3  19.6  29.9  1.6   2.3   2.4  43.4  1317.6  442.6  146.8  728.2
9  534.9   77.3  6.9  14.9  56.3  20.3  31.3  1.6   3.1   2.6  43.2  1338.9  448.2  149.5  741.3
10 549.8   78.9  7.1  15.3  57.2  20.9  32.8  1.5   4.0   2.9  42.8  1361.7  453.6  152.4  755.7

E  Reinsurance Capacity Loss
1  411.7   60.7  5.4  10.4  45.6  14.5  23.6  1.8  -1.3   1.6  37.7  1200.2  410.8  132.4  657.0
2  419.4   55.3  5.5   9.2  41.2  15.1  23.9  1.8   4.0   2.4  29.2  1146.0  393.4  134.8  617.8
3  431.7   60.3  5.7  10.4  44.8  15.9  24.7  1.8   4.0   2.5  32.6  1159.0  391.7  137.3  629.9
4  446.6   64.0  5.9  11.4  47.4  16.6  25.6  1.8   3.6   2.4  35.5  1176.4  394.8  139.7  641.9
5  462.5   69.0  6.1  12.6  51.0  17.4  26.4  1.8   2.8   2.3  39.6  1194.5  399.2  142.0  653.2
6  478.6   72.1  6.3  13.4  53.1  18.1  27.2  1.7   2.0   2.2  42.4  1212.5  404.4  144.2  663.9
7  494.7   74.1  6.5  14.0  54.3  18.8  28.3  1.7   1.9   2.2  43.5  1231.0  409.9  146.4  674.8
8  510.6   76.1  6.7  14.5  55.5  19.5  29.4  1.6   2.3   2.3  44.1  1250.5  415.5  148.7  686.3
9  525.9   77.9  6.9  15.1  56.7  20.2  30.5  1.6   2.8   2.5  44.4  1270.7  421.0  151.2  698.5
10 540.8   79.5  7.2  15.5  57.7  20.9  31.8  1.5   3.5   2.7  44.4  1291.9  426.3  153.9  711.7

F  Rail Gateway Erosion
1  412.4   61.1  5.4  10.5  45.9  14.5  23.6  1.8  -1.1   1.6  37.8  1201.6  412.0  132.4  657.2
2  425.5   64.8  5.5  11.4  48.5  15.1  24.0  1.8   0.9   1.9  39.0  1218.2  417.0  134.4  666.8
3  441.8   68.0  5.7  12.2  50.8  15.8  24.8  1.7   1.2   2.0  40.9  1236.9  423.9  136.4  676.7
4  457.7   69.3  5.9  12.5  51.5  16.3  25.5  1.7   1.2   2.0  41.5  1255.9  430.7  138.4  686.8
5  473.8   70.8  6.1  13.0  52.4  17.0  26.1  1.7   1.2   2.0  42.4  1274.8  437.4  140.5  696.9
6  489.9   72.5  6.3  13.5  53.5  17.6  26.7  1.7   1.3   2.0  43.5  1293.5  444.1  142.5  706.9
7  505.8   74.3  6.4  14.0  54.6  18.2  27.7  1.7   1.7   2.2  43.9  1312.9  450.7  144.6  717.5
8  521.7   76.1  6.6  14.5  55.7  18.9  28.8  1.6   2.2   2.3  44.3  1333.1  457.2  147.0  729.0
9  537.2   77.8  6.9  15.0  56.8  19.5  30.0  1.6   2.9   2.5  44.4  1354.3  463.5  149.5  741.4
10 552.2   79.5  7.1  15.5  57.7  20.1  31.3  1.5   3.6   2.7  44.2  1376.7  469.6  152.2  754.9

G  Utility Capital Restriction
1  412.2   60.9  5.4  10.4  45.7  14.5  23.5  1.8  -1.1   1.6  37.6  1201.6  412.0  132.4  657.2
2  424.9   61.7  5.9  10.6  45.9  15.0  23.3  1.7   0.9   1.8  36.8  1217.6  417.0  134.3  666.3
3  441.6   65.9  6.0  11.7  48.8  15.7  23.7  1.7   1.2   1.9  39.6  1235.5  423.9  136.1  675.5
4  458.3   68.9  6.2  12.5  50.9  16.3  24.2  1.7   1.2   1.8  41.8  1253.2  430.7  138.0  684.5
5  475.0   71.8  6.4  13.2  52.8  16.9  24.9  1.7   1.3   1.8  43.8  1270.8  437.4  139.8  693.6
6  491.6   73.8  6.6  13.8  54.2  17.6  25.6  1.7   1.3   1.8  45.1  1288.5  444.1  141.6  702.7
7  508.0   75.9  6.8  14.4  55.5  18.3  26.9  1.7   1.8   2.0  45.4  1307.1  450.7  143.7  712.7
8  524.1   77.7  7.0  14.9  56.6  18.9  28.2  1.6   2.4   2.2  45.6  1326.9  457.2  145.9  723.8
9  539.7   79.5  7.2  15.4  57.7  19.6  29.6  1.6   3.1   2.5  45.5  1347.8  463.5  148.4  736.0
10 554.8   81.2  7.4  15.9  58.7  20.2  31.0  1.5   3.9   2.7  45.2  1370.1  469.6  151.1  749.5

H  Aerospace Supplier Substitution
1  412.4   61.1  5.4  10.5  45.9  14.5  23.6  1.8  -1.1   1.6  37.8  1201.6  412.0  132.4  657.2
2  425.6   64.8  5.5  11.4  48.6  15.2  23.9  1.8   0.9   1.9  39.1  1218.1  417.0  134.3  666.7
3  442.6   68.5  5.7  12.3  51.2  15.9  24.9  1.7   1.2   2.0  41.3  1236.8  423.9  136.3  676.6
4  459.0   70.2  5.9  12.8  52.3  16.6  25.8  1.5   1.2   2.0  42.4  1255.4  430.7  138.3  686.4
5  474.8   71.8  6.1  13.2  53.3  17.3  26.5  1.4   1.2   2.0  43.4  1274.1  437.4  140.3  696.3
6  490.6   73.6  6.2  13.7  54.4  18.0  27.2  1.4   1.3   2.0  44.4  1292.7  444.1  142.3  706.2
7  506.4   75.3  6.4  14.2  55.4  18.7  28.4  1.5   1.8   2.2  44.6  1312.2  450.7  144.5  717.0
8  522.0   77.1  6.6  14.8  56.5  19.4  29.6  1.5   2.4   2.4  44.8  1332.8  457.2  146.9  728.7
9  537.3   79.0  6.9  15.3  57.6  20.1  31.0  1.5   3.1   2.6  44.7  1354.6  463.4  149.5  741.6
10 552.2   80.6  7.1  15.7  58.6  20.7  32.4  1.4   4.0   2.9  44.4  1377.8  469.6  152.4  755.8
```

### Terminal schedules

The forecast applies `net investment = capex − D&A + WC + other` and `owner cash flow = net income to common − net investment + net borrowing`. In P11 the model grows P10 revenue and operating income at `g`, charges interest on closing P10 debt, and invests `g / R` of P11 NOPAT. P11 cash flow is discounted as a perpetuity from the end of P10. Cash within the explicit forecast is discounted at each annual period end. P10 growth is within **0.32 percentage points** of `g` in every going-concern case.

| ID | P10 growth | g | P11 revenue | P11 NOPAT | P11 net income | P11 net investment | P11 borrowing | P11 owner cash | PV P1–10 | Terminal value at P10 | PV terminal | Unfloored equity |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 2.82% | 2.75% | 574.94 | 68.27 | 62.19 | 18.77 | 3.16 | 46.58 | 271.02 | 706.79 | 289.40 | 678.05 |
| B | 3.06% | 3.00% | 625.27 | 73.62 | 67.19 | 22.09 | 3.72 | 48.82 | 254.33 | 770.10 | 315.32 | 687.28 |
| C | 2.85% | 3.00% | 586.28 | 70.49 | 64.29 | 21.15 | 3.56 | 46.70 | 267.85 | 736.60 | 301.61 | 687.09 |
| D | 2.79% | 2.75% | 564.94 | 64.84 | 58.78 | 17.83 | 3.00 | 43.96 | 258.44 | 667.01 | 273.11 | 649.19 |
| E | 2.82% | 2.50% | 554.29 | 65.15 | 59.05 | 16.29 | 2.74 | 45.51 | 241.69 | 665.28 | 272.41 | 631.72 |
| F | 2.80% | 2.50% | 566.05 | 65.15 | 59.12 | 16.71 | 2.81 | 45.22 | 263.13 | 661.16 | 270.72 | 651.48 |
| G | 2.80% | 2.50% | 568.70 | 66.43 | 60.14 | 16.61 | 2.80 | 46.33 | 264.66 | 677.39 | 277.36 | 659.66 |
| H | 2.76% | 2.65% | 566.80 | 66.12 | 60.07 | 17.52 | 2.95 | 45.50 | 266.26 | 680.14 | 278.49 | 662.38 |

For A–H, the unfloored per-share value equals the reported per-share value in the final table. B spends cash earlier than A as the acquisition program builds. C incurs construction outlays before utilization and billing mature. D works through weaker retention and higher acquisition costs. E takes a claims shock and has a smaller reinsurance book after recovery. F loses rail density and through-route yield. G loses utility earnings and carries greater funding costs. H loses a portion of new aerospace work and carries the cost of qualifying for alternatives.

### I — Parent Financial Distress

The recovery judgment assumes a resolution at the end of P3. September book asset categories are the starting point. Recoveries are **98%** of **$394.517 billion** in cash, short bills and fixed maturities, **48%** of **$356.165 billion** in equities and affiliates, **50%** of **$121.866 billion** in credit, customer receivables and inventory, **48%** of **$246.343 billion** in PP&E and leased equipment, **0%** of **$117.673 billion** in goodwill and other intangibles, and **45%** of **$67.343 billion** in residual assets. This yields **$767.068 billion**. The recoveries and haircuts are conditional judgments for the severe funding failure specified by the weigh stage. [Berkshire Hathaway, September 2026 Form 10-Q, pp. 2–3 and Note 17](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Federal Reserve, American International Group and Maiden Lane II and III, background and restructuring](https://www.federalreserve.gov/newsevents/reform_aig.htm)

Prior claims total **$787.957 billion**, consisting of **$317.174 billion** of filed operating liabilities after removing the tax line, **$130.783 billion** of debt, **$65.000 billion** of tax settlement, **$25.000 billion** of resolution costs and **$250.000 billion** of incremental enforceable claims and funding losses in the distress case. The last three inputs are judgments. The unfloored shortfall is **−$20.889 billion** at resolution, **−$15.980 billion** present value, or **−$7.52 per Class B share**. Common recovery floors at **$0**. The asset recovery includes liquid balances through the waterfall. [Berkshire Hathaway, September 2026 Form 10-Q, pp. 2–3 and 48–50](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf)

## 2. Material assumptions and evidence

### Opening capital, cash and funding

- **Excess assets, A–H.** The September 30 starting point is **$352.280 billion** of Insurance and Other cash and bills net of unsettled purchases, less **$215.541 billion** for the insurers alone. From the **$136.739 billion** difference, retain **$30.000 billion** for parent and other operating liquidity. The filed buyback floor is the basis for this amount. The decision to retain it outside the insurers is a model judgment. Add **$2.305 billion** of equity and fixed-maturity assets outside the insurance investment holdings and **$7.398 billion** for parent-held Kraft Heinz at the filed value. Subtract a **$0.700 billion** realization-tax allowance. The resulting September excess is **$115.742 billion**. The portfolio outside insurance is carved out of book assets at **$117.875 billion**, using Kraft Heinz’s **$8.831 billion** carrying value. Occidental common, preferred and warrants and other assets supporting insurance remain within the forecast. The filings give an ordinary dividend authorization ceiling for insurers, with the amount of surplus distributable through the cycle still uncertain. [Berkshire Hathaway, September 2026 Form 10-Q, pp. 2–3, 10–11, 38 and 48](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Berkshire Hathaway, 2025 Form 10-K, pp. K-87 and K-119–K-120](https://www.berkshirehathaway.com/2025ar/202510-k.pdf)
- **September-to-November bridge, A–H.** The model estimates Q4 normalized EBIT of **$14.400 billion** and net income of **$10.810 billion**. Two-thirds of estimated Q4 owner cash flow adds **$4.540 billion** to excess assets. Deduct **$0.652 billion** for the inferred settlement of September buybacks, derived from **$14.409 billion** in treasury stock additions and **$13.757 billion** in cash paid through September. The settlement also clears the operating payable in the opening balance sheet. Deduct **$2.000 billion** for new post-quarter repurchases as an estimate based on the decline in filed equivalent shares and recent repurchase activity. An exact cash amount was unavailable from the primary filings reviewed. October–November reinvestment of **$2.667 billion** enters opening operating assets. GEICO’s confirmed October 29 **$0.330 billion** Bending Spoons investment moves cash to insurer equities. The Pilot disposal closed November 2, with insufficient evidence to quantify cash proceeds for the bridge. The reported November Class A conversion preserves the economic share count. [Berkshire Hathaway, September 2026 Form 10-Q, cover and pp. 6–7, 21–22, 47–48](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Bending Spoons, November 2026 Form 6-K Exhibit 99.2, Note 14](https://www.sec.gov/Archives/edgar/data/2004711/000200471126000027/bsp_ex99-2.htm) · [Warren E. Buffett, Schedule 13D amendment, Item 5](https://www.sec.gov/Archives/edgar/data/315090/000119312526465884/xslSCHEDULE_13D_X02/primary_doc.xml)
- **Financing and operating classifications, A–H.** Invested capital at September is `1,303.907 − 117.875 − (540.279 − 130.783) = 776.536`. Notes and other borrowings are financing liabilities. BHFC’s parent-guaranteed notes are included because the filing describes general financing of loans and leased equipment. Clayton receivables are operating. No separate asset-contingent warehouse borrowing was identified for netting against them. Operating leases, related right-of-use assets, pension assets and obligations, policyholder liabilities, regulatory balances, aircraft repurchase obligations, ordinary payables and deferred taxes are operating. Treasury settlement payables are paired with the corresponding bills in available cash. The operating lease cost remains in margins. Pension contributions start at the filed **$0.095 billion** expectation for 2026 and grow at case `g`. [Berkshire Hathaway, 2025 Form 10-K, Notes 11, 19 and 24](https://www.sec.gov/Archives/edgar/data/1067983/000119312526083899/brka-20251231.htm) · [Berkshire Hathaway, September 2026 Form 10-Q, pp. 2–3 and 49](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf)
- **Debt roll, A–H.** Refinance opening debt and charge an initial **4.10%** on the opening balance, increasing **0.07 percentage points** per period to **4.80%** at P11. The starting rate is consistent with the trailing **$5.293 billion** interest expense and **$130.783 billion** of carrying debt. The blended refinancing judgment reflects the different funding costs of the parent and its subsidiaries. The parent’s April 2026 issuance averaged **2.4%**, while BHE subsidiary term debt issuance in 9M 2026 averaged **5.8%**. Net borrowing is `L × net investment`. The financing assumption uses the prescribed balance-sheet share because future lender commitments for the scenario amounts are unavailable. In G the group coupon rises an additional **0.25 percentage points from P2**. Existing debt is refinanced in the no-new-borrowing test. Common shares stay fixed, and negative owner cash flow would be an owner contribution discounted at `r`. [Berkshire Hathaway, September 2026 Form 10-Q, Note 15 and p. 49](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [BHE, September 2026 Form 10-Q, PacifiCorp Credit Ratings and Liquidity](https://www.sec.gov/Archives/edgar/data/928576/000108131626000026/bhe-20260930.htm)

### Segment growth, costs and reinvestment

These are A’s driver anchors. B–H use them with the changes below. Annual revenue multiplies prior revenue by `(1 + volume growth) × (1 + price/mix growth)`. Volume represents policies, exposures, carloads, load, shipments or gallons as appropriate. The P1 growth and margin inputs apply to the FY 2027 portion. The fourth-quarter portion uses the Q4 margin. Between anchors, rates move linearly. The D&A percentage moves linearly from P1 to P10. WC is investment per dollar of incremental segment revenue, with insurer funding modeled separately.

| Segment | Volume growth P1 / P3 / P10 | Price/mix P1 / P3 / P10 | EBIT margin Q4 / P1 / P3 / P10 | D&A P1 / P10 | Bottom-up capex P1 / P3 / P10 | WC per incremental revenue dollar |
|---|---|---|---|---|---|---:|
| GEICO | 3.5% / 2.4% / 1.2% | −1.0% / 2.0% / 1.8% | 9.5% / 10.5% / 12.5% / 11.8% | 0.5% / 0.5% | 0.4% / 0.4% / 0.4% | 0% |
| BH Primary | 1.0% / 2.0% / 1.2% | 0.5% / 1.8% / 1.6% | 4.0% / 4.6% / 5.5% / 5.5% | 0.5% / 0.5% | 0.4% / 0.4% / 0.4% | 0% |
| BHRG | 2.0% / 2.1% / 1.2% | 0.3% / 1.8% / 1.6% | 8.0% / 8.0% / 8.6% / 8.3% | 0.5% / 0.5% | 0.4% / 0.4% / 0.4% | 0% |
| BNSF | 2.2% / 1.7% / 1.0% | −0.8% / 2.6% / 1.8% | 35.0% / 35.0% / 35.8% / 34.5% | 11.0% / 11.3% | 15.0% / 15.0% / 14.9% | 4% |
| BHE | 4.1% / 3.4% / 1.5% | 1.6% / 2.0% / 1.7% | 16.5% / 20.2% / 21.4% / 20.7% | 15.5% / 16.0% | 36.5% / 34.5% / 28.6% | 6% |
| Manufacturing | 5.0% / 2.3% / 1.3% | 2.0% / 2.4% / 1.7% | 17.1% / 17.7% / 18.4% / 17.7% | 3.6% / 3.6% | 4.1% / 4.1% / 4.4% | 22% |
| Service and retailing | 3.5% / 2.7% / 1.4% | 2.3% / 2.0% / 1.6% | 11.1% / 11.0% / 11.4% / 10.8% | 3.7% / 3.8% | 6.0% / 5.8% / 5.4% | 13% |
| McLane | −1.0% / 0.6% / 0.6% | 2.2% / 2.1% / 1.9% | 1.4% / 1.4% / 1.5% / 1.5% | 0.4% / 0.4% | 0.4% / 0.5% / 0.5% | 10% |
| Pilot | 0.8% / 0.9% / 0.8% | −8.5% / 2.4% / 1.6% | 1.4% / 1.6% / 1.6% / 1.5% | 2.0% / 2.1% | 1.9% / 2.1% / 2.2% | 4.5% |

- **Insurance margin and capital.** GEICO’s Q3 combined ratio was **91.4%**. FY 2025’s **84.7%** shows the scope of past improvement but included favorable claims economics. The forecast assumes gradual rate and expense repair, then sustained spending to acquire and retain customers. BH Primary and BHRG margins allow for casualty costs, broker expenses, competition and legacy runoff. FY 2025 gross underwriting margins derived from premiums and pretax profit were about **4.2%** and **7.2%**, respectively. Insurer float grows or shrinks by **$1.75** per dollar of premium change against matching invested cash. Positive premium growth also requires **$0.30** of owner capital per dollar of growth. Both ratios are judgments anchored by year-end float relative to premiums and the need to preserve rated capacity. The float-financed cash and liability changes offset in owner cash flow. [Berkshire Hathaway, 2025 Form 10-K, pp. K-36–K-42 and K-108](https://www.berkshirehathaway.com/2025ar/202510-k.pdf) · [September 2026 Form 10-Q, pp. 34–38](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf)
- **Physical and distribution businesses.** BNSF starts near its FY 2025 operating economics. The initial improvement comes from productivity and traffic density, then fades under wage, maintenance and competitive pressure. BHE benefits from higher load and approved recovery, with depreciation, maintenance and purchased power absorbing part of the increase. Manufacturing gets full acquisition periods and better factory utilization, with housing incentives, raw materials and supplier competition limiting the margin. In service and retailing, aircraft utilization and component sales provide leverage while labor, fleet costs and mix absorb part of the gain. McLane’s customer losses and Pilot’s thin fuel spreads justify limited overhead leverage. Segment D&A and capex start near filed ratios. The WC weights reflect the higher inventory and receivables intensity of manufacturing and distribution. Explicit consolidated R&D and subsidiary SBC were unavailable. Product development and overhead stay in segment operating costs, with a separate **0.05% of consolidated revenue** SBC expense allowance and no cash-flow add-back. [Berkshire Hathaway, 2025 Form 10-K, Notes 1 and 26 and pp. K-43–K-54](https://www.berkshirehathaway.com/2025ar/202510-k.pdf) · [September 2026 Form 10-Q, Note 24 and pp. 39–47](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Berkshire Hathaway, 2026 proxy, Summary Compensation Table](https://www.sec.gov/Archives/edgar/data/1067983/000119312526106253/d882687ddef14a.htm)
- **Portfolio and corporate earnings.** Cash backing insurance plus the **$30 billion** retained outside balance earns **4.30%** in P1, fading to **3.50%** by P10. The **$16.933 billion** insurance fixed-maturity balance earns **3.40%**. Portfolio dividends start at **$4.400 billion** and grow **3.50%** annually before any E haircut. These judgments are anchored to the disclosed portfolio and the insurers’ **$10.333 billion** of actual investment revenue in 9M 2026. Retained Occidental and Berkadia equity-method earnings start at **$0.950 billion after tax** and grow **3.00%**. P1 corporate net revenue eliminations are **$1.350 billion**, corporate operating costs **$1.550 billion**, and noncontrolling earnings **$0.350 billion**. Those three amounts grow at `g`. The forecast excludes historical market marks, direct investee impairments and corporate currency remeasurement. It also removes income on all carved-out excess assets. [Berkshire Hathaway, September 2026 Form 10-Q, Notes 3–6 and pp. 29–33, 38 and 47–49](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf)
- **Tax.** The model uses **23.50%** on EBIT less interest, before explicit relief. The U.S. statutory rate is **21%**. The additional **2.50 percentage points** allow for state and foreign incidence. Filed effective rates were **19.2%, 18.9% and 18.4%** for FY 2023–25 and **18.7%** in 9M 2026. Cash paid divided by reported pretax earnings was **6.46%, 25.86% and 16.95%** in FY 2023–25. These volatile cash rates include realization and timing effects. Annual recurring energy credits are **2.20 / 2.13 / 2.02 / 1.89 / 1.76 / 1.61 / 1.44 / 1.28 / 1.12 / 0.96**. Dividend relief begins at **$0.420 billion** and follows the dividend base. BHE disclosed **$0.597 billion** of tax-effected loss carryforwards, **$0.037 billion** of credit carryforwards and **$0.085 billion** in overall valuation allowances. The model recovers **$0.38 billion** through P5 in most cases and **$0.25 billion** through P6 in G. P1 onward uses are **0.10 / 0.10 / 0.08 / 0.06 / 0.04** and **0.07 / 0.05 / 0.04 / 0.04 / 0.03 / 0.02**, respectively. These are cash reductions and releases of an existing tax asset. The remaining benefit depends on jurisdiction, taxable profit and expirations. Wind and solar credit eligibility limits drive the recurring credit fade. [Berkshire Hathaway, 2025 Form 10-K, Note 20, pp. K-98–K-100](https://www.berkshirehathaway.com/2025ar/202510-k.pdf) · [September 2026 Form 10-Q, Note 19](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf#page=23) · [BHE, 2025 Form 10-K, Income Taxes, carryforward table](https://www.brkenergy.com/assets/upload/financial-filing/20251231_99_bhec_annual_Form10-K.pdf#page=178) · [IRS, Instructions for Form 1120, line 1a](https://www.irs.gov/instructions/i1120) · [IRS, Notice 2025-42, sections 1–2](https://www.irs.gov/irb/2025-36_IRB)
- **Washington utility transfer, A–H.** Use **$1.700 billion** of net proceeds in P1 against the filed **$1.900 billion** base consideration. Remove **$1.894 billion** of assets and **$0.247 billion** of liabilities. The **$0.053 billion** implied book gain is reconciled in book equity, while the net proceeds enter owner cash flow. BHE revenue drops by **$0.250 billion** in P1 and a further **$0.300 billion** in P2, allowing for a partial then full period outside ownership. The second-step EBIT decrement uses a **20%** margin. The first-half 2027 closing remains subject to approvals. The signed transfer can occur in the continuity case. G requires additional ongoing constraints. [BHE, September 2026 Form 10-Q, PacifiCorp Note 3, Washington operations disposition](https://www.sec.gov/Archives/edgar/data/928576/000108131626000026/bhe-20260930.htm) · [Portland General Electric, February 17 announcement, consideration and scope](https://portlandgeneral.com/news/2026-02-portland-general-electric-announces-acquisition-of-washington-state-utility-operations-and-select-assets-from-pacificorp)

### Scenario changes

Each change below applies only to the named case. Full annual paths are reflected in the schedules. Timing and magnitude are judgments anchored to the mechanisms and disclosures shown.

| ID | Material change | Evidence |
|---|---|---|
| B | Acquisition cash by P1–10 is **0 / 5 / 6 / 8 / 8 / 7 / 6 / 4 / 2 / 0**. Add **$0.85** of annual sales per acquisition dollar, with half-year contribution on entry and **4%** later organic growth. Acquired EBIT margin is **14%**, D&A **3.3%** of sales, capex **4.1%**, and WC **16%** of incremental sales. Purchases taper as the initial opportunity set is absorbed. | OxyChem and Taylor Morrison show the scope of negotiated deals and their capital requirements. OxyChem’s early margin and Taylor Morrison’s standalone margin support testing the acquired mix separately. [Berkshire Hathaway, September 2026 Form 10-Q, Note 2 and pp. 43–45](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Taylor Morrison, 2025 Form 10-K, MD&A](https://www.sec.gov/Archives/edgar/data/1562476/000162828026009030/tmhc-20251231.htm) |
| C | Extra BHE volume growth peaks at **4.0 points** in P4–5 and falls to **0.3 points** by P10. The margin uplift peaks at **1.3 points** and settles at **0.9 points**. Extra capex by P1–10 is **1.15 / 2.00 / 2.70 / 2.85 / 2.50 / 1.85 / 1.25 / 0.85 / 0.50 / 0.35**. Customer advances offset **45%** of this capex. Incremental eligible tax credits rise to **$0.14 billion**. | MidAmerican discloses signed ramp schedules and customer-funded facilities. Utah approved a PacifiCorp contract, and NV Energy describes advances and minimum bills. These mechanisms support the direction of the case. The consolidated advance share and pace remain judgments. [BHE, 2026 Investor Conference, slides 10, 68 and 79](https://www.berkshirehathaway.com/bhenergy/BHE2026InvestPresent.pdf) · [Utah PSC, Docket 26-035-05, April 10 order](https://pscdocs.utah.gov/electric/26docs/2603505/3447332603505oasadmfatmdrao4-10-2026.pdf) |
| D | GEICO volume growth falls up to **2.7 points** and pricing up to **1.0 point** versus A during repricing. The margin penalty is **1.2 points** at P1, peaks at **5.0 points**, and remains **4.8 points** at P10. Incremental systems capex peaks at **$0.18 billion** and settles at **$0.03 billion**. | GEICO disclosed weaker pricing and higher advertising and commissions. Progressive provides a direct-channel comparison for retention, acquisition and servicing costs. [Berkshire Hathaway, September 2026 Form 10-Q, pp. 34–35](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Progressive, September 2026 Form 10-Q, Personal Lines MD&A](https://www.sec.gov/Archives/edgar/data/80661/000008066126000379/pgr-20260930.htm) |
| E | Reinsurance volume growth falls up to **17.0 points**, primary by **4.5 points**. The reinsurance margin penalty peaks at **4.3 points** and settles at **2.5 points**. Extra claims in P2–5 are **8 / 6 / 4 / 1**. A P2 **$65 billion** portfolio mark reduces book equity after a **21%** deferred-tax release. Separately, cash dividends run **12%** lower from P2. Additional capital retention is **0 / 4 / 4 / 3 / 2 / 1 / 0.5 / 0.5 / 0.5 / 0.5**. | Berkshire links equity exposure, statutory surplus and claims-paying ratings to its ability to write. Claims losses and the dividend impairment are modeled separately from the balance-sheet mark. [Berkshire Hathaway, 2025 Form 10-K, pp. K-26 and K-87–K-89](https://www.berkshirehathaway.com/2025ar/202510-k.pdf) · [September 2026 Form 10-Q, pp. 36–38 and 49–50](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [NAIC, Risk-Based Capital, regulatory intervention](https://content.naic.org/insurance-topics/risk-based-capital) |
| F | BNSF volume growth drops up to **4.7 points**, yield growth up to **1.0 point**, and EBIT margin up to **4.9 points**. A **4.4-point** margin penalty remains in P10. Rerouting capex reaches **$0.35 billion** in P4 and then tapers. | BNSF identifies Northeast intermodal and Gulf Coast exposure. The filed proceeding remains pending, and the STB’s CPKC precedent demonstrates how conditions could preserve gateway access. [BNSF, November 18 filing summary](https://bnsf.com/discover/preserverailcompetition/what-bnsf-filed-and-why) · [STB, Case Status, FD 36873](https://www.stb.gov/proceedings-actions/case-status/) · [STB, CPKC approval and conditions](https://www.stb.gov/wp-content/uploads/PR-23-07.pdf) |
| G | BHE volume growth falls up to **2.5 points** and the EBIT margin penalty reaches **3.4 points**, settling at **2.8 points**. Extra uninsured cash claims are **2.4 / 1.8 / 0.8** in P2–4. Deferred capex peaks at **$0.60 billion** per period and remains **$0.25 billion** below A in P10. Recurring credits are up to **$0.10 billion** lower. | Berkshire gives no range for incremental wildfire losses. The court expanded review, and PacifiCorp discloses credit-sensitive collateral obligations. Amounts are model judgments for the continuing utility restriction case. [Berkshire Hathaway, September 2026 Form 10-Q, Note 22, pp. 24–26](https://www.berkshirehathaway.com/qtrly/3rdqtr26.pdf) · [Oregon Supreme Court, James v. PacifiCorp, November 20 order](https://www.pacificorp.com/content/dam/pcorp/documents/en/pacificorp/about/wildfire_litigation/oregon-supreme-court/OSC_Order_Expanding_Review.pdf) · [BHE, September 2026 Form 10-Q, PacifiCorp Credit Ratings](https://www.sec.gov/Archives/edgar/data/928576/000108131626000026/bhe-20260930.htm) |
| H | Manufacturing volume growth falls up to **1.2 points** and margin up to **1.1 points**, with **1.0 point** of margin loss in P10. Qualification and tooling capex peaks at **$0.18 billion** and falls to **$0.02 billion**. | GE’s proposed CPP purchase creates a route to alternate capacity. Actual lost PCC awards remain unverified. Existing qualified work and sector demand persist in the middle case. [GE Aerospace, CPP acquisition announcement, strategic rationale and closing conditions](https://www.geaerospace.com/news/press-releases/ge-aerospace-acquire-consolidated-precision-products-cpp-expanding-mission-critical) · [Howmet Aerospace, September 2026 Form 10-Q, MD&A outlook](https://www.sec.gov/Archives/edgar/data/4281/000000428126000036/hwm-20260930.htm) |

### Long-run capital returns

The nominal `g` figures of **2.50%–3.00%** allow modest real growth on top of roughly 2% inflation. They sit below the combined long-run inflation and real GDP medians in the Federal Reserve’s September projections. Portfolio scale, mature businesses and price competition constrain the individual segment growth assumptions. B and C retain a modest increment for the acquired base or the contracted utility buildout. [Federal Reserve, September 2026 Summary of Economic Projections, Table 1, longer run](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

Berkshire’s derived historical consolidated ROIC proxy was **5.614% in FY 2023, 6.365% in FY 2024 and 5.580% in FY 2025**. The calculation uses research’s operating income after the filed effective tax rate divided by closing debt plus total book equity. This includes existing portfolio capital and acquisition goodwill. `R` is a judgment about the return on **new** capital. The STB reported **10.91%** for BNSF and **9.79%** for the freight rail industry in 2025 on its regulatory basis. Those returns and intact regulated utility territories support **10.00%** at group level in most cases, with **9.75%** in F for lost gateway economics. In F, the remaining western corridors and BHE still contribute materially to earnings. [Berkshire Hathaway, 2025 Form 10-K, pp. K-67–K-69 and K-100](https://www.berkshirehathaway.com/2025ar/202510-k.pdf) · [Berkshire Hathaway, 2024 Form 10-K, pp. K-66–K-68](https://www.sec.gov/Archives/edgar/data/1067983/000095017025025210/brka-20241231.htm) · [STB, EP 552 Railroad Revenue Adequacy, 2025 and 2024 rows](https://www.stb.gov/wp-content/uploads/Revenue-Adequacy-Chart-2025.pdf)

From P7 through P10, the model phases in one-quarter, one-half, three-quarters and all of any gap between bottom-up net investment and `g / R × NOPAT`. Half of this increment funds physical capital and half goes to other operating growth capital. The allocation is a modeling judgment. In A it adds **$1.280 / $2.793 / $4.564 / $6.612 billion** in those four periods. P10 investment therefore already supports the reinvestment rate used in P11. This matters for valuation because the bottom-up capex and WC schedules alone imply less reinvestment. For the pre-fade test, each case holds its P3 normalized EBIT, capex, D&A and WC ratios from P4 forward, with separately identified claims charged in their scheduled periods. Any additional investment required by the terminal return formula enters other growth capital in that test. The rate sensitivities change the discount rate to **8.34%** or **10.34%** and keep the independently benchmarked `R`.

## Persistence

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital R | Benchmark or peer for R |
|---|---:|---|---|---:|---|
| A | 14.87% | Underwriting repair, rail productivity and approved utility recovery, with competitive overhead and reinvestment | BNSF corridors and BHE service territories | 10.00% | STB BNSF 10.91%, industry 9.79% |
| B | 14.79% | Mature acquired businesses at 14% EBIT, with base franchises intact | Existing BNSF and BHE barriers | 10.00% | STB BNSF 10.91%, industry 9.79% |
| C | 15.05% | Energized load and recovery of eligible capital, with customer advances reducing net capital needs | BHE regulated network and BNSF corridors | 10.00% | STB BNSF 10.91%, industry 9.79% |
| D | 14.34% | GEICO loses its relative acquisition cost edge while rail and utilities retain their economics | BNSF corridors and BHE service territories | 10.00% | STB BNSF 10.91%, industry 9.79% |
| E | 14.71% | Smaller specialty and reinsurance book, lower portfolio distributions and continued non-insurance earnings | BNSF corridors and BHE service territories | 10.00% | STB BNSF 10.91%, industry 9.79% |
| F | 14.39% | Lower interline density and yield, partly offset by productive western lanes and utility earnings | BHE service territories and unaffected BNSF corridors | 9.75% | STB industry 9.79%, below BNSF’s 10.91% |
| G | 14.64% | Remaining utility returns and lower growth spend, with impaired economics in affected territories | BNSF corridors and unaffected BHE networks | 10.00% | STB BNSF 10.91%, industry 9.79% |
| H | 14.59% | Lower PCC utilization and new awards, with incumbent work and other segments still earning | BNSF corridors and BHE service territories | 10.00% | STB BNSF 10.91%, industry 9.79% |

At **r = 9.34%**, the P11 shares of NOPAT reinvested are **27.50% in A and D**, **30.00% in B and C**, **25.00% in E and G**, **25.64% in F**, and **26.50% in H**. The historical Berkshire ROIC proxy was **5.614%, 6.365% and 5.580%** for FY 2023–25. [STB, EP 552 Railroad Revenue Adequacy, 2025 row](https://www.stb.gov/wp-content/uploads/Revenue-Adequacy-Chart-2025.pdf)

## Sensitivities

USD per Class B share, floored at zero. I continues to yield zero common recovery across the tests.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at pre-fade P3 |
|---|---:|---:|---:|---:|
| A | 364.96 | 285.32 | 306.72 | 327.00 |
| B | 373.99 | 286.77 | 307.73 | 332.87 |
| C | 372.16 | 287.84 | 309.06 | 329.51 |
| D | 348.81 | 273.63 | 293.68 | 314.04 |
| E | 339.24 | 266.15 | 286.11 | 304.72 |
| F | 348.60 | 275.33 | 295.52 | 319.22 |
| G | 353.45 | 278.44 | 299.74 | 318.24 |
| H | 355.50 | 279.35 | 300.12 | 322.48 |
| I | 0.00 | 0.00 | 0.00 | 0.00 |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Selective Continuity | 0.35 | $319.15 |
| B | Acquisition Program | 0.15 | $323.50 |
| C | Contracted Power Buildout | 0.10 | $323.41 |
| D | Auto Cost Disadvantage | 0.10 | $305.57 |
| E | Reinsurance Capacity Loss | 0.05 | $297.35 |
| F | Rail Gateway Erosion | 0.10 | $306.65 |
| G | Utility Capital Restriction | 0.10 | $310.50 |
| H | Aerospace Supplier Substitution | 0.04 | $311.78 |
| I | Parent Financial Distress | 0.01 | $0.00 |
| **Total** | **Probability-weighted value** | **1.00** | **$312.18** |