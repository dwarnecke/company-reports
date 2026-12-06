**November 30, 2026 · `r = 0.0493 + 0.0441 = 0.0934` exactly · 12.4550105 billion diluted GOOGL-equivalent shares · $254.585844 billion of net excess assets · `L = 129.823 / 487.659 = 0.2662167621227128` · USD billions except rates and per-share values.** [U.S. Treasury, November 30 nominal par curve, 10-year column](https://home.treasury.gov/resource-center/data-chart-center/interest-rates/TextView?field_tdr_date_value_month=202611&type=daily_treasury_yield_curve), [Aswath Damodaran, November 1 implied U.S. ERP, trailing 12 months with adjusted payout](https://pages.stern.nyu.edu/adamodar/New_Home_Page/home.htm), [Alphabet, Q3 2026 Form 10-Q, balance sheet and Notes 4, 6 and 11–13](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

## Outcome schedules

The probability-weighted value is **$204.02 per share**. The five going-concern outcomes range from **$64.01 to $274.83**. I retained all six outcomes and their probabilities from Weigh. I found no subsequent primary disclosure that required a change to any of their operating paths. All external sources were retrieved November 30, 2026.

Period 1 ends November 30, 2027. Periods 2–10 end November 30 of each successive year through 2036. Cash flows occur at period end. All forecast amounts are judgments or calculations from the inputs described below. Displayed amounts are rounded. The script uses decimal arithmetic, compounds the discount factor by repeated multiplication and verifies all 50 annual balance sheets and owner cash flows. [03-model-dcf.ps1](C:/Users/Dylan/projects/company-reports/GOOGL/GOOGL-20261130T210902Z-3075/workings/03-model-dcf.ps1)

In each operating schedule, Services is Search plus YouTube ads, Network and subscriptions/platforms/devices. Cloud is hosted infrastructure and enterprise software plus externally delivered TPU systems. `Risk` is an after-tax allowance for incremental contract or counterparty costs. `NI` is normalized net income available to common after interest, cash-equivalent tax, preferred dividends and that allowance. `OtherI` is other reinvestment net of disposal proceeds. Operating assets equal operating liabilities plus financing debt plus operating equity.

### A — Integrated Advantage

**$274.83 per share.** Search retains profitable commercial demand and Cloud earns differentiated returns on both hosting and sold systems. Depreciation and the Cloud mix lower margin through period 4. Better utilization, lower serving cost and slower growth in sales and shared research costs then support recovery. The year-10 operating margin remains below the trailing 33.32% despite those efficiencies.

```text
P   Search    YT   Network   Subs    Hosted    TPU   Bets    Revenue   COGS    S&M    R&D    G&A   EBIT   Margin%
1    291.8   52.0     29.7   64.0     152.3   23.6    1.6      615.0   261.7   40.6  103.0   24.4  185.3     30.1
2    328.6   59.5     29.7   73.0     213.2   36.6    1.9      742.6   331.9   47.5  125.7   29.5  208.0     28.0
3    364.7   66.7     30.0   81.7     281.5   52.0    2.3      878.8   403.6   54.5  147.2   34.5  238.9     27.2
4    398.9   73.7     30.6   90.3     354.7   68.6    2.6     1019.4   474.7   61.2  168.5   39.5  275.5     27.0
5    431.0   80.3     31.3   98.4     429.1   85.4    3.0     1158.7   541.4   67.2  187.2   44.1  318.8     27.5
6    460.4   86.3     32.2  105.8     500.4  100.3    3.4     1288.8   598.3   73.5  202.9   47.9  366.2     28.4
7    487.4   91.9     33.2  112.7     565.4  112.9    3.7     1407.2   646.4   78.8  216.8   51.0  414.2     29.4
8    511.1   97.0     34.2  118.9     617.4  123.0    4.0     1505.6   688.9   82.8  227.9   54.9  451.2     30.0
9    532.2  101.5     35.2  124.6     655.7  130.4    4.2     1583.9   722.1   85.5  237.1   56.3  482.9     30.5
10   551.5  105.7     36.2  129.8     683.3  135.6    4.4     1646.6   751.9   88.9  245.8   58.8  501.2     30.4

P   Interest   Tax   Pref  Risk     NI    D&A   Capex    WCI  OtherI  Borrow  Owner CF
1        7.0  30.9    1.2   0.0  146.1   42.3   267.4    3.3    -1.9    60.3     -20.1
2        9.8  35.5    1.2   0.0  161.5   69.0   267.3    9.7     3.0    56.2       6.6
3       12.5  41.8    0.6   0.0  184.0   94.6   268.0    9.2     3.5    49.6      47.5
4       14.8  49.5    0.0   0.0  211.2  120.8   257.9   15.9     4.1    41.8      95.9
5       16.8  58.9    0.0   0.0  243.1  145.6   245.6   15.9     4.6    32.1     154.6
6       18.3  69.6    0.0   0.0  278.3  167.4   232.0   14.5     5.2    22.4     216.5
7       19.3  81.0    0.0   0.0  313.9  185.5   248.7   12.8     5.6    21.7     254.0
8       20.4  90.5    0.0   0.0  340.3  204.4   266.1   10.5     6.0    20.8     282.9
9       21.3  96.9    0.0   0.0  364.6  219.9   284.3    8.1     6.3    21.0     306.8
10      22.3 100.6    0.0   0.0  378.3  234.9   303.6    6.2     6.6    21.7     318.5

P      NWC   Net plant     IP   Op assets   Op liab   Invested cap    Debt   Op equity
1     67.6       606.0    9.7       930.1     166.0          764.1   209.4       554.7
2     77.3       805.4   11.6      1170.8     195.7          975.1   265.6       709.5
3     86.5       980.8   13.1      1390.7     229.5         1161.2   315.1       846.1
4    102.4      1120.1   15.1      1574.6     256.2         1318.4   356.9       961.4
5    118.3      1222.3   17.6      1721.2     282.2         1439.0   389.1      1049.9
6    132.8      1289.3   20.4      1829.5     306.2         1523.3   411.5      1111.8
7    145.6      1354.9   23.6      1938.2     333.3         1604.9   433.2      1171.7
8    156.1      1419.2   27.1      2039.5     356.4         1683.1   454.0      1229.1
9    164.2      1486.3   30.7      2137.5     375.5         1762.0   475.0      1286.9
10   170.4      1558.1   34.2      2235.2     391.7         1843.5   496.7      1346.7
```

### B — Search Anchored

**$189.61 per share.** Search continues to fund the company. More interchangeable accelerator capacity raises the cost share of both hosted workloads and systems sold. Margin falls through period 5, then improves with lower overhead intensity and a more selective capacity build. Long-run Cloud revenue comes principally from hosted services and enterprise software.

```text
P   Search    YT   Network   Subs    Hosted    TPU   Bets    Revenue   COGS    S&M    R&D    G&A   EBIT   Margin%
1    287.7   51.4     29.5   63.5     147.7   21.7    1.5      603.0   261.0   40.4  100.4   24.0  177.1     29.4
2    320.3   58.0     29.2   71.8     196.4   28.2    1.7      705.7   325.1   45.9  118.9   28.2  187.6     26.6
3    352.7   64.4     29.2   79.7     243.6   33.8    1.9      805.3   387.8   50.7  134.3   31.9  200.5     24.9
4    382.2   70.6     29.5   86.8     287.4   38.9    2.0      897.4   445.4   54.7  146.6   35.2  215.4     24.0
5    409.3   76.2     29.9   93.8     327.6   43.6    2.2      982.7   496.3   58.0  158.4   37.9  232.0     23.6
6    435.1   81.5     30.5  100.1     362.4   47.7    2.4     1059.8   537.4   61.5  165.1   40.0  255.8     24.1
7    458.4   86.4     31.2  106.1     394.3   51.3    2.6     1130.3   570.4   64.4  169.0   42.5  284.0     25.1
8    478.8   90.7     32.0  111.4     421.1   54.3    2.7     1191.0   598.6   66.7  172.6   43.6  309.4     26.0
9    496.6   94.6     32.8  116.3     441.3   56.7    2.9     1241.2   622.1   68.3  176.9   45.5  328.4     26.5
10   512.6   98.2     33.8  120.8     457.2   58.6    3.0     1284.1   644.9   70.6  182.1   47.2  339.3     26.4

P   Interest   Tax   Pref  Risk     NI    D&A   Capex    WCI  OtherI  Borrow  Owner CF
1        7.3  29.5    1.2   0.0  139.1   42.3   256.4    0.0    -2.2    56.4     -16.4
2       10.1  31.8    1.2   0.4  144.1   69.0   239.2    5.3     2.5    47.4      13.5
3       12.4  34.7    0.6   0.6  152.2   93.8   223.9    3.2     2.8    36.2      52.4
4       14.2  38.2    0.0   0.4  162.6  116.9   201.9    7.8     3.1    25.5      92.2
5       15.4  42.2    0.0   0.0  174.4  136.9   177.9    7.3     3.4    13.7     136.5
6       16.1  47.9    0.0   0.0  191.8  151.1   160.0    6.5     3.7     5.1     177.7
7       16.3  54.9    0.0   0.0  212.8  158.8   176.5    5.9     4.0     7.3     192.6
8       16.7  61.5    0.0   0.0  231.2  168.2   193.9    5.0     4.2     9.3     205.6
9       17.2  65.4    0.0   0.0  245.9  175.9   211.3    4.2     4.3    11.7     213.6
10      17.7  67.5    0.0   0.0  254.1  185.4   231.0    3.5     4.5    14.3     214.7

P      NWC   Net plant     IP   Op assets   Op liab   Invested cap    Debt   Op equity
1     64.4       595.0    9.4       911.4     161.7          749.6   205.5       544.1
2     69.7       766.4   10.7      1110.8     183.1          927.7   252.9       674.7
3     73.0       898.3   11.7      1269.5     205.8         1063.8   289.2       774.6
4     80.8       985.2   12.9      1380.2     220.4         1159.7   314.7       845.0
5     88.1      1028.1   14.4      1444.7     233.3         1211.3   328.4       882.9
6     94.6      1039.1   16.0      1476.2     245.7         1230.5   333.5       896.9
7    100.5      1058.7   18.0      1520.9     262.9         1258.0   340.9       917.2
8    105.5      1086.4   20.2      1571.2     278.3         1292.9   350.2       942.7
9    109.7      1123.8   22.5      1628.4     291.6         1336.8   361.9       975.0
10   113.2      1171.7   24.7      1694.2     303.8         1390.4   376.1      1014.3
```

### C — Compute Reanchoring

**$160.38 per share.** Lost Search volume and yield cut operating profit in periods 2–3 while Cloud carries infrastructure and inventory costs. The margin trough comes in period 5. Third-party distribution and independent hosted demand then spread the infrastructure and research cost over more paying workloads. Cloud grows faster than in A because more capacity goes to customers as Alphabet’s own Search demand weakens. Consolidated returns remain lower because of the lost advertising economics.

```text
P   Search    YT   Network   Subs    Hosted    TPU   Bets    Revenue   COGS    S&M    R&D    G&A   EBIT   Margin%
1    275.8   51.2     28.8   63.4     153.2   24.1    1.5      598.1   260.0   40.7  102.9   25.0  169.5     28.3
2    279.9   57.8     27.5   71.6     219.1   38.6    1.7      696.4   325.7   48.1  124.2   29.9  168.5     24.2
3    267.6   64.2     26.2   79.2     295.8   56.0    2.0      791.0   393.3   55.4  145.9   34.6  161.8     20.5
4    252.7   70.3     25.3   86.1     377.2   75.0    2.2      888.8   457.5   62.2  164.5   38.5  166.1     18.7
5    242.6   75.9     24.7   92.5     459.0   94.2    2.5      991.5   518.4   67.4  180.4   42.3  182.9     18.5
6    238.7   81.1     24.5   98.6     538.4  111.2    2.7     1095.3   570.1   72.3  192.7   45.9  214.3     19.6
7    239.4   85.7     24.5  104.3     611.1  125.9    3.0     1194.0   614.7   75.2  204.3   48.9  250.9     21.0
8    243.8   90.0     24.8  109.8     670.4  137.1    3.2     1279.0   653.5   76.7  213.4   51.2  284.1     22.2
9    250.6   94.0     25.3  114.7     712.0  145.1    3.4     1345.1   682.6   79.4  218.9   52.7  311.6     23.2
10   259.0   97.7     26.1  119.3     740.5  150.7    3.5     1396.7   708.5   81.0  223.6   54.8  328.8     23.5

P   Interest   Tax   Pref  Risk     NI    D&A   Capex    WCI  OtherI  Borrow  Owner CF
1        7.9  28.0    1.2   0.0  132.3   42.3   263.7    8.9    -1.7    60.9     -35.4
2       11.1  28.2    1.2   1.0  127.0   68.0   250.0    9.5     3.1    51.8     -15.8
3       13.9  27.3    0.6   2.0  118.1   93.9   247.6    8.8     3.6    44.2      -3.8
4       16.2  28.5    0.0   1.0  120.4  117.9   237.3   15.7     4.0    37.0      18.3
5       18.2  32.1    0.0   0.0  132.6  141.4   226.1   16.1     4.5    28.0      55.5
6       19.7  38.9    0.0   0.0  155.7  162.2   212.5   15.2     4.9    18.8     104.0
7       20.7  47.2    0.0   0.0  183.0  177.9   225.0   13.7     5.4    17.6     134.4
8       21.6  55.1    0.0   0.0  207.4  194.0   238.7   11.2     5.8    16.4     162.2
9       22.5  60.7    0.0   0.0  228.4  206.6   252.2    8.4     6.1    16.0     184.3
10      23.3  64.2    0.0   0.0  241.3  218.5   266.2    6.3     6.3    16.1     197.1

P      NWC   Net plant     IP   Op assets   Op liab   Invested cap    Debt   Op equity
1     73.2       602.3   10.0       928.5     162.1          766.3   210.0       556.4
2     82.7       785.5   12.0      1144.9     184.0          960.9   261.8       699.2
3     91.5       941.2   13.5      1335.8     208.8         1127.0   306.0       821.0
4    107.2      1062.7   15.4      1493.0     226.8         1266.1   343.0       923.1
5    123.3      1149.5   17.7      1617.1     245.8         1371.3   371.0      1000.3
6    138.5      1202.3   20.2      1706.3     264.5         1441.7   389.8      1052.0
7    152.2      1251.7   23.2      1794.9     286.9         1508.0   407.4      1100.6
8    163.4      1298.9   26.5      1876.2     306.7         1569.6   423.8      1145.7
9    171.8      1347.2   29.8      1952.2     322.6         1629.6   439.8      1189.8
10   178.2      1397.8   33.1      2025.6     335.7         1689.9   455.8      1234.1
```

### D — Dual Erosion

**$64.01 per share.** Search demand shifts away, and competing compute capacity forces weaker terms. Commitments and depreciation keep costs high after revenue slows, taking margin to 6.5% in period 5. In periods 5–8, Alphabet consumes part of its installed asset base and repays some financing. Lower serving costs, smaller overhead and retained YouTube and enterprise demand support the later recovery. Replacement capex resumes before the terminal period.

```text
P   Search    YT   Network   Subs    Hosted    TPU   Bets    Revenue   COGS    S&M    R&D    G&A   EBIT   Margin%
1    265.4   50.8     28.7   62.7     141.7   19.9    1.4      570.5   258.1   39.9  101.3   24.6  146.6     25.7
2    257.0   56.6     26.8   69.7     178.5   23.1    1.4      613.1   313.4   43.5  113.6   28.6  113.8     18.6
3    235.0   61.9     25.0   75.9     205.3   24.7    1.5      629.3   356.6   45.3  120.8   30.8   75.8     12.1
4    214.6   66.7     23.8   81.6     221.7   25.1    1.6      635.1   386.3   46.4  122.4   30.3   49.7      7.8
5    200.4   71.3     22.9   87.0     232.8   24.8    1.7      640.8   401.7   46.1  121.1   30.4   41.5      6.5
6    192.6   75.7     22.4   91.9     242.6   24.8    1.8      651.7   408.0   45.6  118.1   29.6   50.4      7.7
7    190.3   79.8     22.2   96.4     251.8   25.1    1.9      667.5   409.2   45.4  115.0   28.8   69.1     10.3
8    191.8   83.5     22.4  100.6     260.6   25.7    2.0      686.5   410.7   44.6  112.4   28.7   90.2     13.1
9    195.7   86.7     22.8  104.5     268.9   26.4    2.0      707.1   414.1   44.5  111.4   28.7  108.2     15.3
10   200.6   89.7     23.4  108.2     276.7   27.1    2.1      727.7   420.1   45.1  112.2   29.5  120.8     16.6

P   Interest   Tax   Pref  Risk     NI    D&A   Capex    WCI  OtherI  Borrow  Owner CF
1        9.1  23.8    1.2   0.0  112.5   43.4   244.6    7.1    -2.9    54.7     -38.1
2       12.4  18.1    1.2   2.0   80.1   71.6   196.2    3.9     1.5    34.6     -15.3
3       14.5  11.2    0.6   5.0   44.4   92.3   154.8    0.6     1.6    17.2      -3.0
4       15.6   6.5    0.0   5.0   22.6  107.4   120.7    0.9     1.6     4.2      11.1
5       15.8   5.0    0.0   3.0   17.7  118.8    97.4    0.5     1.6    -5.1      31.8
6       15.5   7.0    0.0   1.0   26.9  121.9    86.0    1.1     1.6    -8.8      51.2
7       15.0  11.1    0.0   0.0   43.0  119.9    98.3    1.7     1.7    -4.9      56.4
8       14.7  15.8    0.0   0.0   59.6  118.0   110.5    2.1     1.7    -1.0      62.3
9       14.6  19.7    0.0   0.0   74.0  117.5   123.1    2.2     1.8     2.5      67.0
10      14.8  22.3    0.0   0.0   83.7  118.7   136.3    2.2     1.8     5.8      67.8

P      NWC   Net plant     IP   Op assets   Op liab   Invested cap    Debt   Op equity
1     71.4       582.1    8.7       896.5     153.5          743.0   203.8       539.2
2     75.3       707.8    9.1      1027.6     154.6          873.0   238.4       634.6
3     75.9       772.0    9.0      1089.8     152.1          937.7   255.6       682.1
4     76.8       786.9    8.9      1100.5     147.1          953.4   259.8       693.6
5     77.3       767.1    8.9      1078.2     144.0          934.1   254.7       679.5
6     78.4       732.7    9.1      1045.0     144.1          901.0   245.8       655.1
7     80.1       712.3    9.5      1032.1     149.3          882.7   241.0       641.8
8     82.2       706.0   10.1      1034.2     155.2          879.0   240.0       639.0
9     84.4       712.6   10.8      1050.0     161.4          888.5   242.5       646.0
10    86.6       731.3   11.5      1078.0     167.8          910.2   248.3       661.9
```

### E — Mandated Separation

**$168.72 per share.** The model separates a material publisher stack in period 3. The loss of Network revenue and the transition costs compound early Cloud margin pressure. Later margins recover as transition costs expire and the retained businesses spread shared costs over more revenue. First-party Search continues with higher traffic acquisition costs than in B.

```text
P   Search    YT   Network   Subs    Hosted    TPU   Bets    Revenue   COGS    S&M    R&D    G&A   EBIT   Margin%
1    285.0   51.4     29.1   63.3     146.8   21.5    1.5      598.6   260.2   40.1  100.5   24.4  173.3     29.0
2    313.5   58.1     28.2   71.2     193.7   27.7    1.7      694.1   323.2   45.8  118.9   30.2  176.1     25.4
3    338.7   64.4     17.7   78.7     239.2   33.1    1.8      773.7   377.9   49.5  131.8   36.9  177.4     22.9
4    361.0   70.4     17.3   85.7     281.6   38.0    2.0      856.1   433.8   53.1  144.9   38.3  185.9     21.7
5    382.6   76.1     17.1   92.4     321.0   42.6    2.2      934.1   480.5   57.0  154.8   40.0  201.8     21.6
6    403.5   81.5     17.1   98.7     355.4   46.5    2.4     1005.1   519.9   59.3  161.1   41.1  223.7     22.3
7    423.1   86.6     17.3  104.6     385.6   49.9    2.6     1069.6   549.4   62.0  165.6   42.6  249.9     23.4
8    441.0   91.2     17.6  110.0     411.4   52.7    2.7     1126.7   576.8   64.2  169.2   43.7  272.7     24.2
9    457.1   95.3     18.1  115.1     430.7   55.0    2.9     1174.1   599.6   65.8  171.3   44.4  293.0     25.0
10   471.3   98.8     18.7  119.7     446.2   56.9    3.0     1214.5   619.6   66.8  174.8   46.1  307.3     25.3

P   Interest   Tax   Pref  Risk     NI    D&A   Capex    WCI  OtherI  Borrow  Owner CF
1        7.5  28.8    1.2   0.0  135.9   42.3   254.6    1.0    -2.1    56.2     -19.1
2       10.3  29.7    1.2   0.4  134.5   69.4   236.0    5.3     2.6    46.5       6.4
3       12.6  30.4    0.6   0.6  133.3   94.0   216.6    2.6    -5.1    32.0      45.1
4       14.2  32.6    0.0   0.4  138.7  116.6   193.5    7.5     3.2    23.3      74.5
5       15.4  36.3    0.0   0.0  150.1  134.5   170.9    7.1     3.5    12.5     115.6
6       16.0  41.5    0.0   0.0  166.2  147.9   153.8    6.3     3.7     4.2     154.5
7       16.2  47.9    0.0   0.0  185.8  155.0   169.7    5.7     4.0     6.5     168.0
8       16.5  53.8    0.0   0.0  202.4  163.7   186.6    5.0     4.2     8.5     178.9
9       16.9  58.0    0.0   0.0  218.1  171.9   204.7    4.1     4.3    11.0     187.8
10      17.5  60.9    0.0   0.0  229.0  179.9   223.9    3.5     4.5    13.8     190.8

P      NWC   Net plant     IP   Op assets   Op liab   Invested cap    Debt   Op equity
1     65.4       593.2    9.5       909.5     160.6          748.9   205.3       543.6
2     70.7       761.0   10.9      1103.4     180.0          923.5   251.8       671.6
3     73.4       881.6   11.9      1244.9     197.3         1047.6   283.8       763.8
4     80.8       960.4   13.1      1344.9     209.7         1135.2   307.1       828.1
5     87.9       998.8   14.6      1403.4     221.3         1182.1   319.6       862.5
6     94.2      1006.8   16.2      1430.6     232.5         1198.0   323.8       874.2
7     99.9      1023.5   18.2      1470.7     248.4         1222.4   330.3       892.1
8    104.9      1048.3   20.4      1517.3     262.9         1254.4   338.8       915.5
9    109.0      1083.2   22.6      1571.3     275.7         1295.6   349.8       945.8
10   112.5      1129.5   24.9      1634.9     287.2         1347.7   363.7       984.0
```

### F — Distressed Restructuring

**$0.00 per share after the floor.** The conditional middle case assumes a parent creditor event at the end of period 3 and a sale or wind-down under pressure. All interim cash is available to meet claims. The portfolio realizations below are after estimated taxes and execution discounts. The recovery includes assets and claims that appear in the going-concern excess-assets bridge, so the bridge does not enter F a second time.

| Recovery at event | Inputs | Amount |
|---|---|---:|
| Remaining liquid assets | Judgment after cash depletion and restricted funds | 90.00 |
| Listed and private securities | 65% of 90.384 listed plus 27% of 145.230 private, including the November investment | 97.96 |
| Receivables and inventory | 70% of 72.784 and 33% of 13.308 | 55.34 |
| Plant and other operating assets | 32% of 500 plant at event plus 35 for other assets and operating IP | 195.00 |
| **Total recoveries** | | **438.30** |
| Financing and current trade claims | 200 debt and 73.422 ordinary trade liabilities | (273.42) |
| Leases, outstanding legal/tax/broker claims | 55 lease wind-down and 31.615 legacy claims | (86.62) |
| Incremental claims and costs | 90 supply-contract damages, 30 net third-party support, 12 administration and 6.9 minority claims | (138.90) |
| **Unfloored residual at event** | | **(60.63)** |
| **Unfloored valuation-date residual** | Discounted three years at 9.34% | **(46.39)** |

The raw present value is **−$3.72 per share**. Recoveries would need another $60.63 billion at the event before common receives value under these claims. An orderly sale of an intact Search or YouTube franchise could clear that threshold. The middle case instead assumes the same commercial and funding deterioration that triggers the restructuring impairs such a sale. The specific claims and asset discounts are judgments. The lease, supply and third-party support rows represent different obligations after mitigation, with no addition of their full disclosed maxima. [Alphabet, Q3 2026 Form 10-Q, balance sheet and Notes 3–6 and 10](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [CoreWeave, Q3 2026 Form 10-Q, debt-service and contractual funding risks](https://www.sec.gov/Archives/edgar/data/1769628/000176962826000465/crwv-20260930.htm)

### Terminal and equity calculations

The period-11 reinvestment requirement is `g/R × NOPAT`. D&A and operating working-capital ratios carry forward from period 10. Gross terminal capex reconciles D&A, working-capital investment and recurring purchases of IP to the required net investment. Interest uses period-10 closing debt. The Gordon calculation thereafter grows the resulting owner cash flow at `g`, which treats its financing-cost share as steady. Period-10 revenue growth is within 0.6 percentage points of `g` in every case.

| ID | `g` | P11 revenue | P11 EBIT | P11 NOPAT | P11 interest | P11 NI | P11 D&A | P11 capex | P11 WCI | P11 other reinv. | P11 net inv. | P11 borrowing | P11 owner CF |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| A | 3.50% | 1,704.23 | 518.75 | 409.81 | 23.35 | 391.37 | 243.16 | 314.75 | 5.96 | 6.82 | 84.37 | 22.46 | 329.46 |
| B | 3.00% | 1,322.64 | 349.50 | 276.10 | 18.43 | 261.54 | 191.00 | 238.19 | 3.40 | 4.63 | 55.22 | 14.70 | 221.02 |
| C | 3.25% | 1,442.13 | 339.48 | 268.19 | 24.16 | 249.11 | 225.63 | 275.61 | 5.79 | 6.49 | 62.26 | 16.57 | 203.42 |
| D | 2.50% | 745.91 | 123.78 | 97.78 | 15.15 | 85.82 | 121.62 | 139.82 | 2.17 | 1.86 | 22.22 | 5.92 | 69.51 |
| E | 3.00% | 1,250.96 | 316.53 | 250.06 | 18.18 | 235.69 | 185.31 | 230.89 | 3.37 | 4.63 | 53.58 | 14.26 | 196.37 |

| ID | PV of P1–P10 owner CF | Terminal value at P10 | PV of terminal | Net excess assets | Unfloored equity | Floored equity |
|---|---:|---:|---:|---:|---:|---:|
| A | 858.47 | 5,641.36 | 2,309.90 | 254.59 | 3,422.95 | 3,422.95 |
| B | 679.52 | 3,486.18 | 1,427.44 | 254.59 | 2,361.55 | 2,361.55 |
| C | 375.25 | 3,340.24 | 1,367.69 | 254.59 | 1,997.53 | 1,997.53 |
| D | 126.53 | 1,016.24 | 416.11 | 254.59 | 797.23 | 797.23 |
| E | 578.60 | 3,097.40 | 1,268.25 | 254.59 | 2,101.44 | 2,101.44 |
| F | 0.00 | — | — | Included in recovery | (46.39) | 0.00 |

## Material assumptions and evidence

### Opening balance sheet and common claims

- **Cash through November, A–E.** September cash and debt securities were **$174.714 billion** sourced. The October–November estimate adds **$34.000 billion** of operating cash and **$12.089 billion** in net parent debt proceeds. It deducts **$45.365 billion** cash capex, **$3.000 billion** award-related cash withholding, **$0.800 billion** finance-lease principal, **$10.000 billion** for the completed Anthropic placement and **$0.301 billion** of preferred dividends. November cash and debt securities are therefore **$161.337 billion** estimated. The stub uses two thirds of the modeled Q4 operating cash flow of $51.0 billion and cash capex of $68.047 billion. The operating cash estimate starts from Q3’s $42.3 billion, compares against a $5.2 billion prior-case fine payment, and allows for holiday cash generation and continued TPU inventory needs. The closing EUR and CAD debt uses the November 30 ECB rates and the confirmed $1.5 billion energy loan, less estimated $0.15 billion issuance costs. I left the priced Asian offerings and unknown post-September ATM activity outside the bridge. The $5 billion signed Waymo loan is assumed drawn, with its proceeds restricted to subsidiary operations. The declared December common dividend is part of post-valuation owner cash. [Alphabet, Q3 2026 Form 10-Q, cash flow statement and Notes 4, 6 and 11](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Alphabet, November 5 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652044/000119312526449835/d174184d8k.htm), [Alphabet, November 24 Form 8-K, Item 8.01](https://www.sec.gov/Archives/edgar/data/1652044/000119312526475973/d91615d8k.htm), [Cleary Gottlieb, November municipal energy prepay, closing terms](https://www.clearygottlieb.com/news-and-insights/news-listing/alphabet-in-1-5-billion-municipal-energy-prepay-transaction-nov-2026), [ECB, November 30 reference rates](https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html), [Anthropic, November Form 8-K, Item 3.02](https://www.sec.gov/Archives/edgar/data/2130357/000162828026075973/ant-20261119.htm)
- **Net excess assets, A–E.** Deduct **$25 billion** of minimum parent operating liquidity from the $161.337 billion, roughly a month of trailing cash operating costs. Add **$82.864 billion** of listed equity and **$97.900 billion** of private investments. The listed-equity figure uses the September $90.384 billion carrying amount less a 10% availability discount on the restricted $75.2 billion SpaceX holding. The private figure applies a 35% discount to the September $135.230 billion portfolio and includes the new $10 billion Anthropic investment at cost. Deduct **$24.000 billion** estimated securities taxes, **$13.807 billion** accrued fines, **$13.922 billion** income-tax claims, **$3.886 billion** unsettled broker trades and **$6.900 billion** as an opening minority-interest proxy. The investment marks, tax bases, minority economic value and November cash balance remain unverified at the valuation date. Portfolio income and gains are excluded from forecast earnings. The remaining committed equity funding is treated as an exchange for assets of equivalent value in the middle case, with downside included in the case-specific risk allowances. [Alphabet, Q3 2026 Form 10-Q, balance sheet, Notes 3, 5 and 7 and Item 2 commitments](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Anthropic, November final prospectus, concurrent private placement and Google NPA](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm)
- **Financing classification and opening operating capital, A–E.** September financing debt is **$126.118 billion** carrying debt plus **$3.705 billion** finance leases. Invested capital is September equity **$677.549 billion**, plus financing debt, less financial assets of **$400.328 billion**, plus **$25 billion** operating cash and **$55.615 billion** of separately valued tax, legal and broker claims. This gives **$487.659 billion** and fixes `L` from the latest balance sheet. November opening operating capital is **$540.441 billion**, comprising **$64.378 billion** operating NWC, **$379.604 billion** net plant after capex creditors, **$8.568 billion** net intangibles and **$87.891 billion** of other operating capital net of operating lease liabilities. Opening debt is **$149.112 billion** and operating equity **$391.329 billion**. Operating leases and ordinary supplier, deferred revenue, customer and employee accruals are operating. Future operating lease cash costs enter expenses, and the matched right-of-use asset and liability roll as revenue grows. Finance-leased equipment enters capex at its cash equivalent. Capex creditors offset plant for investment math. Uncommenced leases and supply commitments enter as equipment, power, inventory or lease costs as incurred. Contingent support enters cash risk only to the extent assumed payable net of recoveries. No separate material pension financing is modeled. [Alphabet, Q3 2026 Form 10-Q, balance sheet and Notes 3–7 and 10](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)
- **Share count and preferred, A–F.** The fixed denominator is Research’s **12.406 billion** diluted common proxy plus **49.0105 million** gross shares at the midpoint of its preferred conversion range. It includes the economic equivalents of all classes. I use gross conversion because the capped-call offset depends on prices and settlement terms. Preferred dividends charged are **$1.203125 billion** in each of periods 1 and 2 and **$0.6015625 billion** in period 3 through May 2029. The conversion requires no principal cash outlay. Net income in the schedules includes those dividends, with minority interests charged once in the opening bridge. No further common share issuance funds operating shortfalls. [Alphabet, Q3 2026 Form 10-Q, cover and Notes 7 and 11–13](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)
- **Borrowing, A–E.** Net financing is `L × (capex − D&A + WCI + OtherI)`. Negative net investment repays debt. Existing obligations are refinanced and interest is charged on opening debt at **4.7%, 4.9%, 5.3%, 6.1% and 5.0%** for A–E. These are blended cash borrowing-cost judgments anchored to the long-dated issuance coupons, older securities and finance leases. Absorption of more than $50 billion of financing in P1 is a material assumption. The issuer closed $25 billion of USD notes in August 2026 and had issued $80.8 billion of USD and foreign unsecured notes through September, providing evidence of access while leaving future capacity conditional on operating performance. Owners supply any remaining shortfall at `r`. The no-new-borrowing test leaves opening debt outstanding and refinanced. [Alphabet, August 10 Form 8-K, Item 8.01, U.S. note coupons and maturities](https://www.sec.gov/Archives/edgar/data/1652044/000119312526342390/d171253d8k.htm), [Alphabet, Q3 2026 Form 10-Q, Notes 4 and 6](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm)

### Forecast drivers and economics

- **First-period revenue and capex, A–E.** Q4 2026 revenue is estimated at **$148.130 billion**, built from Search **71.5**, YouTube ads **13.0**, Network **8.0**, subscriptions/platforms/devices **16.2**, hosted Cloud **32.0**, TPU systems **7.0** and Other Bets **0.43**. Adding filed nine-month revenue gives **$505.399 billion** FY2026. The nine-month Cloud split is an estimated **$70.900 billion hosted** and **$4.605 billion systems**. Q4 Search and YouTube rise from Q3 with holiday volume. Cloud rises from Q3’s **$30.709 billion** to **$39.0 billion**, including a larger system delivery quarter, consistent with management’s stated ramp. P1 includes a third of each Q4 estimate plus January–November FY2027, with December’s share estimated from FY2025 seasonality by line. TPU systems and Other Bets use one twelfth for the omitted December. Forecast revenue hedges are zero. Q4 cash capex uses the **$200 billion** annual guidance midpoint less **$131.953 billion** already spent. FY2027 cash capex is **$260/248/255/235/246 billion** for A–E, an increase of 17.5–30% on the FY2026 midpoint. Management guided to a significant increase without specifying a FY2027 amount. P1 includes $4.5 billion of Q4 and $7/7/8/7/7 billion of FY2027 finance-equipment capex on the same time split, with a 0.6% adjustment to cash capex for capitalized interest already charged in financing expense. [Alphabet, Q3 2026 Form 10-Q, Item 2 revenue and capex](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Alphabet, FY2025 Form 10-K, revenue by type](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), [Alphabet, Q3 2026 earnings call, CFO outlook and TPU Q&A](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/)
- **Revenue trajectory, A–E.** Search multiplies changes in commercial volume and realized yield. YouTube growth reflects viewership, ad load and yield. Network reflects publisher demand, impressions and take rates. Consumer subscriptions, Play and devices use a blended growth path for paying users, fees and device mix. Hosted Cloud growth represents underlying capacity delivered, usage and price, and TPU sales represent systems delivered and price. The disclosure supports the consolidated starting point and direction of these drivers. It leaves independent unit growth and price in most lines undisclosed. A and C retain faster capacity uptake through periods 2–6, with lower growth as the available market matures. B and E sell systems into a competitive market and slow capacity expansion. D experiences a steeper Search volume and yield loss from periods 2–6 and a slower ramp in workloads after commitments already under construction. The growth inputs below are judgments. Oracle and Anthropic support the existence of independent demand and different delivery channels. AWS and NVIDIA support the availability of competing supply. [Alphabet, Q3 2026 Form 10-Q, Note 2 and advertising monetization metrics](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Anthropic, November final prospectus, compute commitments](https://www.sec.gov/Archives/edgar/data/2130357/000162828026074944/anthropicpbc-424b4.htm), [Oracle, October TPU infrastructure announcement](https://www.oracle.com/uk/news/announcement/ai-world-oracle-brings-google-tpus-to-oracle-cloud-infrastructure-2026-10-27/), [Amazon, Q3 2026 results, AWS Trainium](https://www.sec.gov/Archives/edgar/data/1018724/000101872426000038/amzn-20260930xex991.htm), [NVIDIA, FY2027 Q3 results, Data Center deployments](https://investor.nvidia.com/news/press-release-details/2026/NVIDIA-Announces-Financial-Results-for-Third-Quarter-Fiscal-2027/)

| ID | FY2027 Search volume / yield | FY2027 YouTube / Network / subscriptions growth | FY2027 hosted / TPU growth | P2–P6 gross capex as % of revenue | P10 revenue growth |
|---|---:|---:|---:|---|---:|
| A | 10.5% / 3.5% | 16.5% / −0.5% / 16.0% | 53.0% / 100% | 36.0 / 30.5 / 25.3 / 21.2 / 18.0 | 3.96% |
| B | 9.0% / 3.3% | 15.0% / −1.0% / 15.0% | 48.0% / 82% | 33.9 / 27.8 / 22.5 / 18.1 / 15.1 | 3.46% |
| C | 5.2% / 2.2% | 14.5% / −3.5% / 14.8% | 54.0% / 105% | 35.9 / 31.3 / 26.7 / 22.8 / 19.4 | 3.84% |
| D | 2.8% / 0.3% | 13.5% / −4.2% / 13.5% | 41.5% / 65% | 32.0 / 24.6 / 19.0 / 15.2 / 13.2 | 2.92% |
| E | 8.1% / 3.1% | 15.1% / −2.5% / 14.6% | 47.0% / 80% | 34.0 / 28.0 / 22.6 / 18.3 / 15.3 | 3.44% |

- **Cost structure, A–E.** FY2025 gross margin was **59.65%** and Q3 2026 gross margin was **59.70%**, derived from filed revenue and cost of revenue. The model builds gross profit from TAC, content and device costs, hosting and hardware costs, and 72% of D&A. The Q3 TAC calibration uses about **18% of Search** and **68% of Network**, consistent with the filed combined **$16.366 billion** and higher Network TAC. Network TAC stays at 68%. End-state Search TAC is **17.0/18.0/22.0/23.5/19.0%** for A–E, reflecting relative ability to keep distribution economics. Direct Search cost excluding TAC and D&A ends at **10.2/12.0/15.8/16.5/12.5%**. YouTube ads, Network and subscriptions/device direct cost proxies are **49/5/50%** of their respective revenue, exclusive of TAC and D&A. Hosted direct costs move from **32.5–36.1%** in P1 to **28.5/37.7/30.0/41.3/37.9%** in P10. TPU direct costs move from **73.5–77.5%** to **68.0/85.8/68.0/88.0/85.8%**. Sales and admin scale with revenue. R&D carries shared AI and explicit Other Bets expense. The remaining 28% of D&A is allocated to R&D and admin. SBC stays in these budgets, with a memorandum share of **6.7%** of revenue fading to **5.8%**. Peer disclosures support the mechanisms of cloud mix, utilization and competitive costs. Alphabet’s own depreciation, compensation, TAC and cost history anchor the margins. [Alphabet, FY2025 Form 10-K, Item 7 and Note 13](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), [Alphabet, Q3 2026 Form 10-Q, income statement and Item 2 costs](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Alphabet, Q3 call, CFO and TPU Q&A](https://abc.xyz/investor/events/event-details/2026/2026-Q3-Earnings-Call-2026-Ujou16CTw9/), [Microsoft, FY2027 Q1 call, cloud efficiency and mix](https://www.microsoft.com/en-us/investor/events/fy-2027/earnings-fy-2027-q1)
- **Reinvestment and balance-sheet roll, A–E.** D&A starts near **$42–43 billion** in P1. Tangible depreciation scales from **10.8–11.1%** of opening net plant to **15.6–16.5%**, reflecting the lag from construction to service and the shorter lives of accelerator assets. Intangible amortization begins with the filed Wiz-era schedule and adds amortization as recurring IP investment builds. Recurring acquired IP is **0.40/0.35/0.45/0.25/0.37%** of revenue. Working capital uses **14.6–15.5%** of revenue for receivables, **3.2–3.7%** for other ordinary current assets and an inventory model of **$2.8 billion plus 4% of subscriptions/platforms/devices revenue plus 38–52% of annual TPU systems sales**, by case. Ordinary operating current liabilities start at **15.2%** of revenue and reach **15.8–16.9%** by P3. Operating cash scales at **5% of sales** plus the ring-fenced Waymo funding. Capital payables are modeled at **18% of annual capex**, with an offset in gross plant. The annual working-capital cash flow is the change in the operating balance. P7–P10 phase gross capex toward the terminal reinvestment rule while preserving replacement spending. The resulting end-state capex is **18.44/17.99/19.06/18.73/18.44%** of sales and D&A is **14.27/14.44/15.65/16.31/14.81%**. This represents a more capital-intensive Alphabet than FY2025, when cash capex was $91.447 billion and PP&E depreciation was $21.136 billion on $402.836 billion revenue. [Alphabet, Q3 2026 Form 10-Q, cash flows and Notes 4, 7–9](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Alphabet, FY2025 Form 10-K, cash flows and Note 1 useful lives](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), [Oracle, FY2027 Q1 Form 10-Q, Note 6 and infrastructure capex](https://www.sec.gov/Archives/edgar/data/1341439/000119312526389274/orcl-20260831.htm)
- **Tax, A–E.** The cash-equivalent tax rate on normalized profit after interest rises from **17.5% in P1 to 21.0% in P8–P11**, by half a point per year. A further **$0.25/$0.15/$0.10 billion** of legacy credit use is allowed in P1–P3. FY2025 reported effective tax was about **16.8%** and cash tax was **$21.526 billion**, or about **13.6%** of reported pretax profit. The 9M26 effective rate was **19.0%** and included securities marks and integration effects. Immediate domestic R&D expensing and accelerated eligible depreciation support an early cash benefit. The long-run rate uses the **21%** U.S. federal benchmark as a blended judgment for domestic and foreign income. FY2025 disclosed significant federal, state and foreign losses and R&D credits with jurisdictional limitations and valuation allowances. I give no incremental value to those losses and state credits beyond the small modeled utilization allowance. The projected income statement uses cash-equivalent tax without constructing a new deferred-tax schedule. [Alphabet, FY2025 Form 10-K, Note 14, statutory reconciliation, carryforwards and cash paid](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), [Alphabet, Q3 2026 Form 10-Q, Note 14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [26 U.S.C. § 174A, domestic research expensing](https://uscode.house.gov/us/usc/119-136/t26/s174A/)
- **Other Bets, contract exposure and separation.** A–E assume GFiber closes in P1, with the filed **$1.5 billion** cash plus a **$1.6 billion** value for the **$2.0 billion** note and **$1.25 billion** for the residual interest. The **$4.35 billion** equivalent proceeds enter OtherI, and **$7.1 billion** of held-for-sale operating assets leaves the balance. Closing and those claim values are assumptions. Other Bets continues to incur losses, with estimated direct operating expense outside COGS falling from **$9.3–9.8 billion** in P1 to **$3.7–6.6 billion** in P10. The separate after-tax contract-risk allowances total **$0/1.4/4.0/16.0/1.4 billion** for A–E. These model realized cash costs beyond the opening liabilities. E also removes **35%** of otherwise projected Network revenue in P3, transfers **$4 billion** net operating book value, and incurs transition expense of **$1/3/2/1 billion** in P2–P5. The **$8 billion** net proceeds estimate is checked against roughly $3.1 billion of standalone net revenue, 24% operating margin, 21% tax and 2% durable growth at `r`; actual legal perimeter, proceeds and timing are unknown. The Magnite–SpotX transaction establishes that comparable publisher-side technology can be sold as a distinct operation. [Alphabet, Q3 2026 Form 10-Q, Note 8, GFiber, Note 10 and Item 2](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000084/goog-20260930.htm), [Waymo, February 2026 funding and ride activity](https://waymo.com/blog/2026/02/waymo-raises-usd16-billion-investment-round/), [TeraWulf, November 4 Form 8-K, credit support terms](https://www.sec.gov/Archives/edgar/data/1083301/000162828026069810/wulf-20261104.htm), [European Commission, AT.40670, remedy discussion](https://ec.europa.eu/commission/presscorner/api/files/document/print/es/ip_25_1992/IP_25_1992_EN.pdf), [Magnite, SpotX acquisition, Form 8-K Exhibit 99.3](https://www.sec.gov/Archives/edgar/data/1595974/000159597421000048/exhibit993proformaspotxacq.htm)

### Terminal discipline

**The discount rate is 9.34%.** Alphabet’s derived book ROIC was **44.55% in FY2025** and **39.50% trailing** using EBIT at a 21% reference tax rate and average operating invested capital. The FY calculation uses invested capital of **$253.665 billion** and **$325.618 billion** at the two year-ends. The trailing calculation uses **$307.152 billion** at September 2025 and **$487.659 billion** at September 2026. These historical returns are approximate because the operating-cash and securities-tax allocations require judgment, and expensed internal R&D stays outside book capital. The new-capital returns below are materially lower than those historical returns. The Fed’s September longer-run medians were 2% real GDP growth and 2% PCE inflation. The model’s 2.50–3.50% nominal growth rates allow for mature markets and, in D, a lasting loss of commercial advantage. [Alphabet, FY2025 Form 10-K, balance sheets, income statement and Notes 4, 6, 7 and 14](https://www.sec.gov/Archives/edgar/data/1652044/000165204426000018/goog-20251231.htm), [Alphabet, Q3 2025 Form 10-Q, balance sheet and Notes 4, 6 and 7](https://www.sec.gov/Archives/edgar/data/1652044/000165204425000091/goog-20250930.htm), [Federal Reserve, September 2026 projections, Figure 1 longer-run columns](https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20260916.htm)

## Persistence

Benchmarks below are Damodaran’s January 2026 U.S. sector after-tax ROIC adjusted for leases and R&D. They establish that comparable activities earn returns above the hurdle. The modeled marginal returns allow for Alphabet’s larger, more capital-intensive mix. In D the premium rests on YouTube and embedded enterprise workloads, including about **$90 billion of YouTube ad revenue** in P10 before subscriptions. Their scale supports a modest premium. [Aswath Damodaran, Return on Capital by Sector, Advertising, Computer Services and Semiconductor rows](https://pages.stern.nyu.edu/adamodar/New_Home_Page/datafile/roc.html)

| ID | Period-10 operating margin | What the margin rests on | Moat beyond period 10 | Return on new capital `R` | Benchmark or peer for `R` | P11 NOPAT reinvested |
|---|---:|---|---|---:|---|---:|
| A | 30.44% | Strong Search contribution and lowered hosted cost at scale, with ongoing hardware replacement and shared AI R&D | Search auction and ranking scale, TPU co-design, YouTube network and embedded Cloud | 17.00% | Advertising 27.72%, computer services 26.35%, semiconductors 27.23% | 20.59% |
| B | 26.42% | Search keeps its auction economics. Hosted and sold compute earn competitive margins | Search auction and ranking scale, YouTube network and embedded Cloud | 15.00% | Advertising 27.72% and computer services 26.35%, discounted for commodity capacity | 20.00% |
| C | 23.54% | Hosted utilization and hardware economics recover part of the lost advertising contribution | TPU co-design, embedded Cloud and YouTube network | 14.00% | Computer services 26.35% and semiconductors 27.23%, discounted for owned facilities and customer financing | 23.21% |
| D | 16.59% | Lower fixed costs after resizing, retained video and subscriptions, and competitive-price compute | YouTube network and deeply embedded Cloud workloads | 11.00% | Advertising 27.72% and computer services 26.35%, with a small consolidated premium given the narrower protected base | 22.73% |
| E | 25.30% | Retained first-party Search and lower transition costs, with tighter distribution terms and a smaller Network business | First-party Search auction, YouTube network and embedded Cloud | 14.00% | Advertising 27.72% and computer services 26.35%, discounted for tighter access and loss of integration | 21.43% |

## Sensitivities

Values are dollars per share. The pre-fade reference is **period 6**, immediately before the model phases capex toward steady state. In the last column, the first number holds period-6 margin, capex/revenue, D&A/revenue and NWC/revenue through period 10, then applies the required `g/R` terminal reinvestment rule. The second holds those ratios into perpetuity. D’s literal freeze implies **−81.31% of NOPAT** reinvested while revenue grows, so that figure is a mechanical diagnostic. F stays at the floor under each applicable sensitivity.

| ID | Base minus 100 bp | Base plus 100 bp | Without new borrowing | Ratios held at the pre-fade year, terminal rule / literal perpetuity |
|---|---:|---:|---:|---:|
| A | 339.44 | 229.54 | 253.18 | 257.16 / 249.14 |
| B | 227.76 | 162.05 | 175.58 | 179.05 / 190.94 |
| C | 197.06 | 134.42 | 144.19 | 133.89 / 123.29 |
| D | 74.45 | 56.33 | 58.43 | 43.01 / 59.72 |
| E | 202.55 | 144.31 | 155.37 | 155.39 / 167.47 |
| F | 0.00 | 0.00 | — | — |

## Outcome table

| ID | Name | Probability | Per-share value |
|---|---|---:|---:|
| A | Integrated Advantage | 0.40 | $274.83 |
| B | Search Anchored | 0.30 | $189.61 |
| C | Compute Reanchoring | 0.15 | $160.38 |
| D | Dual Erosion | 0.10 | $64.01 |
| E | Mandated Separation | 0.04 | $168.72 |
| F | Distressed Restructuring | 0.01 | $0.00 |
| **Total** | **Probability-weighted** | **1.00** | **$204.02** |