$ErrorActionPreference = 'Stop'

# All amounts are USD millions except client assets, which are USD billions.
# LPL FY2025 Form 10-K pp. 67–71 and 3Q2026 Form 10-Q pp. 19, 22–23.
$financialInputs = @(
    @{ Period = 'FY2025'; Revenue = 16989.479; Pretax = 1149.507; Interest = 403.406; DebtLoss = 0; NetIncome = 863.024; DA = 393.434; IntangibleAmort = 236.578; Capex = 570.376; CapitalizedInterest = 6.826; SBC = 79.362; Acquisitions = 1787.592; Earnouts = 47.395; CFO = -411.404; Forgiveness = 430.787; AcquisitionFees = 732.0; WcFlows = @(-175.845,7.487,-1751.748,-270.373,11.640,-413.296,409.085,21.292,23.187,161.291,-617.789,-3.019) },
    @{ Period = 'FY2024'; Revenue = 12385.107; Pretax = 1392.892; Interest = 274.181; DebtLoss = 4.0; NetIncome = 1058.616; DA = 308.527; IntangibleAmort = 135.234; Capex = 562.531; CapitalizedInterest = 9.611; SBC = 91.761; Acquisitions = 1020.221; Earnouts = 50.063; CFO = 277.589; Forgiveness = 292.446; AcquisitionFees = 105.9; WcFlows = @(-45.808,-12.742,-1103.933,-126.829,34.183,-435.255,-367.511,-34.149,74.699,36.977,336.412,-1.942) },
    @{ Period = 'FY2023'; Revenue = 10052.848; Pretax = 1444.775; Interest = 186.804; DebtLoss = 0; NetIncome = 1066.250; DA = 246.994; IntangibleAmort = 107.211; Capex = 403.286; CapitalizedInterest = 0; SBC = 68.669; Acquisitions = 453.475; Earnouts = 0; CFO = 512.611; Forgiveness = 223.517; AcquisitionFees = 48.1; WcFlows = @(-28.070,6.207,-594.438,-71.328,-38.956,-213.043,-428.753,15.585,11.421,31.256,117.805,-3.112) },
    @{ Period = '9M2026'; Revenue = 15469.087; Pretax = 1485.214; Interest = 307.628; DebtLoss = 0; NetIncome = 1092.226; DA = 332.843; IntangibleAmort = 210.960; Capex = 594.897; CapitalizedInterest = 8.369; SBC = 68.693; Acquisitions = 336.295; Earnouts = 29.438; CFO = 989.498; Forgiveness = 435.975; AcquisitionFees = 193.3; WcFlows = @(-316.180,-39.818,-761.403,-129.082,-61.709,-130.288,-51.369,66.535,41.418,-59.182,238.904,-6.824) },
    @{ Period = '9M2025'; Revenue = 12057.009; Pretax = 751.946; Interest = 297.793; DebtLoss = 0; NetIncome = 562.305; DA = 288.309; IntangibleAmort = 154.330; Capex = 398.695; CapitalizedInterest = 4.509; SBC = 58.979; Acquisitions = 1730.077; Earnouts = 34.895; CFO = -1196.415; Forgiveness = 295.429; AcquisitionFees = 653.1; WcFlows = @(-144.383,-2.881,-1565.992,-136.921,-111.473,-238.013,97.378,66.500,17.028,110.802,-688.300,-1.007) }
)

