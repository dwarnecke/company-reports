$ErrorActionPreference = 'Stop'

# Adient Forms 10-K, FY2019, FY2021, FY2023, FY2024 and FY2026. USD millions.
$history = @(
    [pscustomobject]@{ FY=2017; Sales=16213; EBIT=1144; EquityIncome=522; ParentNet=877; DA=358; CFO=746; Capex=577 },
    [pscustomobject]@{ FY=2018; Sales=17439; EBIT=-1020; EquityIncome=-13; ParentNet=-1685; DA=447; CFO=679; Capex=536 },
    [pscustomobject]@{ FY=2019; Sales=16526; EBIT=229; EquityIncome=275; ParentNet=-491; DA=318; CFO=308; Capex=468 },
    [pscustomobject]@{ FY=2020; Sales=12670; EBIT=-195; EquityIncome=22; ParentNet=-547; DA=332; CFO=246; Capex=326 },
    [pscustomobject]@{ FY=2021; Sales=13680; EBIT=1726; EquityIncome=1484; ParentNet=1108; DA=330; CFO=260; Capex=260 },
    [pscustomobject]@{ FY=2022; Sales=14121; EBIT=259; EquityIncome=75; ParentNet=-120; DA=350; CFO=274; Capex=227 },
    [pscustomobject]@{ FY=2023; Sales=15395; EBIT=523; EquityIncome=84; ParentNet=205; DA=340; CFO=667; Capex=252 },
    [pscustomobject]@{ FY=2024; Sales=14688; EBIT=343; EquityIncome=90; ParentNet=18; DA=332; CFO=543; Capex=266 },
    [pscustomobject]@{ FY=2025; Sales=14535; EBIT=115; EquityIncome=68; ParentNet=-281; DA=325; CFO=449; Capex=245 },
    [pscustomobject]@{ FY=2026; Sales=15168; EBIT=375; EquityIncome=80; ParentNet=-17; DA=333; CFO=533; Capex=311 }
)
$cashFlow = @(
    [pscustomobject]@{ FY=2024; Receivables=12; Inventory=93; OtherAssets=-57; Payables=90; AffiliateAdjustment=-17; MinorityDividends=72; Buybacks=275; Interest=191 },
    [pscustomobject]@{ FY=2025; Receivables=31; Inventory=75; OtherAssets=-121; Payables=-69; AffiliateAdjustment=36; MinorityDividends=90; Buybacks=125; Interest=201 },
    [pscustomobject]@{ FY=2026; Receivables=-140; Inventory=-4; OtherAssets=180; Payables=47; AffiliateAdjustment=29; MinorityDividends=92; Buybacks=100; Interest=198 }
)
$balance = @(
    [pscustomobject]@{ FY=2023; DebtBook=2535; TotalEquity=2546; RedeemableNCI=57; Cash=1110; Affiliates=303 },
    [pscustomobject]@{ FY=2024; DebtBook=2405; TotalEquity=2443; RedeemableNCI=91; Cash=945; Affiliates=338 },
    [pscustomobject]@{ FY=2025; DebtBook=2397; TotalEquity=2063; RedeemableNCI=95; Cash=958; Affiliates=276 },
    [pscustomobject]@{ FY=2026; DebtBook=2352; TotalEquity=1927; RedeemableNCI=88; Cash=886; Affiliates=267 }
)
$regions = @(
    [pscustomobject]@{ Region='Americas'; AdjEBITDA=399; Depreciation=123; Amortization=2; EquityIncome=0 },
    [pscustomobject]@{ Region='EMEA'; AdjEBITDA=125; Depreciation=112; Amortization=0; EquityIncome=17 },
    [pscustomobject]@{ Region='Asia'; AdjEBITDA=450; Depreciation=51; Amortization=45; EquityIncome=66 },
    [pscustomobject]@{ Region='Corporate'; AdjEBITDA=-90; Depreciation=0; Amortization=0; EquityIncome=0 }
)
$ordinaryShares = 74790776
$restrictedUnits = 2356719
$performanceUnits = 1715552
$fy2023OrdinaryShares = 93697704
$dilutionRestrictedWeight = 1.0
$dilutionPerformanceWeight = 1.0
$normalizedTaxConvention = 0.25
$principal = @(465,1118,795,5)
$availableRevolver = 857
$novemberRedemption = 25
$novemberPremium = 1
$leaseCash = 114
$cashInterest = 204
$planGrossSaving = @(70,80)
$planNetFraction = @(0.45,0.20)
$credit = [pscustomobject]@{ ReportedEBITDA=884; SupplierFinance=94; CashAtSeptember=886; FY2026Restructuring=108; FY2026NonJVRestructuringRelated=27; FY2026SBC=34; FY2026OtherAdjustment=4 }
$jciPredecessor = @(
    [pscustomobject]@{ FY=2007; Sales=17552; Income=519 },
    [pscustomobject]@{ FY=2008; Sales=18091; Income=579 },
    [pscustomobject]@{ FY=2009; Sales=12016; Income=-541 }
)

