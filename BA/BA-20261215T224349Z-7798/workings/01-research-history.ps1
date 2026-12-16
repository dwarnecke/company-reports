# USD millions. Historical Boeing 10-K Statements of Operations and Cash Flows.
# Rows: year, revenue, EBIT, consolidated net earnings, depreciation, separately reported
# operating amortization, capex, stock plans expense, cash acquisitions net of cash acquired,
# OCF, and the cash-flow rows for operating working capital.
# D&A already combined when the amortization input is zero.
# Historical working capital classifications follow the presentation of each filing.
$rows = @(
 ,@(2001,58198,3896,2827,1441,302,1189,378,22,3894,@(342,-27,300,504))
 ,@(2002,53831,3426,492,1362,88,1001,447,22,2336,@(-155,1507,-441,-898))
 ,@(2003,50256,398,718,1306,94,741,456,-289,2709,@(357,493,-225,341))
 ,@(2004,52457,2007,1872,1412,97,978,576,34,3458,@(-241,611,862,659))
 ,@(2005,53621,2812,2572,1412,91,1547,1036,172,7000,@(-592,-1965,963,3562))
 ,@(2006,61530,3014,2215,1445,100,1681,743,1854,7499,@(-244,444,-744,1739))
 ,@(2007,66387,5830,4074,1334,152,1731,287,75,9584,@(-392,-1558,928,2369))
 ,@(2008,60909,3950,2672,1325,166,1674,209,964,-401,@(564,-6168,318,554,-1120))
 ,@(2009,68281,2096,1312,1459,207,1186,238,639,5603,@(-391,-1525,1141,1327,-680))
 ,@(2010,64306,4971,3307,1510,217,1125,215,932,2952,@(8,-7387,313,668,238))
 ,@(2011,68735,5823,4018,1675,0,1713,186,42,4023,@(-292,-10012,1164,237,3173))
 ,@(2012,81698,6290,3900,1811,0,1703,193,124,7508,@(-27,-5681,1199,801,1177))
 ,@(2013,86623,6562,4585,1844,0,2098,206,26,8179,@(-879,-5562,-298,883,3353))
 ,@(2014,90762,7473,5446,1906,0,2236,195,163,8878,@(-1328,-4330,1339,-1088,3145))
 ,@(2015,96114,7443,5176,1833,0,2450,189,31,9363,@(-1069,-1110,-238,2,1192))
 ,@(2016,93496,6527,5034,1889,0,2613,190,297,10496,@(326,792,-1362,4004,-200,622,312))
 ,@(2017,94005,10344,8458,2047,0,1739,202,324,13344,@(-840,-1600,4700,-1403,-19,130,335))
 ,@(2018,101127,11987,10460,2114,0,1722,202,3230,15322,@(-795,-1826,2636,568,98,2,1117))
 ,@(2019,76559,-1975,-636,2271,0,1834,212,455,-2446,@(603,982,737,-12391,-682,1600,7781))
 ,@(2020,58158,-12767,-11941,2246,0,1303,250,0,-18410,@(909,919,-1060,-11002,372,-5363,1074))
 ,@(2021,62286,-2902,-4290,2144,0,980,833,6,-3416,@(-713,-586,2505,-1127,345,-3783,-3687))
 ,@(2022,66608,-3547,-5053,1979,0,1222,725,0,3512,@(142,6,108,420,-591,838,2956))
)
# Other selected cash reinvestment from comparative cash-flow statements.
$distribution = [ordered]@{ '2008'=178; '2010'=2; '2018'=69; '2019'=127 }
$financeOriginations2001 = 5073d
$financeReductions2001 = 1297d

$rows | ForEach-Object {
 $year,$sales,$ebit,$net,$dep,$amort,$capex,$stock,$acq,$ocf,$wcItems = $_
 [decimal]$cashUse = 0
 foreach ($item in $wcItems) { $cashUse -= $item }
 [pscustomobject]@{
  FY=$year; Revenue=$sales; EBIT=$ebit; Net=$net; DA=([decimal]$dep+$amort)
  Capex=$capex; WC=$cashUse; SBC=$stock; Acquisitions=$acq; OCF=$ocf
 }
} | Format-Table | Out-String -Width 185
"Separately reported distribution rights cash outflows:"
$distribution.GetEnumerator() | Format-Table | Out-String -Width 100
"2001 customer financing and leased assets net cash outflow = $($financeOriginations2001 - $financeReductions2001)"