# Historical sources are identified in the cycles table. Operating profit is
# revenue less operating expense, or pretax plus borrowing costs and debt loss.
$historical = @(
    @{ Year = 2007; Revenue = 2716.574; OpEx = 2485.246; ClientAssets = 283.2; NetIncome = 61.069; Capex = 71.294 },
    @{ Year = 2008; Revenue = 3116.349; OpEx = 2905.652; ClientAssets = 233.9; NetIncome = 45.496; Capex = 62.812 },
    @{ Year = 2009; Revenue = 2749.505; OpEx = 2575.716; ClientAssets = 279.4; NetIncome = 47.520; Capex = 8.313 },
    @{ Year = 2014; Revenue = 4373.662; OpEx = 4023.484; ClientAssets = 475.1; NetIncome = 178.043; Capex = 89.648 },
    @{ Year = 2015; Revenue = 4275.054; OpEx = 3933.363; ClientAssets = 475.6; NetIncome = 168.784; Capex = 72.565 },
    @{ Year = 2016; Revenue = 4049.383; OpEx = 3655.389; ClientAssets = 509.4; NetIncome = 191.931; Capex = 127.646 },
    @{ Year = 2017; Revenue = 4281.481; OpEx = 3787.479; ClientAssets = 615.1; NetIncome = 238.863; Capex = 111.910 },
    @{ Year = 2018; Revenue = 5188.400; OpEx = 4470.740; ClientAssets = 628.1; NetIncome = 439.459; Capex = 132.688 },
    @{ Year = 2019; Revenue = 5624.856; OpEx = 4749.864; ClientAssets = 764.4; NetIncome = 559.880; Capex = 156.389 },
    @{ Year = 2020; Revenue = 5871.640; Pretax = 626.073; Interest = 105.765; DebtLoss = 0; ClientAssets = 903.1; NetIncome = 472.640; Capex = 155.532 },
    @{ Year = 2021; Revenue = 7720.830; Pretax = 601.329; Interest = 104.414; DebtLoss = 24.400; ClientAssets = 1206.4; NetIncome = 459.866; Capex = 215.987 },
    @{ Year = 2022; Revenue = 8600.825; Pretax = 1111.653; Interest = 126.234; DebtLoss = 0; ClientAssets = 1110.8; NetIncome = 845.702; Capex = 306.596 },
    @{ Year = 2023; Revenue = 10052.848; Pretax = 1444.775; Interest = 186.804; DebtLoss = 0; ClientAssets = 1354.1; NetIncome = 1066.250; Capex = 403.286 },
    @{ Year = 2024; Revenue = 12385.107; Pretax = 1392.892; Interest = 274.181; DebtLoss = 4.0; ClientAssets = 1740.7; NetIncome = 1058.616; Capex = 562.531 },
    @{ Year = 2025; Revenue = 16989.479; Pretax = 1149.507; Interest = 403.406; DebtLoss = 0; ClientAssets = 2370.5; NetIncome = 863.024; Capex = 570.376 }
)
$equity = @{ 2022 = 2167.552; 2023 = 2078.979; 2024 = 2930.602; 2025 = 5344.485 }
$basicShares = 77868413
$shareEquivalents = 310000
$corporateCash = 562.759
$septemberDebt = 7836.0
$novemberDebt = 8253.4
$novemberUnused = 1966.6
$maturities = [ordered]@{ '2027' = 900.0; '2028' = 2270.0; '2029' = 1933.4; '2030' = 1250.0; '2031' = 400.0; '2034' = 500.0; '2035' = 1000.0 }
$cashSweepBalances = 55.9
$marks = @{ SepClientAssets = 2564.6; NovClientAssets = 2518.7; NovCashBalances = 58.9; NovFeeRate = 388 }
$industry = @(
    @{ Year = '2007'; Revenue = 474.2; Pretax = 0.8 }, @{ Year = '2008'; Revenue = 290.5; Pretax = -34.1 }, @{ Year = '2009'; Revenue = 278.9; Pretax = 71.7 },
    @{ Year = '2014'; Revenue = 275.0; Pretax = 27.0 }, @{ Year = '2015'; Revenue = 270.0; Pretax = 22.6 }, @{ Year = '2016'; Revenue = 271.5; Pretax = 25.3 },
    @{ Year = '2019'; Revenue = 388.15364; Pretax = 43.94366 }, @{ Year = '2020'; Revenue = 361.95409; Pretax = 77.26941 }, @{ Year = '2021'; Revenue = 398.54390; Pretax = 91.63476 },
    @{ Year = '2022'; Revenue = 421.26251; Pretax = 47.31493 }, @{ Year = '2023'; Revenue = 605.75092; Pretax = 53.69137 },
    @{ Year = '2025'; Revenue = 776.8; Pretax = 115.0 }
)

