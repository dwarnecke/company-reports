$ErrorActionPreference = 'Stop'
# MarketScreener projected income statements, December 19, 2026 Central time. USD millions.
$Annual = @{
    Revenue = @(13502.0,13867.0)
    Income = @(1336.0,1820.0)
    Pretax = @(1534.0,2081.0)
}
$QuarterFour = @{
    Revenue = @(3344.0,3396.0,(13867.0-(3357.0+3449.0+3570.0)))
    Income = @(317.0,361.1,(1820.0-(333.3+373.6+452.0)))
    Pretax = @(399.8,442.2,(2081.0-(393.3+446.5+562.5)))
}
$Shift = 12.0/92.0
$Shares = 516.470244
$Scenario = Import-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv')
$Schedule = Import-Csv (Join-Path $PSScriptRoot '03-refute-revised-schedules.csv')
$GoingConcerns = @($Scenario | Where-Object P1Revenue)
$GoingConcernProbability = ($GoingConcerns | Measure-Object Probability -Sum).Sum
$MostLikely = $GoingConcerns | Sort-Object {[double]$_.Probability} -Descending | Select-Object -First 1
$Line = @()
for ($i=0; $i -lt 2; $i++) {
    $Period='P'+($i+1)
    $CurrentRevenue=$Period+'Revenue'
    $CurrentIncome=$Period+'Income'
    $Revenue=$Annual.Revenue[$i]+$Shift*($QuarterFour.Revenue[$i]-$QuarterFour.Revenue[$i+1])
    $Income=$Annual.Income[$i]+$Shift*($QuarterFour.Income[$i]-$QuarterFour.Income[$i+1])
    $Pretax=$Annual.Pretax[$i]+$Shift*($QuarterFour.Pretax[$i]-$QuarterFour.Pretax[$i+1])
    $WeightedRevenue=0.0
    $WeightedIncome=0.0
    $WeightedPretax=0.0
    foreach ($ScenarioRow in $GoingConcerns) {
        $Weight=[double]$ScenarioRow.Probability/$GoingConcernProbability
        $WeightedRevenue+=$Weight*[double]$ScenarioRow.$CurrentRevenue
        $WeightedIncome+=$Weight*[double]$ScenarioRow.$CurrentIncome
        $Year=$Schedule | Where-Object { $_.ID -eq $ScenarioRow.ID -and [int]$_.P -eq $i+1 }
        $WeightedPretax+=$Weight*([double]$Year.EBIT-[double]$Year.Interest)
    }
    $Line += [pscustomobject]@{Period=$Period; Series='Consensus'; Revenue=$Revenue; Income=$Income; EPS=$Income/$Shares}
    $Line += [pscustomobject]@{Period=$Period; Series='Weighted model, going concern'; Revenue=$WeightedRevenue; Income=$WeightedIncome; EPS=$WeightedIncome/$Shares}
    $Line += [pscustomobject]@{Period=$Period; Series=$MostLikely.Name; Revenue=[double]$MostLikely.$CurrentRevenue; Income=[double]$MostLikely.$CurrentIncome; EPS=([double]$MostLikely.$CurrentIncome/$Shares)}
    '{0} consensus and weighted pretax: {1:F2}, {2:F2}; pretax less common income: {3:F2}, {4:F2}' -f $Period,$Pretax,$WeightedPretax,($Pretax-$Income),($WeightedPretax-$WeightedIncome)
}
$Line | Format-Table -AutoSize
$Line | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-consensus.csv')