$history | ForEach-Object {
    $_ | Add-Member -NotePropertyName OperatingIncome -NotePropertyValue ($_.EBIT - $_.EquityIncome)
    $_ | Add-Member -NotePropertyName OpMargin -NotePropertyValue ($_.OperatingIncome / $_.Sales)
    $_ | Add-Member -NotePropertyName FCF -NotePropertyValue ($_.CFO - $_.Capex)
}
'Standalone history'
$history | Select-Object FY,Sales,EBIT,EquityIncome,OperatingIncome,@{n='OperatingMargin';e={$_.OpMargin.ToString('P2')}},ParentNet,DA,CFO,Capex,FCF | Format-Table -AutoSize
foreach ($pair in @('2017,2023','2018,2023','2019,2023','2021,2023','2023,2025','2023,2026','2017,2026')) {
    $start, $end = $pair -split ','
    $years = $history | Where-Object { $_.FY -ge [int]$start -and $_.FY -le [int]$end }
    $mean = ($years | Measure-Object -Property OpMargin -Average).Average
    $cagr = [math]::Pow($years[-1].Sales / $years[0].Sales, 1.0 / ([int]$end - [int]$start)) - 1
    "$pair mean annual operating margin {0:P2}, sales CAGR {1:P2}" -f $mean, $cagr
}
'FY19-20 and FY23-25 peak-to-trough sales changes {0:P2}, {1:P2}' -f ($history[3].Sales/$history[2].Sales-1),($history[8].Sales/$history[6].Sales-1)
$latestRows = $history | Where-Object FY -ge 2024
$threeYearFCF = ($latestRows | Measure-Object FCF -Sum).Sum
$threeYearMinorityDistributions = ($cashFlow | Measure-Object MinorityDividends -Sum).Sum
$threeYearBuybacks = ($cashFlow | Measure-Object Buybacks -Sum).Sum
'FY24-26 FCF {0}, after minority dividends {1}, buybacks {2}' -f $threeYearFCF,($threeYearFCF-$threeYearMinorityDistributions),$threeYearBuybacks
$predecessorMargins = $jciPredecessor | ForEach-Object { $_.Income / $_.Sales }
'Predecessor 2008 peak and 2009 trough margins {0:P2} and {1:P2}, 2008-09 mean {2:P2}; sales change {3:P2}' -f $predecessorMargins[1],$predecessorMargins[2],(($predecessorMargins[1] + $predecessorMargins[2]) / 2),($jciPredecessor[2].Sales/$jciPredecessor[1].Sales-1)
'Regional adjusted operating income and D&A'
$regions | Select-Object Region,AdjEBITDA,@{n='DA';e={$_.Depreciation + $_.Amortization}},@{n='AdjustedOperatingIncome';e={$_.AdjEBITDA - $_.Depreciation - $_.Amortization - $_.EquityIncome}} | Format-Table -AutoSize
'Latest bridge and returns'
for ($index=0; $index -lt $cashFlow.Count; $index++) {
    $row = $cashFlow[$index]
    $year = $history | Where-Object FY -eq $row.FY
    $yearBalance = $balance[$index + 1]
    $priorBalance = $balance[$index]
    $yearCapital = $yearBalance.DebtBook + $yearBalance.TotalEquity + $yearBalance.RedeemableNCI - $yearBalance.Cash - $yearBalance.Affiliates
    $priorCapital = $priorBalance.DebtBook + $priorBalance.TotalEquity + $priorBalance.RedeemableNCI - $priorBalance.Cash - $priorBalance.Affiliates
    $averageCapital = ($yearCapital + $priorCapital) / 2
    $workingCapitalInvestment = -($row.Receivables + $row.Inventory + $row.OtherAssets + $row.Payables)
    $jvCash = $year.EquityIncome + $row.AffiliateAdjustment
    $afterMinority = $year.FCF - $row.MinorityDividends
    'FY{0} WC investment {1}, affiliate dividends {2}, FCF after minority dividends {3}, average capital {4:F1}, ROIC {5:P2}, operating interest cover {6:F2}x (filed EBIT cover {7:F2}x)' -f $row.FY,$workingCapitalInvestment,$jvCash,$afterMinority,$averageCapital,($year.OperatingIncome*(1-$normalizedTaxConvention)/$averageCapital),($year.OperatingIncome/$row.Interest),($year.EBIT/$row.Interest)
}
$last = $history[-1]
$adjustedOwnedEBIT = $last.OperatingIncome + $credit.FY2026Restructuring + $credit.FY2026NonJVRestructuringRelated + $credit.FY2026SBC + $credit.FY2026OtherAdjustment
$gross = ($principal | Measure-Object -Sum).Sum
$proFormaCash = $credit.CashAtSeptember - $novemberRedemption - $novemberPremium
$proFormaDebt = $gross - $novemberRedemption
'September gross debt {0}, net debt {1}, liquidity {2}, net debt / adjusted EBITDA {3:F2}x' -f $gross,($gross-$credit.CashAtSeptember),($credit.CashAtSeptember+$availableRevolver),(($gross-$credit.CashAtSeptember)/$credit.ReportedEBITDA)
'November redemption only: face debt {0}, cash {1}, net debt {2}, 2031 principal {3}' -f $proFormaDebt,$proFormaCash,($proFormaDebt-$proFormaCash),(1539-$novemberRedemption)
'FY26 adjusted owned EBIT {0}, adjusted owned EBIT after SBC {1}, reported adjusted EBITDA / cash interest {2:F2}x, rent-inclusive cash fixed-charge proxy {3:F2}x' -f $adjustedOwnedEBIT,($adjustedOwnedEBIT-$credit.FY2026SBC),($credit.ReportedEBITDA/$cashInterest),(($adjustedOwnedEBIT+$last.DA-$credit.FY2026SBC+$leaseCash)/($cashInterest+$leaseCash))
'Issuer restructuring plan net saving equivalents, FY25 {0:F1} and FY26 {1:F1}' -f ($planGrossSaving[0]*$planNetFraction[0]),($planGrossSaving[1]*$planNetFraction[1])
$dilutedShares = $ordinaryShares + $restrictedUnits*$dilutionRestrictedWeight + $performanceUnits*$dilutionPerformanceWeight
'Ordinary shares {0:N0}; target-award diluted proxy {1:N0}; FY23-26 net share change {2:P2}' -f $ordinaryShares,$dilutedShares,($ordinaryShares/$fy2023OrdinaryShares-1)