$byPeriod = @{}
foreach ($p in $financialInputs) {
    $p.WcInvestment = -($p.WcFlows | Measure-Object -Sum).Sum
    $p.AdvisorLoanCash = -$p.WcFlows[2]
    $p.OtherWc = $p.WcInvestment - $p.AdvisorLoanCash
    $p.Operating = $p.Pretax + $p.Interest + $p.DebtLoss
    $p.TotalDa = $p.DA + $p.IntangibleAmort
    $byPeriod[$p.Period] = $p
}
$ttm = @{ Period = 'TTM'; Revenue = 0 }
foreach ($line in @('Revenue','Pretax','Interest','Operating','NetIncome','DA','IntangibleAmort','TotalDa','Capex','CapitalizedInterest','SBC','Acquisitions','Earnouts','CFO','WcInvestment','AdvisorLoanCash','OtherWc','Forgiveness','AcquisitionFees')) {
    $ttm[$line] = $byPeriod.FY2025[$line] + $byPeriod['9M2026'][$line] - $byPeriod['9M2025'][$line]
}
foreach ($line in @('Revenue','Pretax','Interest','Operating','NetIncome','DA','IntangibleAmort','TotalDa','Capex','CapitalizedInterest','SBC','Acquisitions','Earnouts','CFO','WcInvestment','AdvisorLoanCash','OtherWc','Forgiveness','AcquisitionFees')) {
    '{0,-22} | {1,10:N3} | {2,10:N3} | {3,10:N3} | {4,10:N3}' -f $line,$ttm[$line],$byPeriod.FY2025[$line],$byPeriod.FY2024[$line],$byPeriod.FY2023[$line]
}
foreach ($year in 2023..2025) {
    $roe = $byPeriod["FY$year"].NetIncome / (($equity[$year - 1] + $equity[$year]) / 2)
    "FY$year ROE {0:P2}" -f $roe
}
'Shares proxy {0:N0}; EBIT coverage {1:N2}x; EBITDA coverage {2:N2}x; CFO less capex {3:N3}; Sep corporate net debt {4:N3}; offering gross less Sep corporate cash {5:N3}; 2027 parent unused cushion after maturity {6:N3}' -f ($basicShares + $shareEquivalents),($ttm.Operating / $ttm.Interest),(($ttm.Operating + $ttm.TotalDa) / $ttm.Interest),($ttm.CFO - $ttm.Capex),($septemberDebt - $corporateCash),($novemberDebt - $corporateCash),($novemberUnused - $maturities['2027'])
'Maturity schedule sum {0:N1}; Nov cash share {1:P2}; 100bp bank sweep gross sensitivity {2:N0} million' -f (($maturities.Values | Measure-Object -Sum).Sum),($marks.NovCashBalances / $marks.NovClientAssets),($cashSweepBalances * 10)

$historyByYear = @{}
foreach ($p in $historical) {
    $operating = if ($p.ContainsKey('OpEx')) { $p.Revenue - $p.OpEx } else { $p.Pretax + $p.Interest + $p.DebtLoss }
    $p.Margin = $operating / $p.Revenue
    $historyByYear[$p.Year] = $p
    '{0} | revenue {1:N1} | op profit {2:N1} | op margin {3:P2} | net income {4:N1} | capex {5:N1} | client assets {6:N1}' -f $p.Year,$p.Revenue,$operating,$p.Margin,$p.NetIncome,$p.Capex,$p.ClientAssets
}
foreach ($cycle in @((2007..2009),(2014..2016),(2019..2022),(2021..2023),(2023..2025))) {
    $average = ($cycle | ForEach-Object { $historyByYear[$_].Margin } | Measure-Object -Average).Average
    '{0}-{1}: average LPL operating margin {2:P2}' -f $cycle[0],$cycle[-1],$average
}
foreach ($entry in $industry) {
    'Industry {0}: revenue {1:N1} bn and pretax margin {2:P2}' -f $entry.Year,$entry.Revenue,($entry.Pretax / $entry.Revenue)
}
'Crisis client assets {0:P2}; delayed crisis revenue {1:P2}; crisis margin compression {2:P2}; pandemic quarter client assets {3:P2}; 2022 client assets {4:P2}; low-rate margin compression {5:P2}' -f (233.9/283.2-1),(2749.505/3116.349-1),($historyByYear[2009].Margin-$historyByYear[2007].Margin),(669.9/764.4-1),(1110.8/1206.4-1),($historyByYear[2021].Margin-$historyByYear[2019].Margin)
