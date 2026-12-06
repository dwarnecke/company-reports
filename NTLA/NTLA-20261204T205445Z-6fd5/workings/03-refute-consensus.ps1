$ErrorActionPreference='Stop'

# MarketScreener Projected Income Statement, annual and quarterly,
# https://www.marketscreener.com/quote/stock/INTELLIA-THERAPEUTICS-INC-27506682/finances/
# Latest public snapshot read 2026-12-04. USDm.
$annual=@{
    Revenue=@(43.15d,119d,359.7d)
    Ebit=@(-447.5d,-411.8d,-273.9d)
    Ebt=@(-442.3d,-411.0d,-280.3d)
    NetIncome=@(-441.9d,-404.4d,-271.1d)
}
# September 2026 10-Q pp. 4 and 6, nine months.
$nineMonths=@{Revenue=29.870d;Ebit=-335.617d;Ebt=-330.350d;NetIncome=-330.350d}
$quarters2027=@{
    Revenue=@(10.84d,17.61d,23.25d,33.23d)
    Ebit=@(-116.6d,-115.3d,-110d,-106d)
    Ebt=@(-114.8d,-110.3d,-114d,-107.1d)
    NetIncome=@(-114.8d,-110.3d,-114d,-107.1d)
}
$shares=146.656668d
$base=Import-Csv (Join-Path $PSScriptRoot '02-model-schedules.csv')
$fin=Import-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv')
$outcomes=Import-Csv (Join-Path $PSScriptRoot '03-refute-values.csv')
$legacy=Import-Csv (Join-Path $PSScriptRoot '02-model-values.csv')
$fields=@('Revenue','Ebit','Ebt','NetIncome')
$rebasedP1=@{}
$rebasedP2=@{}
$yearOne=[datetime]'2027-12-04'
$yearTwo=[datetime]'2028-12-04'
$priorEnd=[datetime]'2026-12-31'
$nextEnd=[datetime]'2027-12-31'
$quad=[decimal]($nextEnd-$yearOne).Days / 92d
$following=[decimal]($yearTwo-$nextEnd).Days / 366d
foreach($field in $fields) {
    $sum=0d
    foreach($value in $quarters2027[$field]) { $sum+=$value }
    $currentStub=($annual[$field][0]-$nineMonths[$field])*$quad
    $sharedStub=$annual[$field][1]*$quarters2027[$field][3]/$sum*$quad
    $rebasedP1[$field]=$currentStub+$annual[$field][1]-$sharedStub
    $rebasedP2[$field]=$sharedStub+$annual[$field][2]*$following
}
'| Period | Series | Revenue | Net income | EPS |'
'|---|---|---:|---:|---:|'
$gaps=foreach($i in 1..2) {
    $obs=if($i-eq 1){$rebasedP1}else{$rebasedP2}
    $p=$fin | Where-Object {[int]$_.P -eq $i}
    $likely=$p | Where-Object ID -eq 'A'
    $weightedRevenue=0d
    $weightedNI=0d
    foreach($y in $p) {
        $probability=[decimal]($outcomes | Where-Object ID -eq $y.ID).Probability
        $weightedRevenue+=$probability*[decimal]$y.Revenue
        $weightedNI+=$probability*[decimal]$y.NetIncome
    }
    '| {0} | MarketScreener rebased | {1:F3} | {2:F3} | {3:F3} |' -f $i,$obs.Revenue,$obs.NetIncome,($obs.NetIncome/$shares)
    '| {0} | Model, weighted scheduled paths | {1:F3} | {2:F3} | {3:F3} |' -f $i,$weightedRevenue,$weightedNI,($weightedNI/$shares)
    '| {0} | Model, A | {1:F3} | {2:F3} | {3:F3} |' -f $i,[decimal]$likely.Revenue,[decimal]$likely.NetIncome,([decimal]$likely.NetIncome/$shares)
    $scale=($obs.Revenue-[decimal]$likely.Revenue)*([decimal]$likely.NetIncome/[decimal]$likely.Revenue)
    $gap=$obs.NetIncome-[decimal]$likely.NetIncome
    $outsideNonop=$obs.Ebt-$obs.Ebit
    $outsideTaxOther=$obs.NetIncome-$obs.Ebt
    $modelNonop=-[decimal]$likely.Interest
    $modelTaxOther=-[decimal]$likely.Tax
    $aggregateProxy=$outsideNonop+$outsideTaxOther-$modelNonop-$modelTaxOther
    $residual=$gap-$scale-$aggregateProxy
    if ([math]::Abs($gap-$scale-$aggregateProxy-$residual) -gt .000000001d) { throw "Gap failed to sum." }
    'P{0}: NI gap {1:F4}, scale {2:F4}, basis proxy {3:F4}, residual under proxy {4:F4}, combined residual {5:F4}. Outside nonop {6:F4}, NI-EBT {7:F4}, model nonop {8:F4}, NI-EBT {9:F4}. EBIT gap {10:F4}; model revenue {11:F4}, outside revenue {12:F4}' -f $i,$gap,$scale,$aggregateProxy,$residual,($gap-$scale),$outsideNonop,$outsideTaxOther,$modelNonop,$modelTaxOther,($obs.Ebit-[decimal]$likely.Ebit),[decimal]$likely.Revenue,$obs.Revenue
}
$gaps | Where-Object { $_.StartsWith('| ') }
''
$gaps | Where-Object { !$_.StartsWith('| ') }
''
'| ID | P | Profit share | EBIT | Tax | Net income | FCFE | PV | Op assets | Op liabilities | Debt | Equity |'
'|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|'
foreach($i in 0..($fin.Count-1)) {
    $after=$fin[$i]
    $old=$base[$i]
    if ($after.ID -ne $old.ID -or $after.P -ne $old.P) { throw 'Schedule row mismatch.' }
    if ([math]::Abs([decimal]$after.CoCo-[decimal]$old.AttrShare) -lt .000001d -and [math]::Abs([decimal]$after.Tax-[decimal]$old.CashTax) -lt .000001d) { continue }
    '| {0} | {1} | {2:F2} | {3:F2} | {4:F2} | {5:F2} | {6:F2} | {7:F2} | {8:F2} | {9:F2} | {10:F2} | {11:F2} |' -f $after.ID,$after.P,[decimal]$after.CoCo,[decimal]$after.Ebit,[decimal]$after.Tax,[decimal]$after.NetIncome,[decimal]$after.FCFE,[decimal]$after.PV,[decimal]$after.Assets,[decimal]$after.OpLiab,[decimal]$after.Debt,[decimal]$after.Equity
}
''
foreach ($path in $fin | Group-Object ID) {
    $p5=$path.Group[4]; $p10=$path.Group[9]
    $value=$outcomes | Where-Object ID -eq $path.Name
    $old=$legacy | Where-Object ID -eq $path.Name
    '{0}: P5 rev {1:F3} and EBIT {2:F3}; P10 rev {3:F3} and EBIT {4:F3}; P5->P10 incremental EBIT/rev {5:P2}; terminal invest {6:F3}, NOPAT {7:F3}; orig fade {8:F2}, new fade {9:F2}; raw {10:F9}; cash-equivalent bridge trough {11:F1}, cumulative SBC then {12:F1}' -f $path.Name,[decimal]$p5.Revenue,[decimal]$p5.Ebit,[decimal]$p10.Revenue,[decimal]$p10.Ebit,(([decimal]$p10.Ebit-[decimal]$p5.Ebit)/([decimal]$p10.Revenue-[decimal]$p5.Revenue)),[decimal]$value.TerminalInvestment,[decimal]$value.TerminalNOPAT,[decimal]$old.Frozen,[decimal]$value.Freeze,[decimal]$value.CorrectedUnfloored,[decimal]$value.PeakOwnerFunding,[decimal]$value.SBCAtFundingPeak
}

